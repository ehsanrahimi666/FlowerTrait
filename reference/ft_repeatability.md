# Photo-to-photo repeatability of traits

Estimates, for each trait, the ICC(1) between photos of the same
observation (rows sharing `group`), with a bootstrap confidence interval
obtained by resampling observations. Circular traits (hue angles) are
rotated so that their circular mean lies at 180 degrees before the ICC
is computed. This is the repeatability reported in
[ft_catalogue](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md).

## Usage

``` r
ft_repeatability(
  x,
  traits = NULL,
  group = "occurrenceKey",
  boot = 200,
  conf = 0.95,
  seed = 1
)
```

## Arguments

- x:

  Data frame of traits with a grouping column, for example kept rows of
  [`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md)
  or
  [ft_validation](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_validation.md).

- traits:

  Trait columns. By default, all numeric catalogue traits found in `x`.

- group:

  Column that identifies the observation (several photos per group).

- boot:

  Number of bootstrap resamples (0 for none).

- conf:

  Confidence level of the interval.

- seed:

  Random seed for the bootstrap.

## Value

A data frame with `trait`, `icc`, `lower`, `upper`, `n_groups` and
`n_photos`.

## Examples

``` r
v <- ft_filter(ft_validation, "default")
rep <- ft_repeatability(v[v$keep, ], traits = c("L_mean", "C_mean", "petal_n"),
                        boot = 50)
rep
#>     trait       icc     lower     upper n_groups n_photos
#> 1  L_mean 0.8318532 0.7706569 0.8743727      119      238
#> 2  C_mean 0.9459091 0.8972807 0.9741774      119      238
#> 3 petal_n 0.5858628 0.4154228 0.8098137      119      238
```
