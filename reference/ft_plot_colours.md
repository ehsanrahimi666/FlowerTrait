# Plot flower colours as swatches

Draws one row of colour swatches per group (for example per species),
one swatch per photo, using the colour of the petal periphery
(`petal_L`, `petal_a`, `petal_b` from
[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)
or
[`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md))
or the mean colour of the flower (`L_mean`, `a_mean`, `b_mean`),
converted back to sRGB. Swatches are ordered by hue within each row, and
the most frequent colour name of the group is written at the right. Rows
follow the levels of `group` when it is a factor and are sorted
alphabetically otherwise.

## Usage

``` r
ft_plot_colours(
  x,
  group = "species",
  colour = c("petal", "mean"),
  keep_only = TRUE,
  max_per_group = 12
)
```

## Arguments

- x:

  Data frame of traits with a grouping column.

- group:

  Grouping column.

- colour:

  `"petal"` (petal periphery, default) or `"mean"` (whole flower).

- keep_only:

  Use only rows with `keep == TRUE`.

- max_per_group:

  Maximum swatches per row.

## Value

The swatch table (group, sRGB colour, name), invisibly.

## See also

[`ft_colour_name()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_name.md)

## Examples

``` r
v <- ft_filter(ft_validation, "default")
ft_plot_colours(v[v$region == "Africa", ], group = "species")
```
