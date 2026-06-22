# Load the data
#liver <- liver.xlsx

# Round Drinks values
liver$Drinks_Rounded <- ifelse(liver$drinks >= 7, "7+", as.character(round(liver$drinks)))

# Count the frequency
drinks_freq_table <- table(liver$Drinks_Rounded)

# Create the bar chart
barplot(drinks_freq_table,
        main = "Bar Chart of Drinks Frequency",
        xlab = "Number of Drinks (Rounded)",
        ylab = "Frequency",
        col = "lightblue",
        border = "blue")

# Create Gammagt Ranges
liver$Gammagt_Range <- cut(liver$gammagt,
                           breaks = c(0, 20, 40, 60, 80, 100, Inf),
                           labels = c("0–20", "21–40", "41–60", "61–80", "81–100", ">100"),
                           right = TRUE)

# Count frequency
gammagt_freq_table <- table(liver$Gammagt_Range)

# Create the bar chart
barplot(gammagt_freq_table,
        main = "Bar Chart of Gammagt Level Distribution",
        xlab = "Gammagt Range (U/L)",
        ylab = "Frequency",
        col = "orange",
        border = "red")

# Select important numeric columns
biomarkers <- liver[, c("mcv", "alkphos", "sgpt", "sgot", "gammagt", "drinks")]

# Calculate correlation matrix
cor_matrix <- cor(biomarkers, use = "complete.obs")

# Set up color palette (blue-white-red)
color_palette <- colorRampPalette(c("blue", "white", "red"))(100)

# Plot the heatmap
image(1:ncol(cor_matrix), 1:nrow(cor_matrix), t(cor_matrix)[, nrow(cor_matrix):1],
      col = color_palette,
      axes = FALSE,
      xlab = "", ylab = "",
      main = "Correlation Heatmap of Liver Biomarkers")

# Add gridlines
abline(h = 0.5:(nrow(cor_matrix)+0.5), v = 0.5:(ncol(cor_matrix)+0.5), col = "grey")

# Add axis labels
axis(1, at = 1:ncol(cor_matrix), labels = colnames(cor_matrix))
axis(2, at = 1:nrow(cor_matrix), labels = rev(rownames(cor_matrix)))

# Add correlation coefficients on top of the heatmap
for (i in 1:ncol(cor_matrix)) {
  for (j in 1:nrow(cor_matrix)) {
    text(i, nrow(cor_matrix) - j + 1, round(cor_matrix[j, i], 2), cex = 0.8)
  }
}

