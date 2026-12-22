---
# qou-sdx10
$schema: bean/1.0.0
title: 'Fixed-precision evaluation (mp.dps) to exact arithmetic or rational interval cuts'
status: in-progress
type: task
priority: low
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-22T23:21:00Z
parent: qou-sdx0
---

2451 mp.dps / prec settings in 1915 python files: a value known only to N digits. Where the quantity is algebraic, compute it exactly (sympy / python-flint exact rationals and number fields); where it is transcendental, produce a rational interval with a proved width (a cut). Largest single cluster, so drain by directory: probes, qbeta, deltalambda, substrate.

_2026-12-22T20:49:11Z_ — Claimed by Antigravity swarm (Worker 1 — Batch 1 fixed-precision mp.dps to exact arithmetic or scoped dps_floor/workdps cuts, branch antigravity/sdx10-precision-batch1-2026-12-22).

_2026-12-22T21:04:25Z_ — Batch 1 READY PR #17643 (Refs #17642, head `9deb6511539b`, 15 pure-`precision` scripts [9 `substrate/` + 6 `deltalambda/`] / **26 precision sites -> 0**, KG-UPDATE PASS). Rolling into Batch 3 (`deltalambda/` + `alpha*/`) while Worker 4 runs Batch 2 (`qbeta/` + `nuclear/` + `knots/`).

_2026-12-22T21:19:26Z_ — Batch 2 READY PR #17646 (Refs #17642, head `d674041f7da2`, 13 pure-`precision` scripts in `computations/qbeta/` / **26 precision sites -> 0**; cumulative **28 scripts, 52 precision sites -> 0** across #17643 + #17646, KG-UPDATE PASS). Rolling into Batch 4 (`qbeta/`+`nuclear/`+`knots/`).

_2026-12-22T21:19:55Z_ — Batch 3 READY PR #17647 (Refs #17642, head `fe3c31f88631`, 18 pure-`precision` scripts [all 5 remaining `alpha*/` + 13 `deltalambda/`] / **22 precision sites -> 0**; cumulative **46 scripts, 74 precision sites -> 0** across #17643, #17646, #17647, KG-UPDATE PASS). Rolling into Batch 5 (`deltalambda/` remainder + `meson*/`/`habiro/`/`ptolemy/`/`observations/`).

_2026-12-22T21:37:02Z_ — Batch 5 READY PR #17671 (Refs #17642, head `6333328bfb71`, 18 pure-`precision` scripts [100% of `mesons/` & `habiro/` + 13 `meson/`] / **21 precision sites -> 0**; cumulative **64 scripts, 95 precision sites -> 0** across #17643, #17646, #17647, #17671, KG-UPDATE PASS). Rolling into Batch 6 (`meson/` + `deltalambda/`).

_2026-12-22T21:39:49Z_ — Batch 4 READY PR #17672 (Refs #17642, head `328de1f338a8`, 20 pure-`precision` scripts [last `knots/` + 19 `qbeta/`] / **20 precision sites -> 0**, clearing `nuclear/` and `knots/` to 0; cumulative **84 scripts, 115 precision sites -> 0** across #17643, #17646, #17647, #17671, #17672, KG-UPDATE PASS). Rolling into Batch 7 (`qbeta/`).

_2026-12-22T21:57:04Z_ — Batch 7 READY PR #17679 (Refs #17642, head `c24b37051254`, 25 pure-`precision` scripts in `computations/qbeta/` / **25 precision sites -> 0**; cumulative **109 scripts, 140 precision sites -> 0** across #17643, #17646, #17647, #17671, #17672, #17679, KG-UPDATE PASS). Rolling into Batch 8 (`qbeta/`).

