---
name: y3-symmetric-point
description: 2026-12-04 Michel λ↔λ′ symmetric Markov point on H₃ gives τ(J)=0, so Q_β ε = 0; PR #11211 negative
metadata:
  type: project
  modified: 2026-12-04T07:15:31.271Z
---
- Involution σ ↦ −σ⁻¹ swaps y₃↔y₁₁₁, acts on the Markov line by z ↦ (q−q⁻¹)−z. Fixed point z* = (q²−1)/(2q) (0.1045 at proton pin; z_D 0.6127).
- At z*: y₃ = y₁₁₁ = (q⁴+1)/(4(q⁴+q²+1)), y₂₁ = (q²+1)²/(4(q⁴+q²+1)); positive for all q>0, never convention D. τ(J)=0 ⇒ ε=0, Q_β=0 (−100 %). Michel critical point = minimum of τ(J)².
- D + symmetry (pure χ₍₂,₁₎) is not Markov for any q>0.
- Lean QOU/Confinement/QBetaChiralitySymmetricPoint.lean sorry-free; probe computations/qbeta/qbeta_y3_symmetric_point_probe.py 11/11; audit docs/audits/2026-12-04-y3-symmetric-point.md. Branch claude/project-thread-kvzll7. Beans not mounted, so qou-8t9i/qou-99qc not appended.
- Unitary cone (|q|=1) not tested; vanishing of τ(J) needs no positivity.
- See [[y3-markov-positivity-gap]], [[qbeta-shared-trace-rule]].
- Part 2 (owner chose "search chiral input" 07:23Z): C1 Molien q^{-κ}dim_q/[3]! τ(J)=−0.104; C2 D×full twist (q^{2κ}) 0.656; needed 0.889. Free twist power m: exact hit 3.29, m=3 gives −2.2 % — NOT admissible (selection), recorded so nobody wires it. Probe qbeta_y3_chiral_input_probe.py 7/7, same PR 11211.
