# Multi-Stage Build: Go Application

A secure, minimal Go application container using a multi-stage Dockerfile.

## Overview

This example demonstrates:

- Multi-stage Docker builds to minimise image size
- Statically linked Go binary
- Distroless runtime image (no shell, no package manager)
- Non-root user
- CA certificate handling

## Build

```bash
docker build -t go-app:latest .
```

## Run

```bash
docker run -p 8080:8080 go-app:latest
curl http://localhost:8080/health
```

## Why Distroless?

Distroless images contain only the application and its runtime dependencies.
They do not include a shell, package manager, or other tools found in standard
Linux distributions. This significantly reduces the attack surface.

## Image Size Comparison

| Stage       | Base Image              | Approximate Size |
|-------------|-------------------------|-----------------|
| Builder     | golang:1.22-alpine      | ~300 MB          |
| Final       | distroless/static       | ~3-5 MB          |

## Security Features

- No shell in the final image
- Non-root user (`nonroot`, uid=65532)
- Statically linked binary (no dynamic dependencies)
- `-ldflags="-w -s"` strips debug symbols and DWARF info
