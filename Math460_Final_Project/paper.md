---
title: "Predicting Wine Quality from Chemical Measurements: A Comparison of Classification Models in SAS Enterprise Miner and Python"
author: "Carter Deslauriers"
subtitle: "Math 460 Final Project"
---

# Abstract

Wine quality is usually judged by expert tasters, which is slow and subjective. This paper asks whether a wine's quality can be predicted from routine lab measurements instead. Using 5,320 red and white Portuguese "Vinho Verde" wines from the UCI Machine Learning Repository, we predict whether a wine is *good* (a taster score of 6 or higher, 62.6% of wines) or *not good* from eleven chemical measurements and the wine type. We build and tune seven types of models (decision tree, random forest, AdaBoost, gradient boosting, logistic regression and LASSO, K-nearest neighbors and neural networks) in both SAS Enterprise Miner and Python (scikit-learn), using the same cleaned data and the same 70/30 train/validation split. In Python, the tuned random forest is the best model, with a validation accuracy of 77.3% and an AUC of 0.830, compared with 62.7% for a model that always predicts "good". Tuning improved most models by 1 to 4 percentage points, the most for the decision tree. Alcohol content and volatile acidity were the most important variables in every method. [[SAS: add one sentence with the best SAS model and its accuracy.]]

# 1. Introduction

## 1.1 Machine learning

Machine learning is the study of computer methods that learn patterns from data instead of following rules written by hand. A model is shown many examples and adjusts itself so that it can make predictions about new examples it has never seen.

There are two main kinds of machine learning. In **supervised learning**, every example in the training data comes with the correct answer, called the *target* or *label*. The model learns the relationship between the inputs and the target, and is then used to predict the target for new cases. In **unsupervised learning**, there is no target: the goal is to find structure in the data, for example groups of similar customers (clustering) or a smaller set of variables that summarizes many (principal component analysis).

Supervised learning has two main types of problems. In **classification**, the target is a category, such as "spam or not spam" or "good or not good". In **regression**, the target is a number, such as a house price or a temperature.

Supervised learning is important because many real decisions depend on predicting an outcome before it is known. Banks predict whether a loan applicant will default, hospitals predict which patients are at risk of readmission, email services filter spam, and retailers predict which customers will leave. In each case, a model trained on past examples helps people act earlier and more consistently.

## 1.2 Our problem

The quality of a wine is normally rated by trained tasters. Tasting is slow, costly, and depends on the person. Lab measurements such as alcohol content, acidity and sulfur dioxide are cheap and objective. **Our goal is to predict whether a wine is good (taster score of 6 or more out of 10) or not good (5 or less) from its chemical measurements.** A model like this could help a winery check a batch quickly, decide which wines to send for expert tasting, or understand which chemical properties go with better ratings.

## 1.3 Summary of this paper

We cleaned the Wine Quality data (removing duplicate rows and creating the binary target), split it 70/30 into training and validation sets, and built seven types of models in SAS Enterprise Miner and in Python. In each tool we tuned the main hyperparameters of every model, and in SAS we also tested five variable selection methods. We compared the models on validation accuracy, sensitivity, specificity, ROC curves and lift. The random forest was the best model in Python (77.3% accuracy, AUC 0.830). [[SAS: best SAS model and accuracy.]] Alcohol and volatile acidity were the most important variables in all methods.

# 2. Predictive Modeling Explained

## 2.1 The process

Building a predictive model has three main steps.

1. **Data partition.** The data is split into a *training* set and a *validation* set (sometimes also a *test* set). We use 70% for training and 30% for validation.
2. **Training.** Each model learns its parameters from the training set only.
3. **Validation.** The trained model predicts the target for the validation set, which it has never seen. Comparing these predictions with the true values tells us how well the model will work on new data.

The validation set is needed because a model's accuracy on its own training data is too optimistic.

## 2.2 Overfitting

A model **overfits** when it learns the noise and accidents of the training data instead of the general pattern. An overfit model has a high training accuracy but a lower validation accuracy. For example, a very deep decision tree can create a leaf for almost every training wine and reach close to 100% training accuracy, but it performs worse on new wines. The opposite problem, **underfitting**, happens when a model is too simple to capture the pattern, and it performs poorly on both sets.

