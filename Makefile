IMAGE_NAME := wangle1321/alidns-webhook
IMAGE_TAG := $(shell cat VERSION)

test:
	go test -v .

docker:
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) .

docker-amd64:
	docker buildx build --platform linux/amd64 --network=host -t $(IMAGE_NAME):$(IMAGE_TAG) --load .

release:
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) .
	docker push $(IMAGE_NAME):$(IMAGE_TAG)
