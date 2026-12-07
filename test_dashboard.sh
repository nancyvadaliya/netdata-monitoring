
#!/bin/bash

set -e

echo "Checking Netdata service..."

if ! systemctl is-active --quiet netdata; then
    echo "Netdata is not running. Please install it first."
    exit 1
fi

echo "Installing stress-ng..."
sudo apt update -y
sudo apt install -y stress-ng

echo "Generating CPU load for 90 seconds..."

stress-ng --cpu 1 --timeout 90s --metrics-brief

echo "CPU load test completed!"
echo "Check your Netdata dashboard."

