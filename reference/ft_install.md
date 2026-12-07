# Install the 'Python' back end

Creates a 'Python' environment and installs the packages that the photo
back end needs: 'PyTorch', 'transformers' (Grounding DINO, DINOv2),
'ultralytics' (SAM 2.1), 'open_clip_torch' and 'OpenCV'. This is needed
only for
[`ft_process()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_process.md)
and
[`ft_extended_traits()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_extended_traits.md);
everything else in FlowerTrait runs in R alone. Installation downloads
about 2-3 GB, and the first run downloads the model weights (about 1.5
GB).

## Usage

``` r
ft_install(
  envname = "r-FlowerTrait",
  method = c("virtualenv", "conda"),
  python = NULL,
  cpu_only = FALSE,
  pip_options = character()
)
```

## Arguments

- envname:

  Name of the environment.

- method:

  `"virtualenv"` (default) or `"conda"`.

- python:

  Optional path to the 'Python' executable used to create a virtual
  environment (version 3.9 or later).

- cpu_only:

  If `TRUE`, install the CPU build of 'PyTorch' (smaller; no GPU
  support).

- pip_options:

  Extra options passed to `pip install`.

## Value

`envname`, invisibly.

## See also

[`ft_use_backend()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md),
[`ft_backend_available()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_use_backend.md)

## Examples

``` r
if (FALSE) { # \dontrun{
ft_install()                 # once
ft_install(cpu_only = TRUE)  # laptop without a GPU
} # }
```
