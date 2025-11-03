POETRY=poetry run
.PHONY: all format lint test clean help

# Default target: run all
all: format lint test

# Format Python code with Black
format:  ## Format code in src/ using Black
	$(POETRY) black src/

# Lint Python code with Ruff
lint:    ## Check code in src/ using Ruff
	$(POETRY) ruff check src/

# Run tests with pytest
test:    ## Run tests using pytest
	$(POETRY) pytest

# Clean up pyc files and __pycache__ directories
clean:   ## Remove pyc files and __pycache__ folders
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -delete

# Show help
help:    ## Show all available commands
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'
