[Back](/README.md)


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
