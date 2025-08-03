FROM docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.88.0-noble

ENV DEBIAN_FRONTEND=noninteractive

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
