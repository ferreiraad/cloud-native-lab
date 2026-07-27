# list-pods Makefile

BINARY := bin/list-pods
MAIN   := main.go

.DEFAULT_GOAL := help

.PHONY: help
help: ## Show this help
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*?##/ { printf "  %-15s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: build
build: ## Build the binary
	@mkdir -p bin
	go build -o $(BINARY) $(MAIN)

.PHONY: run
run: ## Run with default flags
	go run $(MAIN)

.PHONY: test
test: ## Run tests
	go test ./...

.PHONY: fmt
fmt: ## Format Go code
	gofmt -w .

.PHONY: vet
vet: ## Run go vet
	go vet ./...

.PHONY: clean
clean: ## Remove build artefacts
	rm -rf bin/

.PHONY: tidy
tidy: ## Run go mod tidy
	go mod tidy
