# Select and check the 'Python' back end

`ft_use_backend()` selects the environment made by
[`ft_install()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_install.md)
for the rest of the R session (it sets the option `FlowerTrait.python`).
`ft_backend_available()` reports whether all back-end modules can be
imported. The back end runs in a separate 'Python' process, so 'PyTorch'
is never loaded into the R session. Without `ft_use_backend()`, the
'Python' found by 'reticulate' is used.

## Usage

``` r
ft_use_backend(
  envname = "r-FlowerTrait",
  method = c("virtualenv", "conda"),
  python = NULL
)

ft_backend_available(python = NULL)
```

## Arguments

- envname:

  Name of the environment.

- method:

  `"virtualenv"` (default) or `"conda"`.

- python:

  Path to a 'Python' executable with the back-end packages (overrides
  `envname`).

## Value

`ft_use_backend()`: the path of the 'Python' executable, invisibly.
`ft_backend_available()`: `TRUE` or `FALSE`.

## Examples

``` r
if (FALSE) { # \dontrun{
ft_use_backend()
ft_backend_available()
} # }
```
