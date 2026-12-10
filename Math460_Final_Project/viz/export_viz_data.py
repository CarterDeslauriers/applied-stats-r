"""Export real model data for the 3D animated visualizations.

Re-creates the tuned models from the notebook (same cleaned data, same stratified 70/30
split with random_state=1, same tuned hyperparameters) and writes viz/viz_data.json,
which viz/build_viz.py embeds into each HTML page.

Run from the Math460_Final_Project folder:  python viz/export_viz_data.py
"""
import json
import warnings

import numpy as np
import pandas as pd
from sklearn.ensemble import AdaBoostClassifier, GradientBoostingClassifier, RandomForestClassifier
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split
from sklearn.neural_network import MLPClassifier
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.tree import DecisionTreeClassifier

warnings.filterwarnings("ignore")
SEED = 1
rng = np.random.default_rng(SEED)
r4 = lambda v: round(float(v), 4)

wine = pd.read_csv("wine_clean.csv")
X = pd.get_dummies(wine.drop(columns="good"), columns=["wine_type"], drop_first=True, dtype=int)
y = wine["good"]
# Same partition as the notebook and SAS Enterprise Miner: 40% training / 30% validation / 30% test,
# stratified, with exactly the notebook's code so the counts match (2,127 / 1,597 / 1,596).
X_rest, X_test, y_rest, y_test = train_test_split(X, y, test_size=0.30, stratify=y, random_state=SEED)
X_train, X_val, y_train, y_val = train_test_split(X_rest, y_rest, test_size=0.30 / (0.40 + 0.30),
                                                  stratify=y_rest, random_state=SEED)
print(f"split: train {len(X_train)}, validation {len(X_val)}, test {len(X_test)}")
FEATS = list(X.columns)
out = {"features": FEATS}


def check(name, acc, paper):
    flag = "" if abs(100 * acc - paper) < 0.05 else "   <-- DIFFERS"
    print(f"{name:<20} validation accuracy {100 * acc:5.1f}%   (paper: {paper:.1f}%){flag}")


# ------------------------------------------------------------------ neural network (tuned: 1 hidden layer of 10, ReLU)
scaler = StandardScaler().fit(X_train)
mlp = MLPClassifier(hidden_layer_sizes=(10,), activation="relu", max_iter=1000, random_state=SEED)
mlp.fit(scaler.transform(X_train), y_train)
nn_acc = mlp.score(scaler.transform(X_val), y_val)
check("Neural network", nn_acc, 77.5)
idx = rng.choice(len(X_val), size=40, replace=False)
samples = []
for i in idx:
    raw = X_val.iloc[i]
    z = scaler.transform(raw.to_frame().T)[0]
    samples.append({"raw": [r4(v) for v in raw.values], "z": [r4(v) for v in z],
                    "label": int(y_val.iloc[i]),
                    "prob_sklearn": r4(mlp.predict_proba(z.reshape(1, -1))[0, 1])})
out["nn"] = {"features": FEATS, "weights": [np.round(W, 6).tolist() for W in mlp.coefs_],
             "biases": [np.round(b, 6).tolist() for b in mlp.intercepts_],
             "hidden_activation": "relu", "output_activation": "logistic",
             "val_accuracy": r4(nn_acc), "samples": samples}

# ------------------------------------------------------------------ KNN accuracy check (all 12 variables, tuned k = 21)
from sklearn.neighbors import KNeighborsClassifier
knn12 = make_pipeline(StandardScaler(), KNeighborsClassifier(n_neighbors=21)).fit(X_train, y_train)
knn_acc = knn12.score(X_val, y_val)
check("KNN (k = 21)", knn_acc, 74.6)

# ------------------------------------------------------------------ KNN in 3 dimensions
cols3 = ["alcohol", "volatile_acidity", "density"]
mu, sd = X_train[cols3].mean(), X_train[cols3].std()
z_train = ((X_train[cols3] - mu) / sd).assign(good=y_train.values)
z_val = ((X_val[cols3] - mu) / sd).assign(good=y_val.values)
pts = z_train.sample(1500, random_state=SEED)
qs = z_val.sample(30, random_state=SEED)
out["knn"] = {"axes": ["Alcohol", "Volatile acidity", "Density"], "mean": [float(v) for v in mu],
              "sd": [float(v) for v in sd],
              "points": [[r4(a), r4(b), r4(c), int(g)] for a, b, c, g in pts.values],
              "queries": [[r4(a), r4(b), r4(c), int(g)] for a, b, c, g in qs.values],
              "k_options": [1, 5, 21, 51], "tuned_k": 21, "val_accuracy": r4(knn_acc)}
