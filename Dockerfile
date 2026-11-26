FROM golang:1.22-alpine AS build
WORKDIR /src
COPY . .
RUN go build -trimpath -ldflags="-s -w" -o /out/areconx ./cmd/areconx

FROM alpine:3.20
RUN adduser -D -H app
COPY --from=build /out/areconx /usr/local/bin/areconx
USER app
ENTRYPOINT ["areconx"]
