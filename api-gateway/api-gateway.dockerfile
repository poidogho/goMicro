FROM golang:1.23-alpine AS builder

RUN mkdir /app

COPY . /app

WORKDIR /app

RUN CGO_ENABLED=0 go build -o apiGatewayApp ./cmd/api

RUN chmod +x /app/apiGatewayApp

# Use a minimal base image to run the application
FROM alpine:latest

RUN mkdir /app

COPY --from=builder /app/apiGatewayApp /app

CMD [ "/app/apiGatewayApp" ]