## 2.3 Model tuning

Every model has **hyperparameters**: settings chosen by the analyst before training, such as the depth of a tree or the number of neighbors in KNN. They control how complex the model is, so they decide whether it underfits or overfits. **Tuning** means trying different values and keeping the ones that give the best performance on data not used for training. In Python, we use 5-fold cross-validation on the training set: the training set is split into five parts, and each part takes a turn as a small validation set while the model trains on the other four. The validation set is kept aside for the final comparison. Tuning matters because the default settings are rarely the best for a given data set.

## 2.4 The models

**Decision tree.** A decision tree asks a series of yes/no questions about the inputs (for example, "is alcohol above 10.5%?") and splits the data at each question, until it reaches a leaf that gives the prediction. *Hyperparameter: the maximum depth (or the number of leaves).* A deeper tree with more leaves can describe more complex patterns, but it overfits more easily. *Pros:* easy to understand and explain, needs no scaling, handles both numeric and categorical inputs. *Cons:* unstable (a small change in the data can change the tree), and a single tree is usually less accurate than ensembles.

**Random forest.** A random forest builds many decision trees, each on a bootstrap sample of the training data (rows drawn with replacement), and each split only considers a random subset of the variables. The forest predicts by majority vote. *Hyperparameters: the number of trees, and the number of variables considered at each split.* More trees make the forest more stable, with diminishing returns and more computing time. Fewer variables per split make the trees more different from each other, which reduces overfitting when they are averaged, but too few can make each tree weak. *Pros:* usually accurate, resists overfitting, gives variable importance. *Cons:* harder to interpret than one tree, slower, and large to store.

**AdaBoost.** AdaBoost (adaptive boosting) builds many small trees one after another. After each round, the wines that were misclassified get a larger weight, so the next tree focuses on them. The final prediction is a weighted vote of all the trees. *Hyperparameters: the number of rounds, and the learning rate.* More rounds can fit the data better but can overfit and take longer. The learning rate shrinks the contribution of each tree: a smaller learning rate learns more slowly and usually needs more rounds, but often generalizes better. *Pros:* often accurate with simple trees. *Cons:* sensitive to noisy data and outliers, because it keeps increasing their weight.

**Gradient boosting.** Gradient boosting also adds trees one after another, but each new tree is fit to the *errors* (residuals, or more generally the gradient of the loss function) of the current model. *Hyperparameters: the number of rounds, and the learning rate (shrinkage).* They work as in AdaBoost: too many rounds with a high learning rate overfits; a low learning rate with enough rounds is usually best. *Pros:* often one of the most accurate methods on tabular data. *Cons:* many hyperparameters to tune, slower, and can overfit if not tuned.

**Logistic regression and LASSO.** Logistic regression models the probability of the target as $p = \frac{1}{1 + e^{-(\beta_0 + \beta_1 x_1 + \dots + \beta_k x_k)}}$ and predicts "good" when $p > 0.5$. LASSO adds a penalty $\lambda \sum |\beta_j|$ to the loss being minimized. *Hyperparameter: the penalty strength* $\lambda$ (in scikit-learn, $C = 1/\lambda$). A stronger penalty shrinks the coefficients, and sets some of them exactly to zero, which removes those variables from the model. Too strong a penalty removes useful variables (underfitting); too weak a penalty gives ordinary logistic regression. *Pros:* simple, fast, interpretable coefficients; LASSO also selects variables. *Cons:* assumes a linear relationship between the inputs and the log-odds, so it misses complex patterns unless we add them by hand.

**K-nearest neighbors (KNN).** To classify a new wine, KNN finds the *k* most similar wines in the training data (by distance between their measurements) and predicts the class most of them have. *Hyperparameter: the number of neighbors k.* A small k follows the training data very closely and overfits (k = 1 reproduces the training data perfectly); a large k gives a smoother, more stable rule but can underfit. *Pros:* simple, no training step, flexible. *Cons:* needs scaled inputs, slow to predict on large data, and suffers when there are many irrelevant variables.

