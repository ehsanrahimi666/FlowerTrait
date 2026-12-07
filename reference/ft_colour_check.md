# Check the colour and exposure of photos

Screens photos for a colour cast, clipped highlights and under-exposure.
The colour cast is estimated from near-neutral pixels outside the flower
(see `"gray_pixels"` in
[`ft_white_balance()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_white_balance.md))
and expressed as log ratios of red and blue to green, and as the spread
`cast` = log(largest / smallest channel); it is `NA` when fewer than 1%
of the pixels are neutral. The grey-world estimate (`gw_rg`, `gw_bg`) is
reported for comparison; it is dominated by the colour of the background
in most field photos. The thresholds are screening defaults, not
validated limits.

## Usage

``` r
ft_colour_check(
  img,
  mask = NULL,
  max_cast = 0.2,
  max_clip = 0.02,
  max_dark = 0.05
)
```

## Arguments

- img:

  RGB array, file path, or several file paths.

- mask:

  Optional outline (or paths, one per image).

- max_cast:

  Largest acceptable spread of the light estimate between channels, as a
  log ratio (0.2 is about a 22% imbalance).

- max_clip:

  Largest acceptable share of clipped pixels (brightest channel of at
  least 250) in the flower, or in the photo without a mask. White
  flowers in sunlight are often clipped; the flag then marks a white
  flower as much as an over-exposed photo.

- max_dark:

  Largest acceptable share of very dark pixels (brightest channel of at
  most 5).

## Value

A data frame with `neutral` (share of near-neutral pixels), `cast_rg`,
`cast_bg`, `cast`, `gw_rg`, `gw_bg`, `clip`, `dark` and `issues` (`"ok"`
or a list of problems), with `photo_id` for file input.

## Examples

``` r
ex <- ft_example_photos()
ft_colour_check(ex$crop, ex$mask)
#>        photo_id     neutral    cast_rg     cast_bg       cast        gw_rg
#> 1 5154709606_01 0.089047057 0.04478520 -0.04585938 0.09064458  0.037550958
#> 2 1898787192_01 0.001177882         NA          NA         NA  0.552904689
#> 3 3061617060_01 0.021856746 0.20339931 -0.05857982 0.26197913  0.567828590
#> 4 4028987045_01 0.003806509         NA          NA         NA  0.149456725
#> 5 5936252722_01 0.144476190 0.42199793  0.09575885 0.42199793  0.617314204
#> 6 4891952326_01 0.060933536 0.03203256 -0.08220854 0.11424110  0.440830411
#> 7 4153900614_01 0.000000000         NA          NA         NA -0.008582522
#> 8 3872879353_01 0.000000000         NA          NA         NA -0.561794302
#>         gw_bg        clip dark                          issues
#> 1 -0.70437578 0.023424476    0              clipped highlights
#> 2 -1.13655923 0.746204102    0              clipped highlights
#> 3 -0.01216935 0.035609848    0 colour cast; clipped highlights
#> 4 -1.95516463 0.335251590    0              clipped highlights
#> 5  0.14564910 0.000954888    0                     colour cast
#> 6 -0.83387443 0.060812139    0              clipped highlights
#> 7 -2.14447567 0.002707302    0                              ok
#> 8 -0.38769298 0.002160426    0                              ok
```
