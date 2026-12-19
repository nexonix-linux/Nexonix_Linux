#!/bin/sh
# Runs inside a privileged debian:13 container so live-build matches the target release.
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq live-build rsync debhelper dpkg-dev build-essential librsvg2-bin fonts-dejavu-core ca-certificates > /dev/null
sh build/build.sh
