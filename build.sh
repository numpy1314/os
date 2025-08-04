#!/usr/bin/env bash

set -euo pipefail

export DOCKER_BUILDKIT=1

# 1. code-server-rust
docker build -f code-server/Dockerfile.noble -t docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-noble .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-noble
docker build -f code-server/Dockerfile.jammy -t docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-jammy .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:code-server-rust-jammy

# 2. rust1.88.0
docker build -f rust/Dockerfile.noble -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.88.0-noble .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.88.0-noble
docker build -f rust/Dockerfile.jammy -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.88.0-jammy .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.88.0-jammy
# 2.1 rust1.83.0-nightly-20240904
docker build -f rust/Dockerfile.noble --build-arg RUST_VER=nightly-2024-09-04 -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.83.0-nightly-20240904-noble .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.83.0-nightly-20240904-noble
# 2.2 rust1.80.0-nightly-20240502
docker build -f rust/Dockerfile.jammy --build-arg RUST_VER=nightly-2024-05-02 -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.80.0-nightly-20240502-jammy .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rust1.80.0-nightly-20240502-jammy

# 3. rustlings
docker build -f 01-rustlings/Dockerfile.dev -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rustlings-dev .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rustlings-dev
docker build -f 01-rustlings/Dockerfile.ci -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rustlings-ci .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rustlings-ci

# 4. send-score
docker build -f send-score/Dockerfile -t docker.cnb.cool/prevailna/learning-docker/project-3-env:send-score .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:send-score

# 5. rcore-tutorial
docker build -f 02-rcore-tutorial/Dockerfile.dev -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rcore-tutorial-dev .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rcore-tutorial-dev
docker build -f 02-rcore-tutorial/Dockerfile.ci -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rcore-tutorial-ci .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rcore-tutorial-ci

# 6. multi-rank-log
docker build -f multi-rank-log/Dockerfile -t docker.cnb.cool/prevailna/learning-docker/project-3-env:multi-rank-log .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:multi-rank-log

# 7. deploy-gh-pages
docker build -f deploy-gh-pages/Dockerfile -t docker.cnb.cool/prevailna/learning-docker/project-3-env:deploy-gh-pages .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:deploy-gh-pages

# 8. oscamp-arceos
docker build -f 03-oscamp-arceos/Dockerfile.dev -t docker.cnb.cool/prevailna/learning-docker/project-3-env:oscamp-arceos-dev .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:oscamp-arceos-dev
docker build -f 03-oscamp-arceos/Dockerfile.ci -t docker.cnb.cool/prevailna/learning-docker/project-3-env:oscamp-arceos-ci .
docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:oscamp-arceos-ci

# 9. rustlings5.5.1-rust1.88.0-noble
# docker build -f rustlings/Dockerfile -t docker.cnb.cool/prevailna/learning-docker/project-3-env:rustlings5.5.1-rust1.88.0-noble .
# docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:rustlings5.5.1-rust1.88.0-noble

# 10. autograding
# docker build -f autograding/Dockerfile -t docker.cnb.cool/prevailna/learning-docker/project-3-env:autograding .
# docker push docker.cnb.cool/prevailna/learning-docker/project-3-env:autograding
