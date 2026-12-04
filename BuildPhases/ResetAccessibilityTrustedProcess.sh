#!/usr/bin/env bash

set -euo pipefail

/usr/bin/tccutil reset ListenEvent "${PRODUCT_BUNDLE_IDENTIFIER}" || true
