---
# qou-4r7w
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result lem:feynman-eigenbasis-decomposition (provedIn jimbo1986)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-12T01:15:00Z
---

Block `lem:feynman-eigenbasis-decomposition` (folio/quantum-observable-universe/braids-and-knots/feynman-eigenbasis-decomposition.ts) is provedIn `jimbo1986` (main theorem specialised to N = 2: U_q(sl_2) and H_n(q) double-centralise on V^{⊗n} (dim V = 2), decomposing V^{⊗n} over two-row partitions λ ⊢ n (ℓ(λ) ≤ 2)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-4r7w"]`.

The block's lean.ref today is `qou:QOU.FeynmanPathIntegrals.eigenbasis_decomposition`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
