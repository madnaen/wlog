#!/usr/bin/env sh
set -eu
make -s build
test -x "./wlog"
echo "PASS: wlog builds and is executable"
