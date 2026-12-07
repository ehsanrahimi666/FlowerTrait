# Read back-end results

Reads `traits.csv` written by
[`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)
(or by the command-line tool `python -m flowertrait.run_photos`), adds
the columns of `input.csv` when it is present (for example species and
occurrence key from
[`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md)),
and applies a decision rule with
[`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md).

## Usage

``` r
ft_read_results(x, rule = "default")
```

## Arguments

- x:

  Output folder of
  [`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)
  or path to a `traits.csv` file.

- rule:

  `"default"` (outline QC and photo filter), `"strict"` (default plus
  outline stability), `"face_view"` (strict plus face view), `"qc"`
  (outline QC only) or `"none"`.

## Value

A data frame of class `ft_results`, one row per photo, with the back-end
columns, `keep`, `reason` and `view`. The output folder is stored in
`attr(x, "dir")`.

## Examples

``` r
f <- system.file("extdata", "example_results.csv", package = "FlowerTrait")
res <- ft_read_results(f)
table(res$reason)
#> 
#>         face view outline failed QC         side view 
#>                 6                 1                 1 
```
