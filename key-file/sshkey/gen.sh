#!/bin/bash

PRIVATE_KEY_FILE="sshkey"
ENV_FILE="public.env"

rm -f $PRIVATE_KEY_FILE $PRIVATE_KEY_FILE.pub
ssh-keygen -t ed25519 -f "$PRIVATE_KEY_FILE" -N "" -q -C "test@key"

if [ $? -ne 0 ]; then
    echo "failed to generate ssh key!"
    exit 1
fi

PUBLIC_KEY=$(cat "$PRIVATE_KEY_FILE.pub")
echo "PUBLIC_KEY=\"$PUBLIC_KEY\"" > "$ENV_FILE"
