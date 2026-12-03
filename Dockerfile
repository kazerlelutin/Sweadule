FROM rust:1-bookworm AS build
WORKDIR /src
COPY . .
RUN cargo build --release -p sweadule

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/* \
    && groupadd --system sweadule && useradd --system --gid sweadule sweadule \
    && mkdir /data && chown sweadule:sweadule /data
COPY --from=build /src/target/release/sweadule /usr/local/bin/sweadule
USER sweadule
ENV SWEADULE_BIND=0.0.0.0:8080
ENV SWEADULE_DATA_DIR=/data
VOLUME ["/data"]
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD curl -fsS http://127.0.0.1:8080/health || exit 1
ENTRYPOINT ["/usr/local/bin/sweadule"]
