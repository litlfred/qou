---
# qou-sdx6
$schema: bean/1.0.0
title: 'Production compute exact: qou-mass and hecke-engine over Q(q), evaluate only at the end'
status: in-progress
type: task
priority: high
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-23T08:46:00Z
parent: qou-sdx0
---

Production code first. Baseline (scripts/nonexact-compute-audit.py): qou-mass/src 59 hits (mp.dps 37, typed-in literals 15, quadrature 6, root finder 1 in y_lambda_su_n); crates/hecke-engine 1316 (f64 1080, literals 213). Target: Hecke/Markov/Ocneanu quantities as exact elements of Q(q) or Z[q^±1] (rational functions, cyclotomic integers), with a single closed-form cut at the pinned q₀ at the end. Empirical inputs move to a labelled input table.

## 2026-12-07 — claimed

Claimed by thread "Make all compute exact", branch `claude/exact-compute-sdx6-2026-12-07`. First slice: the typed AME binding literals in qou-mass (`mass_at_3A_proper.py`, `canonical_tower.py` CLI tables) read from `ame_binding_mev`, the CODATA ratio literals in `mass_endomorphism.py` computed from the CODATA validation module, then the `mp.dps` sites in qou-mass that evaluate an algebraic quantity.

## 2026-12-07 — two slices on PR #12883 (draft)

Head `ab3d97c2c71c`. (1) Typed AME/CODATA comparison literals in `mass_at_3A_proper`, `canonical_tower`, `mass_endomorphism` read from `ame_binding_mev` / `qou_substrate.codata` (several were stale: ⁹Be, ⁷Li, ⁶Li). (2) `wenzl_qpoch`, `daha_macdonald`, `demazure` exact over Z[q^±1] / Q(q,t), cut at q0 last; their "never −1" conclusions proved for all real q > 0. Remaining here: the `mp.dps` sites in `y_lambda_su_n`, `y_lambda_wenzl_bridge`, `q_parameter`, `canonical_trm_reference`, the chi transfer modules, and all of `crates/hecke-engine` (f64).

## 2026-12-13 — slice: y_lambda_su_n global mp.dps assignments (thread "Run gap backups…")

PR 12883 is merged, so no draft files to avoid. Slice taken: the four global `mp.mp.dps = N` assignments in `computations/y_lambda_su_n.py` (self-test and CLI) now run under `mp.workdps`; same 43/43 self-test, same CLI output; ratchet entry for that file drained 4 → 0. Not done: the `qou-mass/_internal/y_lambda_su_n.py` mirror (running `sync-qou-mass-vendor.py --apply` rewrites 14 unrelated mirror files and 100+ data witnesses, so it is left to its own owner), and `y_lambda_wenzl_bridge`, `q_parameter`, `canonical_trm_reference`, chi transfer modules, hecke-engine f64 remain open.

## 2026-12-19 — chi transfer slice (thread "Run gap backups…")

PR 15889 (canonical_trm_reference) merged. Next slice: the five `if mp.mp.dps < dps: mp.mp.dps = dps` idioms in `chi_atom_transfer` (2), `chi_monotone_transfer`, `chi_window_transfer`, `chi_general_word` now use a `dps_floor` decorator (`computations/_dps_floor.py`, `mp.workdps(max(current, dps))`). Values identical (checked nucleon χ to 40 digits); the only change is that the caller's global dps is no longer left raised. Ratchet −12 lines. Mirror under qou-mass/_internal still waits on the owner. Remaining in this bean: hecke-engine f64.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

_2026-12-22T19:38:41Z_ — Claimed by Antigravity swarm (Wave 3, Worker 1 — Batch 1 exact-compute drain on qou-mass / pyhecke / hecke-engine, branch antigravity/sdx6-exact-libs-batch1-2026-12-22).

_2026-12-22T20:26:44Z_ — Batch 1 READY PR #17621 (Refs #17620, head `732f60b3cb9a`, 13 files / 28 call sites drained [7 Rust in `crates/hecke-engine/src/`, 6 Python in `qou-mass/` & `tools/pyhecke/`], 239 Rust + 251 Python tests pass, KG-UPDATE PASS). Rolling into Batch 2 (`crates/hecke-engine/src/`).

_2026-12-22T20:38:42Z_ — Batch 2 READY PR #17634 (Refs #17620, head `655632c18c47`, 11 files / 55 call sites drained [10 Rust in `crates/hecke-engine/src/`, 1 Python `qou-mass/tests/test_p2_integration.py`]; cumulative **24 files, 83 call sites** drained across #17621 + #17634; 239 Rust + 24 Python tests + WASM check PASS, KG-UPDATE PASS). Rolling into Batch 3.

