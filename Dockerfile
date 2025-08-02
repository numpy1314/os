FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

COPY --from=docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-noble /usr/bin/code-server /usr/bin/
COPY --from=docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-noble /usr/lib/code-server /usr/lib/code-server
COPY --from=docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-noble /root/.local/share/code-server /root/.local/share/code-server
COPY --from=docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-noble /root/.config/code-server /root/.config/code-server

RUN sed -Ei "s@(security|ports|archive).ubuntu.com@mirrors.cloud.tencent.com@g" /etc/apt/sources.list && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
        wget ssh ca-certificates unzip lsof nload htop net-tools dnsutils zsh \
        python3 python3-pip pipx nodejs npm openssh-server \
        rsync jq git git-lfs vim curl \
    && git lfs install \
    && apt-get clean && apt-get autoremove --purge -y && rm -rf /var/lib/apt/lists/*

RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" \
    && code-server --install-extension AMiner.codegeex

ENV LANG="C.UTF-8" \
    LANGUAGE="C.UTF-8"
