# 0. CONTEXT
#*******************************************************************************************
# This script aims to download and extract 10 different datasets of Work Adventure from Kaggle.
#*******************************************************************************************

# 1. Setup Configuration

# 1.1. Importing requested libraries
import os 
import kagglehub
import shutil

# 1.2. Setting up the working directory
HOME = os.getcwd()

# 2. Download and Save Datasets

# 2.1. Download Adventure Works Dataset
print("Extracting Adventure Works Dataset...")
path = kagglehub.dataset_download("ukveteran/adventure-works")
print(
    f"Path to dataset siles: {path}\n"
    "Adventure Works Dataset extracted successfully!"
)

# 2.2. Save the datasets
print("Saving datasets...")
RAW_DIR = os.path.join(HOME, "data", "raw")

for item in os.listdir(path):
    source = os.path.join(path, item)
    destination = os.path.join(RAW_DIR, item)
    shutil.move(source, destination)

print("Datasets saved successfully!")