#!/usr/bin/env python
"""
train_all_models.py  -  train every comparison model with the SAME recipe, then build the
real comparison table.   Put this file in  Crop_Vision/model/  (next to train_cropvision.py).

Why this exists
---------------
train_cropvision.py already works for any timm backbone, but only mobilevit_s was ever run.
The files in model/architectures/ are NOT used by training. This script runs the real thing
for each backbone, one after another, resumable, and finally calls compare_models.py.

Usage (from the model folder)
-----------------------------
  python train_all_models.py --data_dir ./dataset --test_dir ./official_test --epochs 30
  python train_all_models.py ... --only efficientnet_b0 convnext_atto      # subset
  python train_all_models.py ... --seeds 42 43 44                          # 3 runs -> mean +/- std
  python train_all_models.py ... --dry_run                                 # just print commands

Re-running skips models that already finished (a DONE file is written), and resumes a model
that was interrupted (uses its *_last.pt).

Needs a GPU. On Kaggle / Colab free T4 expect roughly 1-2 h per model for 30 epochs.
"""

import argparse
import subprocess
import sys
from pathlib import Path

# paper name -> timm name
BACKBONES = {
    "MobileViT-Small": "mobilevit_s",
    "MobileViT-v2": "mobilevitv2_100",
    "XCiT-Nano-12": "xcit_nano_12_p16_224",
    "DeiT-Tiny/16": "deit_tiny_patch16_224",
    "ConvNeXt (atto)": "convnext_atto",
    "EfficientNet-B0": "efficientnet_b0",
    "DenseNet-121": "densenet121",
}
# DE-HVT is not in timm. Either implement it yourself or remove it from the paper table.


def check_names(names):
    import timm

    bad = [n for n in names if not timm.is_model(n)]
    if bad:
        sys.exit(f"Unknown timm model names (try `timm.list_models('*{bad[0][:6]}*')`): {bad}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data_dir", required=True)
    ap.add_argument("--test_dir", required=True)
    ap.add_argument("--outlier_dir", default=None)
    ap.add_argument("--runs_dir", default="runs")
    ap.add_argument("--epochs", type=int, default=30)
    ap.add_argument("--batch_size", type=int, default=32)
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--seeds", type=int, nargs="+", default=[42])
    ap.add_argument(
        "--only", nargs="+", default=None, help="timm names to run, e.g. efficientnet_b0"
    )
    ap.add_argument("--dry_run", action="store_true")
    ap.add_argument("--skip_compare", action="store_true")
    args = ap.parse_args()

    todo = [(p, t) for p, t in BACKBONES.items() if not args.only or t in args.only]
    if not todo:
        sys.exit(f"--only matched nothing. Valid: {list(BACKBONES.values())}")
    if not args.dry_run:
        check_names([t for _, t in todo])

    here = Path(__file__).resolve().parent
    best_ckpts = []
    for seed in args.seeds:
        for paper_name, timm_name in todo:
            out = Path(args.runs_dir) / f"{timm_name}_seed{seed}"
            done, last = out / "DONE", out / f"{timm_name}_cropvision_last.pt"
            best = out / f"{timm_name}_cropvision_best.pt"
            if done.exists():
                print(f"[skip] {paper_name} seed {seed}: already finished")
                best_ckpts.append(str(best))
                continue
            cmd = [
                sys.executable,
                str(here / "train_cropvision.py"),
                "--data_dir",
                args.data_dir,
                "--test_dir",
                args.test_dir,
                "--backbone",
                timm_name,
                "--epochs",
                str(args.epochs),
                "--batch_size",
                str(args.batch_size),
                "--workers",
                str(args.workers),
                "--seed",
                str(seed),
                "--output_dir",
                str(out),
            ]
            if args.outlier_dir:
                cmd += ["--outlier_dir", args.outlier_dir]
            if last.exists():
                cmd += ["--resume", str(last)]
                print(f"[resume] {paper_name} seed {seed}")
            print(f"\n=== {paper_name} ({timm_name}) seed {seed} ===\n" + " ".join(cmd))
            if args.dry_run:
                continue
            out.mkdir(parents=True, exist_ok=True)
            rc = subprocess.run(cmd).returncode
            if rc != 0:
                print(
                    f"!! {paper_name} failed (exit {rc}). "
                    "Fix and re-run; finished models are skipped."
                )
                continue
            done.write_text("ok")
            best_ckpts.append(str(best))

    if args.dry_run or args.skip_compare or not best_ckpts:
        return
    # compare_models.py needs one checkpoint list with identical class order; train_cropvision
    # always uses ImageFolder order, so this holds.
    cmd = [
        sys.executable,
        str(here / "compare_models.py"),
        "--test_dir",
        args.test_dir,
        "--out",
        str(Path(args.runs_dir) / "model_comparison.csv"),
        "--checkpoints",
        *best_ckpts,
    ]
    print("\n=== comparison ===\n" + " ".join(cmd))
    subprocess.run(cmd)


if __name__ == "__main__":
    main()
