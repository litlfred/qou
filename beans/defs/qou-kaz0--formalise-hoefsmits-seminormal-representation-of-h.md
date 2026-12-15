---
# qou-kaz0
$schema: bean/1.0.0
title: Formalise Hoefsmit's seminormal representation of H_n(q) in Lean (prop:hoefsmit-seminormal-form, provedIn hoefsmit1974)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:39Z
updated_at: 2026-12-14T23:39:10Z
parent: qou-pcit
---

prop:hoefsmit-seminormal-form is case (c): provedIn hoefsmit1974 Thm 2.2.14 (also wenzl1988 §2). Its lean.ref QOU.BraidsAndKnots.hoefsmit_seminormal_form reads the matrix-entry case split off the context class HoefsmitSeminormalContext; it is a wrapper and does not prove that the Hoefsmit matrices satisfy the Hecke and braid relations. Ring-first: work over a ring with the needed q-integers invertible, not over ℝ.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/braids-and-knots/hoefsmit-seminormal-form.

## Done when

Lean defines the Hoefsmit matrices on SYT(λ) and proves the quadratic and braid relations (so they define an H_n(q)-representation), without a context class carrying the conclusion; lean.ref points at it.
