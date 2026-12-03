COMPOSE := docker compose -f deploy/docker-compose.yml
GOBIN ?= $(shell go env GOPATH)/bin

.PHONY: setup check run dev down

setup:
	cd backend && go mod download
	@command -v bun >/dev/null || { echo "bun is required: https://bun.sh"; exit 1; }
	cd frontend && bun install
	go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@latest
	go install -tags postgres github.com/golang-migrate/migrate/v4/cmd/migrate@latest
	go install github.com/oapi-codegen/oapi-codegen/v2/cmd/oapi-codegen@latest
	go install github.com/evilmartians/lefthook/v2@latest
	go install github.com/zricethezav/gitleaks/v8@latest
	@[ -z "$$CI" ] && PATH="$(GOBIN):$$PATH" lefthook install || true

check:
	@test -z "$$(cd backend && gofmt -l .)" || { echo "gofmt needed:"; cd backend && gofmt -l .; exit 1; }
	cd backend && PATH="$(GOBIN):$$PATH" golangci-lint run ./...
	cd backend && go test ./...
	cd frontend && bun run format:check
	cd frontend && bun run lint
	cd frontend && bun run check
	cd frontend && bun test

run:
	$(COMPOSE) up --build

down:
	$(COMPOSE) down

dev:
	$(COMPOSE) up -d db
	cd backend && go run ./cmd/server & cd frontend && bun run dev; wait