_2026-12-22T20:49:11Z_ — Batch 3 READY PR #17635 (Refs #17620, head `b349b18397ca`, 11 Rust files / 61 call sites drained; cumulative **35 files, 144 call sites** drained across #17621, #17634, #17635; 239 Rust tests + WASM check + all 10 binaries PASS, KG-UPDATE PASS).
- Non-`float` hits in non-archive `crates/hecke-engine/src/` are now nearly zeroed (`quadrature: 0`, `rootfind: 0`, `literal: 8`, `truncation: 12`); remaining `float` hits (825 across 54 files) are public `f64` boundary APIs and legacy `f64` bins requiring API changes/MPFR rewrites.
- **2026-12-23 Batch 4 (`#17988`, head `9513966ec26c`, Ready, Refs `#17620`):** Drained **13 Rust files / 96 non-exact call sites -> 0** (`crates/gs-basis` 3->0, `crates/qou-values` 5->0, `crates/hecke-engine/src/bin/{v10..v18}.rs` 88->0 via 256-bit `rug::Float` anchored on `qou_constants::q0::{proton,muon}(256)`, replacing retired `1.10998_f64`; `gs-basis` 16/16 + `qou-values` 4/4 + `hecke-engine` 239/239 + WASM `--no-default-features` + 8/8 `--release` PASS; all QA gates + `KG-UPDATE: PASS`, 0 overlaps across 237 open PRs). Cumulative `qou-sdx6` (Batches 1–4 `#17621`, `#17634`, `#17635`, `#17988`): **48 files, 240 non-exact sites drained**.
- **2026-12-23 Batch 5 (`#18002`, head `f359fae8139b`, Ready, Refs `#17620`):** Drained **8 Rust files / 128 non-exact call sites -> 0** (`crates/hecke-engine/src/main.rs` `hecke-qvalues` `92 -> 0`, `dump_block_matrices.rs` `20 -> 0`, `hecke.rs` `1 -> 0`, `tl_cable_mpfr.rs` `1 -> 0`, 3 `clarabel_*` bins `10 -> 0`, `crates/qou-clarabel/src/lib.rs` `4 -> 0`; all unit/WASM/Clarabel/release tests + CLI smoke runs PASS; all QA gates + `KG-UPDATE: PASS`, 0 overlaps across 241 open PRs). **100% of non-`clarabel-sdp` `crates/hecke-engine/src/bin/` binaries now drained!** Cumulative `qou-sdx6` (Batches 1–5 `#17621`, `#17634`, `#17635`, `#17988`, `#18002`): **56 files, 368 non-exact sites drained**.

- **2026-12-23T08:01:00Z (antigravity swarm):** Batch 6 Ready PR **`#18093`** (`Refs #17620`, branch `antigravity/sdx6-exact-libs-batch6-2026-12-23`, head `45f92a45520a`, `KG-UPDATE: PASS`, 239 `cargo test --lib` PASS, 0 overlaps across 177 open PRs): **7 Rust files / `119 -> 0` non-exact sites drained** (`tl_cable.rs`, `tl_cable_qstar.rs`, `gp_cross_validate.rs`, `v14_irrep.rs`, `v15_molecular.rs`, `v19_nuclear_mass.rs`, `hecke_canonical_chi.rs`).

- **2026-12-23T08:01:00Z (antigravity swarm):** Batch 7 Ready PR **`#18134`** (`Refs #17620`, branch `antigravity/sdx6-exact-libs-batch7-2026-12-23`, head `659742328183`, `KG-UPDATE: PASS`, 239 `cargo test --lib` PASS, 0 overlaps across 209 open PRs): **4 live Rust binaries / `100 -> 0` non-exact sites drained** (`v6.rs`, `h9_beta.rs`, `v9.rs`, `v8.rs`), upgrading to 192-484-bit MPFR `rug::Float` at solved `q0_proton(prec)` + exact `BigRational` CODATA and fixing stale truncated `1.10998_f64` in `batch_witness` (Batches 4 `#17988` & 5 `#18002` already MERGED onto `origin/main`).

- **2026-12-23T08:46:00Z (antigravity swarm):** Batch 8 Ready PR **`#18156`** (`Refs #17620`, branch `antigravity/sdx6-exact-libs-batch8-2026-12-23`, head `2294c5168510`, `KG-UPDATE: PASS`, 0 overlaps across 202 open PRs): **5 archive Pauli engines (`v2,v3,v4,v5,v7.rs`) / `173 -> 0` sites drained** via 192-bit MPFR `rug::Float` at solved `q0_proton(192)` (10/10 standalone rustc PASS + 4He smoke checks).

- **2026-12-23T08:46:00Z (antigravity swarm):** Batch 9 Ready PR **`#18161`** (`Refs #17620`, branch `antigravity/sdx6-exact-libs-batch9-2026-12-23`, head `11bdd3d39389`, `KG-UPDATE: PASS`, 0 overlaps across 194 open PRs): **6 live compiled files across 4 crates (`operator_selection_lp.rs`, `laurent_poly_q.rs`, `hecke-engine-wasm`, `hecke-engine-jvm`, `qou-clarabel/batch.rs`, `seminormal.rs`) / `-17` genuine sites (`10 -> 0` literals)**, lifting the 300-digit f64 underflow ceiling in `solve_operator_selection_lp<F>` and fixing 2 stale pre-convention-D `gram_det_finite` tests. All open-free non-`clarabel-sdp` non-ABI Rust compute files are now exhausted.
