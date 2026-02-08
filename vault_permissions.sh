#!/bin/bash

vault_dir="$HOME/secure_vault"

if [[ ! -d "$vault_dir" ]]; then
  echo "Error: $vault_dir does not exist. Run vault_setup.sh first."
  exit 1
fi

update_permission() {
  local file="$1"
  local default_perm="$2"

  # Show current permissions before asking for updates.
  echo "Current permissions for $file:"
  ls -l "$file"

  read -r -p "Update permission? (y/n): " answer
  if [[ "$answer" =~ ^[Yy]$ ]]; then
    read -r -p "Enter new permission (press Enter for default $default_perm): " new_perm
    if [[ -z "$new_perm" ]]; then
      new_perm="$default_perm"
    fi
    chmod "$new_perm" "$file"
    echo "Updated $file to $new_perm"
  else
    echo "Leaving $file unchanged."
  fi
  echo
}

update_permission "$vault_dir/keys.txt" 600
update_permission "$vault_dir/secrets.txt" 640
update_permission "$vault_dir/logs.txt" 644

echo "Final permissions:"
ls -l "$vault_dir"
