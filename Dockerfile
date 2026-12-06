FROM alpine:3.24 AS builder

ENV MRTT_SERVICE_MANAGER=docker \
    CARGO_HOME=/root/.cargo \
    RUSTUP_HOME=/root/.rustup \
    PATH=/root/.cargo/bin:/opt/zig:$PATH

RUN apk add --no-cache --progress \
        go bash git

WORKDIR /src

RUN git clone https://github.com/ttrroyy/MRTT .

ARG GIT_TAG
RUN if [ -n "${GIT_TAG:-}" ]; then \
        git checkout tags/${GIT_TAG}; \
    fi

RUN GOOS=linux CGO_ENABLED=0 go build -C /src/server -v -mod=readonly -trimpath -ldflags="-s -w" -o "/src/mrtt-server-linux" .



FROM alpine:3.24 AS mrtt

RUN apk add --no-cache --no-progress \
        ca-certificates iproute2 iptables nftables ca-certificates

COPY --from=builder /src/mrtt-server-linux /usr/local/bin/mrtt-server

ENTRYPOINT ["/usr/local/bin/mrtt-server"]