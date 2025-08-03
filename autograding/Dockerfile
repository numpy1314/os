FROM docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.88.0-noble As builder

RUN mkdir -p /root/.cargo
COPY config.toml /root/.cargo/config.toml

RUN sed -Ei "s@(security|ports|archive).ubuntu.com@mirrors.cloud.tencent.com@g" /etc/apt/sources.list.d/ubuntu.sources && \
    apt-get update && \
    apt-get install -y --no-install-recommends clang libclang-dev git \
    && apt-get clean autoclean \
    && apt-get autoremove --purge -y \
    && rm -rf /var/lib/apt/lists/*

ENV RUST_BACKTRACE=1 \
    CARGO_INCREMENTAL=1 \
    RUSTUP_DIST_SERVER="https://rsproxy.cn" \
    RUSTUP_UPDATE_ROOT="https://rsproxy.cn/rustup" \
    CARGO_HTTP_MULTIPLEXING="false"

RUN git clone https://cnb.cool/prevailna/learning-docker/2025s-rustling.git --depth 1 rustlings \
    && cd rustlings \
    && cargo install --path . --locked \
    && cd ../ \
    && rm -rf rustlings \
    && rustlings --version


FROM ubuntu:24.04 AS runner

ENV RUSTUP_HOME=/usr/local/rustup \
    CARGO_HOME=/usr/local/cargo \
    PATH=/usr/local/cargo/bin:$PATH \
    RUSTUP_DIST_SERVER="https://rsproxy.cn" \
    RUSTUP_UPDATE_ROOT="https://rsproxy.cn/rustup" \
    CARGO_HTTP_MULTIPLEXING="false"

COPY --from=builder $RUSTUP_HOME $RUSTUP_HOME
COPY --from=builder $CARGO_HOME $CARGO_HOME

ADD autograding/autograding.sh /bin/
RUN chmod +x /bin/autograding.sh \
    && rustc --version && cargo --version && rustup --version && rustlings --version

ENTRYPOINT ["/bin/autograding.sh"]
