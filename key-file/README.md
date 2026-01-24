[Back](/README.md)

# Key File

## SSH-KEYGEN

```
ssh-keygen -t ed25519 -C "your_email@example.com"
```

- `-t ed25519` - specify algorithm
- `-C "comment"` - set comment
- `-f output_keyfile` - set destination file key path
- `-b bits` - specify a key length of bits for enhanced security (`-t rsa`)



## Key Locations

1. **Private Key**: The file without an extension (e.g., `id_ed25519`) is your private key and must be kept secret on your local machine.

2. **Public Key**: The file with the `.pub` extension (e.g., `id_ed25519.pub`) is your public key and can be safely shared and uploaded to the servers you wish to access. 



## Key Usage

1. **Private key** must be kept on your local machine.
2. **Public key** can be shared with your remote server.
3. Copy your public key:
   ```
   cat ~/.ssh/your_key.pub
   ```
4. Put the content to the remote server in the file `~/.ssh/authorized_keys`.
5. Use the key:
   ```
   ssh -i your_key_path user@host
   ``` 

<br>

# Docker example

1. Generate ssh key:
   - Unix: `./sshkey/gen.sh`
   - Windows: `./sshkey/gen.bat`

2. Open compose.yml and set SSH_USER:
   ```
   environment:
     SSH_USER: "admin"
   ```

3. Run ssh server
   ```
   docker compose up --build -d
   ```

4. Connect to ssh server
   ```
   > ssh -i ./sshkey/sshkey admin@127.0.0.1
   ```
