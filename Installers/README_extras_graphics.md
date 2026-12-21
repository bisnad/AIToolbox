# AI-Toolbox

## Graphics Drivers Installation Guide

---

## Contents

1. [Update NVidia GPU Drivers](#1-update_nvidia_gpu_drivers)
2. [Download and install Cuda](#2-install-cuda)
3. [Download and install Cudnn](#3-install-cudnn)

All the machine learning models that are included in the AI-Toolbox can be easily trained on a regular consumer PC as long as the PC is equipped with a dedicated NVidia graphics card. Training on a computer without a Nvidia GPU is also possible but takes considerably longer. 

To setup a Windows PC with NVidia GPU for training machine learning models, some of the following steps are required whereas others are optional.

---

## 1. Update NVidia GPU Drivers (recommended)

NVidia GPU drivers can easily be installed through the NVidia App. This application can be downloaded from [here](https://www.nvidia.com/en-us/software/nvidia-app/). To update the drive, run the NVidia App, click on the "Drivers" icon in column on the left which opens the drivers page. If a driver update is available, a green "Download" button will be shown of the drivers page. Clicking this button will start the download and installation process for the new driver. When prompted with the option to "express install" or "custom install" the driver, chose "express install".

![Nvidia_App](docs_media/Nvidia_App.png)

## 2. Download and install CUDA (optional)

This step is optional since the base installation procedure automatically installs CUDA in the corresponding python environment. If you need to have CUDA installed for the entire operating system and not only the python environment, then this procedure does so.

CUDA is NVidia's proprietary platform and programming interface for parallel computing on GPUs. 

The AI-Toolbox has been developed and tested with CUDA version 11.8. The CUDA installer can be downloaded from the NVidia [website](https://developer.nvidia.com/cuda-downloads). 

When executing the CUDA installer, it is recommended to chose the "Custom" instead of the "Express" installation option. Then, when selecting the driver components for installation, only select "CUDA" and deselect "Other components" and "Driver components".

![CUDA_installer](docs_media/CUDA_installer.png)

## 3. Download and install cuDNN (optional)

This step is optional since the base installation procedure automatically installs cuDNN in the corresponding python environment. If you need to have cuDNN installed for the entire operating system and not only the python environment, then this procedure does so.

cuDNN is GPU accelerated library for running Deep Neural Networks. Downloading cuDNN requires a NVidia user account.  Such an account can be created for free [here](https://nvidia.custhelp.com/app/utils/create_account). Make sure that you select a cuDNN version that is compatible with the CUDA version that you installed in the previous step.

Once downloaded, extract the zip archive and manually copy the content of the "bin", "include" and lib" directories into the corresponding directories in the CUDA folder. The CUDA folder is located in C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA. 
