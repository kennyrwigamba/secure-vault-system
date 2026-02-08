
#!/bin/bash

vault_dir="$HOME/secure_vault"
secrets_file="$vault_dir/secrets.txt"
logs_file="$vault_dir/logs.txt"
keys_file="$vault_dir/keys.txt"

if [[ ! -d "$vault_dir" ]]; then
  echo "Error: $vault_dir does not exist. Run vault_setup.sh first."
  exit 1
fi

# Loop until the user chooses Exit.
while true; do
  echo ""
  echo "Secure Vault Menu"
  echo "1) Add Secret"
  echo "2) Update Secret"
  echo "3) Add Log Entry"
  echo "4) Access Keys"
  echo "5) Exit"

  read -r -p "Choose an option: " choice

  case "$choice" in
    1)
      read -r -p "Enter new secret: " new_secret
      echo "$new_secret" >> "$secrets_file"
      echo "Secret added."
      ;;
    2)
      read -r -p "Enter the secret to replace: " old_secret
      read -r -p "Enter the new secret: " updated_secret
      if grep -qF "$old_secret" "$secrets_file"; then
        sed -i "s|$old_secret|$updated_secret|g" "$secrets_file"
        echo "Secret updated."
      else
        echo "No match found."
      fi
      ;;
    3)
      read -r -p "Enter log entry: " log_entry
      # Timestamp each log entry for audit history.
      timestamp=$(date "+%Y-%m-%d %H:%M:%S")
      echo "$timestamp - $log_entry" >> "$logs_file"
      echo "Log entry added."
      ;;
    4)
      echo "ACCESS DENIED 🚫"
      ;;
    5)
      echo "Exiting."
      break
      ;;
    *)
      echo "Invalid option. Try again."
      ;;
  esac
done
