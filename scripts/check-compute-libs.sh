#!/usr/bin/env bash
# Local check for the GPU-engine compute library skeletons (issue #11112):
# tests natively, clippy with warnings as errors, and a wasm32 build check.
# Same steps as .github/workflows/compute-libs.yml (dispatch-only, owner
# directive 2026-06-30), so an agent's checkout is the gate.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
export CARGO_TARGET_DIR="${CARGO_TARGET_DIR:-/tmp/qou-shared-cargo-target}"
export CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-2}"
CRATES=(-p qou-modular -p qou-tower -p qou-scene -p qou-shaders)
nice -n 15 cargo test "${CRATES[@]}"
nice -n 15 cargo clippy --no-deps "${CRATES[@]}" -- -D warnings
rustup target add wasm32-unknown-unknown >/dev/null 2>&1 || true
nice -n 15 cargo check --target wasm32-unknown-unknown "${CRATES[@]}"
echo "compute-libs: ok"
