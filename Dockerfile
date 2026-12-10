## Build
FROM golang:1.27@sha256:a9a48511c94092783cd3f8021dc1588e1a8c38c7a1a1365dc14014785c9da7bc AS build

WORKDIR /src

COPY . .

RUN go mod download
RUN go mod vendor

## Final image
FROM alpine:latest@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

WORKDIR /plugins-local/src/github.com/vince-riv/pathauthz

COPY --from=build /src .
