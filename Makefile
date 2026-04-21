SHELL := /bin/bash

.PHONY: validate render-config tree

validate:
	./scripts/validate.sh

render-config:
	./scripts/render-config.sh

tree:
	find . -maxdepth 3 -type f | sort
