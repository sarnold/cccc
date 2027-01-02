#! /usr/bin/env bash
# release.sh
# set the release version in the header file before building
#

set -e

PATH=/usr/bin:/bin:/usr/sbin:/sbin
export LC_ALL=C

DATE=$(date +%Y%m%d-%H%M%S)
UNAME_M=$(uname -m)

if [[ $1 == "--version" ]]; then
	RELEASE_VERSION="${2}"
elif [[ -n $VERSION ]]; then
	RELEASE_VERSION="${VERSION}"
else
	RELEASE_VERSION=$(git describe --tags | sed -e "s|v||" -e "s|-g|+g|")
fi

echo "// This version built on ${UNAME_M} at ${DATE}" > cccc/cccc_ver.h
echo "#define CCCC_VERSION ${RELEASE_VERSION}" >> cccc/cccc_ver.h
echo "#define CCCC_VERSION_STRING \"${RELEASE_VERSION}\"" >> cccc/cccc_ver.h
