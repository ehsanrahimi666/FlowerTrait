# Plot a trait by group

Box plots with the individual photos overlaid, for kept photos only by
default.

## Usage

``` r
ft_plot_traits(x, trait, group = "species", keep_only = TRUE, ...)
```

## Arguments

- x:

  Data frame of traits, for example from
  [`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md).

- trait:

  Trait column.

- group:

  Grouping column.

- keep_only:

  Use only rows with `keep == TRUE`.

- ...:

  Passed to
  [`graphics::boxplot()`](https://rdrr.io/r/graphics/boxplot.html).

## Value

The data used, invisibly.

## Examples

``` r
v <- ft_filter(ft_validation, "default")
v <- v[v$region == "Europe", ]
ft_plot_traits(v, "C_mean", group = "species")
```
