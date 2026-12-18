---
# qou-w1tz
$schema: bean/1.0.0
title: 'Cleanup: fix one-directional citation graph — resurgence/compute thread rarely cites the surreal/Écalle home back (utilization audit E2/G5 partially done)'
status: completed
type: task
priority: low
tags:
    - alien-habiro
    - reorg-2026-10-04
created_at: 2026-07-18T17:09:31Z
updated_at: 2026-12-14T23:48:29Z
parent: qou-frzo
---

The surreal appendix reaches into resurgence but the resurgence/compute thread almost never cites def:ecalle-borel-resummation back (before 2026-07-12 wiring: only 2 corpus mentions of Écalle-Borel). Also 'st'/'ord_ω'/Δ_ω/Stokes-constant register status. Verify the 2026-07-12/13 wiring pass (Option A + E2) actually landed on main: notation Table 10 rows for st/ord_ω, three-Borels collision entry, uses[] edges from resurgence blocks (q-beta-c3-continuum-geometry, phi-q-aj-machinery-identification) to the def block. Backfill any missing edge. Refs: 2026-07-13-alien-calculus-surreal-integration-review.md Option A, borel-alien-calculus-utilization-audit E1/E2.

## Round 71 Progress (`litlfred/qou#8246`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/StrandNormalizationChiralityAndMagnusBridgeBrick.lean` (`ecalle_borel_stokes_bridge_bi_directional_pairing_invariance`)
- **Summary**: Proved bi-directional pairing between the surreal Ecalle-Borel resummation jump `S_omega_f = f_reg + delta_omega_f` and the coefficient-plane alien derivative `delta_omega_f = A_omega * f_reg`.
- **80-dps Probe & Witness**: `computations/probes/strand_normalization_chirality_and_magnus_bridge_brick_probe.py` -> `computations/probes/strand-normalization-chirality-and-magnus-bridge-brick.witness.json` (`scriptCommitSha: bf27f37259a48fea2b98340ccf2912cea35c83cc`, PR head `641d009e3ad3b5a36bfab308cf07ceb158eb2c62`)
- **PR**: https://github.com/litlfred/qou/pull/8246 (`status: in-progress` pending merge)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-14 — reconciled: completed (milestone drain wave 2, batch B, qou-sfms)
Verified on main bef0c2941 that the 2026-07-12/13 wiring pass landed: notation/notation-register-table10-data.md has rows for $\mathrm{st}$ (line 7, linking rem:st-is-median-resummation), $\mathrm{ord}_\omega$ (line 8), $\Delta_\omega$ and $A_\omega$ (lines 5-6); notation/notation-collisions.md line 98 has the three-Borels entry. A resurgence-side block cites the def: appendix-mass-binding-algorithms/habiro-tail-star-identity.ts uses def:ecalle-borel-resummation. No edge left to backfill: q-beta-c3-continuum-geometry was withdrawn (docs/reorganization-map.md line 532) and stochastic-mechanics/phi-q-aj-machinery-identification no longer mentions Borel or resurgence, so an edge there would be a new content claim. Session https://claude.ai/code/session_01Qmmkt5rgZTGsBSSqJSYpHA.
