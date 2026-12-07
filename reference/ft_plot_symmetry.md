# Plot the outline radius and the petal harmonic of a flower

Draws the crop with the outline and the centre and periphery zones used
for the radial colour traits (left), and the radius of the outline
against the angle, with the harmonic chosen as the petal number (right).

## Usage

``` r
ft_plot_symmetry(img, mask, col = "#E8A317")
```

## Arguments

- img:

  Crop (RGB array or file path) or `NULL` to plot the profile only.

- mask:

  Outline matrix or path.

- col:

  Colour of the outline and profile.

## Value

The output of
[`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md),
invisibly.

## Examples

``` r
ex <- ft_example_photos()
ft_plot_symmetry(ex$crop[2], ex$mask[2])
```
