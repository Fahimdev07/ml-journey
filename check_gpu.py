"""Check that PyTorch can see and use the GPU.

Works on both machines:
- this PC (AMD RX 9070 GRE, PyTorch built for ROCm)
- Google Colab (NVIDIA GPU, after Runtime > Change runtime type > T4 GPU)

ROCm builds of PyTorch use the same "cuda" name as NVIDIA builds,
so the same code runs in both places.
"""

import torch

print("PyTorch:", torch.__version__)
print("GPU available:", torch.cuda.is_available())

if torch.cuda.is_available():
    print("Device:", torch.cuda.get_device_name(0))
    x = torch.randn(2000, 2000, device="cuda")
    y = x @ x
    torch.cuda.synchronize()
    print("Matrix multiply on GPU works:", tuple(y.shape))
else:
    print("No GPU found: code will run on the CPU.")
