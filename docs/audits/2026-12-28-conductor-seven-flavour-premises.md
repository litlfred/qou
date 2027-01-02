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

## Survey, Dec 29 2026: built objects whose crossing has no quadratic relation

Question (from the follow-on above): list the braided objects built on main whose self-crossing satisfies no quadratic
relation, and for each ask whether some three-dimensional hom space Hom(Y, X^{⊗3}) carries the crossing spectrum that
`prop:conductor-seven-twist-spectrum` forces (a scalar times ε, ε², ε⁴, with ε a primitive seventh root of unity). Nothing is
adopted; the survey only says which objects survive.

**What main builds.** Two families of braided objects with an explicit crossing:
- Hecke-type fundamentals: the strand V with the Hecke exchange (`QOU/Core/KohnoTwoPoint.lean`), the colour fundamental W
  when W⊗W has two simple summands, and the U_q(gl_n) fundamentals of the Hecke, Temperley–Lieb and Burau files. Their
  crossings are quadratic, so item 1 of the follow-on already excludes them.
- The spins V_a of U_q(sl₂), through the Temperley–Lieb and Jones–Wenzl files (16 modules). For a ≥ 1 the self-crossing of
  V_a has 2a + 1 distinct eigenvalues at generic q, so no quadratic relation.

No higher U_q(sl₃) object (Sym²W, the adjoint) is built with a braiding on main: a search finds only bridge and
phenomenology files that name them.

**Result 1: every sl₂ spin fails** (block `prop:sl2-channels-no-conductor-seven`, Lean
`MathlibExt.BraidThreeDimThree.not_seventh_of_consecutive`, over any commutative ring with 2 ≠ 0). On a three-dimensional
Hom(Y, V_a^{⊗3}) the channels are three consecutive integer spins j, j + 1, j + 2, and the consecutive eigenvalue ratios
are −x^{j+1} and −x^{j+2} with x = q² (classical, cited in prose). The two cannot both be seventh roots: their quotient gives
x⁷ = 1, and then (−x^{j+1})⁷ = −1. This holds for every q, roots of unity included: in the truncated categories SU(2)_k the
surviving channels are still an interval of consecutive spins, so the same formula applies. A product V_a ⊠ Z with a
one-dimensional factor reduces to this case (that reduction assumes the Deligne-product braiding, which the core axioms do
not fix).

**Result 2: an extra check on objects that are not built, U_q(sl₃) with generic decompositions** (script
`docs/audits/2026-12-29-sl3-hom-spectrum-check.py`, exact rational arithmetic, no measured input). Take every X = (a, b) with
a + b ≤ 6 (up to duality), every Y with dim Hom(Y, X^{⊗3}) = 3 in the generic decomposition, and every root of unity q. The
crossing spectrum (the Sym² or Λ² sign times v^{C(Z)} on each channel Z) is never a scalar times the residue or non-residue
set: 36 hom spaces checked, 0 survive. Limit: at a root of unity a generic hom space of dimension 4 or more can shrink to
dimension 3 by truncation, and those cases are not covered. This is a computer check, not a proof, so it gets no block.

**Reading.** No object built on main survives. Item 2 of the follow-on matches the forced crossing eigenvalues against the
object twists 1, ζ², ζ⁶ of SO(3)₅. Result 1 shows that those numbers are not the crossing eigenvalues of any SU(2)_5 hom
space, so the match is with twists of objects only. If flavour's representation is a hom space at all, it is one of an
object not yet built (beyond sl₂ and the Hecke fundamentals), or a truncated sl₃ case outside Result 2. Naming flavour's
representation stays the owner's choice; this narrows where it can come from.

## Survey, Dec 29 2026: built objects whose crossing has no quadratic relation

Question (from the follow-on above): list the braided objects built on main whose self-crossing satisfies no quadratic
relation, and for each ask whether some three-dimensional hom space Hom(Y, X^{⊗3}), Y simple, carries the crossing spectrum
that `prop:conductor-seven-twist-spectrum` forces (a scalar times ε, ε², ε⁴, with ε a primitive seventh root of unity).
Nothing is adopted; the survey only says which objects survive.

