# Unsupervised co-expression modules in TCGA breast cancer

Breast cancer is transcriptionally heterogeneous. Rather than predicting known subtype labels,
this project asks an **unsupervised** question: does the RNA-Seq profile alone contain internal
structure that can be interpreted biologically?

## Approach

PCA and **WGCNA** (weighted gene co-expression network analysis) over the most variable genes,
then clustering samples on module eigengene activity.

The part worth noting: instead of eyeballing which module looks interesting, **top hub genes from
every non-grey module were pushed through the Enrichr API** (`analysis/run_enrichr_api.R`) and
screened systematically before picking a pathway for visualisation.

## Result

- **brown module** — the strongest, most coherent signal, dominated by cell-cycle and mitotic processes
- **yellow module** — enriched for estrogen-response and luminal-related terms

These recover known biology (proliferation and hormone-receptor programs) without ever being given
subtype labels. The KEGG cell-cycle pathway was then painted with `pathview` to inspect the
strongest hit directly.

## Contents

```
analysis/wgcna-coexpression-modules.Rmd   full analysis
analysis/run_enrichr_api.R                systematic Enrichr screen of all modules
reports/                                  rendered HTML
figures/                                  PCA, dendrograms, module heatmaps, painted pathway
```

**Stack** — R, WGCNA, DESeq2, pathview, pheatmap, matrixStats, tidyverse, Enrichr API

## Data

`TCGA.RData` / `brca_vst.RData` / `brca_pca.RData` are not committed (~117 MB combined).
Source data: [GDC data portal](https://portal.gdc.cancer.gov/), TCGA-BRCA.

---
Coursework for BIN315 (Systems Biology / Bioinformatics), NMBU, spring 2026.
