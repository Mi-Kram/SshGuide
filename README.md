# Quick Start

1. Open compose.yml and set ssh user credentials
   ```
   environment:
     SSH_USER: root # Default value
     SSH_PASS: root # Default value
     SSH_PORT: 22   # Default value
   ```

2. Run ssh server
   ```
   docker compose up --build -d
   ```

3. Connect to ssh server
   ```
   > ssh user@host -p <port>
   > pass
   ```
   Example with default credentials on same host:
   ```
   > ssh root@127.0.0.1
   > root
   ```

<br>

### ⭐ Use Termius for convenient connection and file transfer.

<br>

# Useful commands

### 1. File Transfer:

1. Upload:
   ```
   scp <local_path> <user>@<host>:<remote_path>
   ```
2. Download:
   ```
   scp <user>@<host>:<remote_path> <local_path>
   ```
3. Directory:
   ```
   scp -r <local_path> <user>@<host>:<remote_path>
   ```

### 2. Errors

1. On `ssh <user>@<host>`:
   ```
   @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
   @    WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!     @
   @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
   IT IS POSSIBLE THAT SOMEONE IS DOING SOMETHING NASTY!
   Someone could be eavesdropping on you right now (man-in-the-middle attack)!
   It is also possible that a host key has just been changed.
   The fingerprint for the *** key sent by the remote host is
   SHA256:***.
   Please contact your system administrator.
   Add correct host key in C:/Users/<User>/.ssh/known_hosts to get rid of this message.
   Offending ECDSA key in C:/Users/<User>/.ssh/known_hosts:***
   Host key for <host> has changed and you have requested strict checking.
   Host key verification failed.
   ```

   **Solution**. Remove old key:
   ```
   ssh-keygen -R <host>
   # or
   ssh-keygen -R "[<host>]:<port>"
   ```
