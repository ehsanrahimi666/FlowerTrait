# Colour correction (white balance)

Estimates the colour of the light from the photo and divides it out in
linear RGB, as in the back end: grey world (mean of all pixels), white
patch (99th percentile), shades of grey (Minkowski mean with `p = 6`) or
grey pixels (mean of near-neutral pixels: saturation below 0.2 and
brightest channel between 10% and 98%). The estimate is scaled to keep
the overall brightness. Grey world assumes that the scene is grey on
average, which green vegetation and coloured flowers violate; grey
pixels uses only pixels that are probably neutral and leaves the photo
unchanged when fewer than 1% of the pixels qualify. Check the effect
before use (see
[`ft_colour_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_check.md)).
White flowers are near-neutral themselves, so with `use = "all"` they
can dominate the grey-pixel estimate; `use = "background"` avoids this.

## Usage

``` r
ft_white_balance(
  img,
  method = c("gray_world", "white_patch", "shades_of_gray", "gray_pixels"),
  mask = NULL,
  use = c("all", "background"),
  p = 6
)
```

## Arguments

- img:

  RGB array (values 0-255) or file path.

- method:

  `"gray_world"`, `"white_patch"`, `"shades_of_gray"` or
  `"gray_pixels"`.

- mask:

  Optional outline; with `use = "background"`, the light is estimated
  from pixels outside the flower.

- use:

  `"all"` pixels or `"background"` pixels.

- p:

  Exponent for shades of grey.

## Value

The corrected RGB array (values 0-255).

## Examples

``` r
ex <- ft_example_photos()
img <- ft_read_image(ex$crop[2])
wb <- ft_white_balance(img, "gray_world")
op <- par(mfrow = c(1, 2)); ft_plot_outline(img); ft_plot_outline(wb); par(op)
```
