# FlowerTrait: flower traits from field photographs

FlowerTrait measures colour, pattern, symmetry and shape traits of
flowers in field photographs. This vignette runs without Python: it uses
the example photographs shipped with the package, the outlines produced
by the back end and the validation data.

``` r

library(FlowerTrait)
ex <- ft_example_photos()
ex[, c("photo_id", "species", "country", "license", "rights_holder")]
#>        photo_id              species country
#> 1 5154709606_01       Papaver rhoeas      ES
#> 2 1898787192_01     Gorteria diffusa      ZA
#> 3 3061617060_01     Clarkia gracilis      US
#> 4 4028987045_01    Anemone coronaria      TR
#> 5 5936252722_01 Thysanotus tuberosus      AU
#> 6 4891952326_01 Cochlospermum regium      BR
#> 7 4153900614_01 Calochortus amabilis      US
#> 8 3872879353_01     Trifolium repens      TR
#>                                       license                 rights_holder
#> 1 http://creativecommons.org/licenses/by/4.0/                        frangp
#> 2 http://creativecommons.org/licenses/by/4.0/                 Cheng-Tao Lin
#> 3 http://creativecommons.org/licenses/by/4.0/                          Alex
#> 4 http://creativecommons.org/licenses/by/4.0/                  tylototriton
#> 5 http://creativecommons.org/licenses/by/4.0/              Rosalie Lawrence
#> 6 http://creativecommons.org/licenses/by/4.0/ Thomaz Ricardo Favreto Sinani
#> 7 http://creativecommons.org/licenses/by/4.0/           Alexander Wentworth
#> 8 http://creativecommons.org/licenses/by/4.0/                       Tursaka
```

## Outlines and core traits in R

The back end finds the main flower, crops it and outlines it with SAM
2.1. The crops and outlines of the example photographs are included, so
the core traits can be computed in R alone.

``` r

op <- par(mfrow = c(1, 4))
for (i in 1:4) ft_plot_outline(ex$crop[i], ex$mask[i], main = ex$species[i])
```

![](FlowerTrait_files/figure-html/unnamed-chunk-2-1.png)

``` r

par(op)
tr <- ft_traits(ex$crop, ex$mask)
tr[, c("photo_id", "L_mean", "C_mean", "colour_name", "centre_dL", "petal_n", "sym_rotational")]
#>        photo_id   L_mean   C_mean colour_name  centre_dL petal_n sym_rotational
#> 1 5154709606_01 48.98587 77.83579         red -22.570085       3      0.8668892
#> 2 1898787192_01 66.28899 79.66278      orange -12.905100      13      0.8080879
#> 3 3061617060_01 65.77912 46.58992      purple   6.600605       3      0.7300020
#> 4 4028987045_01 67.77125 47.20381      purple -19.874476       6      0.6994812
#> 5 5936252722_01 44.95390 54.18482      purple  -3.858771       3      0.8504350
#> 6 4891952326_01 69.67806 62.92622      yellow  -7.120215       5      0.7541564
#> 7 4153900614_01 71.90469 72.95494      yellow  -3.399247       5      0.6629170
#> 8 3872879353_01 55.42332 33.31873       green  11.684864       4      0.5975610
```

`colour_name` names the colour of the petal periphery. `centre_dL` is
the lightness of the centre minus that of the petals (negative for a
dark centre), and `petal_n`, `lobe_depth` and `sym_rotational` describe
the outline seen face-on.

``` r

ft_plot_symmetry(ex$crop[2], ex$mask[2])
```

![](FlowerTrait_files/figure-html/unnamed-chunk-3-1.png)

## Decisions of the photo filter

