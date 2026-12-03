#!/usr/bin/env bash
# Build the visualizer WebAssembly that simulators/qou_double_slit_visualizer.html
# and simulators/qou_particle_network_visualizer.html load from simulators/pkg/.
#
# Until 2026-12-03 nothing built or committed simulators/pkg/, so both pages
# silently used their JavaScript fallback (issue #11098, Stage 0 of
# docs/design/2026-12-03-gpu-3d-visualization-engine.md).
#
#   scripts/build-visualizer-wasm.sh           build into simulators/pkg/ and write BUILD-INFO.json
#   scripts/build-visualizer-wasm.sh --check   fail if the committed pkg is stale (sources changed
#                                              since it was built) or over the size budget
#   scripts/build-visualizer-wasm.sh --check --load
#                                              also load both pages in headless Chromium and fail
#                                              unless each reports the WASM engine with no console error
#
# Staleness is judged by a hash of the crate sources and lock files, not by
# comparing .wasm bytes: rustc output differs across toolchain versions, so a
# byte comparison would fail on any machine with a different compiler.
#
# Needs: rustup target wasm32-unknown-unknown, and wasm-bindgen-cli at the version
# pinned in crates/qou-visualizer-wasm/Cargo.lock (cargo install wasm-bindgen-cli
# --version <v> --locked). --load needs node + playwright (preinstalled in the
# cloud containers).
set -euo pipefail
ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
PKG=simulators/pkg
CRATE=crates/qou-visualizer-wasm
CORE=crates/qou-visualizer-core
BUDGET_GZ=${WASM_BUDGET_GZ:-1500000}   # bytes, gzip -9 of the .wasm (design note §5)

src_hash() {
  # Every file that can change the built module: both crates' sources and manifests, and the lock.
  git ls-files -z "$CRATE" "$CORE" | sort -z | xargs -0 sha256sum | sha256sum | cut -c1-16
}

bindgen_version() {
  awk '/^name = "wasm-bindgen"$/{getline; gsub(/version = |"/,""); print; exit}' "$CRATE/Cargo.lock"
}

check=0; load=0
for a in "$@"; do
  case "$a" in
    --check) check=1 ;;
    --load) load=1 ;;
    *) echo "unknown argument: $a" >&2; exit 2 ;;
  esac
done

if [ "$check" = 0 ]; then
  want=$(bindgen_version)
  have=$(wasm-bindgen --version 2>/dev/null | awk '{print $2}')
  if [ "$have" != "$want" ]; then
    echo "wasm-bindgen-cli $have found, $want needed: cargo install wasm-bindgen-cli --version $want --locked" >&2
    exit 1
  fi
  export CARGO_TARGET_DIR=${CARGO_TARGET_DIR:-/tmp/qou-wasm-target}
  (cd "$CRATE" && cargo build --release --locked --target wasm32-unknown-unknown)
  rm -rf "$PKG"
  wasm-bindgen --target web --out-dir "$PKG" "$CARGO_TARGET_DIR/wasm32-unknown-unknown/release/qou_visualizer_wasm.wasm"
  gz=$(gzip -9c "$PKG/qou_visualizer_wasm_bg.wasm" | wc -c)
  cat > "$PKG/BUILD-INFO.json" <<EOF
{
  "crate": "qou-visualizer-wasm",
  "sourceHash": "$(src_hash)",
  "rustc": "$(rustc --version)",
  "wasmBindgen": "$want",
  "wasmBytes": $(wc -c < "$PKG/qou_visualizer_wasm_bg.wasm"),
  "wasmGzipBytes": $gz,
  "builtFrom": "scripts/build-visualizer-wasm.sh"
}
EOF
  echo "built $PKG (wasm gzip $gz bytes)"
  exit 0
fi

fail=0
info="$PKG/BUILD-INFO.json"
if [ ! -f "$info" ]; then
  echo "FAIL: $info missing; run scripts/build-visualizer-wasm.sh" >&2; exit 1
fi
recorded=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["sourceHash"])' "$info")
now=$(src_hash)
if [ "$recorded" != "$now" ]; then
  echo "FAIL: $PKG is stale: built from sources $recorded, sources are now $now. Rebuild with scripts/build-visualizer-wasm.sh" >&2
  fail=1
else
  echo "ok: $PKG matches the crate sources ($now)"
fi
gz=$(gzip -9c "$PKG/qou_visualizer_wasm_bg.wasm" | wc -c)
if [ "$gz" -gt "$BUDGET_GZ" ]; then
  echo "FAIL: wasm is $gz bytes gzipped, over the $BUDGET_GZ budget" >&2; fail=1
else
  echo "ok: wasm $gz bytes gzipped (budget $BUDGET_GZ)"
fi

if [ "$load" = 1 ]; then
  port=${PORT:-8766}
  (cd simulators && exec python3 -m http.server "$port" >/dev/null 2>&1) &
  srv=$!
  trap 'kill $srv 2>/dev/null || true' EXIT
  sleep 1
  NODE_PATH=${NODE_PATH:-$(npm root -g)} node - "$port" <<'EOF' || fail=1
const { chromium } = require('playwright');
(async () => {
  const port = process.argv[2];
  const b = await chromium.launch();
  let bad = 0;
  for (const p of ['qou_double_slit_visualizer.html', 'qou_particle_network_visualizer.html']) {
    const pg = await b.newPage(); const errs = [];
    pg.on('console', m => { if (m.type() === 'error') errs.push(m.text()); });
    pg.on('pageerror', e => errs.push(String(e)));
    await pg.goto(`http://localhost:${port}/${p}`);
    await pg.waitForFunction(() => /WASM|Engine:/.test(document.getElementById('engine_badge')?.textContent || ''), null, { timeout: 15000 });
    const badge = (await pg.textContent('#engine_badge')).trim();
    const ok = badge.startsWith('WASM:') && errs.length === 0;
    console.log(`${ok ? 'ok' : 'FAIL'}: ${p}: "${badge}"${errs.length ? ' errors: ' + JSON.stringify(errs) : ''}`);
    if (!ok) bad = 1;
  }
  await b.close();
  process.exit(bad);
})();
EOF
fi
exit $fail
