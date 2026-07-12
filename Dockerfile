FROM golang:1.26-alpine AS builder

WORKDIR /app

COPY go.mod main.go ./

COPY . .

RUN go build -o out/hello-go

FROM alpine:3.18

RUN apk add --update curl && \
  rm -rf /var/cache/apk/*

WORKDIR /app

COPY --from=builder /app/out/hello-go .

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

USER appuser

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8142/ || exit 1

EXPOSE 8142

CMD ["sh", "-c", "./hello-go"]