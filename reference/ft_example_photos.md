# Example flower photos shipped with the package

Eight research-grade 'iNaturalist' photos (CC0 or CC BY 4.0) of
flowering plants from several continents, reduced to 800 pixels on the
longer side, with the crops and outlines produced by the back end. The
table gives the rights holder and licence of each photo; please keep
this attribution when you reuse them.

## Usage

``` r
ft_example_photos()
```

## Value

A data frame with one row per photo: `photo_id`, `species`, `family`,
`order`, `region`, `country`, `occurrenceKey`, `gbif_url`, `image_url`,
`rights_holder`, `license`, `year`, `view_label` (visual label of the
view), `modification` and the full paths `photo`, `crop` and `mask`.

## See also

[`ft_example_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_results.md)

## Examples

``` r
ex <- ft_example_photos()
ex[, c("photo_id", "species", "license", "rights_holder")]
#>        photo_id              species
#> 1 5154709606_01       Papaver rhoeas
#> 2 1898787192_01     Gorteria diffusa
#> 3 3061617060_01     Clarkia gracilis
#> 4 4028987045_01    Anemone coronaria
#> 5 5936252722_01 Thysanotus tuberosus
#> 6 4891952326_01 Cochlospermum regium
#> 7 4153900614_01 Calochortus amabilis
#> 8 3872879353_01     Trifolium repens
#>                                       license                 rights_holder
#> 1 http://creativecommons.org/licenses/by/4.0/                        frangp
#> 2 http://creativecommons.org/licenses/by/4.0/                 Cheng-Tao Lin
#> 3 http://creativecommons.org/licenses/by/4.0/                          Alex
#> 4 http://creativecommons.org/licenses/by/4.0/                  tylototriton
#> 5 http://creativecommons.org/licenses/by/4.0/              Rosalie Lawrence
#> 6 http://creativecommons.org/licenses/by/4.0/ Thomaz Ricardo Favreto Sinani
#> 7 http://creativecommons.org/licenses/by/4.0/           Alexander Wentworth
#> 8 http://creativecommons.org/licenses/by/4.0/                       Tursaka
```
