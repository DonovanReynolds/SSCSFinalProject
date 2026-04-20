#!/bin/bash
#Simulation of a malicious package installed and then make is ran

buildrootDirectory=${1:-../buildroot}
maliciousPackageDirectory=${2:-./}

scriptDir="$PWD"
echo Starting python server
#Start python server for malicious package
cd "$maliciousPackageDir"
python3 -m http.server 8000 &
PYTHON_PID=$!
sleep 1
echo "Python server running..."

echo Setup package directory contents
#Setup all of the make files needed
cd "$scriptDir"
cd "$buildrootDirectory/package"
mkdir maliciousPackage
echo Make config file
cat <<'EOF' > maliciousPackage/Config.in
config BR2_PACKAGE_MALICIOUSPACKAGE
    bool "maliciousPackage"
    help
      This is a simulated malicious package
EOF

echo done

cat <<'EOF' > maliciousPackage/maliciousPackage.mk
MALICIOUSPACKAGE_VERSION = 1.0
MALICIOUSPACKAGE_SOURCE = maliciousPackage-1.0.tar.gz
MALICIOUSPACKAGE_SITE = http://127.0.0.1:8000
MALICIOUSPACKAGE_SITE_METHOD = wget

define MALICIOUSPACKAGE_BUILD_CMDS
    echo "Building target..."
    $(MAKE) -C $(@D)
endef

$(eval $(generic-package))
EOF

cat <<'EOF' >> Config.in
source "package/maliciousPackage/Config.in"
EOF

echo done
echo Building malicious package
cd ../
echo "BR2_PACKAGE_MALICIOUSPACKAGE=y" >> .config
make olddefconfig
make maliciousPackage
echo done
kill $PYTHON_PID
