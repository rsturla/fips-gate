FROM quay.io/hummingbird/rust@sha256:18c05c9252f512f00750b39772bd92946b6de5ccc8e4fe805fda5ff63081b687 AS builder

WORKDIR /build
COPY Cargo.toml Cargo.lock .
COPY src src

RUN cargo build --release

# Binary only - expects glibc from the target container
FROM scratch
COPY --from=builder /build/target/release/fips-gate /fips-gate
ENTRYPOINT ["/fips-gate"]
