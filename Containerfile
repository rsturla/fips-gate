FROM quay.io/hummingbird/rust@sha256:385489603de25d700afc8aa77ea9ad1a7e45991ab14acafe213b786a62b9749f AS builder

WORKDIR /build
COPY Cargo.toml Cargo.lock .
COPY src src

RUN cargo build --release

# Binary only - expects glibc from the target container
FROM scratch
COPY --from=builder /build/target/release/fips-gate /fips-gate
ENTRYPOINT ["/fips-gate"]
