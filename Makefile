TAG = kolserdav/cs1.6-hlds:latest
PLATFORMS = linux/amd64

build:
	docker buildx build --platform $(PLATFORMS) --push -t $(TAG) .
upgrade:
	helm upgrade cs16 chart -f values.yaml