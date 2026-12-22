BIN_DIR = $(PWD)/bin/tclient

# Will setup linting tools
setup-linting:
	curl -sSfL https://raw.githubusercontent.com/golangci/golangci-lint/master/install.sh | sh -s -- -b ./bin v1.47.0
	chmod +x ./bin/golangci-lint

# Download dependencies
install:
	go mod download

# remove unused dependencies
tidy:
	go mod tidy -v

# Runs project
run:
	go run cmd/cli/main.go

test:
	go test ./...

test-coverage:
	go test -tags testing -v -cover -covermode=atomic -coverprofile=coverage.out ./...

fmt: ## gofmt and goimports all go files
	find . -name '*.go' -not -wholename './vendor/*' | while read -r file; do gofmt -w -s "$$file"; goimports -w "$$file"; done

clean:
	if [ -f ${BIN_DIR} ] ; then rm ${BIN_DIR} ; fi

lint:
	./bin/golangci-lint run ./...

build:
	@echo "Building application"
	go build -o $(BIN_DIR) cmd/cli/main.go

all: install lint test build

LIKEC4 = npx -y likec4@1.62.0
DIAGRAM_SOURCES = docs/architecture
DIAGRAM_HASH = docs/diagrams/SOURCES.sha256

# Exports the LikeC4 views in docs/architecture to PNGs in docs/diagrams
diagrams:
	$(LIKEC4) validate $(DIAGRAM_SOURCES)
	$(LIKEC4) export png $(DIAGRAM_SOURCES) -o docs/diagrams --flat
	cat $(DIAGRAM_SOURCES)/*.c4 | sha256sum | cut -d' ' -f1 > $(DIAGRAM_HASH)

# Fails if the LikeC4 model is invalid or changed since the PNGs were last exported
diagrams-check:
	$(LIKEC4) validate $(DIAGRAM_SOURCES)
	@test "$$(cat $(DIAGRAM_SOURCES)/*.c4 | sha256sum | cut -d' ' -f1)" = "$$(cat $(DIAGRAM_HASH))" \
		|| (echo "docs/architecture changed since docs/diagrams was exported; run 'make diagrams' and commit the result" && exit 1)