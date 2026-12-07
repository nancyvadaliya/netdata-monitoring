#!/bin/bash

set -e

echo "Stopping Netdata service..."

sudo systemctl stop netdata || true

echo "Downloading Netdata installer..."

wget -O /tmp/netdata-kickstart.sh \
https://get.netdata.cloud/kickstart.sh

echo "Uninstalling Netdata..."

sudo sh /tmp/netdata-kickstart.sh --uninstall

echo "Netdata cleanup completed!"
