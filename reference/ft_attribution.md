# Attribution lines for photos

Builds the attribution that CC BY licences require when photos are
shown, for example in figures or supplementary material.

## Usage

``` r
ft_attribution(x)
```

## Arguments

- x:

  Data frame from
  [`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md),
  [`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md)
  or
  [`ft_example_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_photos.md).

## Value

A character vector, one line per photo.

## Examples

``` r
ft_attribution(ft_example_photos())
#> [1] "Papaver rhoeas. Photo: frangp (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/5154709606"                             
#> [2] "Gorteria diffusa. Photo: Cheng-Tao Lin (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/1898787192"                    
#> [3] "Clarkia gracilis. Photo: Alex (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/3061617060"                             
#> [4] "Anemone coronaria. Photo: tylototriton (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/4028987045"                    
#> [5] "Thysanotus tuberosus. Photo: Rosalie Lawrence (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/5936252722"             
#> [6] "Cochlospermum regium. Photo: Thomaz Ricardo Favreto Sinani (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/4891952326"
#> [7] "Calochortus amabilis. Photo: Alexander Wentworth (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/4153900614"          
#> [8] "Trifolium repens. Photo: Tursaka (CC BY 4.0), iNaturalist via GBIF, https://www.gbif.org/occurrence/3872879353"                          
```
