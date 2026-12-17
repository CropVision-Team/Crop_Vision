from pathlib import Path, PurePosixPath
from huggingface_hub import hf_hub_download
import zipfile
import shutil

ROOT = Path.cwd()
TRAIN_DIR = ROOT / "dataset"
TEST_DIR = ROOT / "official_test"
REPO = "mohanty/PlantVillage"

if TRAIN_DIR.exists() and any(TRAIN_DIR.iterdir()):
    raise SystemExit("dataset is not empty. Stopping to protect existing files.")
if TEST_DIR.exists() and any(TEST_DIR.iterdir()):
    raise SystemExit("official_test is not empty. Stopping to protect existing files.")

print("Downloading PlantVillage image archive (about 2.18 GB)...")
archive = hf_hub_download(
    repo_id=REPO, filename="data.zip", repo_type="dataset"
)

print("Downloading official train and test lists...")
train_file = hf_hub_download(
    repo_id=REPO, filename="splits/color_train.txt", repo_type="dataset"
)
test_file = hf_hub_download(
    repo_id=REPO, filename="splits/color_test.txt", repo_type="dataset"
)

def read_manifest(path):
    return [
        line.strip().replace("\\", "/").removeprefix("./")
        for line in Path(path).read_text(encoding="utf-8-sig").splitlines()
        if line.strip()
    ]

train_paths = read_manifest(train_file)
test_paths = read_manifest(test_file)

with zipfile.ZipFile(archive, "r") as zf:
    members = zf.namelist()
    normalized = {
        name.replace("\\", "/").lstrip("./"): name
        for name in members
        if not name.endswith("/")
    }

    first = train_paths[0]
    if first in normalized:
        prefix = ""
    else:
        match = next(
            (name for name in normalized if name.endswith("/" + first)),
            None
        )
        if match is None:
            raise RuntimeError(
                "Could not match manifest paths to the ZIP. "
                "No images were organized; please send this error."
            )
        prefix = match[:-len(first)]

    def organize(paths, destination, split_name):
        count = 0
        for rel in paths:
            parts = PurePosixPath(rel).parts
            if len(parts) < 4 or parts[0:2] != ("raw", "color"):
                raise RuntimeError(f"Unexpected manifest path: {rel}")

            archive_name = normalized.get(prefix + rel)
            if archive_name is None:
                raise RuntimeError(f"Image missing from archive: {rel}")

            class_name = parts[2]
            output = destination / class_name / parts[-1]
            output.parent.mkdir(parents=True, exist_ok=True)

            with zf.open(archive_name) as source, output.open("wb") as target:
                shutil.copyfileobj(source, target)

            count += 1
            if count % 5000 == 0:
                print(f"{split_name}: organized {count} images...")

        return count

    TRAIN_DIR.mkdir(parents=True, exist_ok=True)
    TEST_DIR.mkdir(parents=True, exist_ok=True)

    train_count = organize(train_paths, TRAIN_DIR, "Training")
    test_count = organize(test_paths, TEST_DIR, "Official test")

print("\nDataset preparation complete.")
print("Training images:", train_count)
print("Official test images:", test_count)
print("Training classes:", len(list(TRAIN_DIR.iterdir())))
print("Training directory:", TRAIN_DIR)
print("Official test directory:", TEST_DIR)
