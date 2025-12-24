# Deep Learning with MNIST Dataset

## Overview
This project demonstrates the implementation of deep learning models for handwritten digit recognition using the MNIST dataset. It includes both a simple feedforward neural network and a convolutional neural network (CNN) built with TensorFlow and Keras. The notebook explores data preprocessing, model training, evaluation, and visualization of results, making it an excellent showcase of fundamental deep learning concepts.

## Features
- **Data Loading and Preprocessing**: Loading the MNIST dataset and normalizing pixel values.
- **Data Visualization**: Displaying sample images from the dataset.
- **Simple Neural Network**: Building and training a basic feedforward network with dense layers and dropout.
- **Convolutional Neural Network**: Implementing a CNN with convolutional and pooling layers for improved performance.
- **Model Evaluation**: Assessing model performance with accuracy, loss, classification reports, and confusion matrices.
- **Error Analysis**: Visualizing misclassified examples to understand model limitations.

## Technologies Used
- **Python**: Programming language
- **TensorFlow/Keras**: Deep learning framework
- **NumPy**: Numerical computing
- **Matplotlib**: Data visualization
- **Seaborn**: Statistical data visualization
- **Scikit-learn**: Machine learning utilities (for metrics)

## Installation
To run this notebook, ensure you have the following dependencies installed:

```bash
pip install tensorflow matplotlib numpy seaborn scikit-learn
```

Additionally, Jupyter Notebook or JupyterLab is required to execute the notebook.

## Usage
1. Clone or download the repository.
2. Navigate to the `03 - Deep_learning` folder.
3. Open `Deep_learning.ipynb` in Jupyter Notebook or JupyterLab.
4. Run the cells sequentially to load data, build models, train, and evaluate.

### Key Steps in the Notebook:
- Import necessary libraries.
- Load and normalize MNIST data.
- Visualize sample images.
- Build and train a simple neural network (6 epochs).
- Plot training loss over epochs.
- Evaluate on test data and generate classification report and confusion matrix.
- Analyze incorrect predictions.
- Reshape data for CNN input.
- Build and train a convolutional neural network (6 epochs).
- Evaluate the CNN model.

## Results
- **Simple NN**: Achieves high accuracy on MNIST, with detailed metrics and visualizations.
- **CNN**: Typically outperforms the simple NN due to convolutional layers capturing spatial features.
- Visualizations include loss curves, confusion matrices, and examples of misclassifications.

## Author
Fatima Badr

