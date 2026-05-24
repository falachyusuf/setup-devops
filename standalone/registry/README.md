
### PLEASE USE THIS STEP BEFORE YOU RUN MAKE REGISTRY

## 1. Install Apache Utils

Required for generating `htpasswd` authentication file.

Ubuntu/Debian:

```bash
sudo apt update
sudo apt install apache2-utils -y
```

## 2. Move into registry directory and make auth file folder
```bash
cd standalone/registry
mkdir -p auth
```

## 3. Generate username & password
``` bash
htpasswd -Bc auth/htpasswd admin
```

## 4. Run the service