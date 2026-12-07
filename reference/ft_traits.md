# Core flower traits and outline quality from a photo and its outline

Computes, natively in R, the outline quality metrics and the core traits
of the back end for a flower crop and its outline mask: colour traits of
the whole flower, the colour of the centre and of the petal periphery,
and the symmetry, petal-number and shape traits of
[`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md).
Formulas and constants follow the 'Python' back end (linear sRGB,
'OpenCV' CIELAB, 'OpenCV' Otsu threshold and Laplacian, the same working
resolution and radius function), so values agree with
[`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)
to within rounding of the image decoder. Granularity, texture, colour
classes and the other extended traits need the back end
([`ft_extended_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_extended_traits.md)).

## Usage

``` r
ft_traits(
  img,
  mask,
  min_px = 600,
  white_balance = c("none", "gray_world", "white_patch", "shades_of_gray", "gray_pixels")
)
```

## Arguments

- img:

  Crop as an RGB array (values 0-255) or a path to a JPEG/PNG file. A
  character vector of several paths processes several photos.

- mask:

  Logical outline matrix of the same size, or a path (or paths) to PNG
  masks.

- min_px:

  Minimum outline size (pixels) for traits to be computed; the validated
  value is 600.

- white_balance:

  Optional colour correction of the photo before the colour traits are
  computed (quality metrics use the original photo); see
  [`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md).
  The validated default is `"none"`.

## Value

A data frame with one row per photo. Quality columns: `px` (outline
pixels), `mask_frac`, `border_touch` (share of the crop border covered
by the outline), `solidity`, `clip_hi` and `clip_lo` (share of flower
pixels with the brightest channel \>= 250 or \<= 5), `sharp` (variance
of the Laplacian inside the outline) and `mask_ok` (`px >= min_px` and
`border_touch <= 0.10`; the back end also requires a detection). Trait
columns: `D_px` (equivalent diameter), the colour traits `L_mean`,
`L_sd`, `C_mean`, `a_mean`, `b_mean`, `hue_deg`, `hue_conc`, `vap_wp`,
`dark_frac_otsu` and `L_entropy`, the radial traits `centre_dL`,
`centre_dE`, `centre_frac`, `petal_L`, `petal_a`, `petal_b` and
`colour_name`, and the geometric traits of
[`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md).
With file paths, a first column `photo_id` holds the file name without
extension.

## Details

The centre and periphery of a flower are defined by the relative radius
of each pixel: its distance from the centroid of the outline divided by
the radius of the outline in the same direction. Pixels with a relative
radius below 0.3 form the centre and those above 0.6 the petal
periphery; the colour name of the flower
([`ft_colour_name()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_name.md))
is that of the periphery.

## See also

[`ft_trait_info()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_trait_info.md)
for definitions and reliability,
[`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md).

## Examples

``` r
ex <- ft_example_photos()
ft_traits(ex$crop[1], ex$mask[1])
#>        photo_id    px mask_frac border_touch  solidity    clip_hi clip_lo
#> 1 5154709606_01 58187 0.3925586            0 0.9358509 0.02342448       0
#>      sharp mask_ok  D_px   L_mean     L_sd   C_mean   a_mean   b_mean  hue_deg
#> 1 114.1882    TRUE 272.2 48.98587 9.453516 77.83579 60.00853 48.85975 39.15295
#>    hue_conc    vap_wp dark_frac_otsu L_entropy sym_bilateral sym_axis_deg
#> 1 0.9941969 0.7645329     0.07902109  3.481295     0.8983026        164.5
#>   sym_rotational petal_n petal_power lobe_depth  radius_cv fill_circle   aspect
#> 1      0.8668892       3   0.1205021 0.08123643 0.08894558   0.7842403 1.039279
#>   solidity_shape centre_dL centre_dE centre_frac  petal_L  petal_a  petal_b
#> 1       0.940957 -22.57008  23.56469  0.08976232 52.30476 62.57348 53.95145
#>   colour_name
#> 1         red

# several photos at once
tr <- ft_traits(ex$crop, ex$mask)
tr[, c("photo_id", "L_mean", "C_mean", "colour_name", "petal_n", "sym_rotational")]
#>        photo_id   L_mean   C_mean colour_name petal_n sym_rotational
#> 1 5154709606_01 48.98587 77.83579         red       3      0.8668892
#> 2 1898787192_01 66.28899 79.66278      orange      13      0.8080879
#> 3 3061617060_01 65.77912 46.58992      purple       3      0.7300020
#> 4 4028987045_01 67.77125 47.20381      purple       6      0.6994812
#> 5 5936252722_01 44.95390 54.18482      purple       3      0.8504350
#> 6 4891952326_01 69.67806 62.92622      yellow       5      0.7541564
#> 7 4153900614_01 71.90469 72.95494      yellow       5      0.6629170
#> 8 3872879353_01 55.42332 33.31873       green       4      0.5975610

# a synthetic yellow flower with five petals and a dark centre
img <- array(0, c(200, 200, 3)); img[, , 1] <- 60; img[, , 2] <- 110; img[, , 3] <- 50
yy <- row(img[, , 1]) - 100; xx <- col(img[, , 1]) - 100
flower <- sqrt(yy^2 + xx^2) < 60 + 25 * cos(5 * atan2(yy, xx))
centre <- sqrt(yy^2 + xx^2) < 18
img[, , 1][flower] <- 240; img[, , 2][flower] <- 200; img[, , 3][flower] <- 30
img[, , 1][centre] <- 90; img[, , 2][centre] <- 50; img[, , 3][centre] <- 20
ft_traits(img, flower)[, c("colour_name", "petal_n", "centre_dL", "sym_rotational")]
#>   colour_name petal_n centre_dL sym_rotational
#> 1      yellow       5 -39.96455      0.9878758
```
