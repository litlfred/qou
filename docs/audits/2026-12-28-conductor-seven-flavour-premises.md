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
