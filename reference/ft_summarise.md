# Summarise traits by group

Mean, standard deviation and number of photos per group (for example per
species), using kept photos only by default. Hue angles are averaged on
the circle; their spread is the circular standard deviation in degrees.

## Usage

``` r
ft_summarise(x, by = "species", traits = NULL, keep_only = TRUE)
```

## Arguments

- x:

  Data frame of traits.

- by:

  Grouping column.

- traits:

  Trait columns; by default the catalogue traits rated reliable that are
  present in `x`.

- keep_only:

  Use only rows with `keep == TRUE`.

## Value

A data frame with one row per group: `n` and, for each trait,
`<trait>_mean` and `<trait>_sd`.

## Examples

``` r
v <- ft_filter(ft_validation, "default")
s <- ft_summarise(v, by = "species", traits = c("L_mean", "C_mean", "hue_deg"))
head(s)
#>                species  n L_mean_mean L_mean_sd C_mean_mean C_mean_sd
#> 1 Acmispon parviflorus  3    72.14191 11.825537   31.984004 19.856767
#> 2  Actinotus helianthi  9    77.26225 10.888435    8.929008  4.944599
#> 3  Ageratum conyzoides  6    73.82384  6.656367   16.367224  9.979053
#> 4  Allium neapolitanum  9    76.59423  8.098833    8.334625  6.170331
#> 5    Anemone coronaria 12    61.22912 16.925031   34.375431 21.729197
#> 6    Antirrhinum majus  8    60.75929 17.648513   36.693372 17.825816
#>   hue_deg_mean hue_deg_sd
#> 1     81.12659   36.40490
#> 2    128.96366   41.45853
#> 3     76.17482   70.72338
#> 4    112.50027   65.82342
#> 5    310.47996   36.19184
#> 6     28.64309   52.92653
```
