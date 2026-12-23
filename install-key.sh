#!/bin/sh
set -e
mkdir -p /root/.ssh && chmod 700 /root/.ssh
KEY='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICr7376kAm6IJnO3R3LsoTYHfxpvllAWWLclPPDqqAKl dsh-portal'
grep -qF "$KEY" /root/.ssh/authorized_keys 2>/dev/null || printf '%s\n' "$KEY" >> /root/.ssh/authorized_keys
chmod 600 /root/.ssh/authorized_keys
echo KEY_INSTALLED
