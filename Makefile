.DEFAULT_GOAL := help

.PHONY: dev
dev: ## Start Tailwind watcher and Hugo dev server
	@trap 'kill 0' EXIT; npm run watch:css & hugo server

.PHONY: help
help: ## Show available make targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'
