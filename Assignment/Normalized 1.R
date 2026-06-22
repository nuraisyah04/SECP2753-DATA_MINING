# Suppose your imported dataset is called 'liver'

# Load libraries
library(gridExtra)
library(grid)
# Columns to normalize
columns_to_normalize <- c('mcv', 'alkphos', 'sgpt', 'sgot', 'gammagt')

# Custom Min-Max normalization function
custom_min_max_norm <- function(x, new_min, new_max) {
  ((x - min(x)) / (max(x) - min(x))) * (new_max - new_min) + new_min
}

# Create a copy of your dataset
liver_normalized <- liver  # make sure 'liver' is your dataset name

# Apply custom normalization (example: new range = [0, 1])
for (col in columns_to_normalize) {
  liver_normalized[[col]] <- custom_min_max_norm(liver[[col]], new_min = 0, new_max = 1)
}

# View normalized data
head(liver_normalized)


# Take 5 samples
sample_normalized <- head(liver_normalized, 5)

# View it nicely
print(sample_normalized)

# Create a pretty table
knitr::kable(sample_normalized, format = "simple")


# Create a styled table
table_plot <- tableGrob(sample_normalized, rows = NULL, theme = ttheme_default(
  core = list(fg_params = list(fontface = "bold", fontsize = 10)),
  colhead = list(fg_params = list(fontface = "bold", fontsize = 12, col = "white"), bg_params = list(fill = "darkblue"))
))

# Plot it
grid.newpage()
grid.draw(table_plot)

