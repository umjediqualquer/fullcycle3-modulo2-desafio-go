FROM golang:1.25-alpine AS builder

WORKDIR /usr/src/app

COPY go.mod ./
RUN go mod download

COPY . .
RUN go build -v -o /usr/local/bin/app .

FROM scratch

COPY --from=builder /usr/local/bin/app .

ENTRYPOINT ["./app"]