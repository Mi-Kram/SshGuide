[Back](/README.md)

# Errors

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
   ```
   ```
   ssh-keygen -R "[<host>]:<port>"
   ```
