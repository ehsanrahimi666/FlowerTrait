# FlowerTrait: colour, pattern, symmetry and shape traits of flowers from photographs

FlowerTrait measures colour, pattern, symmetry and shape traits of
flowers in field photographs, for example the research-grade
'iNaturalist' photos served by 'GBIF'. The detector prompt, the photo
filter and the trait catalogue were developed and validated on
photographs of flowering plants (angiosperms) from six continents;
colour was validated against spectrophotometric measurements of the same
species and outlines against manual segmentations.

## Workflow

1.  Find photos:
    [`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md),
    [`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md)
    and
    [`ft_download_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_download_photos.md)
    (flowering observations by default), or use your own: one photo, a
    folder, or a folder with one sub-folder per species
    ([`ft_read_folder()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_folder.md),
    [`ft_taxonomy()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_taxonomy.md)).

2.  Process photos with the optional 'Python' back end
    ([`ft_install()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_install.md),
    [`ft_use_backend()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md),
    [`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)):
    two-pass 'Grounding DINO' detection of the main flower, 'SAM' 2.1
    outline, quality control, photo filter and the full trait set.

3.  Keep usable photos with a validated decision rule:
    [`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md).

4.  Check photos and traits:
    [`ft_colour_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_check.md),
    [`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md),
    [`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md),
    [`ft_augment_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment_check.md),
    [`ft_trait_info()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_trait_info.md),
    [`ft_reliable_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reliable_traits.md),
    [`ft_repeatability()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_repeatability.md),
    [`ft_invariance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_invariance.md).

5.  Summarise and plot:
    [`ft_summarise()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_summarise.md),
    [`ft_plot_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_traits.md),
    [`ft_plot_colours()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_colours.md),
    [`ft_contact_sheet()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_contact_sheet.md).

Core colour traits, colour names, radial colour pattern, symmetry, petal
number and outline quality can be computed in R alone from a crop and
its outline with
[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)
and
[`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md).
Reflectance spectra can be converted to the same colour space with
[`ft_spectra_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_spectra_to_lab.md).

## Data

[ft_catalogue](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md)
(reliability of the traits),
[ft_validation](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_validation.md)
(the validation photos),
[ft_benchmark](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_benchmark.md)
(segmentation benchmark against manual outlines, photo filter, colour
correction and augmentation) and
[ft_reference](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reference.md)
(species-level comparison with reflectance spectra).

## See also

Useful links:

- <https://github.com/ehsanrahimi666/FlowerTrait>

- Report bugs at <https://github.com/ehsanrahimi666/FlowerTrait/issues>

## Author

**Maintainer**: Ehsan Rahimi <ehsanrahimi666@gmail.com>
([ORCID](https://orcid.org/0000-0002-8401-472X))

Authors:

- Ehsan Rahimi <ehsanrahimi666@gmail.com>
  ([ORCID](https://orcid.org/0000-0002-8401-472X))

- Chuleui Jung <cjung@gknu.ac.kr>

## Examples

``` r
ex <- ft_example_photos()
ft_traits(ex$crop[1], ex$mask[1])[, c("L_mean", "colour_name", "petal_n")]
#>     L_mean colour_name petal_n
#> 1 48.98587         red       3
summary(ft_example_results())
#>              reason  kept n share
#> 1         face view  TRUE 6 0.750
#> 2         side view  TRUE 1 0.125
#> 3 outline failed QC FALSE 1 0.125
```
