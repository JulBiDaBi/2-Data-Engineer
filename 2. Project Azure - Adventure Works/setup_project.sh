#!/bin/bash

# Define project root path
HOME="$PWD"

echo "Current HOME directory: $HOME"

# Create project folder structure
mkdir -p "$HOME"/{scripts,docs,reports/{dax,exports},data/{raw,processed}}

# Create requested files
touch "$HOME/README.md"
touch "$HOME/scripts/data_extraction.py"
touch "$HOME/docs/project_structure.md"
touch "$HOME/docs/steps.md"
touch "$HOME/reports/AdventureWorks_Report.pbix"

echo "Project structure successfully created."

# Create abd activate Python virtual environment
python -m venv "$HOME/Env_Azure_AdventureWorks"
source "$HOME/Env_Azure_AdventureWorks/bin/activate"

## Add virtual environment to .gitignore
echo "Env_Azure_AdventureWorks/" > "$HOME/.gitignore"
echo "Virtual environment successfully created and activated."

# Install dependencies
pip install -U pipreqs sphinx sphinx-rtd-theme

# Generate 'requirements.txt' file
pipreqs "$HOME"

# Initialize Sphinx documentation
cd "$HOME/docs"
sphinx-quickstart --quiet
echo "Sphinx documentation initialized."
