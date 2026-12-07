# Flower colour in photographs compared with reflectance spectra

One row per validation species: the colour of its flowers computed from
published reflectance spectra and from photographs. Spectra (300-700 nm)
come from the Floral Reflectance Database (FReD; Arnold et al. 2010) and
six data sets on Dryad (Kent Island, Canada; serpentine seeps,
California; Namaqualand daisies and *Erica*, South Africa; insect- and
bird-pollinated flowers, Australia), and were converted to CIELAB (D65,
CIE 1931 2-degree observer) with
[`ft_spectra_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_spectra_to_lab.md)
and averaged per species. Photo values are medians over the photos of
different observations kept by the default rule. Photos and spectra come
from different plants, so the comparison includes variation within
species.

## Usage

``` r
ft_reference
```

## Format

A data frame with columns `ref_species`, `region`, `dataset`,
`n_spectra`, `ref_L`, `ref_a`, `ref_b`, `ref_C`, `ref_h`, `ref_name`
(colour name of the spectra), `human_colour` (colour named by the
authors of FReD records), `symmetry` (FReD: radial or bilateral),
`species` (GBIF name), `n_photos`, `photo_L`, `photo_a`, `photo_b`,
`photo_C`, `photo_h`, `photo_name` (colour name of the median photo
colour), `photo_name_mode` and `photo_name_share` (most frequent name
among photos and its share), `photo_sym_rot`, `photo_sym_bil` and
`n_face` (median symmetry of face views and their number) and `dE00`
(CIEDE2000 difference between the two colours).

## Source

Script `data-raw/make_datasets.R`. Arnold, S. E. J., Faruq, S.,
Savolainen, V., McOwan, P. W. and Chittka, L. (2010) FReD: the floral
reflectance database. PLoS ONE 5, e14287.
[doi:10.1371/journal.pone.0014287](https://doi.org/10.1371/journal.pone.0014287)

## Examples

``` r
r <- ft_reference
cor(r$ref_L, r$photo_L, method = "spearman", use = "complete.obs")
#> [1] 0.5692729
table(spectra = r$ref_name, photos = r$photo_name)
#>         photos
#> spectra  blue green orange pink purple red white yellow
#>   black     1     0      0    0      1   0     0      0
#>   blue      3     0      0    0      4   0     0      0
#>   brown     1     0      0    0      0   1     1      3
#>   green     0     0      0    0      0   0     1      1
#>   grey      1     1      0    1      1   0     2      0
#>   orange    0     0      3    0      0   1     0      3
#>   pink      0     0      1    1      2   0     1      0
#>   purple    0     0      0    0      8   0     0      0
#>   red       0     0      0    1      0   3     0      1
#>   white     0     0      0    0      0   0     9      1
#>   yellow    0     0      0    1      0   0     0     10
```
