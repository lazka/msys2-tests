#!/bin/bash

set -e -o pipefail

test_path=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

exec make -C "$test_path" -j4 --output-sync=recurse test 2>&1
