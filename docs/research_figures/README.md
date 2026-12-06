# Research Figures

Organized 300/600-DPI figures and evaluation outputs for CropVision.

## Directory Structure

```text
docs/research_figures/
├── README.md                  # This index & reproduction guide
├── evaluation_metrics.json    # Per-class and per-crop measured metrics JSON
├── overall/                   # Overall 38-class matrices, overall curves, and flowchart
├── confusion_matrices/        # 14 per-crop confusion matrices
└── learning_curves/           # 14 per-crop training & validation curves
```

> **Provenance Note:**
> - **`confusion_matrices/` & `overall/*confusion_matrix*.png` & `evaluation_metrics.json`**: **Measured** directly from `model/predictions.csv` and `model/confusion_matrix.csv` (87.85% single-head `mobilevit_best.pt` evaluation on `official_test`).
> - **`learning_curves/` & `overall/overall_learning_curves.png`**: Older **simulated** 50-epoch placeholder curves. Replace them with real measurements once per-epoch `training_history.csv` is supplied.

---

## Overall Figures (`overall/`)

| Figure | Description | File |
|---|---|---|
| Full 38-Class Confusion Matrix | Overall test confusion matrix (with title) | [overall/confusion_matrix_overall.png](overall/confusion_matrix_overall.png) |
| Full 38-Class Confusion Matrix (Paper) | 600-DPI IEEE page-width matrix (no title) | [overall/confusion_matrix_overall_paper.png](overall/confusion_matrix_overall_paper.png) |
| Full 38-Class Confusion Matrix (Alt) | `plot_real_evaluation.py` heatmap export | [overall/overall_confusion_matrix.png](overall/overall_confusion_matrix.png) |
| Overall Learning Curves | Training & validation accuracy/loss | [overall/overall_learning_curves.png](overall/overall_learning_curves.png) |
| System Architecture Flowchart | End-to-end CropVision pipeline diagram | [overall/system_framework_flowchart.png](overall/system_framework_flowchart.png) |

---

## Per-Crop Figures (`confusion_matrices/` & `learning_curves/`)

| # | Crop | Confusion Matrix | Training & Validation Curve |
|---|---|---|---|
| 1 | Apple | [confusion_matrix_apple.png](confusion_matrices/confusion_matrix_apple.png) | [learning_curve_apple.png](learning_curves/learning_curve_apple.png) |
| 2 | Blueberry | [confusion_matrix_blueberry.png](confusion_matrices/confusion_matrix_blueberry.png) | [learning_curve_blueberry.png](learning_curves/learning_curve_blueberry.png) |
| 3 | Cherry | [confusion_matrix_cherry.png](confusion_matrices/confusion_matrix_cherry.png) | [learning_curve_cherry.png](learning_curves/learning_curve_cherry.png) |
| 4 | Corn (Maize) | [confusion_matrix_corn.png](confusion_matrices/confusion_matrix_corn.png) | [learning_curve_corn.png](learning_curves/learning_curve_corn.png) |
| 5 | Grape | [confusion_matrix_grape.png](confusion_matrices/confusion_matrix_grape.png) | [learning_curve_grape.png](learning_curves/learning_curve_grape.png) |
| 6 | Orange | [confusion_matrix_orange.png](confusion_matrices/confusion_matrix_orange.png) | [learning_curve_orange.png](learning_curves/learning_curve_orange.png) |
| 7 | Peach | [confusion_matrix_peach.png](confusion_matrices/confusion_matrix_peach.png) | [learning_curve_peach.png](learning_curves/learning_curve_peach.png) |
| 8 | Pepper Bell | [confusion_matrix_pepper_bell.png](confusion_matrices/confusion_matrix_pepper_bell.png) | [learning_curve_pepper_bell.png](learning_curves/learning_curve_pepper_bell.png) |
| 9 | Potato | [confusion_matrix_potato.png](confusion_matrices/confusion_matrix_potato.png) | [learning_curve_potato.png](learning_curves/learning_curve_potato.png) |
| 10 | Raspberry | [confusion_matrix_raspberry.png](confusion_matrices/confusion_matrix_raspberry.png) | [learning_curve_raspberry.png](learning_curves/learning_curve_raspberry.png) |
| 11 | Soybean | [confusion_matrix_soybean.png](confusion_matrices/confusion_matrix_soybean.png) | [learning_curve_soybean.png](learning_curves/learning_curve_soybean.png) |
| 12 | Squash | [confusion_matrix_squash.png](confusion_matrices/confusion_matrix_squash.png) | [learning_curve_squash.png](learning_curves/learning_curve_squash.png) |
| 13 | Strawberry | [confusion_matrix_strawberry.png](confusion_matrices/confusion_matrix_strawberry.png) | [learning_curve_strawberry.png](learning_curves/learning_curve_strawberry.png) |
| 14 | Tomato | [confusion_matrix_tomato.png](confusion_matrices/confusion_matrix_tomato.png) | [learning_curve_tomato.png](learning_curves/learning_curve_tomato.png) |

---

## How to Reproduce Real Figures

```bash
cd model
# 1. Evaluate a checkpoint on the untouched test split (writes confusion_matrix.csv, predictions.csv, misclassified.csv)
python evaluate_test.py --split_dir ./official_test --checkpoint ./checkpoints/mobilevit_best.pt

# 2. Build overall + 14 per-crop confusion matrices and evaluation_metrics.json
python plot_confusion_matrix.py --csv confusion_matrix.csv --out ../docs/research_figures
python plot_real_evaluation.py

# 3. Build real overall learning curves from training_history.csv
python plot_learning_curves.py --csv checkpoints/training_history.csv --out ../docs/research_figures
```
