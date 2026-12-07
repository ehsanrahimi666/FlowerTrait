# Names of reliable traits

Selects traits by their validation verdict and, optionally, by the
minimum flower size at which they stayed stable (ICC of at least 0.8
against the full-resolution value).

## Usage

``` r
ft_reliable_traits(verdict = "reliable", family = NULL, flower_px = NULL)
```

## Arguments

- verdict:

  Verdicts to include.

- family:

  Optional trait family.

- flower_px:

  Optional typical flower size in your photos (equivalent diameter
  `D_px`, pixels). Traits whose minimum size is larger, or unknown, are
  dropped.

## Value

A character vector of trait names.

## Examples

``` r
ft_reliable_traits()
#>  [1] "L_mean"            "L_sd"              "C_mean"           
#>  [4] "a_mean"            "b_mean"            "hue_deg"          
#>  [7] "vap_wp"            "dark_frac_otsu"    "petal_L"          
#> [10] "petal_a"           "petal_b"           "L_entropy"        
#> [13] "centre_dL"         "centre_dE"         "sym_bilateral"    
#> [16] "sym_rotational"    "lobe_depth"        "radius_cv"        
#> [19] "fill_circle"       "aspect"            "solidity_shape"   
#> [22] "L_median"          "L_p10"             "L_p90"            
#> [25] "L_range"           "C_p90"             "chrom_r"          
#> [28] "chrom_g"           "chrom_b"           "logchrom_rg"      
#> [31] "logchrom_bg"       "Y_mean"            "vap"              
#> [34] "L_otsu"            "darkness_cw"       "bg_dE00"          
#> [37] "colour_shannon"    "colour_simpson"    "colour_max_dE"    
#> [40] "dark_class_L"      "dominant_frac"     "dominant_L"       
#> [43] "dominant_C"        "edge_density"      "gran_D4"          
#> [46] "gran_D8"           "gran_D16"          "gran_D32"         
#> [49] "gran_D64"          "gran_total"        "gran_slope"       
#> [52] "glcm_contrast"     "glcm_homogeneity"  "glcm_correlation" 
#> [55] "pattern_fd"        "land_n_patches"    "land_contag"      
#> [58] "moran_I"           "shape_circularity" "shape_solidity"   
#> [61] "shape_aspect"      "shape_roughness"  
ft_reliable_traits(c("reliable", "use with care"), family = "pattern")
#>  [1] "L_entropy"         "centre_dL"         "centre_dE"        
#>  [4] "edge_density"      "gran_D2"           "gran_D4"          
#>  [7] "gran_D8"           "gran_D16"          "gran_D32"         
#> [10] "gran_D64"          "gran_total"        "gran_slope"       
#> [13] "gran_peak_D"       "gran_peak_prop"    "glcm_contrast"    
#> [16] "glcm_homogeneity"  "glcm_correlation"  "pattern_fd"       
#> [19] "land_n_patches"    "land_LPI"          "land_edge_density"
#> [22] "land_AI"           "land_contag"       "moran_I"          
ft_reliable_traits(flower_px = 64)
#>  [1] "L_mean"            "L_sd"              "C_mean"           
#>  [4] "a_mean"            "b_mean"            "hue_deg"          
#>  [7] "vap_wp"            "dark_frac_otsu"    "petal_L"          
#> [10] "petal_a"           "petal_b"           "L_entropy"        
#> [13] "centre_dL"         "centre_dE"         "sym_bilateral"    
#> [16] "sym_rotational"    "lobe_depth"        "radius_cv"        
#> [19] "fill_circle"       "aspect"            "solidity_shape"   
#> [22] "L_median"          "L_p10"             "L_p90"            
#> [25] "L_range"           "C_p90"             "chrom_r"          
#> [28] "chrom_g"           "chrom_b"           "logchrom_rg"      
#> [31] "logchrom_bg"       "Y_mean"            "vap"              
#> [34] "L_otsu"            "darkness_cw"       "bg_dE00"          
#> [37] "colour_shannon"    "colour_simpson"    "colour_max_dE"    
#> [40] "dark_class_L"      "dominant_frac"     "dominant_L"       
#> [43] "dominant_C"        "gran_D4"           "gran_D8"          
#> [46] "gran_D16"          "gran_D32"          "gran_total"       
#> [49] "gran_slope"        "glcm_contrast"     "glcm_homogeneity" 
#> [52] "glcm_correlation"  "land_contag"       "moran_I"          
#> [55] "shape_circularity" "shape_solidity"    "shape_aspect"     
#> [58] "shape_roughness"  
```
