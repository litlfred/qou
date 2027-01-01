---
# qou-sib1
$schema: bean/1.0.0
title: 'FRONT-1: bridge RT/WRT value-map (roots of unity) to the state-integral q0 continuation'
<<<<<<< HEAD
status: todo
=======
status: in-progress
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-11T01:00:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-frv1
---

Owner picked front 1 ("overlap ok"). The selected keystone analytic route is the STATE INTEGRAL
(Faddeev/Garoufalidis-Kashaev): Habiro provably cannot reach q0 (|(q0;q0)_80|~7.3e140), state
integrals converge there (tau=b^2=-0.0166i in domain). DISTINCT ANGLE (mine): the WRT invariant HAS
a state-integral (Andersen-Kashaev Teichmuller-TQFT) representation, so bridge the salvaged RT/value-
map work (roots of unity, KeystoneLRAmplitudeReal/level-7, bwhk) to the q0 continuation. A sibling
(Opus 5 session) is actively on the pure Faddeev-quadrature side (commit 2aad4febd, qou-i85j) — per
parallel-exploration rules COORDINATE (post intent naming the parallel attempt + how the angle
differs) before/as I attack. Caveats from route-selection: convergence != W_lambda identification;
the AK evaluation theorem is at rational b^2 (roots of unity) and does NOT transfer to imaginary b^2.
NOT absolute-mass work (qou-exam): this is the W_lambda/ratio continuation, not m_p in MeV.

## Round 74 Progress (`litlfred/qou`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/StateIntegralBridgeAndTwoBridgeLayeredNZBrick.lean` (`faddeev_modular_b_squared_upper_half_plane_convergence_witness`)
- **Summary**: Proved upper-half-plane convergence condition `0 < -2 * u_r * u_i` for `-tau = -b^2` when `0 < u_r` and `u_i < 0`, plus norm-square factorization `(u_r^2 - u_i^2)^2 + (2 * u_r * u_i)^2 = (u_r^2 + u_i^2)^2`.
- **80-dps Probe & Witness**: `computations/probes/state_integral_bridge_and_two_bridge_layered_nz_brick_probe.py` -> `computations/probes/state-integral-bridge-and-two-bridge-layered-nz-brick.witness.json` (`scriptCommitSha: 5a0a98fc8762e45b734969dd4e71c7271737dbf3`, PR head `564a7f62489ee3d8fa99df6e5a109d1af0b09d37`)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. The latest note above points at batch PR #8222, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** APPLIES. Continuation of the W_λ value map to the real point q₀ is not the gated q₀ derivation (q₀ is an input here). Note for whoever works it: say which weight family W_λ is (Plancherel d_q²/[n]_q! is not self-normalised at q ≠ 1; Molien is canonical for Φ_k, owner 2026-09-05/09-08).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2027-01-01T16:55:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (epic qou-frv1 drain, Carl 2027-01-01 "drain open conjectures milestones"). Builds on open PR #21415 (5₂ and connected sums), does not duplicate it.
<<<<<<< HEAD

## 2027-01-01T17:50:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Open research front (programme).** It is not a conjecture block. The recorded caveat stands: the Garoufalidis–Kashaev evaluation is at rational b² (roots of unity) and does not transfer to imaginary b². Useful input from this thread's qou-sq52 work (bean PR #21408): a Barnes double sine S₂(z|1,N) interpolates (ζ;ζ)_n exactly on −1 < Re s < N, with reflection, shift law and period law. That is the root-of-unity side of the Faddeev function, and the natural object to continue toward q₀. Claim released.
=======
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
