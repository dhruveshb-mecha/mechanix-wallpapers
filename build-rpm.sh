#!/bin/bash

# Exit on error
set -e

NAME="mechanix-wallpapers"
VERSION="0.1"
BUILD_DIR="rpmbuild"

# Create build directory structure
mkdir -p ${BUILD_DIR}/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

# Create source tarball
# We need to include the wallpapers directory in the tarball
# The spec file expects a top-level directory named NAME-VERSION
tar --transform "s|^|${NAME}-${VERSION}/|" -czf ${BUILD_DIR}/SOURCES/${NAME}-${VERSION}.tar.gz wallpapers/

# Copy spec file
cp ${NAME}.spec ${BUILD_DIR}/SPECS/

# Build RPM
rpmbuild --define "_topdir $(pwd)/${BUILD_DIR}" -ba ${BUILD_DIR}/SPECS/${NAME}.spec

echo "RPM build complete. Packages are in ${BUILD_DIR}/RPMS/"