[`ft_example_results()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_example_results.md)
holds the back-end output for the example photographs. The default rule
keeps photographs with a good outline that the photo filter rates as
usable (an open flower, entirely visible and sharp).

``` r

res <- ft_example_results()
summary(res)
#>              reason  kept n share
#> 1         face view  TRUE 6 0.750
#> 2         side view  TRUE 1 0.125
#> 3 outline failed QC FALSE 1 0.125
res[, c("photo_id", "species", "keep", "reason", "p_usable", "p_face_view")]
#> <ft_results> 8 photos, 7 kept (rule: default)
#>       photo_id              species  keep            reason
#>  5154709606_01       Papaver rhoeas  TRUE         face view
#>  1898787192_01     Gorteria diffusa  TRUE         face view
#>  3061617060_01     Clarkia gracilis  TRUE         face view
#>  4028987045_01    Anemone coronaria  TRUE         face view
#>  5936252722_01 Thysanotus tuberosus  TRUE         face view
#>  4891952326_01 Cochlospermum regium  TRUE         face view
#>  4153900614_01 Calochortus amabilis  TRUE         side view
#>  3872879353_01     Trifolium repens FALSE outline failed QC
```

``` r

ft_contact_sheet(res, ncol = 4)
```

![](FlowerTrait_files/figure-html/unnamed-chunk-5-1.png)

## How far can each trait be trusted?

``` r

table(ft_catalogue$family, ft_catalogue$verdict)
#>           
#>            not reliable reliable see ft_reference use with care
#>   colour              3       33                2             5
#>   pattern             2       18                0             6
#>   shape               0        8                0             0
#>   symmetry            0        3                0             1
ft_trait_info(c("L_mean", "C_mean", "hue_deg", "centre_dL", "petal_n", "sym_rotational"))
#>            trait   family       verdict            reason icc_default
#> 1         L_mean   colour      reliable                     0.8318532
#> 2         C_mean   colour      reliable                     0.9459091
#> 3        hue_deg   colour      reliable                     0.9133822
#> 4      centre_dL  pattern      reliable                     0.6185185
#> 5        petal_n symmetry use with care low repeatability   0.5858628
#> 6 sym_rotational symmetry      reliable                     0.6133223
#>   inv_photometric_min min_D_px  computed_by
#> 1           0.9147529       32 R and Python
#> 2           0.9844420       32 R and Python
#> 3           0.8449281       32 R and Python
#> 4           0.9940543       32 R and Python
#> 5           1.0000000       32 R and Python
#> 6           1.0000000       32 R and Python
#>                                                                                                                   description
#> 1                                                                          Mean CIELAB lightness L* of flower pixels (0-100).
#> 2                                                                                Mean CIELAB chroma C*ab = sqrt(a*^2 + b*^2).
#> 3                                                                     Chroma-weighted circular mean hue angle h_ab (degrees).
#> 4        L* of the flower centre (relative radius < 0.3) minus L* of the petal periphery; negative values mean a dark centre.
#> 5 Dominant harmonic (3-24) of the outline radius function: number of petals, lobes or ray florets; meaningful for face views.
#> 6                                    IoU between the working outline and a copy rotated by one petal (360 / petal_n degrees).
```

Repeatability can be estimated for any table with several photographs
per observation:

``` r

v <- ft_filter(ft_validation, "default")
r <- ft_repeatability(v[v$keep, ], traits = c("L_mean", "C_mean", "petal_L", "centre_dL", "sym_bilateral"),
                      boot = 50)
ft_plot_repeatability(r)
```

![](FlowerTrait_files/figure-html/unnamed-chunk-7-1.png)

## Photo colour against reflectance spectra

`ft_reference` compares, for each validation species, the median petal
colour of its photographs with the colour computed from published
reflectance spectra with
[`ft_spectra_to_lab()`](https://ehsanrahimi666.github.io/FlowerTrait/reference/ft_spectra_to_lab.md).

``` r

rf <- ft_reference[!is.na(ft_reference$photo_L), ]
op <- par(mfrow = c(1, 3), mar = c(4, 4, 2, 1))
plot(rf$ref_L, rf$photo_L, xlab = "L* (spectra)", ylab = "L* (photos)", pch = 19, col = "#4A6FA5")
abline(0, 1, lty = 2)
plot(rf$ref_a, rf$photo_a, xlab = "a* (spectra)", ylab = "a* (photos)", pch = 19, col = "#C0504D")
abline(0, 1, lty = 2)
plot(rf$ref_b, rf$photo_b, xlab = "b* (spectra)", ylab = "b* (photos)", pch = 19, col = "#E8A317")
abline(0, 1, lty = 2)
```

![](FlowerTrait_files/figure-html/unnamed-chunk-8-1.png)

``` r

par(op)
table(spectra = rf$ref_name, photos = rf$photo_name)
#>         photos
#> spectra  blue green orange pink purple red white yellow
#>   black     1     0      0    0      1   0     0      0
#>   blue      3     0      0    0      4   0     0      0
#>   brown     1     0      0    0      0   1     1      3
#>   green     0     0      0    0      0   0     1      1
#>   grey      1     1      0    1      1   0     2      0
#>   orange    0     0      3    0      0   1     0      3
#>   pink      0     0      1    1      2   0     1      0
#>   purple    0     0      0    0      8   0     0      0
#>   red       0     0      0    1      0   3     0      1
#>   white     0     0      0    0      0   0     9      1
#>   yellow    0     0      0    1      0   0     0     10
```

Photographs rank the species much as the spectra do, especially for
*b*\* and chroma, but petals look lighter in photographs than in spectra
(most points lie above the 1:1 line for *L*\*), because cameras expose
each scene to look bright. Compare photographs with each other rather
than with spectra, and use spectra or calibrated photographs for
absolute colour or pollinator vision.

## A complete analysis with the back end

``` r

ft_install()                                   # once
ft_use_backend()                               # each session
ph <- ft_gbif_photos("Papaver rhoeas", n = 200, country = c("DE", "FR"))
ph <- ft_download_photos(ph, dir = "PATH_TO_PHOTO_FOLDER")
res <- ft_process(ph, out_dir = "PATH_TO_OUTPUT_FOLDER")
face <- res[res$keep & res$view %in% "face", ]
ft_summarise(face, by = "country", traits = ft_reliable_traits())
ft_plot_colours(res, group = "country")
writeLines(ft_attribution(ph), "attribution.txt")
```
