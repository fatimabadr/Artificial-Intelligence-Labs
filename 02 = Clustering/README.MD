# Clustering Lab: K-means and Hierarchical Clustering

## Overview
This project explores unsupervised learning through clustering analysis on the Seeds dataset. It implements K-means and Hierarchical clustering algorithms, evaluates cluster quality using Weighted Kappa against ground-truth labels, and visualizes results. The analysis demonstrates how different clustering approaches perform on real data and provides insights into optimal cluster numbers and linkage methods.

## Features
- **K-means Clustering**: Testing different numbers of clusters (K=2 to 10) and evaluating performance.
- **Hierarchical Clustering**: Implementation with single, complete, and average linkage methods.
- **Cluster Evaluation**: Custom Weighted Kappa metric to measure agreement between clusters and true labels.
- **Data Visualization**: Scatter plots of clusters, dendrograms, and performance plots.
- **Comparative Analysis**: Side-by-side comparison of clustering methods and their effectiveness.

## Technologies Used
- **R**: Programming language for statistical computing
- **Base R**: Built-in functions for kmeans, hclust, dist, and plotting
- **Custom Function**: WK_R.R for Weighted Kappa calculation

## Installation
R is required. No additional packages need to be installed as the script uses base R functions.

## Usage
1. Navigate to the `02 = Clustering` folder.
2. Ensure the data files (`seeds_dataset.csv` and `seeds_real.csv`) are in the `data/` subdirectory.
3. Run the script from R or RStudio:

```r
source("src/Clustering-lab (1).R")
```

The script will:
- Load and preprocess the Seeds dataset.
- Perform K-means clustering for K=2 to 10 and compute Weighted Kappa.
- Generate plots showing Weighted Kappa vs. K.
- Perform hierarchical clustering with different linkage methods.
- Create dendrograms and scatter plots for K=3 clusters.

## Datasets
- **Seeds Dataset** (`seeds_dataset.csv`): Numerical features describing wheat kernels.
- **Seeds Real Labels** (`seeds_real.csv`): Ground-truth class labels for evaluation.

## Results
- **K-means Evaluation**: Table and plot of Weighted Kappa scores across different K values.
- **Hierarchical Clustering**: Dendrograms for single, complete, and average linkage.
- **Visualization**: Scatter plots showing cluster assignments on the first two features for K=3.
- Identifies optimal clustering parameters based on agreement with true labels.

## Project Structure
```
.
├── data/
│   ├── seeds_dataset.csv
│   └── seeds_real.csv
└── src/
    ├── Clustering-lab.R
    └── WK_R.R
```

## Author
Fatima Badr


---

