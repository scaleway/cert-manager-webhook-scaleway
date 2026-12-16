OS ?= $(shell go env GOOS)
ARCH ?= $(shell go env GOARCH)
ARCHS ?= amd64 arm64

# Image URL to use all building/pushing image targets
REGISTRY ?= scaleway
IMAGE ?= cert-manager-webhook-scaleway
FULL_IMAGE ?= $(REGISTRY)/$(IMAGE)

IMAGE_TAG ?= $(shell git rev-parse HEAD)

DOCKER_CLI_EXPERIMENTAL ?= enabled

KUBEBUILDER_VERSION=2.3.1

TEST_ZONE_NAME ?= example.com.

# Run tests
test: tests/kubebuilder
	TEST_ZONE_NAME=$(TEST_ZONE_NAME) go test -v ./... -coverprofile cover.out

tests/kubebuilder:
	curl -fsSL https://github.com/kubernetes-sigs/kubebuilder/releases/download/v$(KUBEBUILDER_VERSION)/kubebuilder_$(KUBEBUILDER_VERSION)_$(OS)_$(ARCH).tar.gz -o kubebuilder-tools.tar.gz
	mkdir tests/kubebuilder
	tar -xvf kubebuilder-tools.tar.gz
	mv kubebuilder_$(KUBEBUILDER_VERSION)_$(OS)_$(ARCH)/bin tests/kubebuilder/
	rm kubebuilder-tools.tar.gz
	rm -R kubebuilder_$(KUBEBUILDER_VERSION)_$(OS)_$(ARCH)

clean-kubebuilder:
	rm -Rf tests/kubebuilder

compile:
	go build -v -o cert-manager-webhook-scaleway main.go

docker-build:
	@echo "Building cert-manager-webhook-scaleway for $(ARCH)"
	docker build . --platform=$(OS)/$(ARCH) -f Dockerfile -t $(FULL_IMAGE):$(IMAGE_TAG)-$(ARCH)

docker-push-arch:
	@echo "Building and pushing cert-manager-webhook-scaleway for $(ARCH)"
	mkdir -p digests
	docker buildx build . --platform=$(OS)/$(ARCH) \
		--output type=image,name=$(FULL_IMAGE),push=true,push-by-digest=true,name-canonical=true \
		--metadata-file digests/$(ARCH).json
	jq -r '."containerimage.digest"' digests/$(ARCH).json > digests/$(ARCH)

docker-manifest:
	@echo "Creating manifest $(FULL_IMAGE):$(IMAGE_TAG) from $(foreach arch,$(ARCHS),digests/$(arch))"
	docker buildx imagetools create -t $(FULL_IMAGE):$(IMAGE_TAG) $(foreach arch,$(ARCHS),$(FULL_IMAGE)@$(shell cat digests/$(arch)))

docker-push-all:
	@for arch in $(ARCHS); do $(MAKE) docker-push-arch ARCH=$$arch; done
	$(MAKE) docker-manifest

release: docker-push-all
