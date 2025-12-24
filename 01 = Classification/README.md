# Classification Lab: KNN and Decision Trees

## Overview
This project implements and compares two supervised classification algorithms—K-Nearest Neighbors (KNN) and Decision Trees—in R. It applies these methods to two real-world datasets: wine cultivar classification (multiclass) and heart disease prediction (binary). The analysis includes data preprocessing, model training, evaluation, and performance comparison, demonstrating practical machine learning techniques for classification tasks.

## Features
- **Data Preprocessing**: Feature scaling and data splitting for training and testing.
- **K-Nearest Neighbors**: Implementation with optimal k selection and distance-based classification.
- **Decision Trees**: Model building with pruning and complexity parameter tuning using cross-validation.
- **Model Evaluation**: Accuracy calculation and confusion matrix analysis.
- **Comparative Analysis**: Performance comparison between KNN and Decision Trees on different datasets.

## Technologies Used
- **R**: Programming language for statistical computing
- **class**: Package for KNN implementation
- **rpart**: Package for recursive partitioning and decision trees

## Installation
Ensure R is installed on your system. Install the required packages using:

```r
install.packages(c("class", "rpart"))
```

## Usage
1. Navigate to the `01 = Classification` folder.
2. Ensure the data files (`winedata.csv` and `HeartDiseaseData.csv`) are in the `data/` subdirectory.
3. Run the script from R or RStudio:

```r
source("src/Classification.R")
```

The script will:
- Load and preprocess the datasets.
- Train KNN models with k=3.
- Train and prune Decision Tree models.
- Output accuracy and confusion matrices for each model and dataset.

## Datasets
- **Wine Dataset** (`winedata.csv`): Chemical analysis of wines from three cultivars (multiclass classification).
- **Heart Disease Dataset** (`HeartDiseaseData.csv`): Medical attributes for heart disease prediction (binary classification).

## Results
- **Wine Classification**: Compares KNN and Decision Tree performance on multiclass wine type prediction.
- **Heart Disease Prediction**: Evaluates models on binary classification of heart disease presence.
- Outputs include accuracy scores and detailed confusion matrices for model comparison.

## Project Structure
```
.
├── data/
│   ├── winedata.csv
│   └── HeartDiseaseData.csv
└── src/
    └── Classification.R
```

## Author
Fatima Badr

## Outputs

For each dataset and each classification method, the script prints:

- A confusion matrix
- Classification accuracy (fraction of correctly classified test instances)

## Implementation Notes

### KNN
- Feature scaling is performed using the training set mean and standard deviation
- The same scaling parameters are applied to the test set

### Decision Trees
- Tree pruning uses the CP value that minimizes cross-validated error (`xerror`) from the `cptable`
- `plotcp()` is shown only in interactive sessions to avoid issues in non-interactive environments


