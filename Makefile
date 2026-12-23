export GOBIN := $(CURDIR)/.bin
export PATH := $(GOBIN):$(PATH)

.PHONY: check test lint vuln fmt tools build snapshot

check: test lint vuln

test:
	go test ./...
	go vet ./...

lint:
	golangci-lint run ./...
	declscope ./...

vuln:
	govulncheck ./...

fmt:
	golangci-lint fmt ./...

tools:
	sh scripts/install-tool.sh golangci-lint
	go install github.com/mpyw/declscope/cmd/declscope@v0.28.0
	go install golang.org/x/vuln/cmd/govulncheck@v1.11.0

.bin/goreleaser: scripts/install-tool.sh
	sh scripts/install-tool.sh goreleaser

build: .bin/goreleaser
	.bin/goreleaser build --snapshot --clean --skip=before

snapshot: .bin/goreleaser
	.bin/goreleaser release --snapshot --clean --skip=before
