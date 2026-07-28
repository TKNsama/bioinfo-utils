# Differential gene extraction function
# Extracts up/down/all DEGs from a DESeq2 results object
#
# Dependencies: DESeq2
# Usage: diff_gene_list(logfc = 1, comparison = c("condition","WT","mutant"), name = "WT_vs_mutant", p_adj = 0.05)
# Note: Assumes a DESeq2 object named 'dds' exists in the calling environment.
#       Results are written to a 'DEGs/' subdirectory.

diff_gene_list <- function(logfc, comparison, name, p_adj = 0.05) {
  output_dir <- Sys.getenv("DEGS_DIR", unset = "DEGs")
  if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

  res <- results(dds, contrast = c("condition", comparison))
  diff <- subset(res, padj < p_adj & abs(log2FoldChange) > logfc)
  diff_up <- subset(diff, log2FoldChange > logfc)
  diff_down <- subset(diff, log2FoldChange < -logfc)

  # Save results
  write.csv(diff, file = file.path(output_dir, paste0(name, "_all.csv")))
  write.csv(diff_up, file = file.path(output_dir, paste0(name, "_up.csv")))
  write.csv(diff_down, file = file.path(output_dir, paste0(name, "_down.csv")))
}
