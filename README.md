# ml-journey

My machine learning notebooks and projects, following my 30-week Web Dev + ML roadmap.

## Layout

- `notebooks/`: one notebook per topic, e.g. `week01_numpy.ipynb`
- `check_gpu.py`: checks that PyTorch can use the GPU

## Working from two computers

I use this repo from a Windows desktop and a Mac. See **[SETUP_AND_SYNC.md](SETUP_AND_SYNC.md)** for the one-time setup and the daily pull/push routine. Both computers use **VS Code** as the editor: pick a kernel (local AMD GPU or Colab) at the top right of a notebook.

## Two places to run code

| Where | GPU | Use it for |
| --- | --- | --- |
| This PC (kernel **Python 3.12 (ROCm GPU)**) | AMD Radeon RX 9070 GRE, 12 GB, PyTorch 2.15 for ROCm 10.2 | Everyday work |
| Google Colab (kernel **Colab** in VS Code) | NVIDIA T4, or CPU | Long training runs, or if something fails on Windows |

The same code runs in both: PyTorch for ROCm uses the `cuda` device name too.

```python
device = "cuda" if torch.cuda.is_available() else "cpu"
```

## Local setup (Windows, AMD GPU)

The ROCm environment lives **outside this repo**, in `C:\Users\WELCOME\projects\aiml\.venv`, and is registered as a Jupyter kernel named **Python 3.12 (ROCm GPU)**. Any folder can use it, so this repo has no `.venv` of its own. Full details and benchmark results are in `projects\aiml\README.md`.

| Item | Value |
| --- | --- |
| GPU | AMD Radeon RX 9070 GRE (`gfx1201`), 12 GB |
| Driver | AMD Adrenalin 26.11.2 |
| Python | 3.12 (AMD supports 3.11 to 3.14) |
| PyTorch | 2.15.0+rocm10.2.0 |

### Use it in VS Code

1. Open a notebook in this folder.
2. **Select Kernel** (top right) > **Jupyter Kernel** > **Python 3.12 (ROCm GPU)**.
3. Check the GPU from a terminal: `C:\Users\WELCOME\projects\aiml\.venv\Scripts\python.exe check_gpu.py`

### Rebuild it from scratch (only if it breaks)

```powershell
cd C:\Users\WELCOME\projects\aiml
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip

# 1. PyTorch built for ROCm (AMD's command for gfx1201)
python -m pip install --index-url https://stable.repo.amd.com/rocm/whl-next/ "torch[device-gfx1201]==2.15.0+rocm10.2.0" "torchvision[device-gfx1201]==0.29.2+rocm10.2.0" "torchaudio==2.11.1+rocm10.2.0"

# 2. Everything else, then register the kernel
python -m pip install -r C:\Users\WELCOME\projects\ml-journey\requirements.txt
python -m ipykernel install --user --name rocm-gpu --display-name "Python 3.12 (ROCm GPU)"

# 3. Check the GPU
python C:\Users\WELCOME\projects\ml-journey\check_gpu.py
```

Never run a plain `pip install torch` here: it replaces the AMD build with a CPU-only one. If that happens, repeat step 1.

Sources: [AMD ROCm compatibility matrix](https://rocm.docs.amd.com/en/latest/compatibility/compatibility-matrix.html), [AMD PyTorch install](https://rocm.docs.amd.com/projects/ai-ecosystem/en/latest/frameworks/pytorch/install.html)
