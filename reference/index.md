# Package index

## Photographs

Read photographs from files and folders, or find flowering observations
on GBIF and iNaturalist.

- [`ft_read_folder()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_folder.md)
  : List the photos in a folder or in species folders
- [`ft_taxonomy()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_taxonomy.md)
  : Add family, order and class from the GBIF backbone
- [`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md)
  : Find flower photos on GBIF
- [`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md)
  : Find flower photos on iNaturalist
- [`ft_download_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_download_photos.md)
  : Download photos
- [`ft_attribution()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_attribution.md)
  : Attribution lines for photos
- [`ft_example_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_photos.md)
  : Example flower photos shipped with the package

## Python back end

Detection with Grounding DINO, outlines with SAM 2.1, the photo filter
and the full trait set.

- [`ft_install()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_install.md)
  : Install the 'Python' back end
- [`ft_use_backend()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md)
  [`ft_backend_available()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md)
  : Select and check the 'Python' back end
- [`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)
  : Process flower photos with the back end
- [`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md)
  : Read back-end results
- [`summary(`*`<ft_results>`*`)`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_results.md)
  [`plot(`*`<ft_results>`*`)`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_results.md)
  : Summarise or plot the decisions in a results table
- [`ft_extended_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_extended_traits.md)
  : Extended traits from crops and outlines (back end)
- [`ft_example_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_results.md)
  : Back-end results for the example photos

## Traits in R

Core colour, pattern, symmetry and shape traits computed without Python.

- [`ft_read_image()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_image.md)
  : Read a photo
- [`ft_read_mask()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_mask.md)
  [`ft_write_mask()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_mask.md)
  : Read and write flower outline masks
- [`ft_rgb_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_rgb_to_lab.md)
  : Convert sRGB values to CIELAB
- [`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)
  : Core flower traits and outline quality from a photo and its outline
- [`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md)
  : Symmetry, petal number and outline shape of a flower
- [`ft_colour_name()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_name.md)
  : Human colour category of CIELAB colours
- [`ft_spectra_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_spectra_to_lab.md)
  : Convert reflectance spectra to CIELAB

## Colour checks and robustness

- [`ft_colour_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_check.md)
  : Check the colour and exposure of photos
- [`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md)
  : Colour correction (white balance)
- [`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md)
  : Augment a photo: camera changes and training-style transformations
- [`ft_augment_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment_check.md)
  : Check trait stability under augmentation
- [`ft_invariance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_invariance.md)
  : Trait invariance to camera changes and image resolution

## Decisions and reliability

- [`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md)
  : Keep usable photos with a validated decision rule
- [`ft_trait_info()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_trait_info.md)
  : Look up trait definitions and reliability
- [`ft_reliable_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reliable_traits.md)
  : Names of reliable traits
- [`ft_icc()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_icc.md)
  : Intraclass correlation ICC(1)
- [`ft_repeatability()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_repeatability.md)
  : Photo-to-photo repeatability of traits

## Summaries and plots

- [`ft_summarise()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_summarise.md)
  : Summarise traits by group
- [`ft_plot_outline()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_outline.md)
  : Plot a photo with the flower outline
- [`ft_plot_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_symmetry.md)
  : Plot the outline radius and the petal harmonic of a flower
- [`ft_plot_colours()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_colours.md)
  : Plot flower colours as swatches
- [`ft_contact_sheet()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_contact_sheet.md)
  : Contact sheet of crops and outlines
- [`ft_plot_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_traits.md)
  : Plot a trait by group
- [`ft_plot_repeatability()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_repeatability.md)
  : Plot repeatability estimates

## Validation data

- [`ft_catalogue`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md)
  : Trait catalogue: definitions and reliability of the flower traits
- [`ft_validation`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_validation.md)
  : Validation photos: quality metrics, photo filter, labels and traits
- [`ft_benchmark`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_benchmark.md)
  : Benchmarks of detectors and segmenters, the photo filter, colour
  correction and augmentation
- [`ft_reference`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reference.md)
  : Flower colour in photographs compared with reflectance spectra

## Package

- [`FlowerTrait`](https://ehsanrahimi666.github.io/FlowerTrait/reference/FlowerTrait-package.md)
  [`FlowerTrait-package`](https://ehsanrahimi666.github.io/FlowerTrait/reference/FlowerTrait-package.md)
  : FlowerTrait: colour, pattern, symmetry and shape traits of flowers
  from photographs
