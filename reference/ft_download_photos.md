# Download photos

Downloads the photos listed by
[`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md)
into a folder, named by `photo_id`. Files already present are skipped.

## Usage

``` r
ft_download_photos(
  x,
  dir,
  size = c("original", "large", "medium"),
  overwrite = FALSE
)
```

## Arguments

- x:

  Data frame with `photo_id` and `url` columns.

- dir:

  Destination folder.

- size:

  For 'iNaturalist' URLs: `"original"` (validated; the full-size photo,
  longer side up to 2048 px), `"large"` (1024 px) or `"medium"` (500
  px).

- overwrite:

  Download again if the file exists.

## Value

`x` with a `path` column (`NA` where the download failed).

## Examples

``` r
if (FALSE) { # \dontrun{
ph <- ft_gbif_photos("Papaver rhoeas", n = 5)
ph <- ft_download_photos(ph, dir = "PATH_TO_PHOTO_FOLDER")
} # }
```