**Neural networks.** A neural network passes the inputs through one or more *hidden layers* of neurons. Each neuron computes a weighted sum of its inputs and applies an *activation function*; the output layer gives the probability of the class. The weights are learned by gradient descent. *Hyperparameters: the number of hidden layers, the number of neurons in each layer, and the activation function* (e.g. ReLU $\max(0, z)$, tanh, or logistic/sigmoid $1/(1+e^{-z})$). More layers and neurons can represent more complex patterns but need more data and overfit more easily. The activation function changes the shape of the patterns the network can learn and how easily it trains. *Pros:* very flexible, can model complex relationships. *Cons:* hard to interpret ("black box"), needs scaling, many hyperparameters, and results can depend on the random starting weights.

# 3. Model Evaluation

The table below shows the four possible outcomes for a binary classifier, with "good" as the positive class.

| | Predicted good | Predicted not good |
|---|---|---|
| **Actually good** | True positive (TP) | False negative (FN) |
| **Actually not good** | False positive (FP) | True negative (TN) |

- **Accuracy** is the share of all predictions that are correct: $\text{Accuracy} = \frac{TP + TN}{TP + TN + FP + FN}$.
- **Misclassification rate** is the share that are wrong: $\text{Misclassification} = 1 - \text{Accuracy} = \frac{FP + FN}{TP + TN + FP + FN}$.
- **Sensitivity** (true positive rate, recall) is the share of actual positives that the model finds: $\text{Sensitivity} = \frac{TP}{TP + FN}$.
- **Specificity** (true negative rate) is the share of actual negatives that the model correctly rejects: $\text{Specificity} = \frac{TN}{TN + FP}$.

**ROC curve and ROC index (AUC).** A classifier outputs a probability, and we choose a cutoff (usually 0.5) to turn it into a class. The ROC curve plots the sensitivity against $1 - \text{specificity}$ for every possible cutoff. A model that guesses at random follows the diagonal line; a better model bends toward the top-left corner. The **area under the curve (AUC)**, called the ROC index in SAS, summarizes the curve in one number between 0.5 (random) and 1 (perfect). It can be read as the probability that the model gives a higher score to a randomly chosen positive case than to a randomly chosen negative case. Unlike accuracy, it does not depend on the choice of cutoff.

**Cumulative % response and cumulative lift.** Sort the validation cases from the highest to the lowest predicted probability, and look at the top $d\%$ of them. The **cumulative % response** is the percentage of actual positives in that top $d\%$:
$$\text{Cumulative \% response}(d) = 100 \times \frac{\text{positives in the top } d\%}{\text{cases in the top } d\%}.$$
The **cumulative lift** compares it with the overall percentage of positives:
$$\text{Cumulative lift}(d) = \frac{\text{Cumulative \% response}(d)}{\text{overall \% of positives}}.$$
A lift of 1.3 at the top 20% means that the 20% of wines the model is most confident about contain 1.3 times as many good wines as a random 20%. Lift is useful when we can only act on part of the cases, such as sending only some wines to expert tasters.

# 4. Data

## 4.1 Source

The data is the **Wine Quality** data set from the UCI Machine Learning Repository (Cortez et al., 2009), downloaded as two CSV files (`winequality-red.csv` and `winequality-white.csv`) from https://archive.ics.uci.edu/dataset/186/wine+quality. It contains red and white variants of Portuguese "Vinho Verde" wine. For each wine, it gives eleven physicochemical lab measurements and a quality score from 0 to 10, which is the median of at least three ratings by wine experts.

## 4.2 The target

The target is `good`: **1** if the quality score is 6 or more, **0** if it is 5 or less. Predicting it is useful for a winery that wants a fast, cheap first check on a batch before it is tasted, and to understand which chemical properties are linked with better ratings. After cleaning (Section 4.5), the classes are:

| good | Meaning | Count | Percent |
|---|---|---|---|
| 1 | Good (quality ≥ 6) | 3,332 | 62.6% |
| 0 | Not good (quality ≤ 5) | 1,988 | 37.4% |

The smaller class is 37.4% of the rows, so the target is balanced enough for this project (above 30%). A model that always predicts "good" would have an accuracy of 62.6%; every model should do better than this baseline.

## 4.3 Size and variables

