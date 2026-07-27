# Docker Cheatsheet

A quick reference for common Docker commands.

## Images

```bash
# Pull an image
docker pull nginx:alpine

# List images
docker images
docker image ls

# Build an image
docker build -t myapp:latest .
docker build -t myapp:latest -f Dockerfile.prod .

# Remove image
docker rmi myapp:latest
docker image prune -a   # Remove unused images
```

## Containers

```bash
# Run a container
docker run nginx
docker run -d nginx                           # Detached
docker run -it busybox /bin/sh                # Interactive
docker run --name myapp -p 8080:80 nginx      # Named with port mapping
docker run --rm busybox echo hello            # Remove on exit
docker run -e VAR=value nginx                 # Environment variable

# List containers
docker ps                  # Running containers
docker ps -a               # All containers

# Stop and remove
docker stop <name>
docker rm <name>
docker stop $(docker ps -q)   # Stop all

# Logs
docker logs <name>
docker logs -f <name>          # Follow

# Execute into container
docker exec -it <name> /bin/sh
```

## Volumes

```bash
docker volume create myvolume
docker volume ls
docker run -v myvolume:/data nginx
docker run -v $(pwd):/app nginx    # Bind mount
```

## Networks

```bash
docker network ls
docker network create mynet
docker run --network mynet nginx
docker network inspect mynet
```

## Dockerfile Tips

```dockerfile
# Use specific tags, not latest
FROM nginx:1.27-alpine

# Reduce layers
RUN apt-get update && apt-get install -y pkg1 pkg2 \
    && rm -rf /var/lib/apt/lists/*

# Use non-root user
RUN adduser -D appuser
USER appuser

# Copy only what is needed
COPY --chown=appuser:appuser app /app

# Use ENTRYPOINT + CMD pattern
ENTRYPOINT ["nginx"]
CMD ["-g", "daemon off;"]
```

## System

```bash
docker system df          # Disk usage
docker system prune       # Remove unused resources
docker stats              # Live resource usage
docker info               # System information
```
