FROM quay.io/hummingbird/rust@sha256:8e4cb26cfc615ea404c4e035166a4a3a905960f682c10347c172ff7916aaf957 AS builder

WORKDIR /build
COPY Cargo.toml Cargo.lock .
COPY src src

RUN cargo build --release

# Binary only - expects glibc from the target container
FROM scratch
COPY --from=builder /build/target/release/fips-gate /fips-gate
ENTRYPOINT ["/fips-gate"]
