# Retired to the Recycle Bin: retired-scripts/t11-forks

Rows are appended by scripts/retire-to-fsh-guts.sh. Each file below is byte-identical to the source commit named in its row. Nothing here is rendered or validated; it is kept so it stays addressable.

| Date | Original path | Source commit | Reason | Owner words | Status |
|---|---|---|---|---|---|
| 2026-12-20 | `scripts/setup-elan-symlinks.sh` | f57d4a8c426 | T11 (qou-aq9i): byte-identical fork of cat-harness-tools/scripts/setup-elan-symlinks.sh; the SessionStart hook now runs the platform copy | One file at a time (card tap 2026-12-20 17:58Z, 'Start reconciling the 11 forked platform scripts in qou now?') | kept |
| 2026-12-20 | `scripts/install-beans.sh` | f57d4a8c426 | T11 (qou-aq9i): fork of cat-harness-tools/scripts/install-beans.sh; the platform copy now does what the qou copy did (absolute writable GOBIN, version print) and more (pinned binary when Go is missing, --force, BEANS_VERSION). The qou-only BEANS_BIN_DIR override had no user. | One file at a time (card tap 2026-12-20 17:58Z, 'Start reconciling the 11 forked platform scripts in qou now?') | kept |
| 2026-12-22 | `scripts/lib/lean-env.sh` | 6395eb2455d1 | qou's fork of the platform lean-env.sh; merged into cat-harness-tools/scripts/lib/lean-env.sh (PR 2712) and replaced by a wrapper that sets qou's paths (bean qou-aq9i, T11) | One file at a time (owner card 2026-12-20) | kept |
| 2026-12-22 | `scripts/setup-lean-toolchain.sh` | 7d0e5a2e2f01 | qou's fork of the platform setup-lean-toolchain.sh; merged into folio-assistant-sci/scripts/setup-lean-toolchain.sh (sci PR 330) and replaced by a wrapper that passes qou's paths (bean qou-aq9i, T11) | Yes, merge and re-pin (owner card 2026-12-22) | kept |
| 2026-12-22 | `scripts/session-start-coord-sweep.sh` | 38b616907a99 | qou's fork of the platform session-start-coord-sweep.sh; the platform copy gained the first-parent ahead count and a scripts/session-start.d hook (cat-harness-tools PR 2715), qou's two Lean sections moved there, and this file became a wrapper (bean qou-aq9i, T11) | Yes, merge, re-pin, switch (owner card 2026-12-22) | kept |
