.PHONY: \
	install-nginx \
	install-docker \
	init-swarm \
	deploy-portainer \
	portainer-status \
	portainer-logs \
	postgres-up \
	postgres-down \
	postgres-restart \
	postgres-logs \
	postgres-ps \
	redis-up \
	redis-down \
	redis-restart \
	redis-logs \
	redis-ps \
	registry-up \
	registry-down \
	registry-restart \
	registry-logs \
	registry-ps \
	wireguard-up \
	wireguard-down \
	wireguard-restart \
	wireguard-logs \
	wireguard-ps

install-nginx:
	bash scripts/nginx.sh

install-docker:
	bash scripts/docker.sh

init-swarm:
	bash scripts/swarm.sh

# =========================
# PORTAINER
# =========================

deploy-portainer:
	bash scripts/portainer.sh deploy

portainer-status:
	bash scripts/portainer.sh status

portainer-logs:
	bash scripts/portainer.sh logs

# =========================
# POSTGRESQL
# =========================

postgres-up:
	bash scripts/postgres.sh up

postgres-down:
	bash scripts/postgres.sh down

postgres-restart:
	bash scripts/postgres.sh restart

postgres-logs:
	bash scripts/postgres.sh logs

postgres-ps:
	bash scripts/postgres.sh ps

# =========================
# REDIS/KEYDB
# =========================

redis-up:
	bash scripts/redis.sh up

redis-down:
	bash scripts/redis.sh down

redis-restart:
	bash scripts/redis.sh restart

redis-logs:
	bash scripts/redis.sh logs

redis-ps:
	bash scripts/redis.sh ps

# =========================
# REGISTRY --> private registry
# =========================
registry-up:
	bash scripts/registry.sh up

registry-down:
	bash scripts/registry.sh down

registry-restart:
	bash scripts/registry.sh restart

registry-logs:
	bash scripts/registry.sh logs

registry-ps:
	bash scripts/registry.sh ps

# =========================
# WIREGUARD
# =========================
wireguard-up:
	bash scripts/wireguard.sh up

wireguard-down:
	bash scripts/wireguard.sh down

wireguard-restart:
	bash scripts/wireguard.sh restart

wireguard-logs:
	bash scripts/wireguard.sh logs

wireguard-ps:
	bash scripts/wireguard.sh ps