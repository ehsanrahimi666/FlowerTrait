# Keep usable photos with a validated decision rule

Applies one of the decision rules evaluated on the benchmark photos of
the validation. Checks are made in this order and the first failed check
gives the `reason`:

1.  processing error;

2.  outline quality (`mask_ok`: a detection, at least 600 outline pixels
    and at most 10% of the crop border touched);

3.  outline stability `stab >= stability` (rules `"strict"` and
    `"face_view"` only);

4.  photo filter `p_usable >= p_usable` (an open flower that is entirely
    visible and sharp);

5.  rule `"face_view"` only: the flower is seen face-on
    (`p_face_view >= p_face`).

Kept photos get a `view`: `"face"` or `"side"`. Other flowers in the
photo (`n_other_flowers`) are reported but are not a reason for
rejection, because most flowering plants are photographed with several
flowers.

## Usage

``` r
ft_filter(
  x,
  rule = c("default", "strict", "face_view", "qc", "none"),
  p_usable = 0.5,
  stability = 0.8,
  p_face = 0.5
)
```

## Arguments

- x:

  Data frame with the back-end columns (`mask_ok`, `stab`, `p_usable`,
  `p_face_view`), such as
  [`ft_read_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_results.md)
  or
  [ft_validation](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_validation.md).

- rule:

  `"default"` (outline QC and photo filter), `"strict"` (default plus
  outline stability), `"face_view"` (strict plus face view), `"qc"`
  (outline QC only) or `"none"`.

- p_usable, stability, p_face:

  Thresholds; the validated values are 0.5, 0.8 and 0.5.

## Value

`x` with the columns `keep`, `reason` and `view`.

## Details

The share of photos kept and of wrong outlines among them for each rule,
in the benchmark photos, are given in
[ft_validation](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_validation.md)
and the package article.

## Examples

``` r
res <- ft_example_results()
ft_filter(res, "strict")[, c("photo_id", "keep", "reason")]
#> <ft_results> 8 photos, 7 kept (rule: strict)
#>       photo_id  keep            reason
#>  5154709606_01  TRUE         face view
#>  1898787192_01  TRUE         face view
#>  3061617060_01  TRUE         face view
#>  4028987045_01  TRUE         face view
#>  5936252722_01  TRUE         face view
#>  4891952326_01  TRUE         face view
#>  4153900614_01  TRUE         side view
#>  3872879353_01 FALSE outline failed QC

# the validation photos: share kept by each rule
sapply(c("qc", "default", "strict", "face_view"),
       function(r) mean(ft_filter(ft_validation, r)$keep))
#>        qc   default    strict face_view 
#> 0.9189526 0.7107232 0.6059850 0.3516209 
```
