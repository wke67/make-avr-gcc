#!/bin/sh

cd make-avr-gcc

make -j12 HTML=0 install-native >/mnt/build_native.log 2>&1
make      HTML=0 deploy-native  >/mnt/build_native.log 2>&1
make clean-native

make -j12 HTML=0 install-w32 >/mnt/build_mingw32.log 2>&1
make      HTML=0 deploy-w32 >>/mnt/build_mingw32.log 2>&1
make clean-w32

make -j12 HTML=0 HOST_W32=aarch64-linux-gnu install-w32 >/mnt/build_aarch64.log 2>&1
make      HTML=0 HOST_W32=aarch64-linux-gnu deploy-w32 >>/mnt/build_aarch64.log 2>&1

cp avr-gcc* /mnt

