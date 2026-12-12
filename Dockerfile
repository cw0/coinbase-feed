# Build a static binary, then run it as non-root in a minimal image.
FROM golang:1.22-alpine AS build
WORKDIR /src
COPY go.mod ./
COPY *.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/coinbase-feed .

FROM gcr.io/distroless/static:nonroot
COPY --from=build /out/coinbase-feed /coinbase-feed
USER nonroot:nonroot
ENTRYPOINT ["/coinbase-feed"]
