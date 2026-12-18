---
# qou-k7ra
$schema: bean/1.0.0
title: 'GAP: vacuous carriers part A — residuals after PR #8691'
status: todo
type: task
priority: normal
created_at: 2026-11-20T21:28:46Z
updated_at: 2026-12-15T12:44:53Z
parent: qou-dxbw
---

PR #8691 repaired the part-A carriers where an object to tie them to exists. These stay open,
each needing an object neither the corpus nor Mathlib has:

1. **MassCoefficientShadowPrice** — no program to be the dual of. Needs a partition-indexed
   operator-selection LP carrying (Z,N,A), with uStar its certified dual (reuse
   HasFiniteLPDuality) and S_λ derived. Related qou-wg3c.
2. **SaturatedShellConjecture** — needs Φ_n as an element of a concrete H_n(q) and Δ_n² as the
   genuine full twist. Blocked on mass-endomorphism-conjecture.
3. **CosimplicialCrossedGroupoid** (content + library twin) — no tower, no indexed cofaces.
   Rebuild on Mathlib CosimplicialObject with [n] ↦ 𝔊_n, cofaces from jet prolongation.
4. **QouObstructionReductionContext** — HH dims are free numbers; needs Hochschild (co)homology
   of an actual U_q(su₂) with adjoint coefficients; κ₀ = χ(A) currently assumed via hattori_stallings.
5. **QCollatz** — cone `pos` is free; pin Skein := LaurentPolynomial ℤ, define pos, port ~15
   consumers off generic Skein.
6. **DoubleMagicConjecture** — define LR coefficients (count of LR tableaux on YoungDiagram).
7. **confinement-nf-partial-proof.lean** keeps its own vacuous copy of HasFiniteLPDuality.
8. UGB file: GroebnerBasis.has_representation and SPolynomial are still True/TODO placeholders.

## 2026-11-21T04:55:05Z — item 6 done; the conjecture is false with real LR coefficients (PR #8728)

QOU/Mathlib/LittlewoodRichardson.lean defines lrCoeff (LR-tableau count). With lr := lrCoeff,
not_doubleMagicConjecture holds for every (Z,N): lambda+mu always occurs, uniqueness forces nu =
lambda+mu, conjugation symmetry forces it self-conjugate, but its first row exceeds its first
column. Conditional (for the .md statement) on LR conjugation symmetry, not formalised (GAP).
Open: LR commutativity/conjugation symmetry; lr_conj-free refutation; bridge to Interactions.LRFusion.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-dxbw`: old parent `qou-dx7g` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. Classes still present on main: MassCoefficientShadowPrice (mass-theory/mass-coefficient-shadow-price.lean:99), SaturatedShellConjecture (BraidKnotOctonion/ShellNeutrality.lean:360 and mass-endomorphism/categorical-neutrality-saturated-shells.lean:83). Each still needs the object named above.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.