**What main builds.** Three families of braided objects with an explicit crossing:
- Hecke-type fundamentals: the strand V with the Hecke exchange (`QOU/Core/KohnoTwoPoint.lean`), the colour fundamental W
  when W⊗W has two simple summands, and the U_q(gl_n) fundamentals of the Hecke, Temperley–Lieb and Burau files. Their
  crossings are quadratic, so item 1 of the follow-on already excludes them.
- The spins V_a of U_q(sl₂), through the Temperley–Lieb and Jones–Wenzl files. For a ≥ 1 the self-crossing of V_a has
  2a + 1 distinct eigenvalues at generic q, so no quadratic relation.
- The general quantum-group braiding of `MathlibExt/QuantumCasimir/`: an R-matrix, Yang–Baxter, the double braiding and the
  twist on weight modules for every finite-type Cartan matrix (`RMatrixFiniteType.lean`, `YangBaxter.lean`,
  `DoubleBraiding.lean`, `ModuleCategory.lean`, type A in `TypeA.lean`), under hypotheses that the relevant q-integers are
  units; the quantum octet is built as a module (`TripletOctet.lean`, `QuantumAdjointModule.lean`). So Sym²W and the
  adjoint of U_q(sl₃) do carry a braiding on main.

**Result 0: every object fails at q of infinite order.** On the channel basis the crossing eigenvalues are ± q^{r_Z} times
a common factor, with rational exponents r_Z. A ratio ± q^{r} with r ≠ 0 has infinite order when q does, so it is a seventh
root only if r = 0, and then the three eigenvalues are ± one value, never three distinct ones. So at q of infinite order no
hom space of any quantum-group object, of any rank or type, carries the forced spectrum. (Such spectra are also not finite
modulo scalars, so they fail the finiteness premise in any case.) Argued here, not formalised; no block.

**Result 1: every sl₂ spin fails, also at roots of unity** (block `prop:sl2-channels-no-conductor-seven`, Lean
`MathlibExt.BraidThreeDimThree.not_seventh_of_consecutive` over any commutative ring with 2 ≠ 0; the channel formula is
classical and cited). On a three-dimensional Hom(Y, V_a^{⊗3}) with Y simple the channels are three consecutive integer spins
j, j + 1, j + 2, and the consecutive eigenvalue ratios are −x^{j+1} and −x^{j+2} with x = q². The two cannot both be seventh
roots: their quotient gives x⁷ = 1, and then (−x^{j+1})⁷ = −1. At a root of unity this is meant in the semisimple truncated
category SU(2)_k with X simple: there the surviving channels are still an interval of consecutive spins, so the same formula
applies. A product V_a ⊠ Z with a one-dimensional factor reduces to this case (that reduction assumes the Deligne-product
braiding, which the core axioms do not fix).

**Result 2: U_q(sl₃) at roots of unity, a partial check** (script `docs/audits/2026-12-29-sl3-hom-spectrum-check.py`, exact
rational arithmetic, no measured input). Take every X = (a, b) with a + b ≤ 6 (up to duality), every Y with
dim Hom(Y, X^{⊗3}) = 3 in the generic decomposition, and every root of unity q. The crossing spectrum (the Sym² or Λ² sign
times v^{C(Z)} on each channel Z) is never a scalar times the residue or non-residue set: 36 hom spaces checked, 0 survive.
Limits: X with a + b > 6 is not covered; at a root of unity the statement is meant in the semisimplified category, and a
generic hom space of dimension 4 or more can shrink to dimension 3 there by truncation, which is not covered either. This is
a computer check, not a proof, so it gets no block.

**Reading.** No object built on main survives at q of infinite order (Result 0), and among the roots-of-unity cases the sl₂
spins all fail (Result 1) and the sl₃ cases with a + b ≤ 6 and generic hom-space shape fail (Result 2). Item 2 of the
follow-on matches the forced crossing eigenvalues against the object twists 1, ζ², ζ⁶ of SO(3)₅. Result 1 shows that those
numbers are not the first-crossing eigenvalues on any three-dimensional Hom(Y, X^{⊗3}) of SU(2)_5 with Y simple, so the
match is with twists of objects only. Still open as a source of flavour's representation: sl₃ at roots of unity outside
Result 2, other ranks and types at roots of unity (sl₄, G₂, …), and braided categories that do not come from quantum groups.
Naming flavour's representation stays the owner's choice; this narrows where it can come from.
