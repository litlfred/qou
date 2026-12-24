---
# qou-sdx7
$schema: bean/1.0.0
title: 'Typed-in float literals: named empirical inputs or exact values'
status: in-progress
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-24T14:25:28Z
parent: qou-sdx0
---

1634 typed-in floats (4+ significant digits) in 340 python files, 243 in rust. Heaviest: computations/generate-appendix-table-v2.py (182), generate-appendix-table.py (92), all-elements-knot-table.py (90), witness_regen_classify.py (41), knot-particle-generation.py (40). Each is either an empirical input (CODATA/AME, goes to a labelled input table with its edition) or a derived value (compute it exactly instead of pasting it).

_2026-12-22T20:37:35Z_ — Claimed by Antigravity swarm (Worker 2 — Batch 1 typed-in float literals to named empirical inputs or exact values, branch antigravity/sdx7-literals-batch1-2026-12-22).

_2026-12-22T21:03:05Z_ — Batch 1 READY PR #17641 (Refs #17640, head `a5827d95e026`, 12 pure-`literal` Python scripts / 23 literal sites drained [10/12 files -> 0] via canonical CODATA/AME/registry imports and exact Bloch–Wigner/Fraction expressions, KG-UPDATE PASS). Rolling into Batch 2.

_2026-12-22T21:15:15Z_ — Batch 2 READY PR #17645 (Refs #17640, head `32f7fec3cbe3`, 13 pure-`literal` scripts / **51 literal sites drained** [12/13 -> 0, incl. all 27 AME2020 entries in `all-elements-knot-table.py`]; cumulative **25 scripts, 74 literal sites** drained across #17641 + #17645, KG-UPDATE PASS). Rolling into Batch 3.

_2026-12-22T21:27:52Z_ — Batch 3 READY PR #17661 (Refs #17640, head `7b2755c36be6`, 11 pure-`literal` scripts / **100 literal sites drained** [9/11 -> 0, incl. `generate-appendix-table-v2.py` 56->0 & `generate-appendix-table.py` 29->2]; cumulative **36 scripts, 174 literal sites** drained across #17641, #17645, #17661, KG-UPDATE PASS). Rolling into Batch 4.

