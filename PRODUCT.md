# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

- **Primary User**: Smallholder farmers, rural field hands, and agricultural extension scouts.
- **Situation**: Standing directly in rural outdoor fields under variable sunlight, assessing crop leaves with visible spots, lesions, or curling, with limited or no cellular internet connectivity.
- **Core Job**: Rapidly identify whether a crop leaf is infected, diagnose the exact disease pathogen, quantify the severity of foliar damage, and obtain immediate, practical recovery actions (organic or chemical) without laboratory delays.

## Product Purpose

CropVision provides an edge-native, real-time crop disease detection and agronomic intelligence system that operates fully offline on budget mobile devices. Success means delivering an accurate, verified diagnosis and actionable severity-graded recovery plan in under 5 seconds in the field, preventing catastrophic crop failure while eliminating premature or unnecessary chemical pesticide spraying.

## Positioning

Unlike cloud-dependent agricultural apps that fail without connectivity, or legacy CNN models that produce confident false diagnoses on arbitrary non-leaf photos, CropVision enforces a strict on-device pre-inference quality gate (Laplacian blur and HSV foliar validation), runs an INT8-quantized lightweight Vision Transformer (MobileViT-Small, 5.8 MB), and provides quantitative lesion area severity grading (G0–G3) tied directly to actionable FRAC-coded chemical and organic advisory in 10 languages.

## Operating Context

- **Physical Environment**: Outdoor crop fields, greenhouses, and orchards under harsh direct sunlight, heavy canopy shadows, or high humidity.
- **Physical Demands**: One-handed phone operation, dirty or gloved hands, physical fatigue, and quick decision-making while walking field rows.
- **Connectivity**: Rural offline-first; intermittent or zero 2G/4G bandwidth. All core scanning, verification, inference, severity estimation, and advisory operate completely locally on-device. Telemetry syncs asynchronously when network connectivity resumes.
- **Hardware Profile**: Low-to-mid-range Android smartphones (e.g., Snapdragon 680, 3GB–4GB RAM) with entry-level camera sensors.

## Capabilities and Constraints

- **Capabilities**:
  - Image Quality Verification: Real-time Laplacian blur variance detection ($\ge 100$) and exposure check to reject unreadable images.
  - Foliar Validation Gate: HSV green/plant pixel segmentation ($\ge 18\%$) ensuring only genuine crop leaves are evaluated.
  - Disease Classification: 38 pathological and healthy classes across 14 crops (Apple, Blueberry, Cherry, Corn, Grape, Orange, Peach, Bell Pepper, Potato, Raspberry, Soybean, Squash, Strawberry, Tomato).
  - Quantitative Severity Staging: HSV necrotic lesion segmentation calculating diseased foliar percentage across 4 biological stages:
    - **G0 (Healthy)**: 0% – 2% affected leaf area
    - **G1 (Mild Infection)**: 2% – 15% affected leaf area
    - **G2 (Moderate Infection)**: 15% – 40% affected leaf area
    - **G3 (Critical Outbreak)**: 40% – 100% affected leaf area
  - Actionable Agronomic Advisory: Stage-specific FRAC-coded active chemical ingredients, certified organic bio-controls (neem, *Trichoderma*, *Bacillus subtilis*), waiting periods, and cultural hygiene recommendations.
  - Multilingual Localization: Native app-wide localization in 10 languages (English, Hindi, Tamil, Telugu, Marathi, Bengali, Gujarati, Punjabi, Spanish, Swahili) with persistent locale selection.
  - Phenological Crop Tracking: Date-based growth stage tracking and harvest timing estimation.
  - Telemetry & Outbreak Sync: Asynchronous syncing to Supabase PostgreSQL 15 with PostGIS spatial clustering and Row-Level Security (RLS).
- **Constraints**:
  - Mobile model binary must remain under 10 MB with sub-50ms inference latency.
  - Cannot require cloud GPU calls for core field diagnosis.
  - High contrast and legible typography essential for outdoor visibility in bright sunlight.

## Brand Commitments

- **Name**: CropVision
- **Voice**: Practical, grounded, scientifically rigorous, and supportive; speaks to farmers with direct clarity rather than academic jargon.
- **Visual Identity Constraints**: Deep forest canopy greens (`#2D5A27`, `#1E3A1A`), dark earth charcoal surfaces (`#121811`, `#1A2218`), vibrant chlorotic / status accents (electric leaf neon, rust alerts, amber warnings), high-legibility sans-serif typography, tactile iconography, and high contrast for outdoor legibility.

## Evidence on Hand

- **Validated Dataset**: 54,305 high-resolution leaf images across 14 crops and 38 classes, rigorously deduplicated and audited against data leakage via dHash.
- **Held-Out Test Benchmarks**: MobileViT-Small achieving 98.56% official accuracy, 5.8 MB INT8 model size, and 43ms execution on mobile hardware.
- **Codebase & Architecture**:
  - Mobile app: Complete cross-platform Flutter application with 56/56 passing tests.
  - Backend: Supabase schema, PostGIS spatial tracking, FastAPI REST gateway, and full agronomic advisory knowledge base.
  - Live deployment: Deployed web showcase at `https://g066website.vercel.app/`.

## Product Principles

1. **Never Lie to the Farmer**: Block unverified or ambiguous photos at the gate rather than delivering a high-confidence false diagnosis.
2. **Action Over Label**: Stating a disease name is insufficient; always provide quantitative severity (G0–G3) paired with concrete organic and chemical treatments.
3. **Offline Sovereignty**: The core diagnostic flow must function completely without cellular connectivity or external servers.
4. **Field-First Usability**: High visual contrast, large touch targets, clear color-coded severity badges, and native mother-tongue localization for seamless one-handed field operation.
5. **Sustainable Agronomy**: Distinguish early mild stages from advanced epidemics to minimize unnecessary chemical pesticide expenditure and environmental runoff.

## Accessibility & Inclusion

- Multi-language inclusivity supporting 10 regional dialects across major farming communities in India and globally.
- High-contrast visual modes to combat outdoor sunlight glare.
- Large, distinct touch targets ($\ge 48\times 48\text{ dp}$) to accommodate one-handed field operation with dirty or gloved hands.
- Colorblind-safe multi-modal severity indicators (pairing color with distinct leaf geometry, percentage readouts, and clear text labels).
