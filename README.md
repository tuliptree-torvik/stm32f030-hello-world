# f030-hithere

STM32CubeMX-generated firmware project for the STM32F030x8 (Cortex-M0), built
with the GNU ARM Embedded toolchain via the provided `Makefile`.

## What it does

On startup, after clock and peripheral init, the firmware writes `hello,
world!` once over USART2 (PA2 TX / PA3 RX, 38400 8N1) and then sits idle in
its main loop. See [Core/Src/main.c](Core/Src/main.c).

## Building with Docker (recommended)

A `Dockerfile` is included with the exact build tools this project needs
(`arm-none-eabi-gcc`, `make`, plus `stlink-tools`/`openocd` for flashing), so
you don't need to install an ARM toolchain on your host. The `scripts/`
directory wraps the docker commands so you don't have to type them by hand;
each one builds the image automatically on first use.

```sh
scripts/build.sh          # build build/f030-hithere.{elf,hex,bin}
scripts/build.sh -j4      # extra args are passed through to make
scripts/clean.sh          # remove the build/ directory
scripts/flash.sh          # build (if needed) and flash over ST-Link
```

Outputs (`f030-hithere.elf`, `.hex`, `.bin`, `.map`) are written to `build/`.

### Doing it by hand

If you'd rather run the docker commands yourself:

```sh
docker build -t f030-hithere-builder .
docker run --rm -v "$(pwd):/workspace" f030-hithere-builder          # build
docker run --rm -v "$(pwd):/workspace" f030-hithere-builder clean   # clean
```

Or drop into a shell in the container for flashing/debugging with an
attached ST-Link (requires the container to have USB access, e.g.
`--privileged` or `--device=/dev/bus/usb`):

```sh
docker run --rm -it -v "$(pwd):/workspace" --entrypoint bash f030-hithere-builder
```

## Building natively

If you'd rather build without Docker, install:

- `arm-none-eabi-gcc` (with `arm-none-eabi-objcopy` and `arm-none-eabi-size`)
- `make`

Then from the project root:

```sh
make            # build build/f030-hithere.{elf,hex,bin}
make clean      # remove the build/ directory
```

Optionally pass `GCC_PATH=/path/to/toolchain/bin` if the toolchain isn't on
your `PATH`.

## Flashing

`scripts/flash.sh` builds (if needed) and flashes the `.bin` over ST-Link
using `st-flash` inside the Docker image. USB passthrough to containers is
reliable on Linux but limited on macOS/Windows, so on those platforms you may
need `st-flash`/`openocd` installed on the host instead:

```sh
st-flash write build/f030-hithere.bin 0x8000000
```
