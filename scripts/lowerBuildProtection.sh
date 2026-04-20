#!/bin/bash

buildrootDirectory=${1:-../buildroot}
maliciousPackageDirectory=${2:-./}


cd $buildrootDirectory

sed -i 's/# BR2_SSP_NONE is not set/BR2_SSP_NONE=y/g' .config
sed -i 's/BR2_SSP_STRONG=y/# BR2_SSP_STRONG is not set/g' .config
sed -i 's/BR2_SSP_OPTION="-fstack-protector-strong"/BR2_RELRO_NONE=y/g' .config
sed -i 's/BR2_RELRO_FULL=y/# BR2_RELRO_FULL is not set/g' .config
sed -i 's/# BR2_FORTIFY_SOURCE_NONE is not set/BR2_FORTIFY_SOURCE_NONE=y/g' .config
sed -i 's/BR2_FORTIFY_SOURCE_1=y/# BR2_FORTIFY_SOURCE_1 is not set/g' .config

make olddefconfig
