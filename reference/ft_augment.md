# Augment a photo: camera changes and training-style transformations

Changes a photo (and, for geometric changes, its outline) in the ways
used to augment training images in computer vision and to test trait
invariance. Validated changes (used for
[ft_catalogue](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md)):
white balance (red and blue gains in linear RGB, 0.75-1.25), exposure
(linear gain 0.6-1.5), JPEG re-compression (quality 30-89), Gaussian
blur (sigma 0.5-1.5 px), rotation (-30 to 30 degrees) and perspective
(corners moved by up to 12% of the shorter side). Training-style
changes: rotation by 90, 180 or 270 degrees (`"rotate90"`), mirroring
(`"flip"`), and colour jitter of brightness, contrast and saturation
(factor 0.75-1.25) and hue (shift of up to 0.05 of the hue circle),
defined as in common augmentation libraries. Random values are drawn
unless `value` is given.

## Usage

``` r
ft_augment(
  img,
  mask,
  type = c("white_balance", "exposure", "jpeg", "blur", "rotate", "perspective",
    "rotate90", "flip", "brightness", "contrast", "saturation", "hue"),
  value = NULL
)
```

## Arguments

- img:

  RGB array (values 0-255) or file path.

- mask:

  Outline matrix or file path.

- type:

  Type of change; see Description.

- value:

  Optional fixed value: two gains (red, blue) for white balance; a
  factor for exposure, brightness, contrast or saturation; a quality
  (1-100) for JPEG; a sigma for blur; an angle in degrees for rotation;
  1, 2 or 3 quarter turns for `"rotate90"`; `"horizontal"` or
  `"vertical"` for `"flip"`; a shift (-0.5 to 0.5) for hue; or a 4 x 2
  matrix of corner shifts (pixels) for perspective.

## Value

A list with `image` and `mask`.

## See also

[`ft_augment_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment_check.md),
[`ft_invariance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_invariance.md)

## Examples

``` r
ex <- ft_example_photos()
img <- ft_read_image(ex$crop[1]); m <- ft_read_mask(ex$mask[1])
warm <- ft_augment(img, m, "white_balance", value = c(1.2, 0.8))
turned <- ft_augment(img, m, "rotate90", value = 1)
rbind(original = ft_traits(img, m)[, c("L_mean", "C_mean", "hue_deg")],
      warmer = ft_traits(warm$image, warm$mask)[, c("L_mean", "C_mean", "hue_deg")],
      rotated = ft_traits(turned$image, turned$mask)[, c("L_mean", "C_mean", "hue_deg")])
#>            L_mean   C_mean  hue_deg
#> original 48.98587 77.83579 39.15295
#> warmer   51.96183 84.63400 40.04655
#> rotated  48.98587 77.83579 39.15295
```
