# Human colour category of CIELAB colours

Assigns one of 11 basic colour categories (white, grey, black, red,
pink, orange, yellow, brown, green, blue, purple) to CIELAB colours
(D65), with a fixed rule on hue angle, chroma and lightness. The rule is
the same as in the 'Python' back end and is applied to the petal
periphery of each flower (`colour_name` in
[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md))
and to its dominant colour class (`dominant_name`, back end).

## Usage

``` r
ft_colour_name(L, a = NULL, b = NULL, achromatic_C = 15)
```

## Arguments

- L, a, b:

  CIELAB coordinates (vectors of equal length), or a three-column matrix
  in `L`.

- achromatic_C:

  Chroma below which a colour counts as achromatic.

## Value

A character vector of colour names.

## Details

Colours with chroma below `achromatic_C` are white (`L*` \>= 60), grey
(30-60) or black (\< 30). Chromatic colours are named by the CIELAB hue
angle: 345-20 degrees pink (`L*` \>= 45) or red; 20-50 red (pink if `L*`
\>= 65 and chroma \< 50; brown if `L*` \< 35 and chroma \< 40); 50-80
orange (brown if `L*` \< 45); 80-115 yellow (brown if `L*` \< 45);
115-200 green; 200-310 blue; 310-345 purple. The sector limits follow
the hue angles of the sRGB primary and secondary colours (red 40, orange
73, yellow 103, green 136, cyan 196, blue 306 and magenta 328 degrees).
Names describe colour as it appears in an sRGB photograph, not as
pollinators see it.

## See also

[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md),
[`ft_spectra_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_spectra_to_lab.md),
[`ft_plot_colours()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_plot_colours.md)

## Examples

``` r
ft_colour_name(c(47, 80, 90, 50), c(62, 5, -1, 20), c(50, 75, 8, -35))
#> [1] "red"    "yellow" "white"  "blue"  
lab <- ft_rgb_to_lab(rbind(poppy = c(220, 40, 30), harebell = c(120, 120, 220),
                           daisy = c(245, 245, 240), buttercup = c(250, 210, 30)))
ft_colour_name(lab)
#> [1] "red"    "blue"   "white"  "yellow"
```
