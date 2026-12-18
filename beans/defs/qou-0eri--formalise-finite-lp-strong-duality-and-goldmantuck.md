---
# qou-0eri
$schema: bean/1.0.0
title: 'Formalise finite LP strong duality and Goldman–Tucker strict complementarity in Lean (prop:confinement-nf-partial-proof, provedIn schrijver1986theory)'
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

prop:confinement-nf-partial-proof is case (c) for T_1 and T_3: provedIn schrijver1986theory Ch. 7 (duality theorem, complementary slackness, strict complementarity). Its lean.ref QOU.BraidKnot.ConfinementNFPartial.theorem_3_strong_duality takes a certified optimal pair from the class HasFiniteLPDuality (and HasStrictComplementarity for T_1); it is a wrapper and does not prove LP duality. T_2 is a conditional reduction, proved from its hypothesis.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/confinement-nf-partial-proof.

## Done when

Lean proves strong duality and the existence of a strictly complementary optimal pair for a feasible bounded finite LP (Mathlib's convex/LP API where available) and supplies instances of HasFiniteLPDuality and HasStrictComplementarity from them; lean.ref points at the instantiated theorem.

- 2026-12-15 (finite-algebra thread): already done on main under bean qou-wsyv: QOU.Confinement.GoldmanTucker proves Farkas, LP strong duality with attainment and Goldman–Tucker strict complementarity over ℝ; the block status note of 2026-12-14 records it. Closing.
