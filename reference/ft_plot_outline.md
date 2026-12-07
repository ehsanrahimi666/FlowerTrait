# Plot a photo with the flower outline

Plot a photo with the flower outline

## Usage

``` r
ft_plot_outline(img, mask = NULL, col = "#FFD400", lwd = 2, main = NULL)
```

## Arguments

- img:

  RGB array (values 0-255) or file path.

- mask:

  Outline matrix or file path; `NULL` plots the photo only.

- col, lwd:

  Colour and width of the outline.

- main:

  Optional title.

## Value

`NULL`, invisibly.

## Examples

``` r
ex <- ft_example_photos()
ft_plot_outline(ex$crop[1], ex$mask[1], main = ex$species[1])
```
