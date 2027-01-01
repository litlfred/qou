---
# qou-mo1n
$schema: bean/1.0.0
title: 'B3: Andersen-Kashaev/GGM normalization literature check — evidence tier only (parent qou-yh67)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-15T02:49:30Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-frv1
---


## E2 refinement (2026-08-15): the lit target is now sharper — find the
Andersen-Kashaev/GGM relation between the state-integral variable and the
meridian deformation (pins the bridge constant c up to convention), and
which normalization (V vs Phi=2V) the Kashaev/Ohtsuki tower expands.
Evidence tier only; feeds the OhtsukiNZBridgeScale lock equation.

## Round 74 Progress (`litlfred/qou`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/StateIntegralBridgeAndTwoBridgeLayeredNZBrick.lean` (`andersen_kashaev_potential_vs_complex_volume_bridge_ratio`)
- **Summary**: Proved Andersen-Kashaev potential vs complex-volume bridge-scale ratio `c_pot_sq = 2 * c_shape_sq` when `kappa_shape = 2 * kappa_pot` and `kappa_shape * c_shape_sq = kappa_pot * c_pot_sq` (`kappa_pot != 0`).
- **80-dps Probe & Witness**: `computations/probes/state_integral_bridge_and_two_bridge_layered_nz_brick_probe.py` -> `computations/probes/state-integral-bridge-and-two-bridge-layered-nz-brick.witness.json` (`scriptCommitSha: 5a0a98fc8762e45b734969dd4e71c7271737dbf3`, PR head `564a7f62489ee3d8fa99df6e5a109d1af0b09d37`)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. The latest note above points at batch PR #8222, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** APPLIES (evidence tier only, as the bean says). It feeds qou-yh67's derivation, not a fit. Same guard as qou-yh67: the measured A is a comparison, not an input.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

_2027-01-01T16:55:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (epic qou-frv1 drain, Carl 2027-01-01 "drain open conjectures milestones"). Builds on open PR #21415 (5₂ and connected sums), does not duplicate it.

## 2027-01-01T17:30:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Answered (evidence tier).** Andersen–Kashaev, *A TQFT from quantum Teichmüller theory* (arXiv 1109.6295), Conjecture 1(3): lim_{ħ→0} 2πħ·log|J_{M,K}(ħ, 0)| = −Vol(M∖K), with ħ = (b+b⁻¹)^{−2} (so ħ = b² + O(b⁴)); their Remark 2 notes that the sign is opposite to Kashaev's. AK Theorem 5 proves it for (S³, 4₁) and (S³, 5₂). The second argument x of J(ħ, x) is the meridian deformation. Kashaev/Ohtsuki: (2π/N)·log|⟨K⟩_N| → Vol. So both expand in **V = Vol, not Φ = 2V**, under ħ ↔ 1/N. The bridge constant is c = 1 (modulo the sign convention), with no factor 2. A factor 2 can only enter through a complex-volume potential convention (Vol + i CS versus 2× it); it is not in AK's normalization. This feeds qou-yh67 / OhtsukiNZBridgeScale as evidence only.
