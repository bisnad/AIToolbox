REM Installation Script for Ultralytics Conda Environment
REM Windows GPU/CPU Version

set CONDA_PATH=C:\Users\%USERNAME%\anaconda3
set ENV_NAME=ultralytics
set PYTHON_VERSION=3.10
call %CONDA_PATH%\Scripts\activate.bat

REM Add Conda Channels
call conda config --add channels conda-forge

REM Create Conda Environment
echo Create Conda Environment
call conda create --name %ENV_NAME% python=%PYTHON_VERSION% -y
call conda activate %ENV_NAME%

echo Install Packages

echo Install mamba
call conda install mamba -y

echo Install Pytorch and OpenCV
call mamba install pytorch torchvision opencv -y

echo Install ultralytics
call mamba install ultralytics -y

echo Install scipy
call mamba install scipy -y

echo Install pandas
call mamba install pandas -y

echo Install matplotlib
call mamba install matplotlib -y

echo Install seaborn
call mamba install seaborn -y

echo Install pillow
call mamba install pillow -y 

echo Install pyyaml
call mamba install pyyaml -y

echo Install pyqt
call mamba install pyqt -y

echo Install pyqtgraph
call mamba install pyqtgraph -y

echo Install pyopengl
call mamba install pyopengl -y

echo Install tensorboardX
call mamba install tensorboardX -y

echo Install tqdm
call mamba install tqdm -y

echo Install easydict
call mamba install easydict -y

echo Install prettytable
call mamba install prettytable -y

echo Install chumpy
call mamba install chumpy -y

echo Install imageio-ffmpeg
call mamba install imageio-ffmpeg -y

echo Install ipdb
call mamba install ipdb -y

echo Install pytorch-metric-learning
call mamba install pytorch-metric-learning -y

echo Install smplx
pip install smplx

echo Install roma
pip install roma  

echo Install python-osc
pip install python-osc

echo Install fbx
pip install fbx-2020.3.7-cp310-none-win_amd64.whl 

echo Anaconda environment %ENV_NAME% has been created and activated.

pause
