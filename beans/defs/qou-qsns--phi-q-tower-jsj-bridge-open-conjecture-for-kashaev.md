---
# qou-qsns
$schema: bean/1.0.0
title: 'phi-q-tower-jsj-bridge: Open conjecture for Kashaev per-piece volume identification'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-12T10:23:22Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-frv1
---

## Round 74 Progress (`litlfred/qou`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/StateIntegralBridgeAndTwoBridgeLayeredNZBrick.lean` (`jsj_torus_decomposition_per_piece_volume_additivity`)
- **Summary**: Proved JSJ torus decomposition per-piece volume additivity `V_total = V1 + V2 + V3` with flat Seifert piece `V_seifert = 0`, strict piece dominance `V1 < V_total`, and positivity `0 < V_total`.
- **80-dps Probe & Witness**: `computations/probes/state_integral_bridge_and_two_bridge_layered_nz_brick_probe.py` -> `computations/probes/state-integral-bridge-and-two-bridge-layered-nz-brick.witness.json` (`scriptCommitSha: 5a0a98fc8762e45b734969dd4e71c7271737dbf3`, PR head `564a7f62489ee3d8fa99df6e5a109d1af0b09d37`)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. The Round 74 note ("JSJ per-piece volume additivity") proves `V1+V2+V3` adds up for real numbers; that is not the per-piece identification. Open PR, not on `main`.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2027-01-01T16:55:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (epic qou-frv1 drain, Carl 2027-01-01 "drain open conjectures milestones"). Builds on open PR #21415 (5₂ and connected sums), does not duplicate it.

## 2027-01-01T17:30:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Sorted: retired, the conjecture is gone from main.** `phi-q-tower-jsj-bridge` has no block on main: `folio/meqou-foundations/braids-and-knots/phi-q-tower-jsj-bridge.md` no longer exists, and the only mentions are archived (`docs/_archive/orphan-top-level/phi-q-tower-deprecation.md`) and audit JSON. The Φ_q tower is paused (that archive note). The surviving JSJ content is `conj:jsj-decomposition-linearity` (knots-particles-confinement, owner tap 2026-12-27), which is another bean's business. The Round 74 note (V₁+V₂+V₃ additivity for reals) was never the identification. Nothing to prove or refute.
