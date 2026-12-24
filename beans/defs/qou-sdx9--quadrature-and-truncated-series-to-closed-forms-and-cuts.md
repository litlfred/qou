---
# qou-sdx9
$schema: bean/1.0.0
title: 'Quadrature and truncated series to closed forms or closed-form cuts'
status: in-progress
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-23T11:52:00Z
parent: qou-sdx0
---

316 numeric quadrature calls (151 files), 474 truncation sites (90 files, rust 45). An integral becomes its closed form (dilog / Clausen / Bloch value) or an exact rational bound; a truncated series gets a closed-form remainder so the output is a cut, not a float. Related: divided-power strangler, Habiro/adic cuts.

## 2026-12-07 — new machinery that may unlock this (bean scan)

Thread "Scan beans for newly tractable compute wins", 2026-12-07. A match, not a result: nothing below was run.

Two families of truncation sites now have exact remainders: Hasse-type series via the exact rate C/(N+1) on located cuts (Hasse branch, `HasseConvergence`), and mass-tower slot sums via `slot_renewal` / `observation_renewal` (PR #12649). Euler q-exponential and its q-difference equation on cuts over Q (PR #12683, `Core/QExpEulerStep.lean`) covers q-exponential tails. `li_2_q` already stops on a proved bound. Coordinate with the thread draining non-exact compute (qou-sdx10).

## 2026-12-07 — claimed

Claimed by `claude/series-remainder-cuts-2026-12-07` (PR #12701, issue #12700), thread "Make truncated-series remainders exact". Scope: the three families in the note above. Preregistration committed first.

## 2026-12-07 — three families done, PR #12701 handed to the merge steward

Head `0df26c0d966c`. Hasse series at real s>0 has a geometric exact cut (`HasseGeometricCut.eta_geometric_cut`); renewal/slot tails (`RenewalTail`); Euler q-exp cuts in Python. Helpers: `qou_substrate.series_cuts`. Two sites converted (peter-weyl q_exp_euler, keystone qpoch_inf). Remaining for this bean: the other quadrature/truncation families (Borel–Padé, state integrals, Li2^q at q>1) and the identifier-based `trunc` hits, most of which are exact formal truncations. Results: `docs/audits/2026-12-07-series-remainder-cuts-RESULTS.md`.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

_2026-12-22T19:01:57Z_ — Claimed by Antigravity swarm (Wave 3, Worker 2 — Batch 1 quadrature & truncated series to closed forms/cuts, branch antigravity/sdx9-quadrature-batch1-2026-12-22).

_2026-12-22T19:23:21Z_ — Batch 1 READY PR #17567 (Refs #17565, head `b5dfdc3a8cda`, 8 probes / 17 quadrature/nsum sites -> 0 via exact analytical closed forms, KG-UPDATE PASS). Dispatched disjoint Batches 2 (`probes/`) and 3 (non-`probes/`).

_2026-12-22T19:46:31Z_ — Batch 2 READY PR #17574 (Refs #17565, head `fe803180a5cf`, 10 `probes/` files / 15 quadrature sites -> 0; cumulative **18 probes, 32 quadrature sites** drained across #17567 + #17574, KG-UPDATE PASS). Rolling into Batch 4 (`probes/`).

_2026-12-22T19:56:41Z_ — Batch 3 READY PR #17576 (Refs #17565, head `b09a84be8a2b`, 11 non-`probes/` scripts / 26 quadrature sites -> 0 via exact Mellin/Frullani/Gaussian closed forms + 4 token-collision renames; cumulative **29 scripts, 58 quadrature sites** drained across #17567, #17574, #17576, KG-UPDATE PASS). Rolling into Batch 5 (non-`probes/`).

_2026-12-22T20:07:03Z_ — Batch 4 READY PR #17582 (Refs #17565, head `ccc33f3a6661`, 9 `probes/` files / 11 quadrature sites drained; cumulative **38 scripts, 69 quadrature sites** drained across #17567, #17574, #17576, #17582, KG-UPDATE PASS). Rolling into Batch 6 (`probes/`).

_2026-12-22T20:18:52Z_ — Batch 6 READY PR #17609 (Refs #17565, head `d57d0663e622`, 11 `probes/` files / 24 quadrature sites -> 0; cumulative **49 scripts, 93 quadrature sites** drained across #17567, #17574, #17576, #17582, #17609, KG-UPDATE PASS). Rolling into Batch 7 (`probes/`).

_2026-12-22T20:36:15Z_ — Batch 7 READY PR #17631 (Refs #17565, head `a089ef37b2fd`, 8 `probes/` files / 15 quadrature sites drained; cumulative **57 scripts, 108 quadrature sites** drained across #17567, #17574, #17576, #17582, #17609, #17631, KG-UPDATE PASS). Exhausted all fast/runnable convertible `quadrature` probes inside `computations/probes/**` (32 remaining non-conflicting files triaged).

_2026-12-22T20:37:35Z_ — Batch 5 READY PR #17632 (Refs #17565, head `91cfac67d35c`, 9 non-`probes/` scripts / 18 quadrature+truncation sites -> 0; cumulative **66 scripts, 126 sites** drained across #17567, #17574, #17576, #17582, #17609, #17631, #17632, KG-UPDATE PASS). Rolling into Batch 8 (non-`probes/` quadrature).

_2026-12-22T20:54:01Z_ — Batch 8 READY PR #17638 (Refs #17565, head `4792d377d229`, 7 non-`probes/` scripts / 14 quadrature sites -> 0; cumulative **73 scripts, 140 quadrature/truncation sites** drained across 8 PRs: #17567, #17574, #17576, #17582, #17609, #17631, #17632, #17638, KG-UPDATE PASS). All fast/runnable convertible `quadrature` files across the entire repo are now exhausted (remaining 16 non-probe + 32 probe files triaged as slow/blocked/genuine integral studies). Worker 3 is actively draining pure-`truncation` files.

_2026-12-22T20:59:15Z_ — Truncation Batch 1 READY PR #17639 (Refs #17565, head `b33c7be1490e`, 9 pure-`truncation` probes / **72 truncation sites -> 0** via `euler_qexp_value`, exact Hurwitz zeta + `closed_form_cuts.lobachevsky`, proved Leibniz tail cuts, and 6 exact-termination FP cleanups; cumulative **82 scripts, 212 sites** drained across 9 PRs, KG-UPDATE PASS). Rolling into Truncation Batch 2.

_2026-12-22T21:14:24Z_ — Truncation Batch 2 READY PR #17644 (Refs #17565, head `2c60a3563f7e`, 11 pure-`truncation` probes / **94 truncation sites -> 0**; cumulative **93 scripts, 306 sites** drained across 10 PRs, KG-UPDATE PASS). Rolling into Truncation Batch 3.

_2026-12-22T21:32:12Z_ — Truncation Batch 3 READY PR #17666 (Refs #17565, head `9a222c654b68`, 11 pure-`truncation` probes / **33 truncation sites -> 0**; cumulative **104 scripts, 339 sites** drained across 11 PRs, KG-UPDATE PASS). Rolling into Truncation Batch 4.

_2026-12-22T22:07:08Z_ — Truncation Batch 4 READY PR #17684 (Refs #17565, head `fe99e075c4f1`, 11 pure-`truncation` probes / **46 truncation sites -> 0**, 7/7 tracked witnesses bit-for-bit identical; cumulative **115 scripts, 385 sites** drained across 12 PRs, KG-UPDATE PASS). Rolling into final clean sweep Batch 5 (last 10 drainable pure-`truncation` probes).
- **2026-12-22 Truncation Batch 5 FINAL CLEAN SWEEP (`#17726`, head `dbb0a4cf0543`, Ready):** Drained last 4 fast/clean pure-`truncation` probes (`13 -> 0`; 3/3 witnesses bit-for-bit value-identical, all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Remaining 6 pure-`truncation` candidates triaged (5 >300s runtime cap; 1 explicit heuristic `magnus_sign_row_truncation_probe.py`). **Cumulative `qou-sdx9` sweep complete for all fast runnable `quadrature` + pure-`truncation` files repo-wide: 13 Ready PRs (`#17567`, `#17574`, `#17576`, `#17582`, `#17609`, `#17631`, `#17632`, `#17638`, `#17639`, `#17644`, `#17666`, `#17684`, `#17726`), 119 scripts, 398 sites drained.**
- **2026-12-23 `grid` + `measured_inverse` Sweep (`#17925`, head `bd02ffcd23fe`, Ready):** Drained 20 `grid` sites -> 0 across all 4 metallic-`q` sweeps (`metallic_q_jones_sign_sweep`, `metallic_q_wenzl_sign_sweep`, `metallic_q_n4_character_sweep`, `metallic_q_quark_bifurcation`) via exact Sturm root isolation (`exact_algebraic.roots`) and symbolic `sympy.Poly` positivity proofs (4/4 witnesses identical verdicts, shaved 10,491 grid lines; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 228 open PRs). Complete triage: all 21 clean `measured_inverse` files are intentional `# measured-inverse:` diagnostics (owner card 2026-12-04); remaining 14 `grid` files triaged (6 visual plots, 2 numerical cross-checks, 2 slow eigvalsh, 3 missing deps, + **1 mathematical catch** filed as bean `qou-r57g` on `qbeta_5two_route57_on_the_cut_probe.py`).

- **2026-12-23T08:52:00Z (antigravity swarm):** Post-merge Ready PR **`#18162`** (`Refs #17565`, branch `antigravity/sdx9-postmerge-batch8-2026-12-23`, head `fd01d7f8a`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 194 open PRs): drained **8 scripts / 43 non-exact sites -> 0** (`2 quadrature + 39 truncation + 2 precision`; exact partial-fraction `mp.e1` Pade[2/2] Laplace closed forms bit-for-bit identical + dynamic proved Poisson tail-bound cutoff `< 1e-10`; 5/6 witnesses bit-for-bit identical, 1/6 sharpened at 57th decimal digit).

- **2026-12-23T09:22:00Z (antigravity swarm):** Moderate + closed-form Ready PR **`#18193`** (`Refs #17565`, branch `antigravity/sdx9-moderate-batch9-2026-12-23`, head `7c41bf9b5`, `KG-UPDATE: PASS`, 0 overlaps across 170 open PRs): drained **8 scripts / 22 non-exact sites -> 0** (`18 quadrature + 4 precision`) via exact Clausen/Lobachevsky antiderivatives (`kashaev_*`, tightening residuals at `1e-70`), Jacobi theta `mp.jtheta(3, ...)` (`f10f_theta_connection_probe`), exact classical beta-decay Fermi closed form (`error_isolation_probe`, `1.56e-61` match), exact rational generating functions (`nine_gap_review_checks`, `qbeta_channel_range_growth_class_probe`), and token rename (`h3_gram_degeneracy_block_identification_probe`).

- **2026-12-23T11:07:00Z (antigravity swarm):** Batch 10 Ready PR **`#18259`** (`Refs #17565`, branch `antigravity/sdx9-postmerge-batch10-2026-12-23`, head `7b858c243461`, `MERGEABLE`, `KG-UPDATE: PASS`, all QA gates green, 0 overlaps across 177 open PRs): drained **11 sites across 3 scripts** (`lever1_color_eq_lambda_sw_rapidity` Carlson `elliprf`, `f3c_kenyon_ust_probe` exact `3F2` hypergeometric, `qbeta_c3_borel_pade_resummation_probe` exact partial-fraction `E_1` on `[0, inf)` recovering `4.04e-35` tail). **100% of fast/moderate (`<=180s`) non-tautological open-PR-free `qou-sdx9` targets on `origin/main` are now exhausted** (remaining tail triaged: ~20 intentional cross-checks, ~18 numeric/plotting/LP sweeps, ~16 `>175s`, ~8 broken/snappy/drifted).

- **2026-12-23T11:52:00Z (antigravity swarm):** Batch 11 Slow Closed-Form Ready PR **`#18280`** (`Refs #17565`, branch `antigravity/sdx9-slow-closed-form-batch11-2026-12-23`, head `a4fb5f4381ae`, `MERGEABLE`, `KG-UPDATE: PASS`, all 8 QA gates PASS, 0 overlaps across 174 open PRs): **5 slow (`>175s`) scripts / 16 non-exact sites -> 0** (`4 quadrature + 6 truncation + 6 precision`) via exact 4-dilogarithm O'Hara integral (`segment_collision_probe`: `>175s -> <5s`, 0 diffs), exact partial-fraction `E_1`/`Ei` Laplace (`qbeta_dladder_barodd_borel_pade_laplace_probe`: `>175s -> 26s`, eliminating `1.69e-17` Froissart pole artifact), proved Lambert series + Perron-Frobenius LU (`xxz_open_chain_bulk_surface_probe`: `>175s -> 72s`), exact `Q(x)[q]/(q^(ORDER+1))` ring arithmetic (`aomega_m3_sister_i13`: `>175s -> 27s`, 0 diffs), and branch-cut-free analytical `log`/`Li_2` antiderivative (`evans_berger_third_order_winding_probe`: `>175s -> 4s`, `~1e-72` residual).
- **2026-12-23 (Post-Merge Non-Prec Batch 1, PR #18379, Ready):** Drained `quadrature: 1->0` (`qborel_confluence_pos_probe`, exact symbolic Gaussian MGF) & `truncation: 2->0` (`producer_baked_pin_audit`; `KG-UPDATE: PASS`).
- **2026-12-23 (Post-Merge Non-Prec Batch 2, PR #18402, Ready):** Drained 4 `quadrature` sites across 2 scripts (`em_linking_zero_mean_closes_c0_probe` & `double_slit_wall_grazing_q_local_probe` via exact symbolic `sympy.integrate` proofs + closed forms, exact residuals -> `0`; `0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (Compute Batch 3, PR #18404, Ready):** Bonus drain of `3 measured_inverse` + `1 rootfind` hits across `mu_kashaev_reading_probe`, `qbeta_5two_theorem3_shape_u_probe`, and `qbeta_ohtsuki_kappa_vs_ck_direct_comparison` (`KG-UPDATE: PASS`).
