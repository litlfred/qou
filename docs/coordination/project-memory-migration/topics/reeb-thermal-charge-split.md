---
name: reeb-thermal-charge-split
description: 2026-12-03 Reeb readings split into def:reeb-thermal-circle (KMS/Wick) and def:reeb-charge-circle; PR #11076, issue #11075
metadata:
  type: project
---
PR #11076 (issue #11075), thread "Clarify EM versus Reeb in the corpus". Owner asked for two definitions, Wick time = thermal/KMS circle.
- Both readings are the same weight grading step φ_u (QOU.Core.ReebWeightGrading), differing only in u: thermal σ_q = φ_{q⁻²} (Haar modular automorphism, def:quantum-gauge-group), charge χ_ζ with ζ of finite order. Lean QOU/Core/ReebStepReadings.lean: thermal step never periodic on charged sectors (1<q), charge step periodic, they commute.
- Production numbers are reading-blind (E₀ uses ħ_q value; E_C no Reeb). Reading-dependent routes are probes only (θ_λ phase needs chosen ρ; heat kernel at s*=ħ_q needs N).
- Rank-1 caveat: modular operator and charge both functions of one ξ; independent temperature/charge needs a second grading (open).
- Pending owner: pointer edits in ~55 blocks; def:categorical-reeb-derivation periodicity with subscript q is inconsistent with u=q>1; stale ξ^Ω in notation-collisions.md.
Related: [[pion-em-reeb-lit]]
