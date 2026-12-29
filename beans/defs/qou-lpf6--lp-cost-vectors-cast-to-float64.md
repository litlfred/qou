---
# qou-lpf6
$schema: bean/1.0.0
title: LP cost vectors cast to float64 before the 50-digit solve
status: in-progress
type: task
priority: normal
tags:
    - precision
created_at: 2026-12-26T21:30:00Z
updated_at: 2026-12-29T10:25:28Z
parent: qou-5vkl
---

Found by qou-augu: aK_via_lp_dual_full.py:229 and habiro_correction_shadow_price_test.py:99
build `t = np.array([...], dtype=float)` while G stays mpf, so the clarabel-MPFR LP sees a
float64 cost and reports y* = 1 +- 1e-17 where the exact value is 1.

General class: 20 producers that call solve_operator_selection_lp contain `dtype=float`.
Audit each: does a float64 array reach the solver? Fix at the source (keep mpf / Fraction),
re-run, and add a gate so a float64 LP input fails. Precision increase only.

Branch: claude/lp-cost-mpf-2026-12-26 (thread "Prove the Wulff stiffness limit").

## Done when
- [ ] every producer audited; float64 inputs to the LP removed
- [ ] witnesses regenerated on clarabel-MPFR
- [ ] gate added (solver input check or precision-gates rule)

## 2026-12-26 progress
- Solver (pyhecke lp_dual_solver, single + batch): each entry read by type; float64 only from a float.
  Gate QOU_LP_REJECT_FLOAT64=1. lp_dual_cache key now exact.
- Gated run of 58 callers: 33 clean, 14 float64, 9 other failures (missing files/modules: pre-existing).
- Fixed at source: aK_full, aK_hecke_basis, habiro, pn_alpha (canonical call), qbeta_c3_barodd,
  b3_selection_signature_cos, h6_block_selection, lp_active_set_pinned (explicit Fraction of float data),
  uic_gate, binding_k_solver, lp_dual_cache.
- Remaining (float64 shared core `nucleus_sdp_assembly.cost_gram_from_arrays`, ~67 scripts; and
  all_nuclides' float `hm` NF path; clarabel_lp_crosscheck is a deliberate float64 cross-check):
  all_nuclides_sdp_admissibility, deuteron_real_sdp, nucleus_real_sdp, clarabel_lp_crosscheck.

## 2026-12-29 09:55Z takeover (thread "Drain stability beans, slice 3 of 5")
Branch claude/lp-cost-mpf-2026-12-26 (PR #20255) had no commit since 2026-12-26 23:20 (tip 11cfc97374f) and was in conflict with main. Taken over per the stalled-claim rule, continuing from that tip with no force-push. Merged main (10 audit witnesses take main's version; a-K-via-lp-dual-full regenerated with QOU_LP_REJECT_FLOAT64=1, no rejection). Next: the remaining callers of cost_gram_from_arrays.

## 2026-12-29 shared core done (PR #20255, head 26c58dc45c4)
nucleus_sdp_assembly (cost_gram_from_arrays, build_cost_gram, solve_real_sdp_arrays, tr_M_from_cache), nucleus_real_sdp and deuteron_real_sdp keep mpf; all four callers run with QOU_LP_REJECT_FLOAT64=1. Witness layout kept; full values in <key>_str. Large witness moves (proton tr_M 1.1458 -> 0.6293, deuteron method 5/6) are pre-existing staleness: unmodified code on today's inputs gives the same values. Remaining: all_nuclides float hm NF path. clarabel_lp_crosscheck stays float64 by design.

## 2026-12-29 all_nuclides item (thread "Drain stability beans, slice 3 of 5")
The float `hm` path in all_nuclides_sdp_admissibility.py is superseded: the paper block nuclear-interactions/demand-stability reads all-nuclides-sdp-admissibility-mp.witness.json, produced by all_nuclides_sdp_admissibility_mp.py at mpmath 50 dps. That producer runs clean with QOU_LP_REJECT_FLOAT64=1 (4543 rows, overflow 0, 6/6 assertions). Its output was NOT committed: this container has no clarabel binary (backend fell back to karapetiants-yudovich-mp-85dps) and the committed run used 2 extra argv (4932 rows), so the diff is environment, not precision. The legacy float producer feeds no content block; retiring it to fsh-guts is left to the owner.
Done when: PR #20255 merges (merge steward).
