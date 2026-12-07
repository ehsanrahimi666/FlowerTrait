# Read and write flower outline masks

Masks are logical matrices, `TRUE` for flower pixels. `ft_read_mask()`
treats any non-zero PNG pixel as flower (so 0/1 and 0/255 masks both
work); for JPEG masks a threshold of 128 is used. `ft_write_mask()`
writes a PNG with values 0 and 255, the format used by the back end.

## Usage

``` r
ft_read_mask(path)

ft_write_mask(mask, path)
```

## Arguments

- path:

  Path to a PNG (preferred) or JPEG mask.

- mask:

  Logical (or 0/1) matrix.

## Value

`ft_read_mask()`: a logical matrix. `ft_write_mask()`: `path`,
invisibly.

## Examples

``` r
ex <- ft_example_photos()
m <- ft_read_mask(ex$mask[1])
sum(m)
#> [1] 58187
f <- tempfile(fileext = ".png")
ft_write_mask(m, f)
identical(ft_read_mask(f), m)
#> [1] TRUE
```
