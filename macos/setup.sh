#!/bin/bash
# Makes this macOS VM a SuperCI job image (probe): GitHub's runner, a boot-time service that runs one job and powers
# off, no sleep. Run with sudo inside the VM.
set -euo pipefail
B=https://raw.githubusercontent.com/future-framework/carrier-probe/main/macos
mkdir -p /usr/local/superci-runner /usr/local/bin
curl -fsSL https://github.com/actions/runner/releases/download/v2.338.2/actions-runner-osx-arm64-2.338.2.tar.gz -o /tmp/r.tgz
echo "25a065af409ffa317ab4d5a3b614dd15fc9c40f2172bc1b35a1b1258e919a388  /tmp/r.tgz" | shasum -a 256 -c
tar -xzf /tmp/r.tgz -C /usr/local/superci-runner && rm /tmp/r.tgz
curl -fsSL $B/superci-job -o /usr/local/bin/superci-job && chmod 755 /usr/local/bin/superci-job && chown root:wheel /usr/local/bin/superci-job
curl -fsSL $B/dev.superci.job.plist -o /Library/LaunchDaemons/dev.superci.job.plist && chmod 644 /Library/LaunchDaemons/dev.superci.job.plist && chown root:wheel /Library/LaunchDaemons/dev.superci.job.plist
pmset -a sleep 0 displaysleep 0 disksleep 0
echo "SUPERCI-SETUP-DONE"
