FROM golang:1.27 AS build

WORKDIR /go/src/app
COPY . .

RUN go mod download
RUN CGO_ENABLED=0 go build -o /go/bin/app ./cmd/nfs-subdir-external-provisioner

FROM gcr.io/distroless/static-debian13
COPY --from=build /go/bin/app /
CMD ["/app"]
