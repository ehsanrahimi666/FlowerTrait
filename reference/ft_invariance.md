# Trait invariance to camera changes and image resolution

For each photo, computes the core traits on the original crop, on each
simulated change
([`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md))
and on copies reduced so that the flower is `rungs` pixels across, with
the outline fixed. The ICC(1) between the original and each changed
version, across photos, measures how invariant each trait is. In the
validation, traits were called reliable when photometric invariance was
at least 0.8 and the ICC was at least 0.8 with the flower 128 px across
(see
[ft_catalogue](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md)).

## Usage

``` r
ft_invariance(
  images,
  masks,
  types = c("white_balance", "exposure", "jpeg", "blur", "rotate", "perspective"),
  rungs = c(32, 64, 128, 256),
  seed = 1,
  min_n = 10
)
```

## Arguments

- images, masks:

  Character vectors of file paths (or lists of arrays and matrices) of
  crops and outlines.

- types:

  Changes to apply; see
  [`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md).

- rungs:

  Flower diameters (pixels) for the resolution ladder.

- seed:

  Random seed.

- min_n:

  Minimum number of photos for an ICC.

## Value

A data frame of ICCs, one row per trait and one column per change; the
per-photo traits are in `attr(result, "data")`.

## Examples

``` r
ex <- ft_example_photos()
inv <- ft_invariance(ex$crop[1:4], ex$mask[1:4], types = c("exposure", "blur"),
                     rungs = 64, min_n = 3)
round(inv, 2)
#>                exposure blur  D64
#> L_mean             0.85 1.00 1.00
#> L_sd               0.97 0.95 0.96
#> C_mean             0.98 1.00 1.00
#> a_mean             0.97 1.00 1.00
#> b_mean             1.00 1.00 1.00
#> hue_deg            1.00 1.00 1.00
#> hue_conc           0.99 0.99 1.00
#> vap_wp             0.97 0.99 0.99
#> dark_frac_otsu     1.00 1.00 1.00
#> L_entropy          1.00 0.99 1.00
#> centre_dL          1.00 1.00 1.00
#> centre_dE          0.98 1.00 1.00
#> petal_L            0.85 1.00 1.00
#> petal_a            0.97 1.00 1.00
#> petal_b            1.00 1.00 1.00
#> sym_bilateral      1.00 1.00 1.00
#> sym_rotational     1.00 1.00 1.00
#> petal_n            1.00 1.00 1.00
#> lobe_depth         1.00 1.00 1.00
#> radius_cv          1.00 1.00 1.00
#> fill_circle        1.00 1.00 1.00
#> aspect             1.00 1.00 1.00
#> solidity_shape     1.00 1.00 1.00
```
