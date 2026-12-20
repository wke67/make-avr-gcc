# create avg-gcc toolchain

# docker buildx build -t avr-gcc .
# docker run --name avr-gcc -it -v./:/mnt  avr-gcc /mnt/mk.sh

FROM debian:latest
RUN <<EOF
apt update
apt install -y --no-install-recommends build-essential bison flex python3 autoconf automake git wget ca-certificates patch 
apt install -y --no-install-recommends libgmp-dev libmpfr-dev libmpc-dev texinfo
apt install -y --no-install-recommends binutils-mingw-w64-i686 g++-mingw-w64-i686
apt install -y --no-install-recommends binutils-gold-aarch64-linux-gnu g++-aarch64-linux-gnu libc6-dev-arm64-cross 
apt clean
git clone --depth=1 https://github.com/wke67/make-avr-gcc.git
EOF