print(f"{'KNN (3-D picture)':<20} {len(pts)} points, {len(qs)} query wines")

# ------------------------------------------------------------------ decision tree (tuned depth 5)
tree = DecisionTreeClassifier(max_depth=5, random_state=SEED).fit(X_train, y_train)
check("Decision tree", tree.score(X_val, y_val), 73.2)
t = tree.tree_
nodes = []
for n in range(t.node_count):
    leaf = t.children_left[n] == -1
    counts = t.value[n][0]
    counts = counts / counts.sum() * t.n_node_samples[n]          # sklearn stores fractions
    nodes.append({"feature": None if leaf else FEATS[t.feature[n]],
                  "threshold": None if leaf else r4(t.threshold[n]),
                  "left": int(t.children_left[n]), "right": int(t.children_right[n]),
                  "n": int(t.n_node_samples[n]),
                  "counts": [int(round(counts[0])), int(round(counts[1]))]})
vi = rng.choice(len(X_val), size=200, replace=False)
paths = tree.decision_path(X_val.iloc[vi])
dt_wines = []
for row, i in enumerate(vi):
    path = paths.indices[paths.indptr[row]:paths.indptr[row + 1]].tolist()
    dt_wines.append({"path": [int(p) for p in path], "label": int(y_val.iloc[i]),
                     "pred": int(tree.predict(X_val.iloc[[i]])[0])})
out["tree"] = {"nodes": nodes, "wines": dt_wines, "val_accuracy": r4(tree.score(X_val, y_val))}

# ------------------------------------------------------------------ random forest
rf = RandomForestClassifier(n_estimators=300, max_features=3, random_state=SEED, n_jobs=-1).fit(X_train, y_train)
check("Random forest", rf.score(X_val, y_val), 77.7)
shown_trees = rf.estimators_[:24]
qi = rng.choice(len(X_val), size=30, replace=False)
Xq = X_val.iloc[qi].values
all_votes = np.array([est.predict(Xq) for est in rf.estimators_])          # 300 x 30
rf_queries = []
for j, i in enumerate(qi):
    rf_queries.append({"label": int(y_val.iloc[i]), "pred": int(rf.predict(X_val.iloc[[i]])[0]),
                       "votes": [int(v) for v in all_votes[:24, j]],
                       "total_good": int(all_votes[:, j].sum()), "n_trees": 300,
                       "alcohol": r4(X_val.iloc[i]["alcohol"]),
                       "volatile_acidity": r4(X_val.iloc[i]["volatile_acidity"])})
out["forest"] = {"trees": [{"depth": int(e.get_depth()), "leaves": int(e.get_n_leaves())} for e in shown_trees],
                 "queries": rf_queries, "val_accuracy": r4(rf.score(X_val, y_val))}

# ------------------------------------------------------------------ AdaBoost (stumps)
ada = AdaBoostClassifier(n_estimators=400, learning_rate=1.0, random_state=SEED).fit(X_train, y_train)
check("AdaBoost", ada.score(X_val, y_val), 75.6)
staged = [r4(np.mean(p == y_val.values)) for p in ada.staged_predict(X_val)]
ROUNDS = 60
stumps = []
for est, alpha in zip(ada.estimators_[:ROUNDS], ada.estimator_weights_[:ROUNDS]):
    f = est.tree_.feature[0]
    left_leaf = est.tree_.children_left[0]
    left_val = est.tree_.value[left_leaf][0]
    stumps.append({"feature": FEATS[f], "threshold": r4(est.tree_.threshold[0]), "alpha": r4(alpha),
                   "left_class": int(np.argmax(left_val))})
# SAMME weights for the whole training set, round by round, then keep a 600-wine sample
w = np.full(len(X_train), 1 / len(X_train))
ytr = y_train.values
sub = rng.choice(len(X_train), size=600, replace=False)
weights_by_round = [np.round(w[sub] * len(X_train), 4).tolist()]
for est, alpha in zip(ada.estimators_[:ROUNDS], ada.estimator_weights_[:ROUNDS]):
    miss = est.predict(X_train.values if hasattr(est, "n_features_in_") and not hasattr(est, "feature_names_in_") else X_train) != ytr
    w = w * np.exp(alpha * miss)
    w = w / w.sum()
    weights_by_round.append(np.round(w[sub] * len(X_train), 4).tolist())   # 1.0 = average weight
