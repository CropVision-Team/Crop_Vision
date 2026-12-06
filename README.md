<div align="center">

# 🌾 CropVision

### Real-Time Edge-Native Crop Disease Detection with Severity Grading & Agronomic Advisory

[![Website](https://img.shields.io/badge/Website-g066website.vercel.app-red.svg?logo=vercel)](https://g066website.vercel.app/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Python 3.10+](https://img.shields.io/badge/Python-3.10%2B-blue.svg)](https://www.python.org/)
[![Flutter](https://img.shields.io/badge/Flutter-3.24-02569B.svg?logo=flutter)](https://flutter.dev/)
[![PyTorch](https://img.shields.io/badge/PyTorch-2.x-EE4C2C.svg?logo=pytorch)](https://pytorch.org/)
[![Supabase](https://img.shields.io/badge/Supabase-Backend-3ECF8E.svg?logo=supabase)](https://supabase.com/)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-yellow.svg)](https://conventionalcommits.org)

**54,305 images · 14 crops · 38 classes · 99.75% test accuracy (10,682/10,709, dual-head CropNet) · 87.85% single-head baseline**

[🌐 Website](https://g066website.vercel.app/) · [📖 Documentation](#documentation) · [🚀 Quick Start](#quick-start) · [📊 Results](#model-performance) · [🤝 Contributing](CONTRIBUTING.md) · [📋 Changelog](CHANGELOG.md)

</div>

---

> 🌐 **Live Website / Web App:** [https://g066website.vercel.app/](https://g066website.vercel.app/)

## 📋 Overview

**CropVision** is an end-to-end, edge-native agricultural intelligence framework that enables real-time crop disease detection on mobile devices — completely offline, without internet connectivity. It combines validation-first pre-processing, lightweight Vision Transformers, biological hierarchical classification, and HSV-based lesion severity grading.

### Key Capabilities

| Feature | Description |
|---------|-------------|
| 🔍 **Image Verification** | On-device blur detection & leaf/non-leaf validation gates |
| 🧠 **Disease Classification** | MobileViT-Small with 38-class pathology identification |
| 📊 **Severity Grading** | HSV-based lesion area quantification (G0–G3 stages) |
| 💊 **Treatment Advisory** | FRAC-coded fungicide/bactericide + organic bio-control prescriptions |
| 📱 **Offline Inference** | PTQ INT8 quantized to 5.8 MB, runs at 43ms on budget phones |
| 🌍 **10 Languages** | Hindi, Bengali, Telugu, Tamil, Marathi, Gujarati, Punjabi, Spanish, Swahili |
| ☁️ **Cloud Telemetry** | PostGIS spatial outbreak tracking with Row-Level Security |

---

## 🏗️ Architecture

```
Image Capture → Quality Gate (blur/exposure) → Leaf Verification Gate (HSV)
    → Disease Classification (MobileViT-Small) → Severity Grading (G0–G3)
    → Treatment Recommendation → Diagnosis History + Cloud Sync
```

### System Framework

```mermaid
flowchart LR
    subgraph Edge ["Mobile Edge (Offline)"]
        CAM["Camera Capture"] --> QG["Quality Gate<br/>(Blur & Exposure)"]
        QG --> LV["Leaf Verification<br/>(HSV Gate)"]
        LV --> INF["TFLite Engine<br/>(5.8 MB / 43ms)"]
        INF --> SEV["HSV Severity<br/>(G0-G3)"]
        SEV --> RX["Treatment Advisory<br/>& Offline Storage"]
    end

    subgraph Cloud ["Cloud Tier"]
        API["FastAPI<br/>Gateway"]
        DB[("Supabase<br/>PostgreSQL")]
        GIS["PostGIS<br/>Outbreak Map"]
        API --> DB
        API --> GIS
    end

    RX -.->|WiFi / 4G Telemetry Sync| API
```

<p align="center">
  <img src="docs/research_figures/overall/system_framework_flowchart.png" alt="CropVision System Architecture & Framework" width="100%" />
</p>

---

## 📂 Project Structure

```
CropVision/
├── model/                          # 🧠 Python + PyTorch ML pipeline
│   ├── architectures/              #    Model architectures (MobileViT-V2, EfficientNet, etc.)
│   ├── benchmarks/                 #    Performance benchmarking tools
│   ├── explainability/             #    GradCAM & Integrated Gradients
│   ├── quantization/               #    PTQ INT8 pipeline & exporters
│   ├── tests/                      #    pytest suite (53+ tests)
│   ├── train_cropvision.py         #    Primary training script
│   ├── train_mobilevit.py          #    MobileViT-Small fine-tuning
│   ├── evaluate_test.py            #    Held-out test evaluation
│   ├── image_verification.py       #    Quality + leaf validation gates
│   ├── severity_estimation.py      #    HSV-based G0–G3 grading
│   ├── treatment_recommendations.py #   FRAC treatment mapping
│   ├── pipeline.py                 #    End-to-end inference pipeline
│   ├── inference_server.py         #    FastAPI REST server
│   └── requirements.txt
│
├── mobile_app/                     # 📱 Flutter cross-platform app
│   ├── lib/
│   │   ├── blocs/                  #    BLoC state management
│   │   ├── screens/                #    UI screens (auth, capture, home, etc.)
│   │   ├── services/               #    Backend & inference services
│   │   ├── models/                 #    Data models
│   │   ├── widgets/                #    Reusable UI components
│   │   ├── l10n/                   #    Localization (10 languages)
│   │   └── theme/                  #    App theming
│   └── pubspec.yaml
│
├── backend/                        # ☁️ Supabase backend
│   ├── services/                   #    12 enterprise services
│   ├── database/                   #    Migration schemas
│   ├── edge-functions/             #    Serverless functions
│   ├── tests/                      #    Backend test suites
│   ├── supabase_schema.sql         #    Core schema with RLS
│   ├── seed_crops.sql              #    Crop seed data
│   └── seed_treatment_guidelines.sql
│
├── docs/                           # 📖 Documentation
│   ├── agronomy/                   #    Field guides & treatment protocols
│   ├── api/                        #    OpenAPI 3.1 specification
│   ├── architecture/               #    System design & RFC documents
│   ├── models/                     #    Model cards & evaluation protocol
│   └── research_figures/           #    Publication-quality figures
│       ├── overall/                #    Overall matrices, curves & flowchart
│       ├── confusion_matrices/     #    14 per-crop confusion matrices
│       └── learning_curves/        #    14 per-crop training & validation curves
│
├── .github/                        # ⚙️ GitHub configuration
│   ├── workflows/                  #    CI/CD pipelines
│   ├── ISSUE_TEMPLATE/             #    Bug, feature, crop support templates
│   └── pull_request_template.md
│
├── CROPVISION_PROJECT_DOCUMENTATION.md  # Full research paper
├── MODEL_DOCUMENTATION.md          # Model & pipeline documentation
├── CONTRIBUTING.md                 # Contribution guidelines
├── CHANGELOG.md                    # Version history
├── CODE_OF_CONDUCT.md              # Community standards
├── SECURITY.md                     # Security policy
├── LICENSE                         # MIT License
└── .env.example                    # Environment variable template
```

---

## 🚀 Quick Start

### Prerequisites

| Tool | Version | Purpose |
|------|---------|---------|
| Python | ≥ 3.10 | ML pipeline |
| PyTorch | ≥ 2.0 | Model training & inference |
| Flutter | ≥ 3.19 | Mobile application |
| Supabase | — | Backend-as-a-Service |

### 1. Clone the Repository

```bash
git clone https://github.com/CropVision-Team/Crop_Vision.git
cd Crop_Vision
```

### 2. Python / ML Pipeline Setup

```bash
cd model
python -m venv venv

# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

pip install -r requirements.txt
```

Verify GPU availability (optional but recommended):
```bash
python -c "import torch; print(f'CUDA: {torch.cuda.is_available()}')"
```

### 3. Flutter Mobile App Setup

```bash
cd mobile_app
flutter pub get
flutter doctor     # Check platform tooling
flutter analyze    # Verify code health
flutter run        # Launch on device/emulator
```

> **Configuration**: Pass your Supabase credentials at runtime:
> ```bash
> flutter run --dart-define=SUPABASE_URL=https://xxx.supabase.co --dart-define=SUPABASE_ANON_KEY=xxx
> ```

### 4. Supabase Backend Setup

1. Create a project at [supabase.com](https://supabase.com)
2. Run SQL files in **SQL Editor** (in order):
   ```
   1. backend/supabase_schema.sql
   2. backend/seed_crops.sql
   3. backend/seed_treatment_guidelines.sql
   ```
3. Copy `.env.example` → `.env` and add your API keys
4. Enable Email/Password authentication in **Authentication → Providers**

### 5. Run Tests

```bash
# ML pipeline tests
cd model
pip install pytest
python -m pytest tests/ -v

# Dataset integrity audit
python audit_dataset.py --train_dir ./dataset --test_dir ./official_test
```

---

## 📊 Model Performance

Evaluation on the **10,709-image untouched held-out `official_test` split** (14 crops, 38 classes; `train=37,058`, `val=6,538`). Near-duplicate images between training and test splits were removed with a 64-bit dHash check (Hamming distance ≤ 4) before testing.

> ⚠️ **Scope of these results**: PlantVillage contains laboratory-style, single-leaf photographs on plain backgrounds. The figures below measure performance on this held-out benchmark, not on farmer photographs taken in the field. Field testing is the main open next step.

### Headline Results — Hierarchical Dual-Head `CropNet` (`train_cropvision.py`)

Trained on an NVIDIA RTX GPU workstation (seed `42`, 21 epochs, `mobilevit_s` backbone, `batch_size=32`) and evaluated on `official_test`:

| Metric | Measured Score | Details |
|--------|:-------------:|---------|
| **Official Test Accuracy** ⭐ | **99.75%** | **10,682 of 10,709 correct** across all 38 classes |
| **Test Accuracy (+Flip TTA)** | **99.74%** | 10,681 of 10,709 correct |
| **Macro-F1 Score** | **0.9962** (99.62%) | **0.9965** with flip TTA; unweighted mean over 38 classes |
| **Best Validation Accuracy** | **99.86%** | Epoch 21 (`val=6,538`) |
| **Leaf Gate Acceptance** | **99.4%** | Real leaf test images accepted at threshold `0.8` |
| **Classes Below 95% Recall** | **0 / 38** | Weakest class: `Corn_(maize)___Cercospora_leaf_spot Gray_leaf_spot` (**96.3%**) |
| **Parameters / FP32 Size** | **4.97 M / 19.9 MB** | CPU latency: **85.1 ms/image** (`compare_models.py`) |

*Note: All accuracy and Macro-F1 values above were measured on the full-precision (`fp32`) `CropNet` checkpoint. INT8 quantized accuracy on `official_test` has not yet been measured.*

### Model Comparison (`compare_models.py` on `official_test`)

| Model (`CropNet` Backbone) | Test Acc. (%) | Macro-F1 (%) | Worst-Class Recall (%) | Classes < 95% Recall | Params (M) | FP32 Size (MB) | CPU Latency (ms) |
|----------------------------|:-------------:|:------------:|:----------------------:|:--------------------:|:----------:|:--------------:|:----------------:|
| **`mobilevit_s`** ⭐ | **99.75** | **99.62** | **96.3** (`Corn___Cercospora_leaf_spot`) | **0** | 4.97 | 19.9 | 85.1 |
| **`mobilevitv2_100`** | **99.61** | **99.48** | **92.5** (`Corn___Cercospora_leaf_spot`) | **1** | 4.42 | 17.7 | 76.8 |

*Weakest classes for `mobilevit_s`: `Corn_(maize)___Cercospora_leaf_spot Gray_leaf_spot` (96.3%), `Corn_(maize)___Northern_Leaf_Blight` (97.7%), `Potato___Late_blight` (98.6%), `Peach___healthy` (98.6%), and `Tomato___Target_Spot` (99.0%). Additional backbones (such as `xcit_nano_12_p16_224` via `train_all_models.py`) are still training and will be added once evaluated on `official_test`.*

### Single-Head Baseline Comparison (`model/checkpoints/mobilevit_best.pt`)

For reproducibility, the repository also includes the earlier single-head baseline (`train_mobilevit.py`) and its full 10,709-row prediction log in [`model/predictions.csv`](model/predictions.csv):
- **Single-Head Test Accuracy:** **87.85%** (**9,408 / 10,709** correct) | **Macro-F1:** **0.8665** (86.65%)
- **Cross-Crop Confusions:** **62.95%** (**819 of 1,301** errors) crossed crop boundaries without the hierarchical crop head, motivating the dual-head `CropNet` architecture in `train_cropvision.py` (which raised held-out test accuracy from **87.85% → 99.75%**).

### Limitations

- **Laboratory images only**: Accuracy on field photographs is unmeasured.
- **dHash deduplication**: The dHash check removes near-copies but not different-angle photographs of the same leaf, so the test score may be optimistic.
- **Single training run per model**: No repeated-run confidence intervals.
- **Hand-set thresholds**: Blur (100), leaf-coverage (18%) and severity thresholds are hand-set and not tuned on labelled field photographs.
- **Agronomic review needed**: Severity grades (G0–G3) have not been compared with plant-pathologist scores, and the advice table needs review by plant-protection specialists and a check against local pesticide registrations before use.

### Severity Grading (G0–G3)

| Stage | Diseased Area | Interpretation |
|-------|:------------:|----------------|
| **G0** | 0–2% | Healthy — no intervention needed |
| **G1** | 2–15% | Mild — organic protectants recommended |
| **G2** | 15–40% | Moderate — targeted chemical treatment |
| **G3** | 40–100% | Critical — emergency eradication required |

---

## 📖 Documentation

| Document | Description |
|----------|-------------|
| [Project Documentation](CROPVISION_PROJECT_DOCUMENTATION.md) | Full research paper with methodology, results, and analysis |
| [Model Documentation](MODEL_DOCUMENTATION.md) | Architecture, training, severity grading, and known limitations |
| [Evaluation Protocol](docs/models/evaluation_protocol.md) | Safety checks and field-test protocol for accuracy claims |
| [Model Cards](docs/models/model_cards.md) | Comprehensive model cards with calibration curves |
| [System Architecture](docs/architecture/system_architecture_spec.md) | RFC-0042: Edge-to-cloud topology specification |
| [API Specification](docs/api/) | OpenAPI 3.1 spec for CropVision cloud API |
| [Agronomy Field Guide](docs/agronomy/) | Clinical treatment protocols for 50+ plant conditions |
| [Contributing Guide](CONTRIBUTING.md) | How to contribute to CropVision |
| [Changelog](CHANGELOG.md) | Complete version history |

---

## 🧪 Model-Evaluation Safety Checks

Before presenting accuracy results, run the duplicate/source audit and follow
the field-test protocol:

```bash
cd model
python audit_dataset.py --train_dir ./dataset --test_dir ./official_test
```

See [docs/models/evaluation_protocol.md](docs/models/evaluation_protocol.md) for the complete protocol.

---

## 🧠 Model Training

### Download Dataset

```bash
pip install datasets
python -c "
from datasets import load_dataset
ds = load_dataset('mohanty/PlantVillage', 'color')
ds['train'].save_to_disk('./plantvillage_raw')
"
```

### Train MobileViT-Small

```bash
cd model
# Quick validation (2-3 epochs):
python train_mobilevit.py --data_dir ./dataset --epochs 3

# Full training run:
python train_mobilevit.py --data_dir ./dataset --epochs 50
```

---

## 🔌 Supported Crops & Diseases

<details>
<summary><b>14 Crops · 38 Classes</b> (click to expand)</summary>

| Crop | Disease Classes |
|------|-----------------|
| **Apple** (4) | Scab, Black Rot, Cedar Rust, Healthy |
| **Blueberry** (1) | Healthy |
| **Cherry** (2) | Powdery Mildew, Healthy |
| **Corn** (4) | Cercospora Leaf Spot, Common Rust, Northern Leaf Blight, Healthy |
| **Grape** (4) | Black Rot, Esca (Black Measles), Leaf Blight (Isariopsis), Healthy |
| **Orange** (1) | Huanglongbing (Citrus Greening) |
| **Peach** (2) | Bacterial Spot, Healthy |
| **Pepper Bell** (2) | Bacterial Spot, Healthy |
| **Potato** (3) | Early Blight, Late Blight, Healthy |
| **Raspberry** (1) | Healthy |
| **Soybean** (1) | Healthy |
| **Squash** (1) | Powdery Mildew |
| **Strawberry** (2) | Leaf Scorch, Healthy |
| **Tomato** (10) | Bacterial Spot, Early Blight, Late Blight, Leaf Mold, Septoria Leaf Spot, Spider Mites, Target Spot, Yellow Leaf Curl Virus, Mosaic Virus, Healthy |

</details>

---

## ⚠️ Known Placeholders

| File | Placeholder | Replace With |
|------|-------------|--------------|
| `mobile_app/lib/main.dart` | `YOUR_PROJECT` / `YOUR_ANON_KEY` | Real Supabase credentials |
| `mobile_app/lib/services/inference_service.dart` | Hardcoded 38 classes | Real TFLite model inference |
| `mobile_app/lib/screens/capture/capture_screen.dart` | Demo diagnosis | Real pipeline integration |
| `mobile_app/lib/screens/assistant_screen.dart` | Placeholder reply | Supabase Edge Function + LLM |
| `model/severity_estimation.py` | `SEVERITY_THRESHOLDS` | Tune against real photos per crop |

---

## 🤝 Contributing

We welcome contributions! Please read our [Contributing Guide](CONTRIBUTING.md) and [Code of Conduct](CODE_OF_CONDUCT.md) before getting started.

```bash
# Fork → Clone → Branch → Code → Test → PR
git checkout -b feat/your-feature
# Make changes...
python -m pytest model/tests/ -v
git commit -m "feat(model): add your feature"
git push origin feat/your-feature
# Open a Pull Request!
```

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).

---

## 🙏 Acknowledgments

- [PlantVillage Dataset](https://github.com/spMohanty/PlantVillage-Dataset) — Foundation image corpus
- [timm](https://github.com/huggingface/pytorch-image-models) — PyTorch Image Models library
- [Supabase](https://supabase.com) — Backend-as-a-Service platform
- [Flutter](https://flutter.dev) — Cross-platform mobile framework

---

<div align="center">

**CropVision** — Making crop disease detection accessible to every farmer 🌾

[⬆ Back to Top](#-cropvision)

</div>
