# Check trait stability under augmentation

Applies augmentations of the kind used to train image models (rotations,
mirroring, colour jitter) and camera changes
([`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md))
to a photo, recomputes the core traits and reports how much each trait
moves. Changes are expressed relative to the between-photo standard
deviation of the trait in the validation photos kept by the default
rule, so that a value of 0.25 means a quarter of the usual difference
between photos. Rotations and mirroring do not change colour statistics
apart from resampling; colour jitter shows how sensitive a trait is to
camera processing.

## Usage

``` r
ft_augment_check(
  img,
  mask,
  types = c("rotate90", "flip", "rotate", "brightness", "contrast", "saturation", "hue",
    "white_balance", "exposure", "jpeg", "blur"),
  n = 1,
  tol = 0.25,
  seed = 1
)
```

## Arguments

- img:

  RGB array or file path; several paths process several photos.

- mask:

  Outline matrix or file path (one per image).

- types:

  Augmentations to apply; see
  [`ft_augment()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_augment.md).

- n:

  Random draws per augmentation.

- tol:

  Relative change above which a trait is flagged (a screening default,
  not a validated limit).

- seed:

  Random seed.

## Value

A data frame with `type`, `trait`, `original`, `mean_change` (mean
absolute change), `rel_change` (largest absolute change divided by the
between-photo standard deviation) and `flag`, with `photo_id` for file
input.

## Examples

``` r
ex <- ft_example_photos()
chk <- ft_augment_check(ex$crop[1], ex$mask[1], types = c("rotate90", "hue", "saturation"))
chk[chk$trait %in% c("L_mean", "C_mean", "hue_deg"), ]
#>         photo_id       type   trait original mean_change  rel_change  flag
#> 1  5154709606_01   rotate90  L_mean 48.98587   0.0000000 0.000000000 FALSE
#> 3  5154709606_01   rotate90  C_mean 77.83579   0.0000000 0.000000000 FALSE
#> 6  5154709606_01   rotate90 hue_deg 39.15295   0.0000000 0.000000000 FALSE
#> 24 5154709606_01        hue  L_mean 48.98587   1.1986597 0.080291137 FALSE
#> 26 5154709606_01        hue  C_mean 77.83579   1.7185663 0.071386131 FALSE
#> 29 5154709606_01        hue hue_deg 39.15295   2.5765634 0.033736633 FALSE
#> 47 5154709606_01 saturation  L_mean 48.98587   0.6120163 0.040995358 FALSE
#> 49 5154709606_01 saturation  C_mean 77.83579   2.4867519 0.103295170 FALSE
#> 52 5154709606_01 saturation hue_deg 39.15295   0.2133913 0.002794072 FALSE
```
