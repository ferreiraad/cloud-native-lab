# Multi-Stage Builds

Multi-stage builds reduce image size and improve security by separating the build
environment from the runtime environment.

## Examples

- [go-app/](go-app/) — A minimal Go application using distroless runtime

## Key Benefits

- Final image contains only what is needed to run the application
- Build tools and source code do not end up in the production image
- Reduces attack surface
- Reduces image pull time and storage

> See [../README.md](../README.md) for container lab context.
