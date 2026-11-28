# Single-Cell RNA-seq Analysis: 10x Genomics PBMC 3k (Self-Directed Exercise)

> **Project Label / Disclaimer:** This repository is a **self-directed learning exercise** reproducing the standard single-cell RNA-seq (scRNA-seq) analysis workflow on the public 10x Genomics **PBMC 3k** dataset (~2,700 peripheral blood mononuclear cells). It implements the canonical workflow in **both Python (Scanpy)** and **R (Seurat)** for educational practice, cross-ecosystem comparison, and reproducibility demonstration—not original research.

## Repository Structure

```text
.
├── python_scanpy/
│   ├── pbmc3k_scanpy_tutorial.ipynb   # Jupyter Notebook (renders inline on GitHub)
│   └── requirements.txt               # Python environment dependencies
├── r_seurat/
│   ├── pbmc3k_seurat_tutorial.Rmd     # R Markdown source (configured for github_document)
│   ├── pbmc3k_seurat_tutorial.md      # Generated after knitting (renders inline on GitHub)
│   ├── figures/                       # Generated plots linked by the .md file
│   └── install_packages.R             # R dependency installer
├── .gitignore                         # Excludes raw/processed data files (*.h5ad, *.rds, data/)
└── README.md
```

## Workflow Comparison (Scanpy vs. Seurat)

Both pipelines process the identical 10x Genomics PBMC 3k dataset and recover the same canonical immune populations, while following each ecosystem's standard defaults:

| Step | Python (`Scanpy`) | R (`Seurat v5`) |
| :--- | :--- | :--- |
| **QC Thresholds** | `200 <= genes < 2500`, `MT < 5%` | `200 < features < 2500`, `MT < 5%` |
| **Normalization** | `normalize_total(1e4)` + `log1p` | `LogNormalize` (`scale.factor = 10000`) |
| **HVG Selection** | Mean-dispersion (`seurat` flavor) | Variance-stabilizing transform (`vst`, top 2,000) |
| **Graph & Clustering** | kNN (`40` PCs) + **Leiden** (`igraph`) | SNN (`10` PCs) + **Louvain** (`res = 0.5`) |
| **Marker Testing** | Wilcoxon rank-sum (`rank_genes_groups`) | Wilcoxon rank-sum (`FindAllMarkers`) |

## Quickstart

### Option A: Run the R (Seurat) Workflow
```bash
cd r_seurat
Rscript install_packages.R
Rscript -e "rmarkdown::render('pbmc3k_seurat_tutorial.Rmd')"
```
Knitting generates `pbmc3k_seurat_tutorial.md` and `r_seurat/figures/`, which GitHub displays directly with embedded plots.

### Option B: Run the Python (Scanpy) Workflow
```bash
cd python_scanpy
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
jupyter nbconvert --to notebook --execute --inplace pbmc3k_scanpy_tutorial.ipynb
```

## Attribution
- **Dataset:** [10x Genomics Public Datasets](https://www.10xgenomics.com/datasets) (3k PBMCs from a Healthy Donor)
- **Tutorials Referenced:** [Scanpy PBMC 3k Tutorial](https://scanpy-tutorials.readthedocs.io/en/latest/pbmc3k.html) & [Satija Lab Seurat PBMC 3k Vignette](https://satijalab.org/seurat/articles/pbmc3k_tutorial)
