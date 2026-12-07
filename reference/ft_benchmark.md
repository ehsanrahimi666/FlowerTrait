# Benchmarks of detectors and segmenters, the photo filter, colour correction and augmentation

`segmentation` and `segmentation_images`: automatic outlines compared
with the ground-truth segmentations (trimaps) of the Oxford 17 Category
Flower Dataset (Nilsback and Zisserman), for detection settings
(Grounding DINO base in two stages or one stage, Grounding DINO tiny,
OWLv2 base, or no detector) and segmenters (SAM 2.1 base, small and
tiny, GrabCut), on one CPU core. Each outline is compared with the
ground-truth flower region it overlaps most, excluding the unlabelled
boundary band: `iou`, `precision` (share of outline pixels labelled
flower) and `recall`.

## Usage

``` r
ft_benchmark
```

## Format

A list of seven data frames.

## Source

Validation of the FlowerTrait pipeline; script
`data-raw/make_datasets.R`.

## Details

`decision_rules`: share of benchmark photos kept by each rule of
[`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md)
and shares of outline ratings and usable labels among them.

`photo_filter`: cross-validated performance of the photo-filter heads
against the visual labels of the benchmark photos (stratified 5-fold
cross-validation repeated twice; L2 logistic regression with the penalty
chosen by inner 3-fold cross-validation), for six feature sets and
zero-shot baselines.

`white_balance`: repeatability (ICC(1)) of the core traits between the
two photos of the pairs that passed the default rule after each colour
correction of
[`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md),
with the difference from uncorrected traits and its 95% paired bootstrap
interval.

`augmentation`: change of the core traits under the augmentations of
[`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md),
from
[`ft_augment_check()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment_check.md)
on benchmark photos that passed the strict rule (one random draw per
augmentation).

`annotations`: the open-flower and usable probabilities of the photo
filter against the iNaturalist annotations (flowering against not
flowering), which observers assigned independently of the visual labels.

## References

Nilsback, M.-E. and Zisserman, A. (2006) A visual vocabulary for flower
classification. Proceedings of the IEEE Conference on Computer Vision
and Pattern Recognition, 1447-1454.
[doi:10.1109/CVPR.2006.42](https://doi.org/10.1109/CVPR.2006.42)

## Examples

``` r
ft_benchmark$segmentation[, c("detector", "two_stage", "segmenter", "iou_mean", "sec")]
#>   detector two_stage segmenter  iou_mean        sec
#> 1  gdino_b      TRUE  sam2.1_t 0.9057702 27.4848657
#> 2  gdino_b     FALSE  sam2.1_b 0.9048007 14.6725150
#> 3  gdino_b      TRUE  sam2.1_s 0.9013486 28.0723977
#> 4  gdino_b      TRUE   grabcut 0.8985567 23.7341806
#> 5  gdino_b      TRUE  sam2.1_b 0.8941002 31.2041623
#> 6     none     FALSE   grabcut 0.8726834  0.3950507
#> 7  owlv2_b      TRUE  sam2.1_b 0.8251141 28.9097174
#> 8     none     FALSE  sam2.1_b 0.5860715  7.7662644
ft_benchmark$decision_rules
#>        rule      kept      good      minor    several       wrong    usable
#> 1      none 1.0000000 0.5728953 0.10061602 0.21971253 0.106776181 0.7248460
#> 2        qc 0.9322382 0.6101322 0.09911894 0.23127753 0.059471366 0.7753304
#> 3   default 0.7474333 0.6703297 0.07142857 0.24725275 0.010989011 0.9065934
#> 4    strict 0.6427105 0.6900958 0.06709265 0.23322684 0.009584665 0.9105431
#> 5 face_view 0.3921971 0.8481675 0.07853403 0.05759162 0.015706806 0.8952880
#>   n_kept
#> 1    487
#> 2    454
#> 3    364
#> 4    313
#> 5    191
ft_benchmark$photo_filter[ft_benchmark$photo_filter$used, ]
#>         question     features   n positives       auc      auc_sd
#> 1         usable     QC+shape 487       353 0.9339669 0.001997801
#> 13     face_view clip+dino+QC 420       233 0.9387092 0.001296734
#> 16   open_flower         clip 487       446 0.9556218 0.004511648
#> 22 fully_visible     QC+shape 487       422 0.9153664 0.007528254
#> 29         sharp     QC+shape 487       417 0.9531175 0.001421720
#>    balanced_accuracy used
#> 1          0.8303296 TRUE
#> 13         0.8653462 TRUE
#> 16         0.7283441 TRUE
#> 22         0.7550128 TRUE
#> 29         0.8457520 TRUE
```
