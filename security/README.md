[Back](/README.md)

# Security

## Base

1. Update list of packages
   ```
   sudo apt update && apt upgrade -y
   ```


1. Change root password
   ```
   sudo passwd root
   ```

<br>


## Change ssh port

1. Update config: Change ssh port
   ```
   sudo nano /etc/ssh/sshd_config
   ```

   - Set `Port 9737` or another one.
   - Save & Quit.

1. Restart ssh
   ```
   sudo systemctl restart ssh
   ```

<br>


## Create ssh user

1. Create new user
   ```
   sudo adduser user
   sudo usermod -aG sudo user
   ```


1. Update config: Forbid root login & allow only specific users
   ```
   sudo nano /etc/ssh/sshd_config
   ```

   - Set `PermitRootLogin no`.
   - Add next line at the end `AllowUsers user`.
   - Save & Quit.


1. Restart ssh
   ```
   sudo systemctl restart ssh
   ```

<br>


## Use ssh key, forbid password authentication

1. Switch to user
   ```
   sudo su - user
   ```


1. Create directory ssh directory
   ```
   mkdir -p ~/.ssh
   chmod 700 ~/.ssh
   ```


1. Create file to store ssh keys
   ```
   nano ~/.ssh/authorized_keys
   ```

   - Add ssh keys, one on each new line.
   - Save & Quit.
   
   <br>

   ```
   chmod 600 ~/.ssh/authorized_keys
   ```

1. Update config: forbid password authentication
   ```
   sudo nano /etc/ssh/sshd_config
   ```

   - Set `PasswordAuthentication no`.
   - Save & Quit.

1. Restart ssh
   ```
   sudo systemctl restart ssh
   ```

<br>


## Use two-factor authentication

1. Instal package
   ```
   sudo apt install libpam-google-authenticator
   ```

1. Update config: permit password authentication
   ```
   sudo nano /etc/ssh/sshd_config
   ```

   - Set `PasswordAuthentication yes`.
   - Save & Quit.


1. Restart ssh
   ```
   sudo systemctl restart ssh
   ```


1. Setup authenticator
   ```
   google-authenticator
   > y
   ```

   - Use secret code to connect to google authenticator (Phone).
   - Enter first two-factor code.
   - Save backup codes.
   - Agree with each question (y).


1. Update pam config
   ```
   sudo nano /etc/pam.d/sshd
   ```

   - Enter next line under the `@include common-auth`
     ```
     auth required pam_google_authenticator.so
     ```
   - Save & Quit.


1. Update ssh config: permit password authentication
   ```
   sudo nano /etc/ssh/sshd_config
   ```

   - Set `KbdInteractiveAuthentication yes`.
   - Set `UsePAM yes`.
   - Save & Quit.


1. Restart ssh
   ```
   sudo systemctl restart ssh
   ```


1. Reboot server
   ```
   sudo reboot
   ```

<br>


## Port knocking

<br>


## Fail2ban
