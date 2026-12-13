# Setup and sync: Mac and Windows desktop

How to work on `ml-journey` from both computers, with the same tools, and never lose work.

**The idea:** GitHub holds the one true copy. Code runs on Google Colab from inside VS Code, so both computers run it on the same kind of machine. You **pull** before you start and **push** when you stop.

| | Mac (M3) | Windows desktop |
| --- | --- | --- |
| Editor | VS Code | VS Code |
| Runs the code | Colab server (from VS Code) | Local AMD GPU (kernel **Python 3.12 (ROCm GPU)**), or a Colab server |
| Repo folder | `~/projects/ml-journey` | `C:\Users\WELCOME\projects\ml-journey` |
| Start | `Start ML.command` | VS Code: **Sync Changes** |
| Save | `Save to GitHub.command` | VS Code: **Commit** (or `Save to GitHub.bat`) |

---

## Part 1: set up the Windows desktop (one time, about 10 minutes)

The Mac is already done. Do these steps on the desktop.

### 1. Update VS Code and get this guide

1. Open VS Code. If it shows an **Update** button (top right), click it and let VS Code restart.
2. Open your `ml-journey` folder: **File > Open Folder…** > `C:\Users\WELCOME\projects\ml-journey`.
3. Click the **Source Control** icon on the left (the branch symbol), then **Sync Changes**. This brings the Mac's changes to the desktop, including this guide, the Mac buttons and the shared VS Code settings in `.vscode/`.

> **No `ml-journey` folder on the desktop?** Press **Ctrl+Shift+P**, type **Git: Clone**, paste `https://github.com/Fahimdev07/ml-journey`, and pick `C:\Users\WELCOME\projects` as the place to put it.

### 2. Turn on VS Code's own sync (do this on BOTH computers)

This keeps your extensions, settings and shortcuts identical on both computers. Install something on one computer and it appears on the other.

1. Click the **Accounts** icon (the person, bottom left).
2. Click **Backup and Sync Settings…**.
3. Leave every box ticked, click **Sign in**, choose **GitHub**, and sign in as **Fahimdev07**.

Do the same on the Mac, with the same GitHub account.

### 3. Install the Colab extension

If Settings Sync is already on, it installs this for you within a minute. Otherwise:

1. Click the **Extensions** icon (four squares) on the left.
2. Search **Colab** and install **Colab** by **Google**.
3. If it asks to install **Jupyter** too, say yes.

### 4. Connect a notebook to Colab

1. Open `notebooks/00_start_here.ipynb`.
2. Click **Select Kernel** (top right) > **Colab** > **New Colab Server**, and sign in with your Google account.
3. Pick **T4 GPU** if it is offered, otherwise **CPU**. CPU is free and fine for the first weeks.
4. Click **Run All**. The GPU box should say `GPU ready: True` and `Tesla T4` (or `False` on a CPU server).

Next time, choose **Auto Connect** instead: it reuses your server.

### 5. Use the desktop's own AMD GPU (the main way on Windows)

Your Radeon RX 9070 GRE (12 GB) runs PyTorch through ROCm. The environment is set up once and shared by every folder (see `README.md`).

1. Open a notebook.
2. **Select Kernel** > **Jupyter Kernel** > **Python 3.12 (ROCm GPU)**.
3. Run `notebooks/00_start_here.ipynb`: the GPU box should say `GPU ready: True` and `AMD Radeon RX 9070 GRE`.

Switch to a Colab kernel when you are on the Mac, or if something fails on Windows ROCm. The same code works on both, because PyTorch for AMD also uses the `"cuda"` name.

> **`Start ML.bat` is no longer used.** It opened Jupyter in the browser from a `.venv` inside this repo, which no longer exists. VS Code replaces it.

---

## Part 2: the daily routine (the same on both computers)

### When you START

- **Mac:** double-click `Start ML.command`. **Windows:** open the folder in VS Code and click **Sync Changes**.
- This pulls everything you saved on the other computer.

### When you STOP

1. Press **Cmd+S** (Mac) or **Ctrl+S** (Windows) on every open notebook.
2. Save to GitHub:
   - **In VS Code:** Source Control > type what you did (e.g. `week 1 numpy exercises`) > **Commit**. Because of the shared settings in `.vscode/`, VS Code pushes automatically after every commit.
   - **Or double-click** `Save to GitHub.command` (Mac) or `Save to GitHub.bat` (Windows).
3. Check that the Source Control icon shows no number. That means everything is on GitHub.

### The three rules that keep both computers in sync

1. **Never start without pulling, never stop without pushing.** Unsaved work on one computer is invisible to the other.
2. **Work on a notebook on one computer at a time.** Notebooks are big JSON files; if both computers change the same notebook before syncing, Git cannot merge them neatly.
3. **Load data from the internet, not from a file on your computer.** The Colab server cannot see your local files. Use `pd.read_csv("https://...")`, Kaggle datasets, or `!wget`. Don't commit files bigger than about 50 MB.

### If something goes wrong

- **"Your local changes would be overwritten" or a merge conflict on a notebook:** don't click anything that discards work. Keep both versions by copying your notebook to `notebooks/<name>_copy.ipynb`, then sync, and compare. Ask for help if unsure.
- **Push rejected:** someone (you, on the other computer) pushed first. Click **Sync Changes** again; it pulls first, then pushes.
- **Colab stuck on "Assigning server…":** wait 2–3 minutes. Still stuck? Close the notebook tab, reopen it and choose **Auto Connect**.
- **Colab asks you to buy compute units or says no GPU:** make a new server with **CPU**.

---

## What syncs where

| What | Synced by | Automatic? |
| --- | --- | --- |
| Notebooks, code, this guide | GitHub (`ml-journey`) | No: pull to start, push to stop |
| VS Code settings for this repo (`.vscode/`) | GitHub | Yes, with the repo |
| Extensions, themes, shortcuts | VS Code Settings Sync | Yes, once turned on |
| Roadmap ticks | Web Dev + ML Roadmap tracker | Yes |
| Python packages | Colab (always the same); on Windows, the ROCm environment in `projects\aiml\.venv` | Yes on Colab; set up once on Windows |
