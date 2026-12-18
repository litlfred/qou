---
# qou-rxun
$schema: bean/1.0.0
title: 'Formalise the Rosso–Jones torus-knot formula for general r in Lean (prop:rj-canonical-inner-product, provedIn rosso-jones1993)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:46Z
updated_at: 2026-12-14T23:39:13Z
parent: qou-pcit
---

prop:rj-canonical-inner-product is case (c) for general r: provedIn rosso-jones1993 Thm 1 / §3 with wenzl1988 §2–3 Thm 3.4 (weights, radical) and jones1987 §5–6. Its lean.ref QOU.Archimedean.rj_canonical_inner_product proves z = q²/[2], a hook-product identity and part (iii) at r = 2 (r = 3, 4 in sibling files); general r is cited. Related: qou-q425.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/predicted-spectra/rj-canonical-inner-product.

## Done when

Lean proves part (iii) for every coprime (r, s) and the weight/radical statement of part (i) for general r; lean.ref points at it.
