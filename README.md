# 🧰 CLI Scripts Collection

A personal toolkit of shell scripts categorized by purpose — Git, system cleanup, Docker, and more.  
Designed for fast setup, easy updates, and global access on any machine.

---

## ⚙️ Installation

Clone this repo and run the installer:

```bash
git clone git@github.com:noxiousghost/SapScripts.git
cd SapScripts
./install.sh
```

This script:

- Creates symlinks in `~/.local/bin`
- Detects new or modified scripts automatically
- Cleans broken symlinks
- Leaves existing user files untouched

---

## 🚀 Usage Examples

```bash
# Delete all git branches starting with AB-
delete-branches AB-

# Clean all node_modules recursively
cleanup-node-modules
```

---

## 🧩 Adding New Scripts

1. Add your `.sh` file under an appropriate category in `src/`
   (e.g. `src/system/cleanup-temp.sh`)
2. Make it executable:

   ```bash
   chmod +x src/system/cleanup-temp.sh
   ```

3. Re-run the installer:

   ```bash
   ./install.sh
   ```

Your new script will now be globally available.

---