After cleaning there are **5,320 observations** and **12 input variables** (11 numeric and 1 categorical), plus the target.

| Variable | Type | Meaning |
|---|---|---|
| fixed_acidity | Numeric (g/L) | Non-volatile acids, mostly tartaric acid |
| volatile_acidity | Numeric (g/L) | Acetic acid; too much gives a vinegar taste |
| citric_acid | Numeric (g/L) | Adds freshness and flavor |
| residual_sugar | Numeric (g/L) | Sugar left after fermentation |
| chlorides | Numeric (g/L) | Salt content |
| free_sulfur_dioxide | Numeric (mg/L) | Free SO₂; protects against microbes and oxidation |
| total_sulfur_dioxide | Numeric (mg/L) | Free plus bound SO₂ |
| density | Numeric (g/cm³) | Density of the wine; depends on alcohol and sugar |
| pH | Numeric | Acidity level (lower = more acidic) |
| sulphates | Numeric (g/L) | Potassium sulphate; an additive that adds SO₂ |
| alcohol | Numeric (% vol.) | Alcohol content |
| wine_type | Categorical | red or white |
| **good** | **Binary (target)** | **1 = quality ≥ 6, 0 = quality ≤ 5** |

## 4.4 Exploration

![Good wines have more alcohol, less volatile acidity and a lower density.](images/eda_boxplots.png){width=100%}

![Correlation of each input with the target.](images/eda_correlation.png){width=70%}

The plots show three main patterns. First, **alcohol** has by far the strongest link with quality: good wines have a clearly higher alcohol content (correlation with `good` about 0.41). Second, good wines have lower **volatile acidity**, which makes sense because it gives a vinegar taste. Third, good wines have a lower **density**, which is partly because alcohol is lighter than water. Chlorides also have a weak negative link (-0.19), and the other variables have very weak correlations with the target, so we expect the models to rely mostly on a few variables. Finally, white wines are more often good (66%) than red wines (53%). Even so, the wine type turns out to be one of the least important variables in the models, probably because the chemical measurements (such as chlorides and total sulfur dioxide, which differ a lot between red and white wines) already carry that information.

## 4.5 Cleaning

- **Combining the files.** We stacked the red and white files and added the `wine_type` variable. We also replaced the spaces in the column names with underscores, because SAS does not accept spaces in variable names.
- **Missing values.** There are no missing values, so no imputation was needed.
- **Duplicates.** 1,177 rows were exact copies of other rows. We removed them, because a copy in the training set and another in the validation set would let the model be tested on data it had already seen, and make the validation accuracy look better than it is. This left 5,320 rows.
- **Recording errors.** We checked the minimum and maximum of each variable. A few values are extreme (for example, a free sulfur dioxide of 289 mg/L and a residual sugar of 65.8 g/L), but they are possible for real wines, so we kept them.
- **Removed variable.** We removed the original `quality` score after creating `good` from it. Keeping it would let the models read the answer directly (target leakage).

The cleaned data was saved as `wine_clean.csv` and used in both SAS and Python.

## 4.6 Data partition

We used a **70% training / 30% validation** split in both SAS and Python, stratified on the target so both sets keep the same share of good wines. In Python, this gives 3,724 training and 1,596 validation wines (random seed 1).

# 5. SAS Enterprise Miner Implementation

[[SAS: This whole section is your own work. Describe what you did and insert screenshots. Required items:]]

[[SAS: Screenshot of the full SAS Enterprise Miner diagram.]]

[[SAS: Describe the data source (wine_clean.csv imported with File Import), the roles and levels of the variables (good = Target, Binary), and the Data Partition node (70/30, stratified).]]

[[SAS: For each model (decision tree, random forest (HP Forest), gradient boosting, logistic regression, LASSO (HP Regression or LARS), KNN (MBR), neural network) give the hyperparameters you used, with a screenshot of the property panel.]]

[[SAS: Variable selection. Use one method per model, so that all five methods are used at least once: Principal Component Analysis, Decision Tree, LASSO, Stepwise/Forward/Backward Regression, and the Metadata node. Show which variables each method kept.]]

[[SAS: Screenshot of the Model Comparison node output.]]

