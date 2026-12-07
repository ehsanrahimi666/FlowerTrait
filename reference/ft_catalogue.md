# Trait catalogue: definitions and reliability of the flower traits

Definitions and validation results for the core traits (computed in R by
[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)
and by the back end) and the extended traits (back end only), from
research-grade 'iNaturalist' photographs of flowering plants from six
continents (October 2026). Repeatability is the ICC(1) between two
photos of the same plant (pairs of photos from one observation), with
95% bootstrap intervals (300 resamples of observations), for all pairs
and for pairs in which both photos passed a decision rule. Invariance is
the ICC between the original crop and a changed copy with the outline
fixed (benchmark photos that passed the strict rule).

## Usage

``` r
ft_catalogue
```

## Format

A data frame with one row per trait:

- trait, family, type, description:

  Trait name, family (colour, pattern, symmetry, shape), type (numeric
  or categorical) and definition. D is the flower's equivalent diameter;
  the petal periphery and the centre are defined by the relative radius
  (see
  [`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)).

- computed_by:

  `"R and Python"` for traits that
  [`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)
  also computes, `"Python"` for back-end traits.

- icc_all, icc_all_lo, icc_all_hi, n_all:

  Repeatability (ICC), 95% interval and number of pairs, all pairs.

- icc_qc, icc_qc_lo, icc_qc_hi, n_qc:

  The same for pairs passing outline QC with stability \>= 0.8.

- icc_default, icc_default_lo, icc_default_hi, n_default:

  The same for pairs passing the default rule of
  [`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md).

- icc_strict, icc_strict_lo, icc_strict_hi, n_strict:

  The same for the strict rule; `icc_strict` is used for the verdict.

- icc_face, icc_face_lo, icc_face_hi, n_face:

  The same for the face-view rule.

- inv_white_balance, inv_exposure, inv_jpeg, inv_blur, inv_rotate,
  inv_perspective:

  Invariance ICC for each simulated change.

- inv_D32, inv_D64, inv_D128, inv_D256:

  ICC between the original and a copy reduced so that the flower is
  32-256 px across.

- inv_photometric_min, inv_geometric_min:

  Smallest photometric (white balance, exposure, JPEG, blur) and
  geometric (rotation, perspective) invariance.

- min_D_px:

  Smallest flower diameter on the ladder from which the ICC stays \>=
  0.8 (`NA`: not reached at 256 px).

- species_icc_all, species_icc_filtered:

  Share of variance among species (ICC(1) with species as groups, one
  photo per observation), for all benchmark photos and for photos
  passing the strict rule.

- verdict, reason:

  Reliability verdict and, if not reliable, why.

## Source

Validation of the FlowerTrait pipeline; script
`data-raw/make_datasets.R` in the package source.

## Details

Verdict for numeric traits: `"reliable"` if `icc_strict >= 0.6`,
`inv_photometric_min >= 0.8` and `min_D_px <= 128`; `"use with care"` if
`icc_strict >= 0.4` and `inv_photometric_min >= 0.7`; otherwise
`"not reliable"`. The two categorical colour names are validated against
reflectance spectra and the names given by the authors of the spectra
([ft_reference](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reference.md)).

Pairs of photos come from the same observation (usually taken minutes
apart under the same light), so repeatability across days, observers and
cameras will be lower.

## See also

[`ft_trait_info()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_trait_info.md),
[`ft_reliable_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reliable_traits.md)

## Examples

``` r
table(ft_catalogue$family, ft_catalogue$verdict)
#>           
#>            not reliable reliable see ft_reference use with care
#>   colour              3       33                2             5
#>   pattern             2       18                0             6
#>   shape               0        8                0             0
#>   symmetry            0        3                0             1
ft_catalogue[ft_catalogue$verdict == "not reliable", c("trait", "reason")]
#>                   trait            reason
#> 7              hue_conc  camera-sensitive
#> 48      dark_class_frac low repeatability
#> 53         dominant_hue  camera-sensitive
#> 68          glcm_energy  camera-sensitive
#> 73 land_mean_patch_frac low repeatability
```
