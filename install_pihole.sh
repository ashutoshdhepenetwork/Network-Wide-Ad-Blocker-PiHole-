#!/bin/bash

# 1. Update the system packages
echo "Updating system..."
sudo apt update && sudo apt upgrade -y

# 2. Install necessary dependencies
echo "Installing dependencies..."
sudo apt install -y curl git basic-install

# 3. Create the Pi-hole configuration directory
sudo mkdir -p /etc/pihole/

# 4. Pre-define setup variables for unattended installation
# This skips the interactive menus by providing the answers beforehand
cat <<EOF | sudo tee /etc/pihole/setupVars.conf
PIHOLE_INTERFACE=eth0
IPV4_ADDRESS=192.168.1.50/24
PIHOLE_DNS_1=8.8.8.8
PIHOLE_DNS_2=8.8.4.4
QUERY_LOGGING=true
INSTALL_WEB_INTERFACE=true
INSTALL_WEB_SERVER=true
LIGHTTPD_ENABLED=true
CACHE_SIZE=10000
DNS_FQDN_REQUIRED=true
DNS_BOGUS_PRIV=true
DNSSEC=false
REV_SERVER=false
BLOCK_ADLIST=https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts
EOF

# 5. Run the official Pi-hole installer with the unattended flag
echo "Starting Pi-hole installation..."
curl -sSL https://install.pi-hole.net | bash /dev/stdin --unattended

echo "Installation Complete!"
