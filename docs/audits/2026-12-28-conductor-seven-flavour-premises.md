# Conductor 7 for flavour: what is proved and what flavour still assumes (Dec 28 2026)

Thread "Derive why flavour picks conductor 7". Follows `2026-12-26-conductor-seven-routes.md` and PR 20521.
Nothing here is adopted.

## What is proved (no cited input)
- PR 20521, `MathlibExt.BraidThreeDimThree.conductor_seven_complete`: an absolutely irreducible, primitive, not projectively
  self-dual representation of B₃ on a 3-dimensional space over a field of characteristic zero, finite up to scalars, has
  conductor 7; one exists over ℂ.
- This PR, `MathlibExt.BraidThreeDimThree.conductor_seven_of_odd` (cube roots in k) and `conductor_seven_of_odd_complex`:
  the same with primitivity replaced by "some odd power of σ₁ acts as a scalar". The two monomial cases of the normal form are
  either projectively self-dual (3-cycle type, the form diag(1, t, t²) with t³ = c²) or have no odd scalar power
  (transposition type). Axioms propext, Classical.choice, Quot.sound.
- So the cited inputs listed as fields of `FlavourTwistDichotomy` in `QOU.EightfoldWay.FlavourOddConductorPremise`
  (Blichfeldt's list, the (2,3)-generation step, the imprimitive structure, the spherical bound 6 ≤ N) are no longer
  needed for the implication "odd conductor ⇒ 7" over ℂ (or a characteristic-0 field with cube roots). Cube roots are
  needed: over ℚ the s = u = 0 monomial case is not projectively self-dual and has conductor 3 (checked by hand). That QOU file is not changed here.

## The premises, for the flavour representation
The theorem is an implication. For flavour it needs a B₃ representation on the generation space with five properties.
None of them is derived from the core axioms on main:

| Property | Status for flavour |
|---|---|
| dimension 3 | assumed: three generations (generations are a conditional theorem; the generation space as a B₃ module is not built in Lean) |
| irreducible (absolutely, over k) | assumed: no generation subspace is preserved by the braiding |
| finite up to scalars | assumed. It would follow from the congruence property of modular categories (Ng–Schauenburg, cited) if the representation were the SL(2,ℤ) action of a modular category; that identification is not derived |
| not projectively self-dual | assumed here. The Dec 26 routes audit says the core axiom Hom(𝟙, W⊗W) = 0 supplies it, but that axiom is about W, and the step from W to the generation representation is not in Lean |
| odd conductor (or primitivity) | assumed: `FlavourOddConductorPremise`, a class with no instance. PR 19882 shows "no invertible object" is independent of main, and the Ising data give conductor 16 |

What flavour actually meets, by proof: none of the five. What is proved is that these five together force 7 over ℂ (or a
characteristic-0 field with cube roots), and the fifth cannot be dropped: the monomial witness has conductor 14 (partly checked
in Lean: braid relation, scalar commutant, non-self-duality by eigenvalues; finiteness, irreducibility and conductor 14 by
hand).

## Where a derivation would have to come from
The fifth premise is the one that picks 7. Removing it needs a reason in the axioms why the generation lines are not permuted
by the braiding, or why the twist has odd order. The linking-number reading of generations (routes audit, row 9) is the
imprimitive case and points the other way; it is an owner question.

## Standards
No measured input, no fit, nothing adopted.

## Follow-on, Dec 29 2026

**Can any of the five premises be derived from the core axioms? No, not as the axioms stand.** The core axioms name two
objects, the strand V (Λ²V ≅ 𝟙) and the colour fundamental W (Λ³W ≅ 𝟙, Hom(𝟙, W⊗W) = 0). Neither axiom names a generation
space or a B₃ action on one, so there is no representation for the premises to be properties of. Each premise is a property
of a representation that a modelling choice must first name. That choice belongs to the owner. Two consequences are proved
here.

1. **Where the representation cannot come from** (`MathlibExt.BraidThreeDimThree.not_irreducible_of_quadratic`). If the crossing
   satisfies a quadratic relation (a − λ)(a − μ) = 0, any 3-dimensional braid representation is reducible: some eigenspace of a
   is a plane, b is conjugate to a by ab, and two planes in a 3-space meet in a common eigenline. This is classical (the
   irreducible representations of the Hecke algebra H₃ have dimension at most 2), so it gets no paper block (Annex G), and
   the module is marked internal. Its consequence for flavour (argued, not formalised: on Hom(Y, X^{⊗3}) the first crossing
   inherits any polynomial relation of the self-braiding of X): the generation representation cannot be such a hom space for
   an object X whose self-braiding satisfies a quadratic relation. That includes the strand V with the Hecke relation the
   corpus imposes through the classical exchange (`QOU/Core/KohnoTwoPoint.lean`), which is a construction, not a consequence of
   Λ²V ≅ 𝟙; and W whenever W⊗W is a sum of two non-isomorphic simples. The irreducibility premise needs a crossing that
   satisfies no quadratic relation (with the finiteness premise over ℂ, three distinct eigenvalues).

2. **What the premises force** (`conductor_seven_spectrum`, block `prop:conductor-seven-twist-spectrum`). Under the five
   premises (and with k containing a primitive seventh root of unity, automatic over ℂ), μ ε, μ ε², μ ε⁴ are eigenvalues of
   ρ(σ₁) for a primitive seventh root ε; they are distinct, hence all of them (distinctness not formalised). The exponents are
   the quadratic residues mod 7, or the non-residues for ε⁻¹. Reading: these crossing eigenvalues match the object twists of
   SO(3)₅, the integer-spin part of SU(2) at level 5 (hypothesis (E) at k = 5, `FlavourEvenPartLevel`), up to a common factor
   and complex conjugation. This is a numerical match, not a derived equivalence; it derives neither from the other.

Still open, unchanged: all five premises for flavour, with the odd conductor (equivalently primitivity, or "no invertible
flavour object" in (E)) as the one that picks 7.
