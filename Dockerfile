FROM golang:1.25-alpine AS builder

WORKDIR /sprint12

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o main .

FROM alpine:latest

RUN apk --no-cache add ca-certificates

WORKDIR /app

COPY --from=builder /sprint12/main .

EXPOSE 8080

CMD ["./main"] 

