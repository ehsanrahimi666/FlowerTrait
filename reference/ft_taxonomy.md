# Add family, order and class from the GBIF backbone

Matches species names (for example folder names from
[`ft_read_folder()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_folder.md))
with the GBIF backbone taxonomy. Names that are not flowering plants
(Magnoliopsida or Liliopsida) get a warning, because FlowerTrait is
validated for flowers of angiosperms.

## Usage

``` r
ft_taxonomy(x)
```

## Arguments

- x:

  A character vector of names, or a data frame with a `species` column.

## Value

For a vector, a data frame with `species`, `matched_name`, `rank`,
`class`, `order`, `family` and `match_type`. For a data frame, `x` with
`family`, `order` and `class` filled in where they were missing.

## Examples

``` r
if (FALSE) { # \dontrun{
ft_taxonomy(c("Papaver rhoeas", "Gazania krebsiana"))
} # }
```
