# Go Cheatsheet

A quick reference for Go commands and patterns used in this repository.

## Module Management

```bash
# Initialize a module
go mod init github.com/example/mymodule

# Add dependencies
go get k8s.io/client-go@v0.30.2

# Tidy dependencies
go mod tidy

# Verify dependencies
go mod verify

# List dependencies
go list -m all
```

## Building

```bash
# Build binary
go build -o bin/myapp .

# Build for Linux (cross-compile)
GOOS=linux GOARCH=amd64 go build -o bin/myapp .

# Run directly
go run main.go
go run main.go --flag value
```

## Testing

```bash
# Run all tests
go test ./...

# Run with verbose output
go test -v ./...

# Run specific test
go test -run TestMyFunction ./...

# Run with coverage
go test -coverprofile=coverage.out ./...
go tool cover -html=coverage.out

# Run benchmarks
go test -bench=. ./...
```

## Code Quality

```bash
# Format code
gofmt -w .

# Check formatting
gofmt -l .

# Run vet
go vet ./...

# Run staticcheck
staticcheck ./...
```

## Common Patterns

```go
// Error handling
result, err := someFunction()
if err != nil {
    return fmt.Errorf("someFunction: %w", err)
}

// Context usage
ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
defer cancel()

// Defer cleanup
f, err := os.Open("file.txt")
if err != nil {
    return err
}
defer f.Close()
```

## Kubernetes Client Pattern

```go
// Build config from kubeconfig
config, err := clientcmd.BuildConfigFromFlags("", kubeconfig)

// Create clientset
clientset, err := kubernetes.NewForConfig(config)

// List Pods
pods, err := clientset.CoreV1().Pods(namespace).List(ctx, metav1.ListOptions{})
```
