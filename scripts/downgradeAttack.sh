#!/bin/bash
buildrootDirectory=${1:-../buildroot}
maliciousPackageDirectory=${2:-./}

mkdir temp
    cd temp
    wget https://busybox.net/downloads/busybox-1.34.0.tar.bz2
    hash=$(sha256sum busybox-1.34.0.tar.bz2)
    cd ..
rm -rf temp

echo $hash

cd "$buildrootDirectory/package/busybox"
sed -i 's/BUSYBOX_VERSION = 1.37.0/BUSYBOX_VERSION = 1.34.0/g' busybox.mk
sed -i "1i sha256 $hash" busybox.hash
rm *.patch
cd ..
cd ..
make busybox-dirclean
make busybox
