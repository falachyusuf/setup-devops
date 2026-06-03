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

```bash
htpasswd -Bc auth/htpasswd admin
```

You will be prompted to enter a password. This credential will be used when logging in to the private registry.

## 4. Run the Service

Return to the project root directory and start the registry service:

```bash
cd ../../
make registry-up
```

## 5. Verify the Service

Check if the registry container is running:

```bash
make registry-ps
```

View registry logs:

```bash
make registry-logs
```

## 6. Login to Registry

Login using the username and password created in step 3:

```bash
docker login localhost:5000
```

Example:

```text
Username: admin
Password: ********
```

If authentication succeeds, Docker will display:

```text
Login Succeeded
```

## 7. Push an Image to Registry

Pull a sample image:

```bash
docker pull nginx
```

Tag the image:

```bash
docker tag nginx localhost:5000/nginx:latest
```

Push the image:

```bash
docker push localhost:5000/nginx:latest
```

## 8. Verify the Image

Remove the local image:

```bash
docker rmi localhost:5000/nginx:latest
```

Pull the image back from the registry:

```bash
docker pull localhost:5000/nginx:latest
```

If the image is downloaded successfully, your private registry is working correctly.

## Registry Management Commands

| Command                 | Description          |
| ----------------------- | -------------------- |
| `make registry-up`      | Start registry       |
| `make registry-down`    | Stop registry        |
| `make registry-restart` | Restart registry     |
| `make registry-logs`    | View registry logs   |
| `make registry-ps`      | View registry status |

## Registry Storage

Registry images are stored in:

```text
standalone/registry/data
```

Authentication file:

```text
standalone/registry/auth/htpasswd
```

## Production Recommendations

Before using the registry in production:

* Configure a domain or subdomain (e.g. `registry.example.com`)
* Put NGINX in front of the registry as a reverse proxy
* Enable HTTPS/TLS certificates
* Restrict access using a firewall or VPN
* Backup the `data` directory regularly
* Avoid exposing the registry directly to the public internet without TLS

Recommended architecture:

```text
Internet
    │
    ▼
NGINX (HTTPS)
    │
    ▼
Docker Registry
```
