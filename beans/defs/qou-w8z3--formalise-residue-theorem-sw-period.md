---
# qou-w8z3
$schema: bean/1.0.0
title: 'Formalise in Lean the bounding-cycle residue theorem used by prop:sw-period-residue-sum (cited forster1981 Thm 10.21)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T19:10:00Z
updated_at: 2026-12-11T19:10:00Z
---

Result-completeness drain vol3, 2026-12-11. prop:sw-period-residue-sum is provedIn forster1981 Thm. 10.21 (residue theorem). The Lean declaration period_eq_zero_of_total_residue_vanishes takes the period-residue identity as a structure field. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean".

## Done when

A Lean statement, from Mathlib's Cauchy integral / circle integral API, that the integral of a meromorphic form over the boundary of a region containing finitely many poles equals 2πi times the sum of the enclosed residues (at least for circles and a finite pole set), applied in place of the structure field.
