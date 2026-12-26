# N20: a quadratic slot level is symmetric or exterior (2026-12-23)

The N20 row of [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) derives the exterior reading on the two weights of `V`, and chooses it on the levels of a slot. Earlier results compare two given alternatives: [`SlotTotality`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/SlotTotality.lean) has the alphabet {exclusion, boson}, and [`GentileSlotTotality`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/GentileSlotTotality.lean) shows that every finite occupation bound `ψⁿ = 0` passes totality, so totality alone does not select `n = 2`. This note replaces the list of alternatives by one property.

## What is proved

Lean: [`QOU/PreTranscription/T2SlotQuadraticLevel.lean`](../../folio/quantum-observable-universe/lean/QOU/PreTranscription/T2SlotQuadraticLevel.lean). No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`. `R` is any commutative ring.

A quadratic algebra on one generator `ψ` has relations `c ψ² = 0` with `c` in an ideal `I` of `R`, so it is `Level I = R[ψ]/(I ψ²)`. `I = 0` is the symmetric level and `I = R` the exterior level.

| Statement | Lean |
|---|---|
| `ψ² = 0` exactly when `I = R`. | `Level.psi_sq_iff` |
| `ψ` is nilpotent exactly when `ψ² = 0`: a quadratic level with a bounded number of quanta holds at most one. | `Level.nilpotent_iff` |
| For `n ≥ 3`, `R[ψ]/(ψⁿ)` is not quadratic. | `gentile_not_quadratic` |
| If a non-zero scalar kills `ψ²` only when `ψ² = 0`, for instance if each graded piece is free, then `I = 0` or `I = R`. | `Level.dichotomy` |
| At the fugacity `x = w⁻¹` no `s` in `R` satisfies `s = 1 + xw·s`, so the symmetric character has no value there. | `symmetric_not_total` |

**Why.** If `ψⁿ` is a combination of the relations `c ψ²`, its coefficient `1` lies in `I`, so `I = R` and `ψ²` itself is a relation. A quadratic relation cannot bound the occupation at three or more without already bounding it at one.

Together: a level that is quadratic on one generator, free in each degree, and has a character value at every fugacity is exterior.

## What this leaves of the choice

1. **Each level is a quadratic algebra on one generator.** Condition 3(b) makes the vacuum algebra quadratic on `V`, but the levels are not weights of `V`, so 3(b) does not reach them. The weights `2m + 1` do not separate the products either: `ψ₀ψ₂` and `ψ₁²` have the same weight. One generator for each level is a use of N18.
2. **The character has a value at every fugacity.** This is the totality clause already in the row.

Missing: a proof, from the axioms, that the algebra of a slot is quadratic with its relations homogeneous in each level.

## New wording of the end of the N20 row (owner card 2026-12-23)

This replaces "What N20 still chooses is the exterior reading on the levels of a slot, which are not weights of `V`.":

> On the levels of a slot, which are not weights of `V`, the exterior reading follows from two requirements: each level is a quadratic algebra on one generator, free in each degree, and its character has a value at every fugacity. Over any commutative ring such an algebra is symmetric or exterior, and the symmetric character has no value at `x = w⁻¹`; the intermediate statistics `ψⁿ = 0`, `n ≥ 3`, are not quadratic. What N20 still chooses is these two requirements.

The number of active choices stays 16.

## Literature

- [arXiv:2512.16775](https://arxiv.org/abs/2512.16775), *Reconstruction of Quantum Fields: CCR, CAR and Transfields*, is the closest source found. Over the complex numbers it assumes that ordered monomials form a basis of the many-particle space, and its Lemma 1 deduces that the relations are generated in degree two; it contrasts this with generalised statistics whose relations are cubic or higher. It allows internal degeneracy, so several generators for one mode, and then finds more statistics than bosons and fermions. One generator per level is therefore a real hypothesis here, not a convenience. Its Lemma 1 is false as stated, so its ordered-basis condition does not give requirement 1. Counterexample over any non-zero commutative ring, by a pen proof checked exactly to degree 7, not in Lean: let $C$ be the free algebra on $x, w$ modulo all words with two or more letters $w$, and $y = w - x$. In degree $d$ the ordered monomials $x^a y^b$ are a basis of $C$, because the change to the basis $x^d$, $x^{d-1-j} w x^j$ has determinant $\pm 1$. The only relation of degree two is $w^2 = 0$, and $wxw = 0$ does not follow from it, so the relations are not generated in degree two.
- Read in the HTML of version 1: the introduction and parts of section III. Not read in full.
- One web search was made for the statement itself (quadratic algebra on one generator, intermediate statistics). It found no earlier statement over a commutative ring. This is not a survey.
