FROM debian:bullseye
LABEL org.opencontainers.image.license="LGPL-3.0-or-later"
LABEL org.opencontainers.image.source="https://github.com/libretro/libretro-common"
LABEL org.opencontainers.image.url="https://github.com/libretro/libretro-common"

ARG TARGET

RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential gdb \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /libretro-common
COPY . .

RUN make -C test/formats/$TARGET
