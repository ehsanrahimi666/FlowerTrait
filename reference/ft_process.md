# Process flower photos with the back end

Runs the validated photo pipeline on each photo:

1.  'Grounding DINO' (base) with the prompt "flower" on the whole photo
    (reduced to 480-800 px) finds the main flower: the largest of the
    boxes scoring at least 85% of the best box, unless it encloses two
    or more other confident flowers (an inflorescence). Other flowers
    with a score of 0.30 or more are counted, and flowers cut by the
    frame are flagged;

2.  a square crop with a 15% margin is taken at native resolution
    (longer side at most 1024 px);

3.  'Grounding DINO' runs again inside the crop and the same rule picks
    a box centred in the middle 60% (two-stage detection);

4.  'SAM' 2.1-B outlines the flower from that box; two jittered boxes
    (0.9 and 1.1 times) give the outline stability, and the stage-1 box
    gives the agreement between the two stages;

5.  the outline is clipped to the box plus 10%, the largest part is kept
    and holes are filled; quality metrics are computed;

6.  the photo filter (logistic heads on 'OpenCLIP' and 'DINOv2'
    embeddings plus quality metrics) gives the probabilities that the
    photo is usable, shows the flower face-on, shows an open flower,
    shows the whole flower and is sharp;

7.  core traits (crop at most 1024 px) and extended traits (crop at most
    768 px) are computed.

Results are written to `out_dir` (`traits.csv`, `crops/`, `masks/`,
`photos/` for downloaded photos) and read back with
[`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md),
which applies a decision rule with
[`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md).
Runs can be resumed: photos already in `traits.csv` are skipped.

## Usage

``` r
ft_process(
  photos,
  out_dir,
  prompt = "flower",
  two_stage = TRUE,
  photo_filter = TRUE,
  embeddings = FALSE,
  sam_weights = NULL,
  limit = NULL,
  rule = "default",
  white_balance = c("none", "gray_world", "white_patch", "shades_of_gray", "gray_pixels"),
  threads = NULL,
  python = NULL
)
```

## Arguments

- photos:

  Photos to process: one photo (file path or URL), a character vector of
  paths or URLs, a folder (searched recursively; photos in sub-folders
  named after species get that species, see
  [`ft_read_folder()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_folder.md)),
  or a data frame with a `url` or `path` column (for example from
  [`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md),
  [`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md)
  or
  [`ft_read_folder()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_folder.md)).
  Other columns such as `photo_id` and `species` are kept.

- out_dir:

  Output folder.

- prompt:

  Detector text prompt. The validated prompt is `"flower"`.

- two_stage:

  Run the second detection inside the crop (validated default). `FALSE`
  is faster but less accurate.

- photo_filter:

  Run the photo filter (needed for the default decision rule).

- embeddings:

  Save the photo-filter features of each photo
  (`embeddings/<photo_id>.npz`), for example to train new filter heads
  on your own labels.

- sam_weights:

  Path to the 'SAM' 2.1 weights; downloaded on first use. The default is
  a file in the user cache folder of FlowerTrait.

- limit:

  Optional maximum number of photos (for a test run).

- rule:

  Decision rule applied to the results; see
  [`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md).

- white_balance:

  Colour correction applied to the crop before the traits are computed
  (the photo filter always sees the uncorrected crop); see
  [`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md).
  The validated default is `"none"`.

- threads:

  Optional number of CPU threads for 'PyTorch'.

- python:

  Optional path to the 'Python' executable; see
  [`ft_use_backend()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md).

## Value

A `ft_results` data frame (see
[`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md)).

## Details

The prompt, photo filter and trait catalogue were validated for flowers
of angiosperms. Other prompts are possible but untested and give a
warning.

## See also

[`ft_install()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_install.md),
[`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md),
[`ft_contact_sheet()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_contact_sheet.md)

## Examples

``` r
if (FALSE) { # \dontrun{
ft_use_backend()
ex <- ft_example_photos()
res <- ft_process(ex$photo, out_dir = file.path(tempdir(), "ft_run"))
summary(res)

# flowering observations found on GBIF
ph <- ft_gbif_photos("Papaver rhoeas", n = 20)
res <- ft_process(ph, out_dir = "PATH_TO_OUTPUT_FOLDER")

# one photo, or a folder with one sub-folder per species
res1 <- ft_process("PATH_TO_ONE_PHOTO.jpg", out_dir = "PATH_TO_OUTPUT_FOLDER")
sp <- ft_taxonomy(ft_read_folder("PATH_TO_SPECIES_FOLDERS"))
res2 <- ft_process(sp, out_dir = "PATH_TO_OUTPUT_FOLDER")
} # }
```
