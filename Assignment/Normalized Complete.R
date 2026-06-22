# Load required libraries
library(gridExtra)
library(grid)

# Define columns to normalize
columns_to_normalize <- c('mcv', 'alkphos', 'sgpt', 'sgot', 'gammagt')

# Custom Min-Max normalization function
custom_min_max_norm <- function(x, new_min, new_max) {
  ((x - min(x)) / (max(x) - min(x))) * (1.0 - 0.0) + 0.0
}

# Copy dataset (replace 'liver' with your actual data frame if different)
liver_normalized <- liver

# Apply normalization
for (col in columns_to_normalize) {
  liver_normalized[[col]] <- custom_min_max_norm(liver[[col]], new_min = 0, new_max = 1)
}

# Get first 5 rows from both datasets for comparison
sample_original <- head(liver[columns_to_normalize], 5)
sample_normalized <- head(liver_normalized[columns_to_normalize], 5)

# Create table plots
table_before <- tableGrob(sample_original, rows = NULL, theme = ttheme_default(
  core = list(fg_params = list(fontsize = 10)),
  colhead = list(fg_params = list(fontface = "bold", fontsize = 12, col = "white"), bg_params = list(fill = "darkred"))
))

table_after <- tableGrob(sample_normalized, rows = NULL, theme = ttheme_default(
  core = list(fg_params = list(fontface = "bold", fontsize = 10)),
  colhead = list(fg_params = list(fontface = "bold", fontsize = 12, col = "white"), bg_params = list(fill = "darkgreen"))
))

# Add titles above each table
title_before <- textGrob("Before Normalization", gp = gpar(fontsize = 14, fontface = "bold"))
title_after <- textGrob("After Normalization", gp = gpar(fontsize = 14, fontface = "bold"))

# Combine titles and tables
before_combined <- gTree(children = gList(title_before, table_before), vp = viewport(layout.pos.row = 1))
after_combined <- gTree(children = gList(title_after, table_after), vp = viewport(layout.pos.row = 1))

# Arrange side by side
grid.newpage()
grid.arrange(
  arrangeGrob(title_before, table_before, ncol = 1),
  arrangeGrob(title_after, table_after, ncol = 1),
  ncol = 2
)

#summary of whole attribute
summary(liver_normalized[columns_to_normalize])

#whole dataset normalized
write.csv(liver_normalized, "liver_normalized.csv", row.names = FALSE)

