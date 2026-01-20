#!/usr/bin/env bash
set -euo pipefail

SSH_USER="${SSH_USER:-root}"
SSH_PASS="${SSH_PASS:-root}"
SSH_PORT="${SSH_PORT:-22}"

mkdir -p /var/run/sshd

# Настроим порт, который слушает sshd
if grep -qE '^#?Port ' /etc/ssh/sshd_config; then
  sed -i "s/^#\?Port .*/Port ${SSH_PORT}/" /etc/ssh/sshd_config
else
  echo "Port ${SSH_PORT}" >> /etc/ssh/sshd_config
fi

# Создать/обновить пользователя и пароль
if [ "${SSH_USER}" = "root" ]; then
  echo "root:${SSH_PASS}" | chpasswd
else
  if ! id -u "${SSH_USER}" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "${SSH_USER}"
  fi
  echo "${SSH_USER}:${SSH_PASS}" | chpasswd
fi

exec /usr/sbin/sshd -D -e
