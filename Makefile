export GOBIN := $(CURDIR)/dist/tools
export PATH := $(GOBIN):$(PATH)

.PHONY: check test lint vuln fmt tools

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
	sh scripts/install-lint.sh
	go install github.com/mpyw/declscope/cmd/declscope@v0.28.0
	go install golang.org/x/vuln/cmd/govulncheck@v1.11.0
