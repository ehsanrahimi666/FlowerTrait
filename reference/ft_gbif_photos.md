# Find flower photos on GBIF

Searches the GBIF occurrence API for photographed occurrences of a plant
taxon (by default research-grade 'iNaturalist' observations) and returns
one row per photo with its URL (original size), licence and rights
holder. By default only observations annotated as flowering on
'iNaturalist' (the annotation "Flowers and Fruits: Flowers", which GBIF
reports as `reproductiveCondition`) are returned; GBIF cannot filter on
this field, so records are filtered after download. The taxon must be a
flowering plant (classes Magnoliopsida or Liliopsida in the GBIF
backbone).

## Usage

``` r
ft_gbif_photos(
  taxon,
  n = 100,
  country = NULL,
  year = NULL,
  license = c("CC0_1_0", "CC_BY_4_0"),
  flowering = c("annotated", "any", "not"),
  dataset_key = .ft_inat_key,
  max_per_occurrence = 1,
  max_records = 3000,
  page_size = 300
)
```

## Arguments

- taxon:

  Scientific name (matched with the GBIF backbone) or a GBIF taxon key.

- n:

  Maximum number of photos to return.

- country:

  Optional ISO 3166-1 alpha-2 country code(s), for example `"KR"` or
  `c("ZA", "NA")`.

- year:

  Optional year or range such as `"2020,2025"`.

- license:

  Photo licences to keep (GBIF codes `"CC0_1_0"`, `"CC_BY_4_0"`,
  `"CC_BY_NC_4_0"`). The default keeps photos that may be reused with
  attribution, including in publications.

- flowering:

  `"annotated"` (default) keeps observations annotated as flowering;
  `"any"` keeps all observations; `"not"` keeps observations annotated
  as not flowering (fruits, buds only or no evidence of flowering), for
  example to test the photo filter.

- dataset_key:

  GBIF dataset key; the default is 'iNaturalist' research-grade
  observations. `NULL` searches all datasets.

- max_per_occurrence:

  Maximum photos per occurrence. The validated workflow analyses one
  photo per plant and uses extra photos only for repeatability.

- max_records:

  Maximum number of occurrence records read from GBIF (the flowering
  filter discards some of them).

- page_size:

  Records per API request (at most 300).

## Value

A data frame with `photo_id`, `occurrenceKey`, `species`, `family`,
`order`, `country`, `year`, `eventDate`, `decimalLatitude`,
`decimalLongitude`, `reproductiveCondition`, `url`, `license`,
`rightsHolder`, `references` and `gbif_url`.

## See also

[`ft_download_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_download_photos.md),
[`ft_attribution()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_attribution.md),
[`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md)

## Examples

``` r
if (FALSE) { # \dontrun{
ph <- ft_gbif_photos("Papaver rhoeas", n = 20, country = "DE")
head(ph)
# observations annotated as not flowering
neg <- ft_gbif_photos("Papaver rhoeas", n = 10, flowering = "not")
} # }
```
