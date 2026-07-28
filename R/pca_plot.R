# Generalized PCA plot function
# Creates a publication-quality PCA scatterplot using ggplot2
#
# Dependencies: tidyverse, RColorBrewer
# Usage:
#   pca_plot(df, x = "PC1", y = "PC2",
#            color_col = "tissue", shape_col = "stage", fill_col = "genotype",
#            palette = "Set1", fill_values = c("bs1" = "grey", "WT" = "white"),
#            shape_values = c("W2.5" = 21, "W3" = 22, "W3.5" = 23),
#            title = "PCA plot")

pca_plot <- function(df,
                     x = "PC1", y = "PC2",
                     color_col = NULL, shape_col = NULL, fill_col = NULL,
                     palette = "Set1",
                     fill_values = NULL, shape_values = NULL,
                     title = "PCA plot",
                     point_size = 4, stroke = 1.5,
                     base_size = 15) {

  p <- ggplot(df, mapping = aes_string(x = x, y = y))

  # Build aesthetics
  if (!is.null(color_col)) p <- p + aes_string(color = color_col)
  if (!is.null(shape_col)) p <- p + aes_string(shape = shape_col)
  if (!is.null(fill_col))  p <- p + aes_string(fill = fill_col)

  p <- p + geom_point(size = point_size, stroke = stroke)

  if (!is.null(palette) && !is.null(color_col))
    p <- p + scale_color_brewer(palette = palette)

  if (!is.null(fill_values))
    p <- p + scale_fill_manual(values = fill_values)

  if (!is.null(shape_values))
    p <- p + scale_shape_manual(values = shape_values)

  p <- p +
    labs(title = title,
         x = paste("Principal Component 1"),
         y = paste("Principal Component 2")) +
    theme_bw(base_size = base_size, base_rect_size = 1) +
    theme(legend.position = "right",
          legend.title = element_text(size = 12),
          legend.text = element_text(size = 10))

  return(p)
}
