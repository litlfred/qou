---
# qou-zeta
$schema: bean/1.0.0
title: 'Formalise Λ²(C^n) ≅ V_(n-1,1) ⊕ V_(n-2,1,1) as S_n-representations in Lean (prop:exterior-square-borromean, provedIn fulton-harris1991)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:41Z
updated_at: 2026-12-14T23:39:11Z
parent: qou-pcit
---

prop:exterior-square-borromean is case (c): provedIn fulton-harris1991 (Lecture 3 §3.2 Prop. 3.12: exterior powers of the standard representation of S_n are irreducible; Lecture 4 Ex. 4.6: they are the hook representations). Locator changed on 2026-12-11 from "Lecture 4, §4.1, Prop. 4.12" to Prop. 3.12 + Ex. 4.6; verify against the book. Its lean.ref QOU.MassTheory.exterior_square_borromean checks 45 = 9 + 36 on dimensions supplied by a context; it is a wrapper.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/exterior-square-borromean.

## Done when

Lean proves (for n = 10, or all n ≥ 3) that Λ² of the permutation representation is the direct sum of the standard representation and an irreducible of dimension (n−1)(n−2)/2, labelled (n−2,1,1); lean.ref points at it; FH locator verified.

- 2026-12-15 (finite-algebra thread): already done on main by commit 8f52faea2: lean.ref QOU.MassTheory.ExteriorSquarePerm.exterior_square_nat_decomposition_S10 proves the decomposition and irreducibility (every n, char 0). Only the Specht partition labels stay cited, tracked by qou-oarv. Closing.
