RUN = docker compose run --rm dev

.PHONY: build check test lint demo shell

build: ## Build the development image
	docker compose build

check: ## Type and ownership check
	$(RUN) blood check

test: ## Run all tests
	$(RUN) blood test

lint: ## Lint the code
	$(RUN) blood lint

demo: ## Try the prompts in your terminal
	$(RUN) blood run demo.main

shell: ## Open a shell in the development container
	$(RUN) bash