[[SAS: Variable importance from the decision tree, gradient boosting and random forest, with a short comment.]]

# 6. Python Implementation

We implemented all seven types of models, plus AdaBoost, in Python with scikit-learn (Pedregosa et al., 2011), using the same `wine_clean.csv` file. The notebook `wine_classification.ipynb` contains all the code.

- **Partition.** `train_test_split` with a 30% validation share, stratified on `good`, with `random_state=1`.
- **Preparation.** `wine_type` was turned into a 0/1 variable (`wine_type_white`). For logistic regression, LASSO, KNN and the neural network, the inputs were standardized with `StandardScaler` inside a pipeline, so the scaler is fit only on the training data, including inside each cross-validation fold. The validation data was never used for scaling or tuning.
- **Tuning.** Each model was first fit with scikit-learn's default hyperparameters. It was then tuned with `GridSearchCV`, using 5-fold cross-validation on the training set and accuracy as the score. The best combination was refit on the whole training set and evaluated once on the validation set.

The hyperparameter values we tried are:

| Model | scikit-learn class | Values tried |
|---|---|---|
| Decision tree | DecisionTreeClassifier | max_depth: 2, 3, 4, 5, 6, 8, 10, 15, none |
| Random forest | RandomForestClassifier | n_estimators: 100, 300, 500; max_features: 2, 3, 4, 6, 8 |
| AdaBoost | AdaBoostClassifier | n_estimators: 50, 100, 200, 400; learning_rate: 0.01, 0.1, 0.5, 1.0 |
| Gradient boosting | GradientBoostingClassifier | n_estimators: 100, 200, 400; learning_rate: 0.01, 0.05, 0.1, 0.2 |
| Logistic regression | LogisticRegression | none (no penalty to tune) |
| LASSO | LogisticRegression (L1 penalty) | C = 1/λ: 0.001, 0.003, 0.01, 0.03, 0.1, 0.3, 1, 10, 100 |
| K-nearest neighbors | KNeighborsClassifier | n_neighbors: 1, 3, 5, 7, 9, 15, 21, 31, 41, 51, 71, 101, 151 |
| Neural network | MLPClassifier | hidden_layer_sizes: (10), (50), (100), (50, 50), (100, 50), (50, 50, 50); activation: relu, tanh, logistic |

# 7. Results

## 7.1 SAS results

[[SAS: Table of model performance: Model | Hyperparameters | Accuracy (validation).]]

[[SAS: Table of variable selection: Model | Variable selection method | Number of variables kept | Accuracy (no selection) | Accuracy (with selection). Every one of the five methods must appear at least once. Then comment: did variable selection help? For which model the most? Which variables were selected by most methods?]]

[[SAS: For each model, a table of the accuracy for the different hyperparameter values you tried. Then comment: which hyperparameters made the biggest difference, how much tuning improved each model compared with the default, and whether you saw overfitting.]]

## 7.2 Python results

**Model performance.** The table shows the validation accuracy of every model with scikit-learn's default hyperparameters and with the tuned ones, and the AUC of the tuned model.

| Model | Best hyperparameters | Accuracy (default) | Accuracy (tuned) | AUC (tuned) |
|---|---|---|---|---|
| Random forest | 300 trees, 2 variables at each split | 76.5% | **77.3%** | **0.830** |
| Gradient boosting | 200 rounds, learning rate 0.1 | 75.1% | 76.3% | 0.821 |
| Neural network | 2 layers of 50 neurons, logistic activation | 76.4% | 76.0% | 0.820 |
| K-nearest neighbors | k = 51 | 72.6% | 73.4% | 0.804 |
| Logistic regression | (none) | 72.9% | 72.9% | 0.791 |
| LASSO | C = 0.3 | 73.0% | 72.8% | 0.790 |
| AdaBoost | 400 rounds, learning rate 1.0 | 71.9% | 72.6% | 0.787 |
| Decision tree | max depth = 4 | 68.4% | 72.4% | 0.769 |
| *Baseline: always "good"* | | | *62.7%* | *0.500* |

All models beat the 62.7% baseline of always predicting "good". The three best models are the random forest, gradient boosting and the neural network, all around 76-77% accuracy. The single decision tree and AdaBoost are the weakest.

