FROM debian:bookworm-slim

# Build tools for the STM32F030 (Cortex-M0) Makefile project:
#  - gcc-arm-none-eabi: cross toolchain (arm-none-eabi-gcc/objcopy/size) used by the Makefile
#  - make: drives the build
#  - stlink-tools / openocd: flashing and debugging over ST-Link
RUN apt-get update && apt-get install -y --no-install-recommends \
        gcc-arm-none-eabi \
        libnewlib-arm-none-eabi \
        make \
        stlink-tools \
        openocd \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

ENTRYPOINT ["make"]
CMD ["all"]
