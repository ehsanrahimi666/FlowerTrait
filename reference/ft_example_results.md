# Back-end results for the example photos

The output of
[`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)
for the eight photos in
[`ft_example_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_photos.md),
read with
[`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md),
so that filtering, summaries and plots can be tried without 'Python'.
The species, family and region of each photo are added from
[`ft_example_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_photos.md).

## Usage

``` r
ft_example_results(rule = "default")
```

## Arguments

- rule:

  `"default"` (outline QC and photo filter), `"strict"` (default plus
  outline stability), `"face_view"` (strict plus face view), `"qc"`
  (outline QC only) or `"none"`.

## Value

A `ft_results` data frame (see
[`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md)).

## Examples

``` r
res <- ft_example_results()
res[, c("photo_id", "species", "keep", "reason")]
#> <ft_results> 8 photos, 7 kept (rule: default)
#>       photo_id              species  keep            reason
#>  5154709606_01       Papaver rhoeas  TRUE         face view
#>  1898787192_01     Gorteria diffusa  TRUE         face view
#>  3061617060_01     Clarkia gracilis  TRUE         face view
#>  4028987045_01    Anemone coronaria  TRUE         face view
#>  5936252722_01 Thysanotus tuberosus  TRUE         face view
#>  4891952326_01 Cochlospermum regium  TRUE         face view
#>  4153900614_01 Calochortus amabilis  TRUE         side view
#>  3872879353_01     Trifolium repens FALSE outline failed QC
```
