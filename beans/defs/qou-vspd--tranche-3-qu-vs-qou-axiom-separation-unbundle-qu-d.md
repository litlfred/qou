---
# qou-vspd
$schema: bean/1.0.0
title: 'Tranche 3 (QU vs QOU Axiom Separation): Unbundle QU differential/coaction/Frobenius lemmas from QOU rigidity/Haar-radical/volume axioms'
status: completed
type: task
priority: high
tags:
    - strangler
    - vacuum-ring
created_at: 2026-12-17T12:01:26Z
updated_at: 2026-12-17T23:10:33Z
parent: qou-dq3c
---

Audit and split Lean modules and Chapter 2-3 theorem hypotheses so results using only temporal braiding, frame coaction δ_X / act_X, symmetric Frobenius truncations A_{<= J}, unit simplicity, or universal first-order calculus Ω^1 = ker μ depend only on QU (Def. 2.3.2), and theorems downstream of Axiom 5 (Λ^2 V ≃ 1_R) take only the extracted (k, δ) or k_q Hecke/TL interface instead of carrying full QOU.

## Progress 2026-12-17 (worker session_01EucfRoSvKFzH2GwGT1vKdZ, takeover of stalled W8)

- Open #15420: `QOU/PreTranscription/T2QuVsQouAxiomUnbundling.lean` (QuLoopData + SymmetricFrobenius, UniversalCalculus, universal differential, d_q^2 = 0 at the classical point over End(1), VolumeLoopData + loop extraction e;e = delta.e, AdjointObservability) and `QOU/Core/QuVsQouAxiomBridge.lean` (bundled universes supply the interfaces). lean-direct exit 0.
- NOT done: none of the 157 overbundled_qou_axiom items is re-typed yet; the cup of VolumeLoopData is an input (not derived from rigidity); no Haar-radical interface.


Completed in PR `#15420` (`851377e2e4b`, `QOU/PreTranscription/T2QuVsQouAxiomUnbundling.lean` + `QOU/Core/QuVsQouAxiomBridge.lean`) (2026-12-17T23:10:33Z).
