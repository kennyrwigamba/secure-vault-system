#!/bin/bash

vault_dir="$HOME/secure_vault"
report_file="$vault_dir/vault_report.txt"

if [[ ! -d "$vault_dir" ]]; then
  echo "Error: $vault_dir does not exist. Run vault_setup.sh first."
  exit 1
fi

: > "$report_file"
risk_found=false

for file in "$vault_dir"/*; do
  if [[ -f "$file" ]]; then
    name=$(basename "$file")
    size=$(stat -c "%s" "$file")
    modified=$(stat -c "%y" "$file")
    perms=$(stat -c "%a" "$file")

    {
      echo "File: $name"
      echo "Size (bytes): $size"
      echo "Last modified: $modified"
      echo "Permissions: $perms"
      # Flag any permission that is more open than 644.
      if [[ "$perms" -gt 644 ]]; then
        echo "⚠️ SECURITY RISK DETECTED"
        risk_found=true
      fi
      echo "----"
    } >> "$report_file"
  fi
done

echo "Vault report created at $report_file"
if $risk_found; then
  echo "Security risk(s) detected. Review the report."
fi
