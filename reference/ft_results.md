# Summarise or plot the decisions in a results table

Summarise or plot the decisions in a results table

## Usage

``` r
# S3 method for class 'ft_results'
summary(object, ...)

# S3 method for class 'ft_results'
plot(x, ...)
```

## Arguments

- object, x:

  A `ft_results` data frame.

- ...:

  Passed to
  [`graphics::barplot()`](https://rdrr.io/r/graphics/barplot.html)
  (plot) or ignored (summary).

## Value

[`summary()`](https://rdrr.io/r/base/summary.html): a data frame with
the number and share of photos per decision.
[`plot()`](https://rdrr.io/r/graphics/plot.default.html): the same
table, invisibly, after drawing a bar chart.

## Examples

``` r
res <- ft_example_results()
summary(res)
#>              reason  kept n share
#> 1         face view  TRUE 6 0.750
#> 2         side view  TRUE 1 0.125
#> 3 outline failed QC FALSE 1 0.125
plot(res)
```
