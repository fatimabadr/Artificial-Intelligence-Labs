suppressPackageStartupMessages({
  library(class)
  library(rpart)
})
setwd("C:/Users/Fatima Badr/Documents/Artificial intelligence Labs/01- Classification")


wine_path  <- file.path("data", "winedata.csv")
heart_path <- file.path("data", "HeartDiseaseData.csv")

stopifnot(file.exists(wine_path), file.exists(heart_path))

scale_train_test <- function(X_train, X_test) {
  X_train_sc <- scale(X_train)
  X_test_sc  <- scale(
    X_test,
    center = attr(X_train_sc, "scaled:center"),
    scale  = attr(X_train_sc, "scaled:scale")
  )
  list(train = X_train_sc, test = X_test_sc)
}

report <- function(pred, truth, label) {
  cat("\n", label, "\n", sep = "")
  print(table(Predicted = pred, Actual = truth))
  cat("Accuracy:", mean(pred == truth), "\n")
}

best_cp <- function(fit) {
  fit$cptable[which.min(fit$cptable[, "xerror"]), "CP"]
}

run_knn <- function(train_df, test_df, k, label) {
  X_train <- train_df[, -1, drop = FALSE]
  y_train <- train_df$Class
  X_test  <- test_df[, -1, drop = FALSE]
  y_test  <- test_df$Class
  
  scaled <- scale_train_test(X_train, X_test)
  pred <- knn(train = scaled$train, test = scaled$test, cl = y_train, k = k)
  
  report(pred, y_test, paste0(label, " – KNN (k=", k, ")"))
  invisible(pred)
}

run_tree <- function(train_df, test_df, label) {
  fit <- rpart(Class ~ ., data = train_df, method = "class")
  
  cat("\n", label, " – Decision Tree (unpruned)\n", sep = "")
  printcp(fit)
  if (interactive()) plotcp(fit)
  
  cp <- best_cp(fit)
  pruned <- prune(fit, cp = cp)
  
  pred <- predict(pruned, newdata = test_df, type = "class")
  report(pred, test_df$Class, paste0(label, " – Decision Tree (pruned, cp=", cp, ")"))
  
  invisible(list(tree = fit, pruned = pruned, pred = pred, cp = cp))
}

# -------------------------
# Wine
# -------------------------
wine <- read.csv(wine_path, check.names = FALSE)
names(wine) <- make.names(names(wine), unique = TRUE)
names(wine)[1] <- "Class"
wine$Class <- as.factor(wine$Class)

wine_train <- wine[1:100, ]
wine_test  <- wine[101:nrow(wine), ]

run_knn(wine_train, wine_test, k = 3, label = "Wine")
run_tree(wine_train, wine_test, label = "Wine")

# -------------------------
# Heart Disease
# -------------------------
heart <- read.csv(heart_path, check.names = FALSE)
names(heart) <- make.names(names(heart), unique = TRUE)
names(heart)[1] <- "Class"
heart$Class <- as.factor(heart$Class)

heart_train <- heart[1:200, ]
heart_test  <- heart[201:nrow(heart), ]

run_knn(heart_train, heart_test, k = 3, label = "Heart")
run_tree(heart_train, heart_test, label = "Heart")

