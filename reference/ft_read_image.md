# Read a photo

Reads a JPEG or PNG file into an RGB array with values from 0 to 255.
Grey-scale images are expanded to three channels and an alpha channel is
dropped. The file type is taken from the file signature, not the
extension.

## Usage

``` r
ft_read_image(path, max_side = NULL)
```

## Arguments

- path:

  Path to a JPEG or PNG file.

- max_side:

  Optional maximum length (pixels) of the longer side. Larger images are
  reduced by area averaging, as in the back end.

## Value

A numeric array with dimensions height x width x 3 (values 0-255).

## See also

[`ft_read_mask()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_read_mask.md),
[`ft_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_traits.md)

## Examples

``` r
ex <- ft_example_photos()
img <- ft_read_image(ex$photo[1])
dim(img)
#> [1] 800 450   3
small <- ft_read_image(ex$photo[1], max_side = 200)
dim(small)
#> [1] 200 112   3
```
