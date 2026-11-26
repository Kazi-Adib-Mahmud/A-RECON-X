BINARY=areconx

.PHONY: build test fmt clean

build:
	go build -o $(BINARY) ./cmd/areconx

test:
	go test ./...

fmt:
	gofmt -w ./cmd ./internal

clean:
	rm -f $(BINARY) $(BINARY).exe