**Effect of tuning.** Tuning helped the decision tree the most: its default tree grows until every leaf is pure, which overfits (68.4% validation accuracy). Limiting the depth to 4 raised it to 72.4%. The figure below shows the classic overfitting pattern: as the tree gets deeper, the training accuracy keeps rising toward 100%, while the validation accuracy peaks at a small depth and then falls.

![Training and validation accuracy of the decision tree by depth.](images/tree_overfitting.png){width=70%}

For the other models, tuning improved the accuracy by about 1 percentage point (random forest +0.8, gradient boosting +1.2, AdaBoost +0.7, KNN +0.8). For LASSO and the neural network, the tuned model was very slightly *worse* on validation than the default (by 0.2 and 0.4 points). This can happen because tuning picks the best settings on cross-validation within the training set, and small differences between settings are within random noise.

The hyperparameters that made the biggest difference were:

- **Decision tree depth:** cross-validation accuracy went from 73.4% at depth 4 down to 68.2% at depth 15.
- **Learning rate in AdaBoost:** with a learning rate of 0.01, the model learned too slowly (69.1% with 50 rounds); with 0.5 or 1.0 it reached about 75%.
- **The LASSO penalty:** with a very strong penalty (C = 0.001) all coefficients were zero and the model predicted only the majority class; from C = 0.03 upward the accuracy was stable at 74.5-75.2%.
- **The number of neighbors in KNN:** k = 1 was clearly overfit (69.0% CV accuracy); accuracy improved as k grew up to k = 51 (74.6%), then fell again for larger k (72.8% at k = 151), as the model became too smooth.
- **The neural network architecture:** one or two layers did best; deeper networks with ReLU or tanh did worse (about 71%), a sign of overfitting.

The number of trees in the random forest made almost no difference (less than 0.3 points), while using few variables per split (2) was slightly better than using many (8). The tuned random forest reaches 100% accuracy on the training data but 77.3% on validation; this gap is normal for random forests, because each tree is grown deep, and averaging many trees still gives the best validation accuracy of all the models.

**ROC curves.**

![ROC curves of the tuned Python models on the validation data.](images/roc_curves.png){width=75%}

The ROC curves give the same ranking as accuracy. The random forest has the highest AUC (0.830), followed by gradient boosting (0.821) and the neural network (0.820). The decision tree has the lowest (0.769). Its curve is less smooth because a depth-4 tree can only output a few different probabilities.

**Variable importance.**

![Variable importance of the random forest and gradient boosting.](images/variable_importance.png){width=80%}

Both ensembles rank **alcohol** first and **volatile acidity** second. Gradient boosting relies much more on alcohol (39% of the importance) than the random forest (15%), which spreads the importance more evenly. The wine type is the least important variable in both. With its tuned penalty (C = 0.3), **LASSO** kept 11 of the 12 variables and removed only `chlorides`. When the penalty is made stronger, LASSO keeps alcohol and volatile acidity first (at C = 0.003), then sulphates (at C = 0.01), which agrees with the tree-based models.

[[SAS: Do the important variables agree with SAS? Compare with the SAS variable importance and the variables kept by the SAS variable selection methods.]]

## 7.3 SAS vs. Python

[[SAS: Compare the accuracy of the same models in SAS and Python. If they differ, give possible reasons: different default settings (for example, SAS trees stop growing much earlier than scikit-learn trees), different random partitions (SAS and Python do not draw the same 70%), different implementations (HP Forest vs. RandomForestClassifier, MBR vs. KNeighborsClassifier), and the fact that Python tuned with cross-validation while SAS models are compared on the validation set.]]

## 7.4 Final model

We select the **random forest** as the final model. In Python it has the highest validation accuracy (77.3%) and the highest AUC (0.830), it improved with tuning, and it was not sensitive to the number of trees, so it is stable. Its main drawback is that it is harder to explain than a single tree or a logistic regression, but the variable importance shows which measurements drive its predictions. [[SAS: say whether SAS agrees, or whether a different model was best in SAS.]]

## 7.5 Comments on our effort

