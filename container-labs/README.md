# Container Labs

Hands-on exercises for containers, container runtimes, and container security.

## Learning Roadmap

| Area                                       | Topics                                      |
|--------------------------------------------|---------------------------------------------|
| [docker/](docker/)                         | Docker CLI, images, volumes, networks       |
| [containerd/](containerd/)                 | containerd runtime, nerdctl, crictl         |
| [images/](images/)                         | Image layers, building, tagging, pushing    |
| [registries/](registries/)                 | Registry setup, auth, image promotion       |
| [namespaces-and-cgroups/](namespaces-and-cgroups/) | Linux namespaces, cgroups, isolation |
| [buildkit/](buildkit/)                     | Advanced build with BuildKit                |
| [multi-stage-builds/](multi-stage-builds/) | Multi-stage Dockerfiles                     |
| [container-security/](container-security/) | Image scanning, non-root, capabilities      |

## Core Concepts

### Images

- A container image is a layered, read-only filesystem
- Each `RUN`, `COPY`, and `ADD` instruction in a Dockerfile adds a layer
- Images are identified by a digest (SHA256) and optionally a tag
- Use minimal base images: `scratch`, `distroless`, `alpine`, or official slim variants

### Layers

```dockerfile
# Bad: creates unnecessary layers and leaves cache files
RUN apt-get update
RUN apt-get install -y curl

# Good: combine related commands and clean up in the same layer
RUN apt-get update && apt-get install -y curl \
    && rm -rf /var/lib/apt/lists/*
```

### Registries

- Docker Hub: `docker.io/library/nginx:alpine`
- GitHub Container Registry: `ghcr.io/org/image:tag`
- Google Artifact Registry: `us-docker.pkg.dev/project/repo/image:tag`

### Namespaces and cgroups

Containers use Linux kernel features:

- **namespaces**: isolate PID, network, mount, UTS, IPC, user
- **cgroups**: limit CPU, memory, I/O

### Dockerfiles

Key best practices:

- Use specific image tags, not `latest`
- Use non-root users
- Use `.dockerignore` to exclude unnecessary files
- Combine `RUN` commands to minimise layers
- Use multi-stage builds to reduce image size

### Multi-Stage Builds

```dockerfile
# Stage 1: Build
FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -o myapp .

# Stage 2: Runtime (minimal image)
FROM scratch
COPY --from=builder /app/myapp /myapp
ENTRYPOINT ["/myapp"]
```

### Rootless and Non-Root Containers

```dockerfile
# Create a non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser
```

In Kubernetes:
```yaml
securityContext:
  runAsNonRoot: true
  runAsUser: 1000
```

### Image Scanning

Use tools such as Trivy, Grype, or Docker Scout to scan images for vulnerabilities:

```bash
trivy image nginx:latest
```

### containerd Basics

```bash
# crictl: CRI-compatible container inspection
crictl images
crictl pods
crictl ps
crictl logs <container-id>

# nerdctl: Docker-compatible CLI for containerd
nerdctl run -it alpine sh
nerdctl build -t myapp .
```
