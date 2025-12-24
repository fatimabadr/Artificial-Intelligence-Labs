suppressPackageStartupMessages({})

# If run from inside src/, move up to project root
if (basename(getwd()) == "src") setwd("..")

# Helpers + data (repo-relative)
source(file.path("src", "WK_R.R"))

seeds_real <- read.csv(file.path("data", "seeds_real.csv"), sep = ",")
seeds_data <- read.csv(file.path("data", "seeds_dataset.csv"), sep = ",")

# Keep labels aligned after removing rows with missing values
keep <- complete.cases(seeds_data)
seeds_data <- seeds_data[keep, , drop = FALSE]
seeds_real <- seeds_real[keep, , drop = FALSE]

plot(seeds_data)

# -------------------------
# K-means: Weighted Kappa vs K
# -------------------------
WK_kmeans <- c()
K_values <- 2:10

for (k in K_values) {
  set.seed(42)
  fit <- kmeans(seeds_data, centers = k)
  groups <- fit$cluster
  wk <- WK_R(groups, seeds_real$Real)
  WK_kmeans <- c(WK_kmeans, wk)
}

print(data.frame(k = K_values, Weightedkappa = WK_kmeans))

plot(
  K_values, WK_kmeans, type = "b", pch = 19,
  xlab = "Number of Clusters (K)",
  ylab = "Weighted Kappa",
  main = "K-means Clustering: Weighted Kappa vs K"
)

# -------------------------
# Hierarchical clustering: single/complete/average
# -------------------------
methods <- c("single", "complete", "average")
WK_hclust <- c()

d <- dist(seeds_data, method = "euclidean")

for (m in methods) {
  fit <- hclust(d, method = m)
  groups <- cutree(fit, k = 3)
  wk <- WK_R(groups, seeds_real$Real)
  WK_hclust <- c(WK_hclust, wk)
}

par(mfrow = c(1, 3))
for (m in methods) {
  fit <- hclust(d, method = m)
  plot(fit, main = paste("Hierarchical -", m))
  rect.hclust(fit, k = 3)
}
par(mfrow = c(1, 1))

# -------------------------
# Scatter plots for K=3
# -------------------------
fit_k3 <- kmeans(seeds_data, centers = 3)
plot(
  seeds_data[, 1], seeds_data[, 2],
  col = fit_k3$cluster,
  main = "K-means Clustering (K=3)",
  xlab = "Feature 1", ylab = "Feature 2", pch = 19
)

fit_avg <- hclust(d, method = "average")
groups_avg <- cutree(fit_avg, k = 3)
plot(
  seeds_data[, 1], seeds_data[, 2],
  col = groups_avg,
  main = "Hierarchical Clustering (Average Linkage)",
  xlab = "Feature 1", ylab = "Feature 2", pch = 19
)

fit_single <- hclust(d, method = "single")
groups_single <- cutree(fit_single, k = 3)
plot(
  seeds_data[, 1], seeds_data[, 2],
  col = groups_single,
  main = "Hierarchical Clustering (Single Linkage)",
  xlab = "Feature 1", ylab = "Feature 2", pch = 19
)

fit_complete <- hclust(d, method = "complete")
groups_complete <- cutree(fit_complete, k = 3)
plot(
  seeds_data[, 1], seeds_data[, 2],
  col = groups_complete,
  main = "Hierarchical Clustering (Complete Linkage)",
  xlab = "Feature 1", ylab = "Feature 2", pch = 19
)

# -------------------------
# Summary table
# -------------------------
WK_results <- data.frame(
  Method = c(paste0("Kmeans_K=", K_values), methods),
  WeightedKappa = c(WK_kmeans, WK_hclust)
)

print(WK_results)
