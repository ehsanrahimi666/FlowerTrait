# FlowerTrait

**Colour, pattern, symmetry and shape traits of flowers from field
photographs.**

FlowerTrait finds the main flower in a photograph, outlines it, decides
whether the photograph can be used and returns one row of traits per
photograph, with quality metrics and a catalogue of how far each trait
can be trusted. Photographs can come from your own folders or from
flowering observations on GBIF and iNaturalist.

![](reference/figures/README-hero-1.jpeg)

_(The eight example photographs shipped with the package: the outline found by the back end (green: kept; red: rejected by the default decision rule), the petal colour and its name computed in R, and the view assigned by the photo filter or the reason for rejection. Photographs from iNaturalist by frangp, Cheng-Tao Lin, Alex, tylototriton, Rosalie Lawrence, Thomaz Ricardo Favreto Sinani, Alexander Wentworth and Tursaka, licensed under CC BY 4.0, cropped and downscaled; see [`inst/extdata/ATTRIBUTION.csv`](https://github.com/ehsanrahimi666/FlowerTrait/blob/main/inst/extdata/ATTRIBUTION.csv).)

## How it works

![](reference/figures/README-workflow-1.png)

Outlining (step 2) and the photo filter (step 3) run in an optional
Python back end; the decision rules and the core colour, pattern,
symmetry and shape traits also run in R alone.

## Installation

``` r

install.packages("remotes")
remotes::install_github("ehsanrahimi666/FlowerTrait")
```

Detection, outlining, the photo filter and the extended traits need the
Python back end, installed once:

``` r

library(FlowerTrait)
ft_install()                 # or ft_install(cpu_only = TRUE) on a laptop
ft_use_backend()             # at the start of each R session
ft_backend_available()       # TRUE when ready
```

The first run downloads the model weights (about 1.5 GB). The back end
runs in a separate Python process, so PyTorch is never loaded into R.

## Quick start (no Python needed)

The package ships eight example photographs with the crops and outlines
made by the back end, so the core traits can be computed in R straight
away:

``` r

library(FlowerTrait)
ex <- ft_example_photos()
tr <- ft_traits(ex$crop, ex$mask)
tr$species <- ex$species
tr[, c("species", "L_mean", "C_mean", "colour_name", "centre_dL", "sym_bilateral")]
#>                species L_mean C_mean colour_name centre_dL sym_bilateral
#> 1       Papaver rhoeas   49.0   77.8         red    -22.57         0.898
#> 2     Gorteria diffusa   66.3   79.7      orange    -12.91         0.818
#> 3     Clarkia gracilis   65.8   46.6      purple      6.60         0.954
#> 4    Anemone coronaria   67.8   47.2      purple    -19.87         0.818
#> 5 Thysanotus tuberosus   45.0   54.2      purple     -3.86         0.901
#> 6 Cochlospermum regium   69.7   62.9      yellow     -7.12         0.779
#> 7 Calochortus amabilis   71.9   73.0      yellow     -3.40         0.824
#> 8     Trifolium repens   55.4   33.3       green     11.68         1.000
```

`L_mean` and `C_mean` are lightness and chroma (CIELAB), `colour_name`
names the colour of the petal periphery, `centre_dL` is the lightness of
the flower centre minus that of the petals (negative for a dark centre)
and `sym_bilateral` is the mirror symmetry of the outline (1 for a
perfectly symmetric outline).

### Symmetry and petal number

``` r

ft_symmetry(ex$mask[4])[, c("sym_bilateral", "sym_rotational", "petal_n", "lobe_depth")]
#>   sym_bilateral sym_rotational petal_n lobe_depth
#> 1         0.818          0.699       6      0.245
ft_plot_symmetry(ex$crop[4], ex$mask[4])
```

![](reference/figures/README-symmetry-1.jpeg)

The right panel traces the radius of the outline around its centre
(orange); the strongest harmonic of this profile (dashed) gives the
number of petals or tepals, six for this *Anemone coronaria*.

## Photographs from folders, GBIF and iNaturalist

``` r

# one photograph, or a folder of photographs (searched recursively)
res <- ft_process("photos", out_dir = "results")

# one sub-folder per species, e.g. photos/Papaver_rhoeas/*.jpg
ph  <- ft_read_folder("photos")       # species taken from the folder names
ph  <- ft_taxonomy(ph)                # adds family and order from the GBIF backbone
res <- ft_process(ph, out_dir = "results")

# flowering observations with CC0 or CC BY photographs, at original size
ph  <- ft_gbif_photos("Papaver rhoeas", n = 100, country = "DE")
ph  <- ft_inat_photos("Papaver rhoeas", n = 100)
ph  <- ft_download_photos(ph, dir = "photos")
res <- ft_process(ph, out_dir = "results")
writeLines(ft_attribution(ph), "attribution.txt")   # credits for every photograph
```

[`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md),
[`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md)
and
[`ft_taxonomy()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_taxonomy.md)
refuse or flag names that are not flowering plants.

## Screening photographs

Every photograph receives an outline quality check and the probabilities
of the photo filter, and
[`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md)
turns them into a decision:

``` r

res <- ft_example_results()            # back-end output for the example photographs
summary(res)
#>              reason  kept n share
#> 1         face view  TRUE 6 0.750
#> 2         side view  TRUE 1 0.125
#> 3 outline failed QC FALSE 1 0.125
res[, c("species", "keep", "reason", "p_usable", "p_face_view")]
#>                species  keep            reason  p_usable p_face_view
#> 1       Papaver rhoeas  TRUE         face view 0.8274525      0.9227
#> 2     Gorteria diffusa  TRUE         face view 0.9464444      0.9787
#> 3     Clarkia gracilis  TRUE         face view 0.8971456      0.9663
#> 4    Anemone coronaria  TRUE         face view 0.9250173      0.9487
#> 5 Thysanotus tuberosus  TRUE         face view 0.9499706      0.9445
#> 6 Cochlospermum regium  TRUE         face view 0.9100022      0.9642
#> 7 Calochortus amabilis  TRUE         side view 0.6326262      0.0502
#> 8     Trifolium repens FALSE outline failed QC 0.0000945      0.3575
```

``` r

ft_contact_sheet(res, ncol = 4)        # crops and outlines for checking by eye,
                                       # green for kept and red for rejected photographs
```

Four decision rules were compared on 487 benchmark photographs with
visual labels:

| Rule | Keeps | Photographs kept | Wrong outlines among kept |
|:---|:---|---:|---:|
| `"qc"` | Outline quality control only | 93% | 5.9% |
| `"default"` | Outline quality and the photo filter | 75% | 1.1% |
| `"strict"` | Default plus a stable outline | 64% | 1.0% |
| `"face_view"` | Strict plus a face-on view (for symmetry and petal number) | 39% | 1.6% |

## How far can each trait be trusted?

`ft_catalogue` rates all 81 traits from their photo-to-photo
repeatability, their stability under camera and image changes, the
outline size they need and their agreement with reflectance spectra:

``` r

table(ft_catalogue$family, ft_catalogue$verdict)
#>           
#>            not reliable reliable see ft_reference use with care
#>   colour              3       33                2             5
#>   pattern             2       18                0             6
#>   shape               0        8                0             0
#>   symmetry            0        3                0             1
ft_trait_info(c("L_mean", "C_mean", "hue_deg", "centre_dL", "petal_n"),
              columns = c("trait", "verdict", "icc_default", "min_D_px"))
#>       trait       verdict icc_default min_D_px
#> 1    L_mean      reliable       0.832       32
#> 2    C_mean      reliable       0.946       32
#> 3   hue_deg      reliable       0.913       32
#> 4 centre_dL      reliable       0.619       32
#> 5   petal_n use with care       0.586       32
```

Repeatability can be estimated for any data set with several photographs
per observation, here the validation photographs kept by the default
rule:

``` r

v <- ft_filter(ft_validation, "default")
r <- ft_repeatability(v[v$keep, ], boot = 200,
                      traits = c("L_mean", "C_mean", "petal_L", "centre_dL",
                                 "sym_bilateral", "petal_n"))
ft_plot_repeatability(r)
```

![](reference/figures/README-repeatability-1.png)

Points are intraclass correlations between two photographs of the same
observation, with bootstrap 95% confidence intervals; the dashed line
marks the threshold of 0.6 used by the catalogue.

## Colour

``` r

# names of colours given in sRGB
ft_colour_name(ft_rgb_to_lab(rbind(c(220, 40, 30), c(120, 120, 220), c(250, 210, 40))))
#> [1] "red"    "blue"   "yellow"

# reflectance spectra (percent, 300-700 nm) in the colour space of the traits
wl     <- 300:700
grey50 <- rep(50, length(wl))
yellow <- 5 + 85 / (1 + exp(-(wl - 510) / 8))   # long-pass, like many yellow petals
lab <- ft_spectra_to_lab(wl, cbind(grey50, yellow))
lab
#>           L     a    b    C    h
#> grey50 76.1  0.00  0.0  0.0  0.0
#> yellow 91.0 -9.69 99.2 99.6 95.6
ft_colour_name(lab[, 1:3])
#> [1] "white"  "yellow"

# colour cast, clipped highlights and dark pixels of a photograph
ft_colour_check(ex$photo[1])[, c("cast", "clip", "dark", "issues")]
#>    cast  clip       dark                          issues
#> 1 0.225 0.031 0.00000833 colour cast; clipped highlights
```

One swatch per photograph for ten of the validation species:

``` r

v  <- ft_filter(ft_validation, "default")
sp <- c("Anemone coronaria", "Antirrhinum majus", "Brodiaea elegans",
        "Calochortus amabilis", "Erica cerinthoides", "Glandularia venturii",
        "Gorteria diffusa", "Kennedia prostrata", "Muscari comosum",
        "Ornithogalum umbellatum")
ft_plot_colours(v[v$species %in% sp, ])
```

![](reference/figures/README-colours-1.png)

Colour varies between photographs of the same species, through light,
camera and colour forms (the red, blue and white swatches of *Anemone
coronaria*), so traits are best summarised over several photographs per
species with
[`ft_summarise()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_summarise.md).

Reflectance spectra of the validation species from published studies
(`ft_reference`) show how photograph colour relates to measured colour.
Photographs rank the species much as the spectra do on the blue-yellow
axis (*b*\*), less closely for *a*\* and lightness, and petals look
lighter in photographs than in spectra:

``` r

rf <- ft_reference[!is.na(ft_reference$photo_L), ]
op <- par(mfrow = c(1, 3), mar = c(4.2, 4.2, 2.2, 1), las = 1)
for (v in c("L", "a", "b")) {
  x   <- rf[[paste0("ref_", v)]]
  y   <- rf[[paste0("photo_", v)]]
  r_s <- cor(x, y, method = "spearman")
  plot(x, y, pch = 21, bg = "#6A4C93AA", col = "white", cex = 1.4,
       xlab = paste0(v, "* from spectra"), ylab = paste0(v, "* from photographs"),
       main = bquote(.(v) * "*:  Spearman" ~ rho == .(sprintf("%.2f", r_s))))
  abline(0, 1, lty = 2, col = "grey40")
}
par(op)
```

![](reference/figures/README-spectra-1.png)

Each point is one species (69 species); the dashed line is the 1:1 line.
Compare photographs with each other rather than with spectra, and use
spectra or calibrated photographs for absolute colour or pollinator
vision.

## Validation at a glance

| Check | Reference data | Result |
|:---|:---|:---|
| Outlines | Manual outlines of 96 photographs (Oxford 17 Category Flower Dataset) | Mean IoU 0.89; IoU of at least 0.8 for 85% of photographs |
| Photo filter | Visual labels of 487 benchmark photographs | Cross-validated AUC: usable 0.93, face view 0.94, open flower 0.96, fully visible 0.92, sharp 0.95 |
| Default decision rule | The same 487 photographs | 75% kept, 1.1% of them with a wrong outline |
| Repeatability | Two photographs of each of 119 observations | ICC: `L_mean` 0.83, `C_mean` 0.95 |
| Photographs and spectra | Reflectance spectra of 69 species | Spearman ρ: b\* 0.90, a\* 0.62, L\* 0.57 |

The validation photographs (`ft_validation`: 802 photographs of 70
species from 6 regions) and the benchmark tables (`ft_benchmark`) are
included in the package; the scripts that produced them are in
[`data-raw/validation`](https://github.com/ehsanrahimi666/FlowerTrait/tree/main/data-raw/validation).

## Functions

| Task | Functions |
|----|----|
| Photographs | [`ft_read_folder()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_folder.md), [`ft_taxonomy()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_taxonomy.md), [`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md), [`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md), [`ft_download_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_download_photos.md), [`ft_attribution()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_attribution.md), [`ft_example_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_photos.md) |
| Python back end | [`ft_install()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_install.md), [`ft_use_backend()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md), [`ft_backend_available()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md), [`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md), [`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md), [`ft_extended_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_extended_traits.md), [`ft_example_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_results.md) |
| Traits in R | [`ft_read_image()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_image.md), [`ft_read_mask()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_mask.md), [`ft_write_mask()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_mask.md), [`ft_rgb_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_rgb_to_lab.md), [`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md), [`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md), [`ft_colour_name()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_name.md), [`ft_spectra_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_spectra_to_lab.md) |
| Colour and robustness | [`ft_colour_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_check.md), [`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md), [`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md), [`ft_augment_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment_check.md) |
| Decisions | [`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md), [`summary()`](https://rdrr.io/r/base/summary.html) and [`plot()`](https://rdrr.io/r/graphics/plot.default.html) methods for results |
| Reliability | [`ft_trait_info()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_trait_info.md), [`ft_reliable_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reliable_traits.md), [`ft_icc()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_icc.md), [`ft_repeatability()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_repeatability.md), [`ft_invariance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_invariance.md) |
| Summaries and plots | [`ft_summarise()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_summarise.md), [`ft_plot_outline()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_outline.md), [`ft_plot_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_symmetry.md), [`ft_plot_colours()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_colours.md), [`ft_contact_sheet()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_contact_sheet.md), [`ft_plot_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_traits.md), [`ft_plot_repeatability()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_repeatability.md) |
| Data | `ft_catalogue`, `ft_validation`, `ft_benchmark`, `ft_reference` |

A complete analysis with the back end:

``` r

ft_use_backend()
ph   <- ft_gbif_photos("Papaver rhoeas", n = 200, country = c("DE", "FR"))
ph   <- ft_download_photos(ph, dir = "photos")
res  <- ft_process(ph, out_dir = "results")
face <- res[res$keep & res$view %in% "face", ]
ft_summarise(face, by = "country", traits = ft_reliable_traits())
ft_plot_colours(res, group = "country")
```

See
[`vignette("FlowerTrait")`](https://ehsanrahimi666.github.io/FlowerTrait/articles/FlowerTrait.md)
for a worked example.

## Limitations

- Colour is device colour in sRGB under unknown light: no ultraviolet
  and no pollinator vision. Photographs preserve differences between
  species seen in spectra (`ft_reference`), but petals look lighter in
  photographs than in spectra; use spectra (for example with the pavo
  package) for visual modelling.
- The photo filter rejects few closed buds and fruits, which were rare
  in the training photographs; keep the default restriction to
  observations annotated as flowering, or check the contact sheet.
- Symmetry traits describe how regular the outline is; they did not
  separate zygomorphic from radially symmetric species. `petal_n`
  matched visual counts for about 60% of face views (use with care).
- Absolute flower size needs a scale in the photograph; `D_px` is in
  pixels.
- Petal number and symmetry are meaningful for face views only.
- The visual labels and outline ratings used to train and evaluate the
  photo filter come from one annotation pass and were not compared with
  independent labels from a second annotator; the open-flower filter was
  compared with the phenology annotations of iNaturalist observers.
- Repeatability comes from two photographs of the same observation;
  variation across days, observers and cameras will be larger.
- SAM 2.1 is loaded through ultralytics, which is licensed under
  AGPL-3.0.

## Citation

``` r

citation("FlowerTrait")
```

## License

GPL (\>= 3). The example photographs keep their own licences (CC BY
4.0); see
[`ft_example_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_photos.md)
and
[`inst/extdata/ATTRIBUTION.csv`](https://github.com/ehsanrahimi666/FlowerTrait/blob/main/inst/extdata/ATTRIBUTION.csv).
Bug reports and suggestions are welcome as
[issues](https://github.com/ehsanrahimi666/FlowerTrait/issues).