_2026-12-22T22:02:12Z_ — Batch 6 READY PR #17683 (Refs #17642, head `458a340817c2`, 20 pure-`precision` scripts [exhausting remaining fast `meson/` + 18 `deltalambda/`] / **20 precision sites -> 0**; cumulative **129 scripts, 160 precision sites -> 0** across 7 PRs, KG-UPDATE PASS). Rolling into Batch 9 (`deltalambda/` + `docs/audits/scripts/` + `computations/` root).
- **2026-12-22 Batch 8 (`#17698`, head `a9558370ec0d`, Ready):** Drained 25 pure-`precision` `computations/qbeta/` scripts (`qbeta_c3_bar_partner_extractor_breakdown.py`..`qbeta_colour_does_not_license_the_asymmetry_probe.py`) `25 -> 0` (20 witnesses restamped, 18 identical + 2 higher-precision; all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 154 scripts, 185 `precision` sites drained across 8 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`).
- **2026-12-22 Batch 9 (`#17707`, head `1cf604b375c1`, Ready):** Drained 24 pure-`precision` scripts (30 `precision` sites -> 0: 6 `docs/audits/scripts/` exhausting all fast scripts, 2 `deltalambda/` M1 tail, 16 top-level `computations/*.py` through `bounded_degree_coordination_genericity_probe.py`; 12 witnesses restamped, all 8 QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 178 scripts, 215 `precision` sites drained across 9 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`, `#17707`).
- **2026-12-22 Batch 10 (`#17716`, head `88cac4300b2a`, Ready):** Drained 25 pure-`precision` `computations/qbeta/` scripts (`qbeta_cosh_avatar_crossanchor_multicoeff_probe.py`..`qbeta_e0_is_derived_probe.py`) `25 -> 0` (20 witnesses restamped, 15 identical + 3 tightened + 2 U-1 scale refreshed; all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 203 scripts, 240 `precision` sites drained across 10 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`, `#17707`, `#17716`).
- **2026-12-22 Batch 12 (`#17751`, head `cb4e103198af`, Ready):** Drained 24 pure-`precision` `computations/qbeta/` scripts (`qbeta_e0_scale_candidates_probe.py`..`qbeta_holonomy_spectrum_sign_obstruction_probe.py`) `24 -> 0` (21 witnesses restamped, incl. 2 bogus `60 -> 40` downgrades removed tightening residuals by 20 orders of magnitude; all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 227 scripts, 264 `precision` sites drained across 11 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`, `#17707`, `#17716`, `#17751`).
- **2026-12-22 Batch 13 (`#17756`, head `4a2285bd7496`, Ready):** Drained 25 pure-`precision` `computations/probes/` scripts (`a3_vol_is_pseudovolume_not_convention_probe.py`..`block_transposition_lift_probe.py`) `28 -> 0` (19 witnesses restamped, 17 bit-for-bit identical; all 8 QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 252 scripts, 292 `precision` sites drained across 12 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`, `#17707`, `#17716`, `#17751`, `#17756`).
- **2026-12-22 Batch 14 (`#17765`, head `70eeaff7bf61`, Ready):** Drained 25 pure-`precision` `computations/qbeta/` scripts (`qbeta_imq_reality_locus_probe.py`..`qbeta_one_sided_weak_vertex_probe.py`) `25 -> 0` (20 witnesses restamped, 15 identical + 3 tightened + 2 CODATA refreshed; all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 277 scripts, 317 `precision` sites drained across 13 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`, `#17707`, `#17716`, `#17751`, `#17756`, `#17765`).
- **2026-12-22 Batch 11 (`#17766`, head `60fbabeefe99`, Ready) + `#17643` clean rebase (`ce6fc352ac0a`, `MERGEABLE`):** Drained 24 pure-`precision` top-level `computations/*.py` root scripts (`29 -> 0`, 18 witnesses restamped, all 8 QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 301 scripts, 346 `precision` sites drained across 14 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`, `#17707`, `#17716`, `#17751`, `#17756`, `#17765`, `#17766`).
- **2026-12-22 Batch 15 (`#17767`, head `cc607f51d3cd`, Ready):** Drained 25 pure-`precision` `computations/probes/` (`a`-`l`) scripts (`body_number_expansion_classical_floor_probe.py`..`chi_lambda_float64_precision_loss_probe.py`) `33 -> 0` (11 witnesses restamped; all 8 QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx10`: 326 scripts, 379 `precision` sites drained across 15 Ready PRs (`#17643`, `#17646`, `#17647`, `#17671`, `#17672`, `#17679`, `#17683`, `#17698`, `#17707`, `#17716`, `#17751`, `#17756`, `#17765`, `#17766`, `#17767`).
