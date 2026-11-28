# Install CRAN packages required for the Seurat PBMC 3k tutorial
pkgs <- c("Seurat", "dplyr", "ggplot2", "patchwork", "rmarkdown", "knitr")
to_install <- pkgs[!pkgs %in% rownames(installed.packages())]

if (length(to_install) > 0) {
  install.packages(to_install)
}

# Optional: speeds up FindAllMarkers() significantly in Seurat v5
# if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
# remotes::install_github("immunogenomics/presto")
