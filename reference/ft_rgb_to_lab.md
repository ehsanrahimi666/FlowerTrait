# Convert sRGB values to CIELAB

Removes the sRGB gamma, then converts linear RGB to CIE XYZ and CIELAB
with a D65 white point, using the constants of 'OpenCV'
(`COLOR_LRGB2Lab`), so that the values match the 'Python' back end.

## Usage

``` r
ft_rgb_to_lab(img)
```

## Arguments

- img:

  RGB array (height x width x 3, values 0-255), a file path, or a
  three-column matrix of RGB values.

## Value

An array (or matrix) of the same shape with `L*` (0-100), `a*` and `b*`.

## See also

[`ft_colour_name()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_name.md)

## Examples

``` r
ft_rgb_to_lab(rbind(white = c(255, 255, 255), red = c(220, 30, 30),
                    violet = c(140, 90, 200)))
#>                L        a         b
#> white  100.00000  0.00000   0.00000
#> red     47.29159 68.44622  50.28526
#> violet  48.33249 42.60976 -49.90500
```
