# AI Toolbox
## Base Installation Guide

---

## Contents

1. [Supported Operating Systems](#1-supported-operating-systems)
2. [Install a compilation environment](#2-install-a-compilation-environment)
3. [Install Git and Git LFS](#3-install-git-and-git-lfs)
4. [Install uv](#4-install-uv)
5. [Download the AI-Toolbox repositories](#5-download-the-repositories)
6. [Install the Python environments](#6-install-the-python-environments)

---

### Terms used in this guide

- **PowerShell**: Windows' command-line application.
- **Terminal**: macOS's command-line application.
- **Command**: a line of text you paste or type into PowerShell or Terminal, then press Enter.
- **Repository**: a course folder downloaded from GitHub.
- **Script**: a file that starts an installation or course example. Windows scripts end in `.bat`; macOS scripts end in `.sh`.

> **Copy commands exactly.** The punctuation in a command matters.

## 1. Supported Operating Systems

| Operating system | Support status |
|---|---|
| **Windows** | Supported. Select the appropriate course installation script depending on whether the computer has an NVIDIA GPU. |
| **macOS** | Supported on Macs with Apple silicon. Intel-based Macs are not supported. |
| **Linux** | Linux is currently not supported but the installation procedure can likely easily be adapted to also work for Linux operating systems. |

---

## 2. Install a compilation environment

Some Python packages used in the course need compiler tools during installation. On macOS, this step also installs Git.

### macOS: install Xcode Command Line Tools (includes Git)

1. Open **Terminal**.
2. Run:

```bash
xcode-select --install
```

3. A macOS dialog appears. Choose **Install**.
4. Accept any licence or permission requests and wait until installation completes.
5. Close Terminal, then open a new Terminal window.

#### Verify the compiler and Git

Run these commands one at a time:

```bash
clang --version
make --version
git --version
```

**Success:** Each command displays version information rather than an error.

### Windows: install Visual Studio Build Tools

1. Open **PowerShell**.
2. Copy the complete command below into PowerShell and press Enter. This is one command; the backtick character (`` ` ``) continues it onto the next line.

```powershell
winget install --exact --id Microsoft.VisualStudio.2022.BuildTools `
  --override "--passive --wait --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
```

3. If Windows shows a UAC permission window, choose **Yes**.
4. Wait for the installation to finish. It may take some time.
5. Close every currently open PowerShell window.

#### Verify the compiler

1. Open the **Start** menu.
2. Search for and open:

```text
x64 Native Tools Command Prompt for VS 2022
```

3. Run:

```text
cl
```

**Success:** The output begins with text similar to:

```text
Microsoft (R) C/C++ Optimizing Compiler Version ...
```

---

## 3. Install Git and Git LFS

Git it useful to download small files such as source code whereas Git LFS (*Large File Storage*) can download large files, such as audio and model weights.

### macOS: install Git LFS

Git was installed in Section 2 with the Xcode Command Line Tools. This section installs Git LFS.

1. Open [git-lfs.com](https://git-lfs.com/) in a web browser.
2. Download the **Apple Silicon** version of Git LFS for macOS.
3. Open the downloaded ZIP file to unpack it.
4. Open **Terminal**.
5. Run:

```bash
cd ~/Downloads/git-lfs-*
sudo ./install.sh
```

6. Enter your Mac password if requested. 

#### Verify Git LFS

Open a new Terminal window and run:

```bash
git lfs version
```

**Success:** You should see a Git LFS version number.

### Windows: install Git

1. Open the **Start** menu.
2. Search for **PowerShell** and open it.
3. Paste this command and press Enter:

```powershell
winget install --exact --id Git.Git --source winget
```

4. If Windows displays a **User Account Control (UAC)** prompt, choose **Yes**.
5. When the installation is complete, close PowerShell.

#### Verify Git

Open a **new** PowerShell window and run:

```powershell
git --version
```

**Success:** You should see a version number, such as `git version 2.x.x`.

### Windows: install Git LFS

1. Open [git-lfs.com](https://git-lfs.com/) in a web browser.
2. Download and install the Windows version of Git LFS.
3. Open a new PowerShell window.
4. Run:

```powershell
git lfs install
```

#### Verify Git LFS

```powershell
git lfs version
```

**Success:** You should see a Git LFS version number.

---

## 4. Install uv

[`uv`](https://docs.astral.sh/uv/) manages the Python environments and packages used by the course examples.

### macOS: install uv

1. Open **Terminal**.
2. Run:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

3. When the installation finishes, close Terminal.
4. Open a **new** Terminal window.

#### Verify uv

```bash
uv --version
```

**Success:** You should see a uv version number.

> If Terminal says `uv: command not found`, close Terminal completely, open it again, and retry.

### Windows: install uv

1. Open **PowerShell**.
2. Run:

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

3. When installation finishes, close PowerShell.
4. Open a **new** PowerShell window.

#### Verify uv

```powershell
uv --version
```

**Success:** You should see a uv version number.

---

## 5. Download the AI-Toolbox repositories

So far, there are nine distinct repositories, each covering a specific functionality of the AI-Toolbox.

| Repository | Contents |
|---|---|
| `AIToolbox` | Installation instructions and files, general documentation of motion capture formats |
| `MotionUtilities` | Tools for playing and recording motion data and converting from proprietary motion capture communication protocols to open sound control |
| `MotionAnalysis` | Tools for video-based motion tracking, computation of motion descriptors, motion classification and motion similarity searches / clustering. |
| `MotionTranslation` | Tools for transforming and blending motions. |
| `MotionContinuation` | Tools for continuing motion. |
| `MotionDuet` | Tools for generating motions for a second dancer in a duet. |
| `MotionSimulation` | Tools for simulating motions for non-anthropomorphic morphologies |
| `MotionSonification` | Tools for translating motion into sound. |
| `MotionVisualisation` | Tools for translating motion into visuals and moving lights. |

Create a root folder that will contain all the repositories. You can choose any name and location for this root folder. For the installation to work properly, all the repositories must be downloaded into this root folder. 

### For each repository, follow the procedure

1. Open **Terminal** on macOS or **PowerShell** on Windows.
2. Move into your root folder you want the repository be downloaded into. 

```bash
cd <path-to-your-root-folder>
```

3. Download the repository:

```bash
git clone https://github.com/bisnad/<name-of-the-repository>
```

4. Wait for the command to complete. Do not close the window during the download. Once the download completes, your folder should now contain

```text
<name-of-the-repository>
```

### macOS: open `.sh` files in Terminal

The repository provides bash shell scripts for convenience to automate certain installation steps and the starting of python scripts. For these scripts to be double-clickable, the Finder has to be configured to open the shell scripts in Terminal:

1. In Finder, open `AIToolbox`.
2. Navigate to `Installers/run_installation_macos.sh`.
3. Select the file and press **Command + I** to open **Get Info**.
4. Under **Open with**, select **Terminal**.
5. Click **Change All...** if you want every `.sh` file to open in Terminal.
6. Confirm the change if macOS asks.

---

## 6. Install the Python environments

The installation script prepares each repository for your operating system. It copies the correct `uv` project files (`pyproject.toml`) to the relevant folders.

### macOS: run the installation script

1. In Finder, open:

```text
AIToolbox/Installers
```

2. Double-click:

```text
run_installation_macos-cpu.sh
```

3. Terminal opens and runs the script.
4. Wait until the script completes.

### Windows: run the installation script

First determine whether your PC has an NVIDIA graphics card (GPU):

1. Right-click the **Start** button and choose **Device Manager**.
2. Expand **Display adapters**.
3. If an item includes **NVIDIA**, use the NVIDIA installer. Otherwise, use the CPU installer.

| Your computer | Script to run |
|---|---|
| Windows PC with an NVIDIA GPU | `AIToolbox/Installers/run_installation_windows_cuda.bat` |
| Windows PC without an NVIDIA GPU | `AIToolbox/Installers/run_installation_windows_cpu.bat` |

Then:

1. Open File Explorer.
2. Navigate to `AIToolbox/Installers`.
3. Double-click the correct `.bat` file.
4. A command window opens. Wait for it to finish.

> If Windows displays a security warning, first confirm that the file is inside the `CAS_AISoundMotion_2026` folder downloaded from the official course link. Then choose to run it.

---

