# Cloud Native Lab — Root Makefile
# Provides common targets for managing labs, clusters, linting and validation.
# Run `make help` to see all available targets.

.DEFAULT_GOAL := help

CLUSTER_NAME ?= cloud-native-lab
KIND_CONFIG  := kubernetes-labs/clusters/kind/kind-config.yaml

.PHONY: help
help: ## Show this help message
	@echo "Cloud Native Lab"
	@echo ""
	@echo "Usage: make <target>"
	@echo ""
	@awk 'BEGIN {FS = ":.*##"; printf "%-22s %s\n", "Target", "Description"} \
	  /^[a-zA-Z_-]+:.*?##/ { printf "  %-20s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: check
check: ## Check that required tools are installed
	@bash scripts/check-prerequisites.sh

.PHONY: cluster-create
cluster-create: ## Create a local Kind cluster named $(CLUSTER_NAME)
	@CLUSTER_NAME=$(CLUSTER_NAME) bash scripts/create-kind-cluster.sh

.PHONY: cluster-delete
cluster-delete: ## Delete the local Kind cluster named $(CLUSTER_NAME)
	@CLUSTER_NAME=$(CLUSTER_NAME) bash scripts/delete-kind-cluster.sh

.PHONY: validate
validate: ## Validate Kubernetes manifests
	@bash scripts/validate-manifests.sh

.PHONY: lint
lint: lint-markdown lint-yaml lint-shell ## Run all linters

.PHONY: docs-serve
docs-serve: ## Serve the MkDocs site locally
	@bash scripts/docs-serve.sh

.PHONY: docs-build
docs-build: ## Build the MkDocs site in strict mode
	@python3 -m mkdocs build --strict

.PHONY: lint-markdown
lint-markdown: ## Lint Markdown files
	@echo "Linting Markdown files..."
	@if command -v markdownlint >/dev/null 2>&1; then \
	  markdownlint --config .markdownlint.json '**/*.md'; \
	else \
	  echo "  markdownlint not installed, skipping (npm install -g markdownlint-cli)"; \
	fi

.PHONY: lint-yaml
lint-yaml: ## Lint YAML files
	@echo "Linting YAML files..."
	@if command -v yamllint >/dev/null 2>&1; then \
	  yamllint -c .yamllint.yml .; \
	else \
	  echo "  yamllint not installed, skipping (pip install yamllint)"; \
	fi

.PHONY: lint-shell
lint-shell: ## Lint Bash scripts with ShellCheck
	@echo "Linting shell scripts..."
	@if command -v shellcheck >/dev/null 2>&1; then \
	  find . -name '*.sh' -not -path './.git/*' -exec shellcheck {} +; \
	else \
	  echo "  shellcheck not installed, skipping"; \
	fi

.PHONY: test
test: ## Run available tests
	@echo "Running manifest validation tests..."
	@bash scripts/validate-manifests.sh
	@echo "Tests complete."

.PHONY: clean
clean: ## Remove generated/temporary local files (does NOT delete cluster or namespaces)
	@echo "Cleaning local temporary files..."
	@find . -name '*.log' -not -path './.git/*' -delete 2>/dev/null || true
	@find . -name 'coverage.txt' -not -path './.git/*' -delete 2>/dev/null || true
	@echo "Done."
