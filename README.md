# ml-journey

My machine learning notebooks and projects, following my 30-week Web Dev + ML roadmap.

## Layout

- `notebooks/`: one notebook per topic, e.g. `week01_numpy.ipynb`
- `check_gpu.py`: checks that PyTorch can use the GPU

## Working from two computers

I use this repo from a Windows desktop and a Mac. See **[SETUP_AND_SYNC.md](SETUP_AND_SYNC.md)** for the one-time setup and the daily pull/push routine. On the Mac, use `Start ML.command` and `Save to GitHub.command` in place of the `.bat` buttons.

## Two places to run code

| Where | GPU | Use it for |
| --- | --- | --- |
| This PC | AMD Radeon RX 9070 GRE, PyTorch for ROCm 7.2.1 | Everyday work |
| Google Colab | NVIDIA T4 (Runtime > Change runtime type > T4 GPU) | Long training runs, or if something fails on Windows |

The same code runs in both: PyTorch for ROCm uses the `cuda` device name too.

```python
device = "cuda" if torch.cuda.is_available() else "cpu"
```

### Colab and GitHub

- Open: File > Open notebook > GitHub, then search `Fahimdev07/ml-journey`.
- Save: File > Save a copy in GitHub, into `notebooks/`.
- Run `git pull` on this PC before working on a notebook you saved from Colab.

## Local setup (Windows, AMD GPU)

Needs Python 3.12 (the AMD wheels support only 3.12) and AMD graphics driver 26.2.2.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip

# 1. ROCm libraries
pip install --no-cache-dir `
    https://repo.radeon.com/rocm/windows/rocm-rel-7.2.1/rocm_sdk_core-7.2.1-py3-none-win_amd64.whl `
    https://repo.radeon.com/rocm/windows/rocm-rel-7.2.1/rocm_sdk_devel-7.2.1-py3-none-win_amd64.whl `
    https://repo.radeon.com/rocm/windows/rocm-rel-7.2.1/rocm_sdk_libraries_custom-7.2.1-py3-none-win_amd64.whl `
    https://repo.radeon.com/rocm/windows/rocm-rel-7.2.1/rocm-7.2.1.tar.gz

# 2. PyTorch built for ROCm
pip install --no-cache-dir `
    https://repo.radeon.com/rocm/windows/rocm-rel-7.2.1/torch-2.9.1%2Brocm7.2.1-cp312-cp312-win_amd64.whl `
    https://repo.radeon.com/rocm/windows/rocm-rel-7.2.1/torchaudio-2.9.1%2Brocm7.2.1-cp312-cp312-win_amd64.whl `
    https://repo.radeon.com/rocm/windows/rocm-rel-7.2.1/torchvision-0.24.1%2Brocm7.2.1-cp312-cp312-win_amd64.whl

# 3. Everything else
pip install -r requirements.txt

# 4. Check the GPU
python check_gpu.py
```

Never run a plain `pip install torch` here: it replaces the AMD build with a CPU-only one. If that happens, repeat steps 1 and 2.

Source: [AMD: PyTorch via PIP on Windows](https://rocm.docs.amd.com/projects/radeon-ryzen/en/latest/docs/install/installrad/windows/install-pytorch.html)
