# Intraclass correlation ICC(1)

One-way random-effects intraclass correlation for unbalanced groups
(Shrout and Fleiss ICC(1), with the average group size `k0` of the
unbalanced one-way ANOVA). Missing and infinite values and groups with
fewer than two values are dropped.

## Usage

``` r
ft_icc(values, groups)
```

## Arguments

- values:

  Numeric vector.

- groups:

  Grouping vector of the same length (for example the occurrence key, so
  that photos of the same flower or plant form a group).

## Value

The ICC, or `NA` with fewer than three groups or no variance.

## Examples

``` r
set.seed(1)
plant <- rep(1:30, each = 2)
true <- rnorm(30)[plant]
ft_icc(true + rnorm(60, sd = 0.3), plant)  # repeatable trait
#> [1] 0.9232944
ft_icc(rnorm(60), plant)                   # pure noise, near 0
#> [1] 0.06933141
```
