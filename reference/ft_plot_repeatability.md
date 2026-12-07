# Plot repeatability estimates

Plot repeatability estimates

## Usage

``` r
ft_plot_repeatability(r, threshold = 0.6)
```

## Arguments

- r:

  Output of
  [`ft_repeatability()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_repeatability.md).

- threshold:

  Reference line (0.6 is the catalogue threshold for a reliable trait).

## Value

`r`, invisibly.

## Examples

``` r
v <- ft_filter(ft_validation, "default")
r <- ft_repeatability(v[v$keep, ], traits = c("L_mean", "L_sd", "C_mean",
                      "centre_dL", "sym_rotational"), boot = 50)
ft_plot_repeatability(r)
```
