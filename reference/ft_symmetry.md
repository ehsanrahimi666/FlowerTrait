# Symmetry, petal number and outline shape of a flower

Measures the geometry of a flower outline, natively in R and identically
to the 'Python' back end. The outline is first reduced (area averaging)
so that its equivalent diameter is at most 128 px, which makes the
traits comparable between photographs taken at different distances. The
radius of the outline is then measured along 360 rays from its centroid
(the farthest outline pixel on each ray), and:

- `petal_n` is the dominant harmonic (3 to 24) of the radius function,
  that is, the number of petals, lobes or ray florets that best explains
  the outline; `petal_power` is the share of the radius variation at
  that harmonic and `lobe_depth` its amplitude relative to the mean
  radius (about 0 for an entire, disc-like outline);

- `sym_rotational` is the overlap (intersection over union) between the
  outline and a copy rotated by one petal (360 / `petal_n` degrees);
  radially symmetric flowers seen face-on score close to 1;

- `sym_bilateral` is the overlap between the outline and its mirror
  image about the best axis through the centroid (`sym_axis_deg`; axes
  are tested every 5 degrees and refined in 0.5-degree steps);

- `radius_cv` (coefficient of variation of the radius), `fill_circle`
  (outline area relative to the circle through its farthest point),
  `aspect` (square root of the ratio of the principal second moments)
  and `solidity_shape` (area relative to the convex hull).

Petal number and rotational symmetry describe the flower only when it is
seen face-on; use them with photographs kept as face views by
[`ft_filter()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_filter.md).

## Usage

``` r
ft_symmetry(mask, profile = FALSE)
```

## Arguments

- mask:

  Logical outline matrix or path to a PNG mask; several paths process
  several outlines.

- profile:

  If `TRUE`, the radius function, the centroid and the working outline
  are returned in `attr(result, "profile")` (one outline only).

## Value

A data frame with one row per outline and the columns described above
(and `photo_id` for file input).

## See also

[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md),
[`ft_plot_symmetry()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_symmetry.md)

## Examples

``` r
# synthetic outlines: five petals, six petals and a bilateral (zygomorphic) shape
yy <- row(matrix(0, 240, 240)) - 120; xx <- col(matrix(0, 240, 240)) - 120
th <- atan2(yy, xx); rr <- sqrt(xx^2 + yy^2)
five <- rr < 70 + 30 * cos(5 * th)
six <- rr < 70 + 25 * cos(6 * th)
zygo <- rr < (60 + 20 * cos(5 * th)) * (1 + 0.5 * cos(th))
ft_symmetry(five)[, c("petal_n", "lobe_depth", "sym_rotational", "sym_bilateral")]
#>   petal_n lobe_depth sym_rotational sym_bilateral
#> 1       5  0.4279801      0.9831946     0.9939544
rbind(five = ft_symmetry(five), six = ft_symmetry(six), zygomorphic = ft_symmetry(zygo))
#>             sym_bilateral sym_axis_deg sym_rotational petal_n petal_power
#> five            0.9939544            0      0.9831946       5   0.7319707
#> six             0.9952012            0      0.9803334       6   0.6930698
#> zygomorphic     0.9998456            0      0.6812666       4   0.2309719
#>             lobe_depth radius_cv fill_circle   aspect solidity_shape
#> five         0.4279801 0.3027763   0.5317385 1.000390      0.6726983
#> six          0.3590201 0.2540949   0.5780023 1.001113      0.6832772
#> zygomorphic  0.2467217 0.2540390   0.5511316 1.054003      0.7762598

ex <- ft_example_photos()
ft_symmetry(ex$mask[1:3])
#>        photo_id sym_bilateral sym_axis_deg sym_rotational petal_n petal_power
#> 1 5154709606_01     0.8983026        164.5      0.8668892       3   0.1205021
#> 2 1898787192_01     0.8178212         70.0      0.8080879      13   0.1158930
#> 3 3061617060_01     0.9535836         97.5      0.7300020       3   0.1150252
#>   lobe_depth  radius_cv fill_circle   aspect solidity_shape
#> 1 0.08123643 0.08894558   0.7842403 1.039279      0.9409570
#> 2 0.15675804 0.17156470   0.6462644 1.048417      0.7418842
#> 3 0.08713996 0.12391744   0.7191813 1.278814      0.9608684
```
