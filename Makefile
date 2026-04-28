# Makefile for running apps with uv
# Usage examples:
#   make setup          # create venv and install deps (first time)
#   make run            # runs APP (default: zensical)
#   make run APP=foo    # runs foo instead
#   make dev            # runs with --reload (dev mode)

.DEFAULT_GOAL := help

UV ?= uv
APP ?= zensical

.PHONY: setup run dev install help

setup:
	@echo "Setting up environment with uv"
	@$(UV) venv
	@$(UV) sync

run:
	@echo "Running $(APP) with $(UV)"
	@$(UV) run $(APP) serve

build:
	@echo "Build Project"
	@$(UV) run $(APP) build

install:
	@echo "Installing dependencies with uv"
	@if [ -f pyproject.toml ]; then \
		$(UV) sync; \
	elif [ -f requirements.txt ]; then \
		$(UV) pip install -r requirements.txt; \
	else \
		echo "No pyproject.toml or requirements.txt found"; \
		exit 1; \
	fi

help:
	@echo "Makefile targets:"
	@echo "  make setup   # Create venv and install deps (first time)"
	@echo "  make run     # Run app (default APP=$(APP))"
	@echo "  make dev     # Run in dev mode (--reload)"
	@echo "  make install # Install deps (pyproject.toml > requirements.txt)"
	@echo "  make help    # Show this help"