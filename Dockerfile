FROM rust:alpine AS builder
RUN apk add --no-cache musl-dev
RUN cargo install ttyper

FROM alpine:latest
RUN apk add --no-cache ttyd

COPY --from=builder /usr/local/cargo/bin/ttyper /usr/local/bin/ttyper

RUN adduser -D -s /bin/sh typer
USER typer

EXPOSE 7681
CMD ["ttyd", "--writable", "--once", "ttyper"]
