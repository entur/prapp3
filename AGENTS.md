# Prapp3

Go application that serves a minimal hello-world HTTP service.

## Layout

- `cmd/prapp3/` the service (`GET /`, `GET /health/liveness`, `GET /health/readiness`, `GET /metrics`)
- `Dockerfile` builds the image

## Build and test

```bash
go test ./...
go build ./cmd/prapp3
```
