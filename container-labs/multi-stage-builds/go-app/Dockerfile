# syntax=docker/dockerfile:1

# =============================================================================
# Stage 1: Build
# =============================================================================
FROM golang:1.22-alpine AS builder

# Install CA certificates (needed for HTTPS calls in the final image)
RUN apk add --no-cache ca-certificates

WORKDIR /build

# Copy go module files first for layer caching
COPY go.mod go.sum ./
RUN go mod download

# Copy source code
COPY . .

# Build a statically linked binary
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -ldflags="-w -s" -o /app/server .

# =============================================================================
# Stage 2: Runtime
# Use distroless for a minimal, secure runtime image
# =============================================================================
FROM gcr.io/distroless/static:nonroot

# Copy CA certificates from builder
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/

# Copy the binary
COPY --from=builder /app/server /server

# Use non-root user (nonroot user is uid=65532 in distroless)
USER nonroot:nonroot

EXPOSE 8080

ENTRYPOINT ["/server"]
