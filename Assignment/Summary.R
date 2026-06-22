# Define target columns
columns_to_summarize <- c('mcv', 'alkphos', 'sgpt', 'sgot', 'gammagt', 'drinks')

# Subset the data
selected_data <- liver[columns_to_summarize]

# Generate summary
stats_summary <- data.frame(
  Min = sapply(selected_data, min),
  Max = sapply(selected_data, max),
  Mean = sapply(selected_data, mean)
)

print(stats_summary)

