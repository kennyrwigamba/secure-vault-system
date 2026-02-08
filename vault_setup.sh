#!/bin/bash

vault_dir="$HOME/secure_vault"

# Create the vault directory if it does not exist.
mkdir -p "$vault_dir"

# Initialize the vault files with a welcome message.
echo "Welcome to the Secure Vault - keys" > "$vault_dir/keys.txt"
echo "Welcome to the Secure Vault - secrets" > "$vault_dir/secrets.txt"
echo "Welcome to the Secure Vault - logs" > "$vault_dir/logs.txt"

echo "Secure Vault setup complete."
ls -l "$vault_dir"
