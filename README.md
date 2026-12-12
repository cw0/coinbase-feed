# coinbase-feed

Boundary service between Coinbase's public market data and the lab's Kubernetes cluster.

Status: skeleton only. The program starts and waits for a shutdown signal.

## Run locally

```bash
go run .
```

Build with `go build .`.

Deployed to the Pi cluster by Flux image automation.
