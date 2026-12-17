---
# qou-t2t6
$schema: bean/1.0.0
title: 'Formalise H_3(q) ⊗ k ≅ k ⊕ M_2(k) ⊕ k at generic q in Lean (prop:three-parameters-wedderburn, provedIn geckpfeiffer2000)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:45Z
updated_at: 2026-12-15T13:20:00Z
parent: qou-pcit
---

prop:three-parameters-wedderburn is case (c): provedIn geckpfeiffer2000 Ch. 7–8 (Wedderburn–Artin decomposition of split semisimple Iwahori–Hecke algebras; general theorem wedderburn1908). The narrative proof is elementary (two characters, one 2-dimensional irreducible, density theorem). Its lean.ref HeckeTemperleyLieb.three_parameters_wedderburn does not construct the isomorphism; it is a wrapper.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/three-parameters-wedderburn.

## Done when

Lean constructs the algebra map H_3(q) ⊗ k → k × M_2(k) × k and proves it bijective when (q²+1)(q⁴+q²+1) is invertible, ring-first; lean.ref points at it.

## 2026-12-15: formalised, PR #14654

Ring-first `QOU.SchurWeyl.HeckeWedderburn3Ring.three_parameters_wedderburn_ring` (any CommRing, q·qi = 1, (q²+1)(q⁴+q²+1) a unit; H_3(q) ≃ₐ K × End(K²) × K), axioms clean; block lean.ref repointed, block stays cited. Issue #14651. Closes when #14654 merges.

## 2026-12-15 13:05Z: done

PR #14654 merged.
