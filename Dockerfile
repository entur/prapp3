# Build stage
FROM golang:1.27-alpine AS builder
WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o /app/server ./cmd/prapp3

# Runtime stage
FROM gcr.io/distroless/static-debian13:nonroot
LABEL maintainer="Team Plattform <team-plattform@entur.org>"
COPY --from=builder /app/server /server
EXPOSE 8080
ENTRYPOINT ["/server"]
