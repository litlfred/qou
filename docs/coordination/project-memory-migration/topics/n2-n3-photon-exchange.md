---
name: n2-n3-photon-exchange
description: N2/N3 (neutral photons, Borromean exponent 3) attack result, 2026-12-05; N2 stays a named choice by owner ruling
metadata:
  type: project
---
- Factorising V³ alone does NOT force neutrality: 8 solutions, 2 neutral. Character positivity does not discriminate.
- Photon exchange (the two photons commute) does: exact Gröbner over ℚ(q) gives φ0=φ1=ψ0=ψ1=0, q²(φ01+ψ01)=(q²−1)². Lean-checked in `QOU/StandardModel/TwoPhotonExchange.lean` (`exchange_forces_neutral`, PR 12017). Independence of 1,V,V² in `TwoPhotonIndependence.lean` (PR 12004, needs q⁴+q²+1≠0). N3 (least exponent 3) follows from N2: `TwoPhotonExponent.lean`.
- Exceptional q (neutrality not forced): ±1, primitive 3rd/6th/8th roots of unity.
- Gap: that the ten equations are the matrix entries of the 2-dim block is a sympy extraction, not Lean.
- OWNER RULING 2026-12-05 16:48Z (card tap "No, keep N2 named"): do NOT adopt exchange as the definition of a two-photon state; the Lean result is a recorded conditional only. N29: ζ is a gauge, row kept, note added.
- Lesson: Gröbner cofactor search needs `as_dict(native=True)` and a deterministic sign for stripped equations; an earlier degree-2 result was a script bug. Audit: docs/audits/2026-12-05-n29-n1-n2-n3-attack.md. Related: [[bor-two-photon-factorisation]]
