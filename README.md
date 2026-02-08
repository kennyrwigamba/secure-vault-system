# Secure Vault System

This project builds a small, vault in Linux. Each script has a clear role so a reader can understand the workflow at a glance.

## What each file does

- vault_setup.sh: Creates the vault folder in your home directory and initializes keys.txt, secrets.txt, and logs.txt with welcome text.
- vault_permissions.sh: Shows current permissions for each vault file, asks if you want to change them, and applies safe defaults when you press Enter.
- vault_ops.sh: Runs an interactive menu to add secrets, update existing secrets, add log entries with timestamps, and deny access to keys.
- vault_monitor.sh: Scans each file in the vault, records size/modified time/permissions, and flags any permission that is more open than 644.
- vault_report.txt: Generated output from vault_monitor.sh; it records the latest scan results.

## How to run (in order)

From the project folder:

```bash
chmod +x vault_setup.sh vault_permissions.sh vault_ops.sh vault_monitor.sh
./vault_setup.sh
./vault_permissions.sh
./vault_ops.sh
./vault_monitor.sh
```

## Location of the vault

All files are created under $HOME/secure_vault.
