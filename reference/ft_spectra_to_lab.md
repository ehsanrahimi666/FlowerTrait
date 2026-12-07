# Convert reflectance spectra to CIELAB

Computes the CIELAB colour of reflectance spectra under illuminant D65
for the CIE 1931 2-degree standard observer, the colour space of the
traits of
[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md).
Spectra are interpolated to 1 nm, held constant beyond the measured
range (most floral spectra end at 700 nm) and integrated from 360 to 830
nm; the white point is the perfect reflecting diffuser. Use it to
compare traits measured in photographs with spectrophotometric
measurements, as in
[ft_reference](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reference.md).

## Usage

``` r
ft_spectra_to_lab(wavelength, reflectance, percent = NULL)
```

## Arguments

- wavelength:

  Wavelengths (nm), increasing.

- reflectance:

  Reflectance: a vector, or a matrix with one column per spectrum.
  Values are clipped to 0-1.2 after scaling (fluorescent or glossy
  samples can exceed 1).

- percent:

  Are reflectance values percentages? `NULL` (default) decides for all
  spectra together: percentages when any value exceeds 1.5.

## Value

A matrix with columns `L`, `a`, `b`, `C` (chroma) and `h` (hue angle,
degrees), one row per spectrum.

## See also

[`ft_colour_name()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_colour_name.md),
[ft_reference](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_reference.md)

## Examples

``` r
wl <- 300:700
grey50 <- rep(50, length(wl))                 # 50% reflectance, in percent
yellow <- 5 + 85 / (1 + exp(-(wl - 510) / 8)) # long-pass, like many yellow petals
lab <- ft_spectra_to_lab(wl, cbind(grey50, yellow))
lab
#>               L         a       b        C        h
#> grey50 76.06926  0.000000  0.0000  0.00000  0.00000
#> yellow 90.97228 -9.693306 99.1664 99.63902 95.58281
ft_colour_name(lab[, 1:3])
#> [1] "white"  "yellow"
```
