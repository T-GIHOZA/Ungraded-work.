#!usr/bin/bash

VAULT_DIR="$HOME/secure_vault"

if [ ! -d "$VAULT_DIR" ]; then
    echo "❌ Error: secure_vault does not exist."
    exit 1
fi

update_permissions() {
    local file="$1"
    local default_perm="$2"

    echo
    ls -l "$file"
    read -p "Update permissions for $(basename "$file")? (y/n): " choice

    if [[ "$choice" == "y" ]]; then
        read -p "Enter new permission (e.g., 600): " perm
        if [ -z "$perm" ]; then
            chmod "$default_perm" "$file"
        else
            chmod "$perm" "$file"
        fi
    elif [ -z "$choice" ]; then
        chmod "$default_perm" "$file"
    fi
}

update_permissions "$VAULT_DIR/keys.txt" 600
update_permissions "$VAULT_DIR/secrets.txt" 640
update_permissions "$VAULT_DIR/logs.txt" 644

echo
echo "📋 Final file permissions:"
ls -l "$VAULT_DIR"
