---
# qou-urho
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:universal-braid-branching (provedIn wenzl1988)'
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

Block `prop:universal-braid-branching` (folio/quantum-observable-universe/mass-endomorphism/universal-braid-branching.ts) is provedIn `wenzl1988` (§2, Cor. 2.3 (iterated single-step Young-lattice branching V_λ↓_{H_m(q)} = ⊕_{μ⊢m} f^{λ/μ} V_μ for semisimple Iwahori–Hecke algebras, after hoefsmit1974, §2.3)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-urho"]`.

The block's lean.ref today is `qou:QOU.BraidKnot.universal_braid_branching`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
