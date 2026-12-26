# Workstation Environment

**Last audited:** 2026-12-26  
**Purpose:** Document the hardware and software environment used by the Simourgh Studio ComfyUI workstation.

## 1. Hardware

| Component | Specification |
|---|---|
| CPU | AMD Ryzen 9 9950X |
| CPU configuration | 16 cores / 32 threads |
| RAM | 64 GB |
| GPU | NVIDIA GeForce RTX 4080 |
| GPU memory | 15.99 GB |
| Motherboard | Gigabyte X870E AORUS ELITE WIFI7 |

## 2. Operating System

| Component | Specification |
|---|---|
| Operating system | Windows 10 Pro |
| Build | 10.0.19045 |

## 3. ComfyUI Installation

| Component | Location |
|---|---|
| ComfyUI installation | `D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI` |
| Shared model directory | `D:\Comfy-Desktop\ComfyUI-Shared\models` |
| Local model directory | `D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\models` |
| Custom nodes | `D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\custom_nodes` |
| Python virtual environment | `D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\.venv` |

**Model storage arrangement:** ComfyUI uses both a shared model directory and its local model directory. Model inventory documentation must account for both locations.

## 4. Software Runtime

| Component | Verified version / value |
|---|---|
| ComfyUI revision | `e99239bf30d448c613b640a05e352dfe41d3834f` |
| Python | 3.13.12 (64-bit) |
| PyTorch | 2.12.1+cu130 |
| CUDA runtime reported by PyTorch | 13.0 |
| CUDA availability | True |
| Accelerate | 1.16.0 |

**Python executable:**

`D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\.venv\Scripts\python.exe`

## 5. Environment Verification

The following checks were completed during the audit:

- [x] Python environment identified.
- [x] ComfyUI revision recorded.
- [x] PyTorch version recorded.
- [x] CUDA availability confirmed.
- [x] NVIDIA GPU detected.
- [x] GPU memory reported.
- [x] Installed Python dependencies checked with `pip check`.
- [x] No broken package requirements reported by `pip check`.

## 6. Documentation Notes

- Model weights and generated media are stored locally and must not be committed to this GitHub repository.
- Model inventory must include both shared and local model directories.
- Software versions and hardware specifications represent the workstation at the audit date, not a permanent configuration.
- Future automated audits should regenerate this document when relevant environment changes are detected.
