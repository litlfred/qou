---
# qou-3wvl
$schema: bean/1.0.0
title: 'SCALE-FREE α-cluster residual (framework-legal lever, aligns 2026-08-02 FOREVER-GATE): the ratio law B(n_α)=n_α·B(4He) holds ~2% (n≤2), drifts +13% by 16O = the surface correction. Derive the scale-free surface/asymmetry residual (∝A^{-1/3} candidate) from the substrate — q0 cancels, outside the measurement ceiling. The dimensionful 29.8 MeV/α scale is GATED (numerology, do not fit).'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T19:34:13Z
updated_at: 2026-12-15T12:56:45Z
parent: qou-v2om
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-02 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 75 Progress (`litlfred/qou`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/TwoRowFrobeniusStratumAndConnectedSumTraceBrick.lean` (`scale_free_alpha_cluster_ratio_q0_scale_cancellation`)
- **Summary**: Proved exact cancellation of the overall scale `s0 != 0` in the normalized `alpha`-cluster surface residual `(B(n_alpha) - n_alpha * B(1)) / B(1) = delta_surf / b_alpha`.
- **80-dps Probe & Witness**: `computations/probes/two_row_frobenius_stratum_and_connected_sum_trace_brick_probe.py` -> `computations/probes/two-row-frobenius-stratum-and-connected-sum-trace-brick.witness.json` (`scriptCommitSha: 2463220ce5c89b017aafd3bf4d0ccffbad829f4f`, PR head `9ae0c19dfa3265ac670ac5d85777be275271ab28`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Lean/probe PR for the scale cancellation was not merged; the residual derivation is open. Grouped under Theme B (bond saturation, surface and cluster binding).


## 2026-12-15 — milestone drain round 2, manager call (thread "Probe lattice stiffness and anisotropy")
Scrapped (not deleted). Evidence it drives no production number: its object is not in the import closure of the production producers (lipkin_nogami_shared_core_qbeta_qalpha_probe.py arm_4 and mass_table_comprehensive.py, 69 modules, main 129211883; matches are comments only), no folio block or Lean file on main cites this bean, and its only work was a batch PR closed unmerged on the owner's 2026-11-20 / 2026-11-29 triage. Unmerged PR head 9ae0c19dfa. Card C2 option A (manager call).
