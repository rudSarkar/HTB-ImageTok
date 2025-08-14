IMAGE=imagetok-exploit


build:
	docker build -t $(IMAGE) .

run:
	@if [ -z "$(word 2,$(MAKECMDGOALS))" ]; then \
		echo "Usage: make run host:port"; \
		exit 1; \
	fi

	@clear
	@echo "Running exploit..."
	@docker run --rm -it $(IMAGE) --host $(word 2,$(MAKECMDGOALS))