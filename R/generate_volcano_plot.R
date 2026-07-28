# Volcano plot generation function
# Generates a base-R volcano plot (log2FC vs -log10 padj)
#
# Dependencies: base R graphics
# Usage: generate_volcano_plot(df = res_df, filename = "WT_vs_mutant")

generate_volcano_plot <- function(df, filename) {
  output_dir <- Sys.getenv("VOLCANO_DIR", unset = "volcano_plot")
  if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

  df <- as.data.frame(df)
  x_1 <- df$log2FoldChange
  y_1 <- -log10(df$padj)

  # Set colors based on significance
  color <- ifelse(x_1 > 1 & y_1 > -log10(0.05), "red",
                  ifelse(x_1 < -1 & y_1 > -log10(0.05), "blue", "gray"))

  # Generate volcano plot
  png(filename = file.path(output_dir, paste0(filename, ".jpg")),
      width = 2400, height = 1800, res = 300)
  plot(x_1, y_1, pch = 20, col = color,
       main = paste(filename, "Volcano Plot"),
       xlab = "log2FC", ylab = "-log10 Padj")
  dev.off()
}
