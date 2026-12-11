---
# qou-vaxh
$schema: bean/1.0.0
title: 'Formalise in Lean the cited decomposition of the tensor tower (prop:knot-eigenbasis-complete, provedIn jimbo1986/wenzl1988)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T05:06:06Z
updated_at: 2026-12-11T05:06:06Z
---

prop:knot-eigenbasis-complete (folio/quantum-observable-universe/braids-and-knots/knot-eigenbasis-complete.ts) is provedIn jimbo1986 (q-Schur–Weyl duality) and wenzl1988 (semisimplicity and seminormal basis of H_n(q) at generic q). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The Lean today proves only n = 2 (QOU.Braiding.two_strand_decomposition, over ℝ).

## Done when

A ring-first Lean theorem: for q not a root of unity, H_n(q) is semisimple and V^{⊗n} ≅ ⊕_{ℓ(λ)≤2} V_λ ⊗ S_λ as SU_q(2) × H_n(q)-modules; lean.ref repointed.
