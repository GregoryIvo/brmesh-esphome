#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
build_dir=$(mktemp -d "${TMPDIR:-/tmp}/brmesh-runtime.XXXXXX")
trap 'rm -rf "$build_dir"' EXIT
build() {
  c++ -std=c++17 -Wall -Wextra -Werror -Wno-unused-parameter -DUSE_ESP32 "$@" \
    -Itests/stubs -Icomponents/brmesh \
    tests/brmesh_runtime_test.cpp components/brmesh/brmesh.cpp components/brmesh/brmesh_protocol.cpp \
    -o "$build_dir/brmesh_runtime_test"
}
build
"$build_dir/brmesh_runtime_test"
# Once more against a LightState without set_external_state(), as older ESPHome has it.
echo "--- older ESPHome light API ---"
build -DBRMESH_TEST_OLD_ESPHOME
"$build_dir/brmesh_runtime_test"
