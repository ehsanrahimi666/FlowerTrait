# Contact sheet of crops and outlines

Draws a grid of flower crops with their outlines, green for kept and red
for rejected photos, labelled with the decision. Use it to check a run
by eye.

## Usage

``` r
ft_contact_sheet(
  x,
  dir = attr(x, "dir"),
  n = 24,
  ncol = 6,
  label = "reason",
  file = NULL,
  seed = 1
)
```

## Arguments

- x:

  A `ft_results` data frame.

- dir:

  Results folder with `crops/` and `masks/`; defaults to
  `attr(x, "dir")`.

- n:

  Maximum number of photos (a random sample if `x` has more rows).

- ncol:

  Number of columns.

- label:

  Column used as the label under each crop.

- file:

  Optional PNG file to write instead of the current device.

- seed:

  Random seed for the sample.

## Value

The rows of `x` that were drawn, invisibly.

## Examples

``` r
res <- ft_example_results()
ft_contact_sheet(res, ncol = 4)
```