ada_cols = ["alcohol", "volatile_acidity", "density"]
mu_a, sd_a = X_train[ada_cols].mean(), X_train[ada_cols].std()
za = ((X_train.iloc[sub][ada_cols] - mu_a) / sd_a).values
out["ada"] = {"axes": ["Alcohol", "Volatile acidity", "Density"], "axis_features": ada_cols,
              "mean": [float(v) for v in mu_a], "sd": [float(v) for v in sd_a],
              "points": [[r4(a), r4(b), r4(c), int(g)] for (a, b, c), g in zip(za, ytr[sub])],
              "weights": weights_by_round, "stumps": stumps, "staged_accuracy": staged,
              "val_accuracy": r4(ada.score(X_val, y_val))}

# ------------------------------------------------------------------ shared 2-D grid
G = 40
med = X_train.median()
a_lo, a_hi = X_train["alcohol"].quantile([0.01, 0.99])
v_lo, v_hi = X_train["volatile_acidity"].quantile([0.01, 0.99])
a_grid = np.linspace(a_lo, a_hi, G)
v_grid = np.linspace(v_lo, v_hi, G)
grid = pd.DataFrame([med.values] * (G * G), columns=FEATS)
grid["alcohol"] = np.repeat(a_grid, G)            # row-major: alcohol index i, acidity index j
grid["volatile_acidity"] = np.tile(v_grid, G)
grid_meta = {"alcohol": [r4(a_lo), r4(a_hi)], "volatile_acidity": [r4(v_lo), r4(v_hi)], "n": G}

# ------------------------------------------------------------------ gradient boosting
gb = GradientBoostingClassifier(n_estimators=100, learning_rate=0.1, random_state=SEED).fit(X_train, y_train)
check("Gradient boosting", gb.score(X_val, y_val), 76.8)
STAGES = [1, 2, 3, 5, 10, 20, 50, 100]
surfaces = {}
for s, p in enumerate(gb.staged_predict_proba(grid), start=1):
    if s in STAGES:
        surfaces[s] = np.round(p[:, 1], 3).tolist()
gb_acc = [r4(np.mean(p == y_val.values)) for p in gb.staged_predict(X_val)]
wi = rng.choice(len(X_val), size=400, replace=False)
gb_wines = [[r4(X_val.iloc[i]["alcohol"]), r4(X_val.iloc[i]["volatile_acidity"]), int(y_val.iloc[i])] for i in wi]
out["gb"] = {"grid": grid_meta, "stages": STAGES, "surfaces": [surfaces[s] for s in STAGES],
             "stage_accuracy": [gb_acc[s - 1] for s in STAGES], "wines": gb_wines,
             "val_accuracy": r4(gb.score(X_val, y_val))}

# ------------------------------------------------------------------ logistic regression / LASSO
lasso = make_pipeline(StandardScaler(), LogisticRegression(l1_ratio=1, solver="liblinear", C=0.3, max_iter=1000))
lasso.fit(X_train, y_train)
check("LASSO (C = 0.3)", lasso.score(X_val, y_val), 75.4)
lasso_surface = np.round(lasso.predict_proba(grid)[:, 1], 3).tolist()
Cs = np.logspace(-3, 2, 30)
path = []
for C in Cs:
    m = make_pipeline(StandardScaler(), LogisticRegression(l1_ratio=1, solver="liblinear", C=C, max_iter=1000))
    m.fit(X_train, y_train)
    path.append({"C": r4(C), "coef": [r4(c) for c in m[-1].coef_[0]], "intercept": r4(m[-1].intercept_[0]),
                 "accuracy": r4(m.score(X_val, y_val))})
sc = lasso[0]   # the scaler is fit on the training data only, so it is the same for every C
out["lasso"] = {"grid": grid_meta, "surface": lasso_surface, "path": path, "features": FEATS,
                "mean": [r4(v) for v in sc.mean_], "scale": [r4(v) for v in sc.scale_],
                "median": [r4(v) for v in med.values],
                "tuned_C": 0.3, "val_accuracy": r4(lasso.score(X_val, y_val)), "wines": gb_wines}
print(f"{'LASSO path':<20} {len(path)} penalty values; variables kept at C=0.001: "
      f"{sum(c != 0 for c in path[0]['coef'])}, at C=100: {sum(c != 0 for c in path[-1]['coef'])}")

with open("viz/viz_data.json", "w") as f:
    json.dump(out, f, separators=(",", ":"))
print("wrote viz/viz_data.json")
