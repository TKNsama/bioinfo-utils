# bioinfo-utils

Shared bioinformatics utility functions for plant genomics research.
Maintained by Kenan Tan (IPK Gatersleben).

## Structure

```
bioinfo-utils/
├── R/                  # Reusable R functions
│   ├── diff_gene_list.R        # Extract DEGs from DESeq2 results
│   ├── generate_volcano_plot.R # Base-R volcano plots
│   ├── get_GO_enrich.R         # GO enrichment + dotplot/barplot
│   ├── All_DEGs_id.R           # Collect unique DEGs across comparisons
│   ├── convert_genes.R         # Map species genes to Arabidopsis orthologs
│   └── pca_plot.R              # Generalized PCA ggplot2 function
├── bash/               # Reusable Bash scripts
│   └── get_seq.sh              # Extract sequences from FASTA by ID list
└── README.md
```

## Usage

### R functions

Source individual functions as needed:

```r
source("~/Code/github.com/TKNsama/bioinfo-utils/R/diff_gene_list.R")
source("~/Code/github.com/TKNsama/bioinfo-utils/R/generate_volcano_plot.R")
source("~/Code/github.com/TKNsama/bioinfo-utils/R/get_GO_enrich.R")
```

### Environment variables for path configuration

| Variable | Default | Used by |
|---|---|---|
| `DEGS_DIR` | `DEGs` | diff_gene_list, get_GO_enrich |
| `GO_DIR` | `GO` | get_GO_enrich |
| `VOLCANO_DIR` | `volcano_plot` | generate_volcano_plot |
| `ORTHOFINDER_DATA` | `data/Orthogroups.tsv` | convert_genes |
| `BASE_DIR` | `/filer-5/agruppen/PBP/tan` | (used by pipeline scripts in other repos) |

### Dependencies

**R packages:** DESeq2, tidyverse, clusterProfiler, RColorBrewer

**Command-line tools:** seqkit

## Related repositories

- [Bash](https://github.com/TKNsama/Bash) — HPC pipeline scripts (WGS, GWAS, RNA-seq, DAP-seq)
- [Barley_Pangenome_Family](https://github.com/TKNsama/Barley_Pangenome_Family) — Pan-genome gene family pipeline
- [R](https://github.com/TKNsama/R) — Standalone R analysis scripts (BLUE, GWAS, Haplotype, RNA-Seq)
- [Structural_alignment](https://github.com/TKNsama/Structural_alignment) — Protein structural alignment and UMAP
- [Poa_evolution](https://github.com/TKNsama/Poa_evolution) — Poaceae gene family evolution pipeline
