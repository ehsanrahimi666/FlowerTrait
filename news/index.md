# Changelog

## FlowerTrait 0.1.0

- First release.
- Photos from a single file, a folder, a folder of species sub-folders
  ([`ft_read_folder()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_folder.md),
  [`ft_taxonomy()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_taxonomy.md)),
  GBIF
  ([`ft_gbif_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_gbif_photos.md))
  or the iNaturalist API
  ([`ft_inat_photos()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_inat_photos.md)),
  restricted by default to observations annotated as flowering and to
  CC0 and CC BY photos at original size; names that are not flowering
  plants are refused.
- Optional Python back end: two-stage Grounding DINO detection of the
  main flower (largest near-best box, inflorescence boxes skipped), SAM
  2.1 outline with prompt stability, outline quality control, photo
  filter (usable, face view, open flower, whole flower, sharp) and the
  full trait set
  ([`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)),
  run in a separate Python process.
- Native R computation of the core colour traits, colour names
  ([`ft_colour_name()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_name.md)),
  centre-periphery colour contrast, symmetry, petal number and shape
  ([`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md),
  [`ft_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_symmetry.md),
  [`ft_plot_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_symmetry.md)),
  matching the back end.
- Conversion of reflectance spectra to the colour space of the traits
  ([`ft_spectra_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_spectra_to_lab.md)).
- Colour checks
  ([`ft_colour_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_check.md),
  [`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md)),
  augmentation with trait stability checks
  ([`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md),
  [`ft_augment_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment_check.md)),
  decision rules
  ([`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md)),
  trait catalogue (`ft_catalogue`), repeatability and invariance tools,
  plots
  ([`ft_plot_colours()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_colours.md)
  and others) and summaries.
- Validation data: `ft_validation`, `ft_benchmark` (outlines against
  manual segmentations, photo filter, colour correction, augmentation,
  iNaturalist annotations) and `ft_reference` (photo colour against
  reflectance spectra).
