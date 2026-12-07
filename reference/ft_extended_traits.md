# Extended traits from crops and outlines (back end)

Computes the full trait set of the back end (colour classes and colour
names, granularity, texture, pattern landscape metrics, radial pattern,
symmetry and shape) for crops and their outlines, for example to
re-measure outlines corrected by hand. Requires the 'Python' back end
(only 'NumPy', 'pandas' and 'OpenCV' are used).

## Usage

``` r
ft_extended_traits(image, mask, max_side = 768, python = NULL)
```

## Arguments

- image:

  Paths to crops (JPEG or PNG).

- mask:

  Paths to outline masks (PNG, non-zero = flower), one per crop.

- max_side:

  Longer side (pixels) used for the extended traits; 768 is the
  validated value.

- python:

  Optional path to the 'Python' executable; see
  [`ft_use_backend()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md).

## Value

A data frame with one row per crop: `photo_id`, quality metrics and
traits (`status` is `"ok"` or the reason for missing traits).

## Examples

``` r
if (FALSE) { # \dontrun{
ft_use_backend()
ex <- ft_example_photos()
ft_extended_traits(ex$crop, ex$mask)
} # }
```
