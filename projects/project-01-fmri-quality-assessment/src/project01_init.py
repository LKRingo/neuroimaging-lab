
import sys
import numpy as np
import scipy as sp
import pandas as pd
import nibabel as nib
import nilearn


def print_environment():
    print("Python:", sys.version)
    print("NumPy:", numpy.__version__)
    print("SciPy:", scipy.__version__)
    print("Pandas:", pandas.__version__)
    print("NiBabel:", nibabel.__version__)
    print("Nilearn:", nilearn.__version__)

### PATHS & DATASET SELECTION
import config

PROJECT_ROOT = config.PROJECTS_DIR / "project-01-fmri-quality-assessment"
DATASET_DIR = config.RAW_DATA_DIR / "ds114"
RESULTS_DIR =  PROJECT_ROOT/ "results"

print("Config loaded:", config.__file__)
print("Repository root:", config.REPO_ROOT)
print("Project root:", PROJECT_ROOT)
print("Raw data:", config.RAW_DATA_DIR)
print("Dataset:", DATASET_DIR)

assert DATASET_DIR.exists(), "Dataset directory not found"

print("\nConfiguration loaded successfully.")
