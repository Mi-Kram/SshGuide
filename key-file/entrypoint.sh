#!/usr/bin/env bash
set -euo pipefail

SSH_USER="${SSH_USER:-admin}"
SSH_PORT="${SSH_PORT:-22}"

# Check PUBLIC_KEY
if [[ -z "${PUBLIC_KEY:-}" ]]; then
  echo "ERROR: PUBLIC_KEY env is empty. Provide a public key." >&2
  exit 1
fi

mkdir -p /var/run/sshd

# Setup port
if grep -qE '^#?Port ' /etc/ssh/sshd_config; then
  sed -i "s/^#\?Port .*/Port ${SSH_PORT}/" /etc/ssh/sshd_config
else
  echo "Port ${SSH_PORT}" >> /etc/ssh/sshd_config
fi

# Setup user
if [[ "$SSH_USER" == "root" ]]; then
  echo "User root is not allowed"
  exit 1
fi

if grep -qE '^#?PermitRootLogin ' /etc/ssh/sshd_config; then
  sed -i 's/^#\?PermitRootLogin .*/PermitRootLogin no/' /etc/ssh/sshd_config
else
  echo 'PermitRootLogin no' >> /etc/ssh/sshd_config
fi

# Create user
if ! id -u "${SSH_USER}" >/dev/null 2>&1; then
  useradd -m -s /bin/bash "${SSH_USER}"
fi
usermod -p '*' "${SSH_USER}" >/dev/null 2>&1 || true

# Setup authorized_keys
HOME_DIR="$(getent passwd "${SSH_USER}" | cut -d: -f6)"

# Setup ssh keys
umask 077
mkdir -p "${HOME_DIR}/.ssh"
printf "%s\n" "${PUBLIC_KEY}" > "${HOME_DIR}/.ssh/authorized_keys"

chown -R "${SSH_USER}:${SSH_USER}" "${HOME_DIR}/.ssh"
chmod 700 "${HOME_DIR}/.ssh"
chmod 600 "${HOME_DIR}/.ssh/authorized_keys"

# Host keys (for sshd)
ssh-keygen -A >/dev/null 2>&1 || true

exec /usr/sbin/sshd -D -e
