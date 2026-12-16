## Build
FROM golang:1.27@sha256:69a66737734b5ce5a8fd0d5f4a6f2cfa052d4c5771d9617947b0603680551deb AS build

WORKDIR /src

COPY . .

RUN go mod download
RUN go mod vendor

## Final image
FROM alpine:latest@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

WORKDIR /plugins-local/src/github.com/vince-riv/pathauthz

COPY --from=build /src .