_2026-12-22T21:41:00Z_ — Batch 4 READY PR #17673 (Refs #17640, head `d997677199c6`, 15 pure-`literal` scripts / **24 literal sites -> 0**; cumulative **51 scripts, 198 literal sites** drained across #17641, #17645, #17661, #17673, KG-UPDATE PASS). Rolling into Batch 5 (canonical CODATA/AME/sibling-witness/closed-form conversions).
- **2026-12-22 Batch 5 (`#17701`, head `9a381313e7f7`, Ready):** Drained 53 genuine `literal` sites (`53 -> 0`) across 13 scripts via live sibling-witness reads, exact closed forms, `sys.float_info.epsilon`, and `mp.catalan` (8 witnesses restamped; all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx7`: 64 scripts, 251 `literal` sites drained across 5 Ready PRs (`#17641`, `#17645`, `#17661`, `#17673`, `#17701`).
- **2026-12-22 Batch 6 (`#17732`, head `06ffa3d378f4`, Ready) + `#17661` clean rebase (`7c1c165646da`, `MERGEABLE`):** Drained 20 genuine `literal` sites (`24 -> 4`, 9/10 files -> 0; 8 witnesses restamped; all QA gates + `KG-UPDATE: PASS`, 0 conflicts), completing the fast (<45s) clean sweep of pure-`literal` Python files. Cumulative `qou-sdx7`: 74 scripts, 271 `literal` sites drained across 6 Ready PRs (`#17641`, `#17645`, `#17661`, `#17673`, `#17701`, `#17732`). Final slow clean sweep (6 remaining genuine candidates) dispatched as Batch 7.
- **2026-12-22 Batch 7 FINAL SLOW CLEAN SWEEP (`#17757`, head `ea4a818e4b60`, Ready):** Drained 5 genuine `literal` sites (`5 -> 0`) across 2 slow producers (`four_body_term_and_the_h12_collapse_probe.py`, sharpening `ppn_triangle_diff` 2,650x from `3.69e-10 -> 1.39e-13`, and `paper_six_term_isotope_sweep.py` via `M_E_MEV * 8 * mp.catalan`; 2 witnesses restamped; all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Remaining 4 candidates exceeded 360s timeout (`atom_mass_derived`, `kahler_lift`, `qbeta_5two_colored_tower_barodd_qstar_probe`, `crt_markov`). **Cumulative `qou-sdx7` non-catalogue pure-`literal` sweep complete: 7 Ready PRs (`#17641`, `#17645`, `#17661`, `#17673`, `#17701`, `#17732`, `#17757`), 76 scripts, 276 genuine `literal` sites drained.**

- **2026-12-23T09:31:00Z (antigravity swarm):** Batch 8 Ready PR **`#18201`** (`Refs #17640`, branch `antigravity/sdx7-literals-batch8-postmerge-2026-12-23`, head `43b895e77bb5`, `KG-UPDATE: PASS`, 0 open-PR overlaps): drained **11 Python modules / 29 hits -> 0** (`26 literal + 3 precision`, 2 witnesses regenerated; Batches 1-7 `#17641`, `#17645`, `#17661`, `#17673`, `#17701`, `#17732`, `#17757` all MERGED onto `origin/main`).

- **2026-12-23T11:00:00Z (antigravity swarm):** Batch 9 Ready PR **`#18255`** (`Refs #17640`, branch `antigravity/sdx7-literals-batch9-postmerge-2026-12-23`, head `adfa4607550f`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 177 open PRs): drained **3 scripts / 52 `literal` sites -> 0** (`witness_regen_classify.py` `41->0` 46/46 self-test PASS, `rho_k_graded_atomic_mass.py` `7->0` exact AME2020 JSON loads, `unified_low_isotope_predictor.py` `4->0` live proton-anchored `shell_shadow_price`), exhausting 100% of clean fast zero-overlap zero-raw-f64 `literal` scripts.

- **2026-12-23T11:52:00Z (antigravity swarm):** Double-duty Ready PR **`#18281`** (`Refs #17640`, `Refs #17930`, branch `antigravity/sdx7-sa14-moderate-and-mz-literals-2026-12-23`, head `09fa5777ae9d`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates PASS, 0 overlaps across 176 open PRs): **3 scripts -> `{}` (`3 literal + 2 precision -> 0`), `31 -> 0` raw float64s, + 1 `q0_anchor_ratchet` witness drained** (`qbeta_5two_colored_tower_barodd_qstar_probe` `>15x` speedup `>240s -> 14-20s`, `c5_sign_is_robust_convergence_claim_is_not_probe` `csr @ dense` 0 diffs, `probe_isospin_mirror_v9_generalization` `31 -> 0` raw f64s).
- **2026-12-23 (Post-Merge Non-Prec Batch 1, PR #18379, Ready):** Drained 31 `literal` sites across 10 scripts (`bring_polarized_epstein_determinant`, `unified_low_isotope_predictor`, `rho_k_graded_atomic_mass`, `path4_rho_K_at_h3A`, `molecular-trefoil-scan`, `qbeta_habiro_element_probe` [sharpened 15 orders of magnitude], `keystone_qbessel_plancherel_precheck`, `s5so3_ingredient4_markov_weighting_facts`, `generate-appendix-table`, `knot-particle-generation`; all -> `{}`, `KG-UPDATE: PASS`).
- **2026-12-23 (Post-Merge Non-Prec Batch 2, PR #18402, Ready):** Drained 19 `literal` sites across 4 scripts (`em_linking_cusp_geometry_probe` `10->0`, `tritium_h5_psd_feasibility_witness` `7->0`, `b3_is_the_deuteron_deficit_probe` `1->0`, `alpha_5_lp_dual_crystal` `1->0` sharpening `mirror_pair_invariance: 1.99e-16->0.0`; `0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (Post-Merge Non-Prec Batch 3, PR #18450, Ready):** Drained 43 `literal` sites -> 0 across 3 scripts (`sdp_o3_falsifier_probe` `36->0` in `1.3s` unlocked by local `pyhecke_native.so`, `phase3c_a5_a7_knot_volume_targets` `5->0`, `derive_t_h5` `2->0`; `0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (Batch 83, PR #18470, Ready):** Drained `literal: 1->0` in `qbeta_symbolic_sdp_strict_complementarity.py` (`KG-UPDATE: PASS`).

## Progress 2026-12-24T13:18:09Z (PR #18848 merged; #18853 open)

- **PR #18848** (`d418f305ec`, MERGED): drained 14 non-exact hits & accelerated 5 heavy scripts (`qou-sdx7`/`qou-sdx9`).
- **PR #18853** (OPEN, Ready): Batch 5 — drains heavy literal and truncation sites across 3 scripts (12 hits -> 0).

## Progress 2026-12-24T14:25:28Z (PR #18853 merged)

- **PR #18853** (`05315b7fb4a`, MERGED): Batch 5 — drained 12 heavy literal and truncation sites -> 0 across 3 scripts (`qou-sdx7`/`qou-sdx9`).
