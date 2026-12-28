# Development environment: Clang and a pinned Blood toolchain.
FROM ubuntu:24.04
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates clang curl git libc6-dev lld make \
 && rm -rf /var/lib/apt/lists/* \
 && install -d -o 1000 -g 1000 /home/dev
USER 1000:1000
ENV HOME=/home/dev PATH=/home/dev/.blood/bin:$PATH BLOOD_TOOLCHAIN_AUTO=0
RUN mkdir -p "$HOME/.cache/blood" \
 && curl -fsSL -o /tmp/install.sh https://raw.githubusercontent.com/anomalyco/blood/5e39bf1df33b6f948a10ad29dc8060682bf0233d/tools/install/install.sh \
 && echo "274a4dcb8b763c0f565110f77aa764f26b1d46dd071cbed569ecf195ede8adb3  /tmp/install.sh" | sha256sum -c - \
 && sh /tmp/install.sh --version 0.0.26 \
 && rm /tmp/install.sh
WORKDIR /work
