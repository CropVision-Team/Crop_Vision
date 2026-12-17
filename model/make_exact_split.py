from pathlib import Path
from collections import defaultdict
import math
import random
import shutil

ROOT = Path(__file__).parent
SOURCES = [ROOT / "dataset", ROOT / "official_test"]

# New folders - your current data will NOT be deleted.
DEV_OUT = ROOT / "dataset_80"
TEST_OUT = ROOT / "official_test_20"

EXTENSIONS = {".jpg", ".jpeg", ".png", ".bmp"}
SEED = 42

if DEV_OUT.exists() or TEST_OUT.exists():
    raise SystemExit(
        "dataset_80 or official_test_20 already exists. "
        "Rename or remove those new folders before running again."
    )

images_by_class = defaultdict(list)

for source in SOURCES:
    for file in source.rglob("*"):
        if file.is_file() and file.suffix.lower() in EXTENSIONS:
            class_name = file.parent.name
            images_by_class[class_name].append(file)

total = sum(len(files) for files in images_by_class.values())
test_target = round(total * 0.20)  # 10,861 images

# Keeps nearly the same number of images from every class in each split.
quotas = {}
remainders = []

for class_name, files in images_by_class.items():
    exact = len(files) * test_target / total
    quotas[class_name] = math.floor(exact)
    remainders.append((exact - quotas[class_name], class_name))

remaining = test_target - sum(quotas.values())

for _, class_name in sorted(remainders, reverse=True)[:remaining]:
    quotas[class_name] += 1

rng = random.Random(SEED)

for class_name, files in images_by_class.items():
    rng.shuffle(files)

    for index, source_file in enumerate(files):
        destination_root = TEST_OUT if index < quotas[class_name] else DEV_OUT
        destination = destination_root / class_name / source_file.name
        destination.parent.mkdir(parents=True, exist_ok=True)

        # Avoids accidental overwriting if two files have the same name.
        if destination.exists():
            destination = destination.with_name(
                f"{source_file.parent.parent.name}_{source_file.name}"
            )

        shutil.copy2(source_file, destination)

dev_count = sum(
    1 for file in DEV_OUT.rglob("*")
    if file.is_file() and file.suffix.lower() in EXTENSIONS
)

test_count = sum(
    1 for file in TEST_OUT.rglob("*")
    if file.is_file() and file.suffix.lower() in EXTENSIONS
)

print("\nExact split created successfully")
print(f"Development: {dev_count:,} ({dev_count / total * 100:.2f}%)")
print(f"Test:        {test_count:,} ({test_count / total * 100:.2f}%)")
print(f"Total:       {total:,}")