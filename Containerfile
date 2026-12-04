FROM quay.io/hummingbird/rust@sha256:ac1fba69eb43afcdce4b470516d1229a36ce99631e7da244183e4b4f85c7ce85 AS builder

WORKDIR /build
COPY Cargo.toml Cargo.lock .
COPY src src

RUN cargo build --release

# Binary only - expects glibc from the target container
FROM scratch
COPY --from=builder /build/target/release/fips-gate /fips-gate
ENTRYPOINT ["/fips-gate"]