Tuning and variable selection gave modest gains: the models went from about 72-76% to 73-77% accuracy. The biggest gain came from controlling the complexity of the decision tree. The ceiling of about 77% suggests that the chemical measurements alone do not fully explain how tasters score a wine: the scores are subjective, and wines with a score of 5 and 6 are probably very similar, so the line between "good" and "not good" is fuzzy.

# 8. Conclusion

We predicted whether a wine is good (quality ≥ 6) from eleven chemical measurements and the wine type, using 5,320 wines from the UCI Wine Quality data. We cleaned the data, built and tuned seven types of models in SAS Enterprise Miner and eight in Python, tested five variable selection methods in SAS, and compared the models with accuracy, ROC curves and lift. The random forest was the best Python model (77.3% accuracy, AUC 0.830), well above the 62.7% baseline. Alcohol and volatile acidity were the most important variables in every method.

The project could be improved in several ways. First, the target could be defined differently, for example by predicting the full quality score (regression) or only the very good wines (quality ≥ 7), although the latter would make the target unbalanced. Second, the red and white wines could be modeled separately, since their chemistry is different. Third, more hyperparameters could be tuned (for example, the tree depth inside gradient boosting, or the learning rate of the neural network), with a finer grid or a random search. Finally, other data, such as the grape variety, price or year, is not available here but would probably improve the predictions.

# 9. Appendix

## A. Additional SAS screenshots

[[SAS: Put the remaining screenshots here (property panels, results of the different hyperparameters, variables kept by each selection method).]]

## B. Python notebook

The full code and output are in `wine_classification.ipynb` and its HTML export `wine_classification.html`.

## C. AI-use statement

[[Review and edit this statement so it is accurate.]]

I used Claude (Anthropic) to help write the Python code and to draft parts of the paper (mainly the explanations of the models and the metrics in Sections 2 and 3). I did the SAS Enterprise Miner part myself, without AI help. Examples of what I asked:

1. "Write a scikit-learn notebook that tunes a decision tree, random forest, AdaBoost, gradient boosting, LASSO, KNN and a neural network with GridSearchCV, using the same 70/30 split as SAS."
2. "Make sure the scaling is only fit on the training data."
3. "Explain what the learning rate does in gradient boosting in simple words."

What the AI got wrong or I had to fix:

- The AI first used `LogisticRegression(penalty="l1")` for LASSO, which gives a warning in the newest version of scikit-learn (1.9). We changed it to the new syntax, `l1_ratio=1`, which is the same model.
- In the first run, the best number of neighbors for KNN was 51, the largest value in the grid, so the true best value could have been larger. We added 71, 101 and 151 to the grid and ran it again.
- I checked that the validation data was not used for scaling or tuning (the scaler is inside the pipeline, and `GridSearchCV` only uses the training set).

# 10. References

Breiman, L. (2001). Random forests. *Machine Learning*, 45(1), 5-32.

Cortez, P., Cerdeira, A., Almeida, F., Matos, T., & Reis, J. (2009). Modeling wine preferences by data mining from physicochemical properties. *Decision Support Systems*, 47(4), 547-553.

Cortez, P., Cerdeira, A., Almeida, F., Matos, T., & Reis, J. (2009). Wine Quality [Data set]. UCI Machine Learning Repository. https://doi.org/10.24432/C56S3T

Freund, Y., & Schapire, R. E. (1997). A decision-theoretic generalization of on-line learning and an application to boosting. *Journal of Computer and System Sciences*, 55(1), 119-139.

Friedman, J. H. (2001). Greedy function approximation: A gradient boosting machine. *The Annals of Statistics*, 29(5), 1189-1232.

James, G., Witten, D., Hastie, T., & Tibshirani, R. (2021). *An Introduction to Statistical Learning* (2nd ed.). Springer.

Pedregosa, F., et al. (2011). Scikit-learn: Machine learning in Python. *Journal of Machine Learning Research*, 12, 2825-2830.

SAS Institute Inc. (2018). *SAS Enterprise Miner 15.1: Reference Help*. SAS Institute Inc.

Tibshirani, R. (1996). Regression shrinkage and selection via the lasso. *Journal of the Royal Statistical Society: Series B*, 58(1), 267-288.
