# U-Net for Satellite Building Segmentation

This project explores U-Net architectures for satellite building segmentation, starting with fundamental convolutions and image processing techniques.

## Setup

### Prerequisites
- Python 3.12

### Installation

1. Create and activate virtual environment:
```bash
python -m venv venv

# On Windows:
venv\Scripts\activate

# On Linux/Mac:
source venv/bin/activate
```

2. Install dependencies:
```bash
pip install --upgrade pip
pip install -r requirements.txt
```

3. Register the kernel with Jupyter:
```bash
python -m ipykernel install --user --name=unet-segmentation --display-name "Python (U-Net Segmentation)"
```

4. Launch Jupyter Notebook:
```bash
jupyter notebook
```

## Project Structure

```
.
├── notebooks/          # Jupyter notebooks for exploration
├── src/               # Source code
├── data/              # Dataset (not tracked in git)
├── models/            # Saved models (not tracked in git)
├── requirements.txt   # Python dependencies
└── README.md          # This file
```

## Getting Started

Start with the notebooks in the `notebooks/` directory to explore:
1. Basic convolutions and image processing
2. U-Net architecture implementation
3. Satellite image segmentation

## Data Utilities

Reusable helpers live under `src/data/`:

- `patch_utils.py` builds a tile index, loads imagery/masks, and slices paired patches.
- `paris_dataset.py` exposes a `ParisBuildingDataset` that streams patches on-the-fly for PyTorch training.

Example:

```python
from pathlib import Path
from src.data import patch_utils
from src.data.paris_dataset import ParisBuildingDataset

paris_root = Path("data/Paris")
tile_df = patch_utils.build_tile_index(paris_root)
patch_index = patch_utils.generate_patch_index(
    tile_df[tile_df["has_buildings"]],
    patch_size=512,
    stride=256,
    min_positive_fraction=0.01,
)
dataset = ParisBuildingDataset(pd.DataFrame(patch_index))
sample = dataset[0]
print(sample["image"].shape, sample["mask"].shape)
```

These utilities will be used in the upcoming U-Net training notebook to feed the model with balanced image/mask patches.

