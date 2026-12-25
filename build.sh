#!/bin/sh
# TeX Liveのコンテナで、今いるフォルダの原稿をビルドする
#   ./build.sh            main_thesis.tex をビルド
#   ./build.sh paper.tex  指定したファイルをビルド
set -eu

# 環境が途中で変わらないよう、texlive/texlive:latest (2026-12-20時点) に固定
IMAGE="texlive/texlive@sha256:24face11dc1c64a6e650356a90ea8624d28ebabd83c2d5d7e4f611816d204b68"

[ "$#" -gt 0 ] || set -- main_thesis.tex

# -u: 生成物の所有者を自分にする / TZ: \today を日本時間にする
exec docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -e TZ=Asia/Tokyo \
    -v "$PWD:/work" -w /work "$IMAGE" latexmk -outdir=build "$@"
