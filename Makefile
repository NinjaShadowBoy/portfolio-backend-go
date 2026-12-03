.PHONY: fmt test build sqlc clean image

VERSION ?= $(shell git rev-parse --short HEAD 2>/dev/null || echo dev)
IMAGE   ?= ghcr.io/ninjashadowboy/portfolio-backend-go

fmt:
	gofmt -w cmd internal

sqlc:
	sqlc -f db/sqlc.yaml generate

test:
	go test ./...

build:
	CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w -X main.version=$(VERSION)" -o bin/portfolio-backend ./cmd/api

# Local image build, same Dockerfile CI publishes from.
image:
	docker build --build-arg VERSION=$(VERSION) -t $(IMAGE):$(VERSION) .

clean:
	rm -rf bin
