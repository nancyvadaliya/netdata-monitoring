
#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Updating Ubuntu packages..."
sudo apt update -y

echo "Installing required utilities..."
sudo apt install -y wget curl

echo "Downloading Netdata installer..."
wget -O /tmp/netdata-kickstart.sh \
https://get.netdata.cloud/kickstart.sh

echo "Installing Netdata stable release..."
sudo sh /tmp/netdata-kickstart.sh \
--release-channel stable \
--non-interactive

echo "Configuring CPU alert..."
sudo install -D -m 0644 \
"$SCRIPT_DIR/config/cpu_usage.conf" \
/etc/netdata/health.d/cpu_usage.conf

echo "Reloading Netdata health configuration..."
sudo netdatacli reload-health

echo "Checking Netdata service..."
sudo systemctl status netdata --no-pager

echo "Netdata installation and configuration completed!"
echo "Dashboard: http://YOUR_EC2_PUBLIC_IP:19999"

