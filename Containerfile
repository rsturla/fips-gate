FROM quay.io/hummingbird/rust@sha256:2be865482552c8cb04ac1c84ccffe88a716cb38ed639895d7b1501dca5ce9e36 AS builder

WORKDIR /build
COPY Cargo.toml Cargo.lock .
COPY src src

RUN cargo build --release

# Binary only - expects glibc from the target container
FROM scratch
COPY --from=builder /build/target/release/fips-gate /fips-gate
ENTRYPOINT ["/fips-gate"]
