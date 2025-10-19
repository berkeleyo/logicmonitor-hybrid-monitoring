#!/usr/bin/env bash
# Install LogicMonitor Collector on Linux (placeholder). No secrets stored.

set -euo pipefail

LM_ACCOUNT="${LM_ACCOUNT:-your-account}"
COLLECTOR_URL="${COLLECTOR_URL:-https://downloads.logicmonitor.com/collector/logicmonitor-collector.bin}"

echo "Installing LogicMonitor Collector for account: ${LM_ACCOUNT}"

curl -fsSL "${COLLECTOR_URL}" -o /tmp/lm-collector.bin
chmod +x /tmp/lm-collector.bin
sudo /tmp/lm-collector.bin -q

echo "Collector installed. Register via LM portal or API and assign to a device group."
