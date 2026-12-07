# List the photos in a folder or in species folders

Lists JPEG, PNG, TIFF, WebP and BMP files in a folder and its
sub-folders. When the photos are sorted into one sub-folder per species
(for example `photos/Papaver rhoeas/IMG_001.jpg` or
`photos/Papaver_rhoeas/IMG_001.jpg`), the sub-folder name becomes the
species name. The table can be passed to
[`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md);
[`ft_taxonomy()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_taxonomy.md)
adds the family and order.

## Usage

``` r
ft_read_folder(path, recursive = TRUE, species_from_folder = TRUE)
```

## Arguments

- path:

  Folder with photos, or with one sub-folder per species.

- recursive:

  Search sub-folders.

- species_from_folder:

  Take the species name from the name of the folder that holds each
  photo (underscores become spaces). Photos directly in `path` get `NA`.

## Value

A data frame with `photo_id` (unique, built from the relative path),
`path`, `species` and `file`.

## See also

[`ft_taxonomy()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_taxonomy.md),
[`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)

## Examples

``` r
d <- file.path(tempdir(), "species_photos")
ex <- ft_example_photos()
for (i in 1:3) {
  dir.create(file.path(d, ex$species[i]), recursive = TRUE, showWarnings = FALSE)
  file.copy(ex$photo[i], file.path(d, ex$species[i], basename(ex$photo[i])))
}
ft_read_folder(d)
#>                         photo_id
#> 1 Clarkia_gracilis_3061617060_01
#> 2 Gorteria_diffusa_1898787192_01
#> 3   Papaver_rhoeas_5154709606_01
#>                                                                path
#> 1 /tmp/RtmpQxamnS/species_photos/Clarkia gracilis/3061617060_01.jpg
#> 2 /tmp/RtmpQxamnS/species_photos/Gorteria diffusa/1898787192_01.jpg
#> 3   /tmp/RtmpQxamnS/species_photos/Papaver rhoeas/5154709606_01.jpg
#>            species              file
#> 1 Clarkia gracilis 3061617060_01.jpg
#> 2 Gorteria diffusa 1898787192_01.jpg
#> 3   Papaver rhoeas 5154709606_01.jpg
```
