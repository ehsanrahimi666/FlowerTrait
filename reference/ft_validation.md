# Validation photos: quality metrics, photo filter, labels and traits

One row per validation photo: research-grade 'iNaturalist' photographs
from GBIF of flowering plants of species with published reflectance
spectra, from six regions (Europe, Middle East, North America, South
America, southern Africa and Australia), processed by the back end on a
CPU in October 2026. The table holds no images; photos can be found from
`occurrenceKey` and `url`. Every photo is CC0 or CC BY; rights holders
are listed in `data-raw/validation/photo_set.csv` of the source
repository and on the occurrence pages (`gbif_url`).

## Usage

``` r
ft_validation
```

## Format

A data frame with 802 rows (one per photo) and 140 columns:

- photo_id, occurrenceKey, role, region, species, ref_species, family,
  order, country, year, eventDate, decimalLatitude, decimalLongitude,
  reproductiveCondition, url, license, references, gbif_url:

  Photo and occurrence identifiers, taxonomy (GBIF backbone; the name
  used by the reference spectra in `ref_species`), location, iNaturalist
  phenology annotation and photo licence.

- photo_w, photo_h:

  Photo size used (longer side at most 2048 px).

- det1_score, n_other_flowers, cut_by_frame, box1_frac,
  flower_px_native:

  Stage-1 detection score, number of other flowers detected with a score
  of 0.30 or more, whether the flower box touches the photo frame, box
  area relative to the photo and longer side of the box.

- det_score, sam_iou, stab, iou_stage1:

  Stage-2 detection score, SAM predicted IoU, outline stability
  (smallest IoU with the jittered-box outlines) and IoU with the outline
  from the stage-1 box.

- px, mask_frac, border_touch, mask_ok, solidity, clip_hi, clip_lo,
  sharp, D_px:

  Outline quality metrics and equivalent diameter (see
  [`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)).

- p_usable, p_face_view, p_open_flower, p_fully_visible, p_sharp:

  Photo-filter probabilities: out-of-fold for benchmark photos and their
  second photos, from the heads fitted on all labelled photos otherwise.

- p_usable_full, p_face_view_full, p_open_flower_full,
  p_fully_visible_full, p_sharp_full:

  Probabilities from the heads fitted on all labelled photos (as shipped
  with the package).

- label_view, label_state, label_vis, label_focus, label_petals,
  label_usable, outline_rating:

  Visual labels (benchmark photos only).

- L_mean, L_sd, C_mean, a_mean, b_mean, hue_deg, hue_conc, vap_wp,
  dark_frac_otsu, L_entropy, centre_dL, centre_dE, petal_L, petal_a,
  petal_b, sym_bilateral, sym_rotational, petal_n, lobe_depth,
  radius_cv, fill_circle, aspect, solidity_shape, colour_name:

  Core traits computed by the back end (see
  [`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)
  and
  [ft_catalogue](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md));
  `colour_name` names the petal colour.

- centre_frac, sym_axis_deg, petal_power:

  Auxiliary outputs of the radial and symmetry analysis: share of the
  outline in the centre zone, angle of the best mirror axis and share of
  the radius spectrum in the petal harmonic.

- L_median, L_p10, L_p90, L_range, C_p90, chrom_r, chrom_g, chrom_b,
  logchrom_rg, logchrom_bg, Y_mean, vap, dark_frac_L30, L_otsu,
  tone_bimodality, darkness_cw, bg_dE00, bg_weber_Y, n_colour_classes,
  colour_shannon, colour_simpson, colour_contrast_dE, colour_max_dE,
  dark_class_frac, dark_class_L, dominant_frac, dominant_L, dominant_C,
  dominant_hue, dominant_name, gran_D2, gran_D4, gran_D8, gran_D16,
  gran_D32, gran_D64, gran_total, gran_slope, gran_peak_D,
  gran_peak_prop, edge_density, glcm_contrast, glcm_homogeneity,
  glcm_energy, glcm_correlation, pattern_fd, land_n_patches, land_LPI,
  land_mean_patch_frac, land_edge_density, land_AI, land_contag,
  moran_I, shape_circularity, shape_solidity, shape_aspect,
  shape_roughness:

  Extended traits of the back end (see
  [ft_catalogue](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_catalogue.md)).

- error:

  Processing error, empty if none.

## Source

Validation of the FlowerTrait pipeline; script
`data-raw/make_datasets.R`. Occurrence data: GBIF occurrence download
listed in the package article (iNaturalist research-grade observations,
[doi:10.15468/ab3s5x](https://doi.org/10.15468/ab3s5x) ).

## Details

`role`: `"benchmark"` (seven flowering observations per species, first
photo), `"pair_sibling"` (second photo of two benchmark observations per
species), `"pair_new"` (two photos of one more flowering observation per
species) and `"negative"` (one observation per species annotated by
iNaturalist observers as not flowering). Observations with two photos
form the pairs for repeatability.

Benchmark photos carry visual labels, and their outlines are rated as
good, minor error, several flowers (more than one flower outlined
together) or wrong; the labelling procedure is described in the package
article. Label codes: `label_view` F (face), O (oblique), S (side), B
(back or below), U (unclear); `label_state` O (open), B (bud), W
(wilted), X (no flower); `label_vis` F (whole flower visible), P (partly
hidden or cut off), H (mostly hidden); `label_focus` S (sharp), B
(blurred); `label_petals` visible petals, lobes or ray florets of face
views; `label_usable` an open, whole, sharp flower in a clear view.

## Examples

``` r
table(ft_validation$region, ft_validation$role)
#>                
#>                 benchmark negative pair_new pair_sibling
#>   Africa               67        4       16           20
#>   Europe              105       11       30           25
#>   Middle East          70        3       18           20
#>   North America        84        8       24           24
#>   Oceania              91       12       26           26
#>   South America        70        8       20           20
# wrong outlines among benchmark photos kept by each rule
b <- ft_validation[ft_validation$role == "benchmark", ]
sapply(c("qc", "default", "strict"), function(r) {
  k <- ft_filter(b, r)$keep
  c(kept = mean(k), wrong = mean(b$outline_rating[k] == "wrong"))
})
#>               qc    default      strict
#> kept  0.93223819 0.74743326 0.642710472
#> wrong 0.05947137 0.01098901 0.009584665
```
