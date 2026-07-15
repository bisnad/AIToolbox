#!/bin/bash

# Installation Script for Ultralytics Conda Environmen
# MacOS GPU/CPU Version

CONDA_PATH="$HOME/opt/anaconda3"
ENV_NAME="ultralytics"
PYTHON_VERSION=3.10
source "$CONDA_PATH/bin/activate"

# Add Conda Channels
conda config --add channels conda-forge

# Create Conda Environment
echo "Create Conda Environment"
conda create --name $ENV_NAME python=$PYTHON_VERSION -y
conda activate $ENV_NAME

# Set the path of the directory that contains the shell script
SCRIPT_PATH=$(cd "$(dirname "$0")"; pwd -P)

# Change into the directory that contains the shell script
cd "$SCRIPT_PATH"

# Install Packages
echo "Install Packages"

echo "Install mamba"
conda install mamba -y

echo "Install Pytorch and OpenCV"
mamba install pytorch torchvision opencv -y

echo "Install ultralytics"
mamba install ultralytics -y

echo "Install scipy"
mamba install scipy -y

echo "Install pandas"
mamba install pandas -y

echo "Install matplotlib"
mamba install matplotlib -y

echo "Install seaborn"
mamba install seaborn -y

echo "Install pillow"
mamba install pillow -y 

echo "Install pyyaml"
mamba install pyyaml -y

echo "Install pyqt"
mamba install pyqt -y

echo "Install pyqtgraph"
mamba install pyqtgraph -y

echo "Install pyopengl"
mamba install pyopengl -y

echo "Install tensorboardX"
mamba install tensorboardX -y

echo "Install tqdm"
mamba install tqdm -y

echo "Install easydict"
mamba install easydict -y

echo "Install prettytable"
mamba install prettytable -y

echo "Install chumpy"
mamba install chumpy -y

echo "Install imageio-ffmpeg"
mamba install imageio-ffmpeg -y

echo "Install ipdb"
mamba install ipdb -y

echo "Install pytorch-metric-learning"
mamba install pytorch-metric-learning -y

echo "Install smplx"
pip install smplx

echo "Install roma"
pip install roma  

echo "Install python-osc"
pip install python-osc

echo "Install fbx"
pip install fbx-2020.3.7-cp310-cp310-macosx_10_15_universal2.whl

echo "enable mps to cpu fallback"
conda env config vars set PYTORCH_ENABLE_MPS_FALLBACK=1
conda deactivate
conda activate $ENV_NAME

echo Anaconda environment $ENV_NAME has been created and activated.

read -p "Press any key to exit..." -n 1 -s
