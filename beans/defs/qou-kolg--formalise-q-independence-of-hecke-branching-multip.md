---
# qou-kolg
$schema: bean/1.0.0
title: 'Formalise q-independence of Hecke branching multiplicities (= LR coefficients) in Lean (prop:lr-coefficient-hecke, provedIn macdonald1995 / geckpfeiffer2000)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:42Z
updated_at: 2026-12-17T01:33:04Z
parent: qou-pcit
---

prop:lr-coefficient-hecke is case (c): provedIn macdonald1995 §I.9 (LR rule) with geckpfeiffer2000 Ch. 7 (Tits deformation: Hecke restriction multiplicities equal the q = 1 ones). Its lean.ref QOU.BraidKnot.lr_coefficient_hecke_combinatorial proves only combinatorial facts about the LR-tableau count; the identification with the Hecke restriction multiplicity is not formalised (wrapper).

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/lr-coefficient-hecke.

## Done when

Lean proves that the multiplicity of V_μ ⊠ V_ν in V_λ restricted to H_{n1}(q) ⊗ H_{n2}(q) equals the LR-tableau count for q not a root of unity; lean.ref points at it.

## 2026-12-17 — Closed in PR #15324
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15324`.
