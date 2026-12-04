#!/bin/bash

# Ensure script is run as root
if [ "$EUID" -ne 0 ]; then
  printf "❌ Please run this script as root user (sudo -i)\n\n\n"
  exit 1
fi

echo ""
echo "➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖"
echo "         DUAL NODE RESIDENTIAL SERVER SERIES"
echo "  N8N Installer w/n8n-compose.yml + .env"
echo "➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖➖"
echo ""

# Questions for end-user
read -p "📂 Enter installation path ([Enter]=/DATA/AppData/n8n): " APP_PATH
APP_PATH=${APP_PATH:-/DATA/AppData/n8n}
read -p "📂 Enter environment filename ([Enter]=n8n.env): " ENV_NAME
ENV_NAME=${ENV_NAME:-n8n.env}
ENV_PATH="$APP_PATH/$ENV_NAME"

# Check if the environment file exists
if [ ! -f "$ENV_PATH" ]; then
  printf "\n❌ Environment file not found!\n"
  printf "   Please ensure key-value pairs exist on $ENV_PATH\n\n\n"
  exit 1
fi
printf "➡️ Environment file status: Found!\n"

# Validate that required variables are loaded
source "$ENV_PATH"
if 
   [ -z "$N8N_VERSION" ] || [ -z "$POSTGRES_VERSION" ] || 
   [ -z "$APPDATA_PATH" ] ||  [ -z "$FILES_PATH" ] || [ -z "$TZ" ] || 
   [ -z "$N8N_PROTOCOL" ] || [ -z "$N8N_HOST" ] || 
   [ -z "$N8N_PROXY_HOPS" ] || [ -z "$PORT_MAP" ]
   [ -z "$DB_NAME" ] || [ -z "$DB_USERNAME" ] || [ -z "$DB_PASSWORD" ] ||
   [ -z "$N8N_ENCRYPTION_KEY" ] ; then
  printf "❌ Error: At least one key/value missing or empty in $ENV_PATH\n\n\n"
  exit 1
fi
printf "✅ Environment file: Scanned!\n"

echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
echo "               Captured key values"
echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
# Source the file and automatically strip any trailing carriage returns from variables
while IFS='=' read -r key value; do
  # Skip comments and empty lines
  [[ "$key" =~ ^#.*$ ]] || [ -z "$key" ] && continue
  # Trim carriage returns if present
  value=$(echo "$value" | tr -d '\r')
  export "$key"="$value"
  printf " $key"="$value\n"
done < $ENV_PATH
echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
printf "✅ Key-values captured!\n"

read -p "❓ Agree to install n8n-server with the key-values above? (Enter-type yes or no): " AGREE_INSTALL
AGREE_INSTALL=${AGREE_INSTALL:-no}
if [[ "${AGREE_INSTALL,,}" == "yes" ]]; then
  # Fetch remote template via curl and substitute variables into n8n-template.yml
  printf "🎼 Fetching and composing environment file. ($APP_PATH)\n"
  curl -sfL "https://raw.githubusercontent.com/dragonmarsx/ZimaX2/refs/heads/main/stacks/apps/n8n-template.yml" | envsubst > $APP_PATH/n8n-compose.yml

  printf "🎼 Creating local bridge network.\n"
  docker network inspect n8n_net >/dev/null 2>&1 || docker network create n8n_net
  docker network ls -f name=n8n_net

  #below is 'docker compose up -d' equivalent
  casaos-cli app-management install -f "$APP_PATH/n8n-compose.yml"
  printf "🕔 Give ZimaOS a couple of minutes to complete the installation.\n"
  printf "⚙️ Check progress on ZimaOS web dashboard.  It will succeed after a moment!\n\n"
  read -t 5

  printf "✏️ Renaming script with extension '.executed.txt' to avoid accidental re-run.\n"
  # Capture absolute path and filename of this script.
  ABS_PATH="$(readlink -f "${BASH_SOURCE[0]}")"
  SCRIPT_PATH="$(dirname "$ABS_PATH")"
  mv "$ABS_PATH" "$SCRIPT_PATH/n8n-installer.executed.txt"
  printf "Done.\n\n\n"
  exit 1
fi
printf "❌ Canceling installation of n8n-server.\n"
printf "   To re-attempt, execute the same installation script.\n\n\n"
