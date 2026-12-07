# Look up trait definitions and reliability

Returns rows of
[ft_catalogue](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md):
the definition, trait family, how the trait is computed, its
photo-to-photo repeatability, invariance, minimum flower size and the
reliability verdict.

## Usage

``` r
ft_trait_info(
  trait = NULL,
  family = NULL,
  verdict = NULL,
  columns = c("trait", "family", "verdict", "reason", "icc_default",
    "inv_photometric_min", "min_D_px", "computed_by", "description")
)
```

## Arguments

- trait:

  Optional trait names.

- family:

  Optional trait family: `"colour"`, `"pattern"`, `"symmetry"` or
  `"shape"`.

- verdict:

  Optional verdict: `"reliable"`, `"use with care"` or `"not reliable"`.

- columns:

  Columns to return; `NULL` returns all.

## Value

A data frame.

## Examples

``` r
ft_trait_info(c("L_mean", "petal_n"))
#>     trait   family       verdict            reason icc_default
#> 1  L_mean   colour      reliable                     0.8318532
#> 2 petal_n symmetry use with care low repeatability   0.5858628
#>   inv_photometric_min min_D_px  computed_by
#> 1           0.9147529       32 R and Python
#> 2           1.0000000       32 R and Python
#>                                                                                                                   description
#> 1                                                                          Mean CIELAB lightness L* of flower pixels (0-100).
#> 2 Dominant harmonic (3-24) of the outline radius function: number of petals, lobes or ray florets; meaningful for face views.
ft_trait_info(verdict = "not reliable")
#>                  trait  family      verdict            reason icc_default
#> 1             hue_conc  colour not reliable  camera-sensitive   0.8601309
#> 2      dark_class_frac  colour not reliable low repeatability   0.1575212
#> 3         dominant_hue  colour not reliable  camera-sensitive   0.9323199
#> 4          glcm_energy pattern not reliable  camera-sensitive   0.7609141
#> 5 land_mean_patch_frac pattern not reliable low repeatability   0.3744732
#>   inv_photometric_min min_D_px  computed_by
#> 1           0.4751884       32 R and Python
#> 2           0.7588720      256       Python
#> 3           0.6128763       32       Python
#> 4           0.1628009       32       Python
#> 5           0.6776914      256       Python
#>                                                                  description
#> 1 Length of the chroma-weighted mean hue vector (0-1); 1 means a single hue.
#> 2                                    Area share of the darkest colour class.
#> 3                           Hue angle of the largest colour class (degrees).
#> 4                                       GLCM energy (angular second moment).
#> 5                                             Mean patch area / flower area.
table(ft_catalogue$family, ft_catalogue$verdict)
#>           
#>            not reliable reliable see ft_reference use with care
#>   colour              3       33                2             5
#>   pattern             2       18                0             6
#>   shape               0        8                0             0
#>   symmetry            0        3                0             1
```
