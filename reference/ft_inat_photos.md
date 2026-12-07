# Find flower photos on iNaturalist

Searches the iNaturalist API for observations of a plant taxon with
photos and returns one row per photo, with the licence and attribution
given by iNaturalist. Research-grade observations, photos under CC0 or
CC BY and observations annotated as flowering ("Flowers and Fruits:
Flowers") are returned by default. Requests are spaced by one second to
respect the API rate limit. The taxon must be a flowering plant
(Magnoliopsida or Liliopsida).

## Usage

``` r
ft_inat_photos(
  taxon,
  n = 100,
  place_id = NULL,
  year = NULL,
  license = c("cc0", "cc-by"),
  quality_grade = "research",
  flowering = c("annotated", "buds", "fruits", "none", "any"),
  max_per_observation = 1
)
```

## Arguments

- taxon:

  Scientific name or iNaturalist taxon id.

- n:

  Maximum number of photos.

- place_id:

  Optional iNaturalist place id.

- year:

  Optional year of observation.

- license:

  Photo licences to keep (iNaturalist codes such as `"cc0"`, `"cc-by"`,
  `"cc-by-nc"`).

- quality_grade:

  `"research"` (default), `"needs_id"` or `"any"`.

- flowering:

  `"annotated"` (default; annotation value "Flowers"), `"buds"`,
  `"fruits"`, `"none"` (no flowers or fruits) or `"any"`.

- max_per_observation:

  Maximum photos per observation.

## Value

A data frame with `photo_id`, `observation_id`, `species`, `family`,
`order`, `observed_on`, `latitude`, `longitude`, `place_guess`, `url`
(original size), `license`, `rightsHolder`, `attribution` and
`observation_url`.

## See also

[`ft_download_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_download_photos.md),
[`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md)

## Examples

``` r
if (FALSE) { # \dontrun{
ph <- ft_inat_photos("Papaver rhoeas", n = 20)
ph <- ft_download_photos(ph, dir = "PATH_TO_PHOTO_FOLDER")
} # }
```
