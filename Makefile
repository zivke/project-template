.DEFAULT_GOAL := help
.PHONY: build test check clean help

## build: build the project
build:
	@echo ">> nothing to build yet"

## test: run the tests
test:
	@echo ">> no tests yet"

## check: everything CI runs
check: test build

## clean: remove build output
clean:
	rm -rf build

## help: list targets
help:
	@grep -hE '^## ' $(MAKEFILE_LIST) | sed 's/^## /  /'
