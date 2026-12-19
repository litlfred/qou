/-
# Observability plus duality kill the degree-1 obstruction

In Giachetta–Mangiarotti–Sardanashvily (arXiv math/0006074, Theorem 20), a
Lagrangian `L` with vanishing Euler–Lagrange form is a total derivative plus
`h₀ φ`, with `φ` a closed `n`-form on the configuration bundle `Y`. In one base
dimension (`n = 1`, the single braid-time direction of a quantum universe) the
obstruction to "variationally trivial ⇒ total derivative" is therefore the first
cohomology. On a group fibre the invariant part of that cohomology is the
Chevalley–Eilenberg group `H¹(𝔤; R) = {f : 𝔤 → R | f ⁅x, y⁆ = 0}`, the
invariant linear functionals on the adjoint representation.

The QOU axioms say two things about the adjoint object:

* **Observability**: no non-zero invariant state, `Hom(𝟙, Ad) = 0`;
* **Duality** (rigidity and the non-degenerate, on each finite truncation
  self-dual, Haar pairing): `Ad ≅ Ad^∨`.

This file proves that together they give `Hom(Ad, 𝟙) = 0`, the vanishing of the
invariant degree-1 obstruction, in two forms:

1. `homUnitEquivOfSelfDual`: in **any monoidal category** (braided or not),
   an exact pairing `Ad ⊣ Ad^∨` and an isomorphism `Ad ≅ Ad^∨` give a bijection
   `(Ad ⟶ 𝟙) ≃ (𝟙 ⟶ Ad)`. Read in a category of comodules (or representations),
   invariant functionals correspond to invariant states.
   `subsingleton_hom_unit_of_observable` is the consequence: observability
   implies there is at most one (hence only the zero) invariant functional.
2. `lie_h1_eq_zero_iff_center_trivial`: at the classical point, for a Lie
   algebra with a non-degenerate invariant form that is a **bijection**
   `L ≃ L^*` (what the axioms supply on each finite Peter–Weyl truncation), the
   Chevalley–Eilenberg `H¹` vanishes **if and only if** the centre is trivial,
   which is the observability axiom for the adjoint representation.

The second statement is an *iff*, so the axioms give exactly the degree-1
obstruction and no more. They do not, as stated, give the degree-2
(Helmholtz) obstruction; see the audit
`docs/audits/2026-12-13-variational-bicomplex-on-the-aether.md`.

Every proof is complete and uses no axiom beyond Mathlib's.
-/
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Algebra.Lie.Basic
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.CategoryTheory.Limits.Shapes.ZeroMorphisms

namespace QOU.VariationalBicomplex

open CategoryTheory MonoidalCategory

section Categorical

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- **Duality turns invariant functionals into invariant states.** If `Ad` has
a right dual `Adv` (an exact pairing `Ad ⊣ Adv`) and `Ad ≅ Adv`, then morphisms
`Ad ⟶ 𝟙` are in bijection with morphisms `𝟙 ⟶ Ad`. No braiding is used. -/
def homUnitEquivOfSelfDual (Ad Adv : C) [ExactPairing Ad Adv] (e : Ad ≅ Adv) :
    (Ad ⟶ 𝟙_ C) ≃ (𝟙_ C ⟶ Ad) :=
  (e.homCongr (Iso.refl _)).trans <|
    ((ρ_ Adv).symm.homCongr (Iso.refl _)).trans <|
      (tensorLeftHomEquiv (𝟙_ C) Ad Adv (𝟙_ C)).trans ((Iso.refl _).homCongr (ρ_ Ad))

/-- **Observability ⇒ no invariant functional**, under self-duality. -/
theorem subsingleton_hom_unit_of_observable (Ad Adv : C) [ExactPairing Ad Adv]
    (e : Ad ≅ Adv) [h : Subsingleton (𝟙_ C ⟶ Ad)] : Subsingleton (Ad ⟶ 𝟙_ C) :=
  (homUnitEquivOfSelfDual Ad Adv e).subsingleton

/-- With zero morphisms: if every invariant state of `Ad` is zero, every
invariant functional on `Ad` is zero. -/
theorem hom_unit_eq_zero_of_observable [Limits.HasZeroMorphisms C] (Ad Adv : C)
    [ExactPairing Ad Adv] (e : Ad ≅ Adv) (hobs : ∀ f : 𝟙_ C ⟶ Ad, f = 0)
    (g : Ad ⟶ 𝟙_ C) : g = 0 := by
  haveI : Subsingleton (𝟙_ C ⟶ Ad) := ⟨fun a b => (hobs a).trans (hobs b).symm⟩
  haveI := subsingleton_hom_unit_of_observable Ad Adv e
  exact Subsingleton.elim _ _

end Categorical

section Lie

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- A **Chevalley–Eilenberg 1-cocycle** with trivial coefficients: a linear
functional killing all brackets. With trivial coefficients there are no non-zero
1-coboundaries, so these form `H¹(L; R)`. -/
def IsCE1Cocycle (f : Module.Dual R L) : Prop :=
  ∀ x y : L, f ⁅x, y⁆ = 0

/-- **Ad-invariance** of a bilinear form given as `B : L → L^*`:
`B ⁅x, y⁆ z = − B y ⁅x, z⁆`. -/
def IsAdInvariant (B : L →ₗ[R] Module.Dual R L) : Prop :=
  ∀ x y z : L, B ⁅x, y⁆ z = - B y ⁅x, z⁆

/-- The **observability** condition for the adjoint representation: no
non-zero invariant vector, i.e. trivial centre. -/
def AdObservable (L : Type*) [LieRing L] : Prop :=
  ∀ z : L, (∀ x : L, ⁅x, z⁆ = 0) → z = 0

/-- Under a perfect invariant pairing, a 1-cocycle is `B z` for a **central** `z`. -/
theorem cocycle_dual_central (B : L ≃ₗ[R] Module.Dual R L)
    (hB : IsAdInvariant (B : L →ₗ[R] Module.Dual R L)) {f : Module.Dual R L}
    (hf : IsCE1Cocycle f) (x : L) : ⁅x, B.symm f⁆ = 0 := by
  apply B.injective
  ext w
  have := hB x (B.symm f) w
  simp only [LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this
  rw [this, hf x w, neg_zero, map_zero, LinearMap.zero_apply]

/-- **Observability ⇒ `H¹ = 0`.** With a perfect invariant pairing, a trivial
centre forces every 1-cocycle to vanish. -/
theorem lie_h1_eq_zero_of_observable (B : L ≃ₗ[R] Module.Dual R L)
    (hB : IsAdInvariant (B : L →ₗ[R] Module.Dual R L)) (hobs : AdObservable L)
    {f : Module.Dual R L} (hf : IsCE1Cocycle f) : f = 0 := by
  have hz : B.symm f = 0 := hobs _ (cocycle_dual_central B hB hf)
  have : f = B (B.symm f) := (B.apply_symm_apply f).symm
  rw [this, hz, map_zero]

/-- **Converse: `H¹ = 0` ⇒ observability.** If `z` is central then `B z` is a
1-cocycle; it vanishes, so `z = 0`. -/
theorem observable_of_lie_h1_eq_zero (B : L ≃ₗ[R] Module.Dual R L)
    (hB : IsAdInvariant (B : L →ₗ[R] Module.Dual R L))
    (hH1 : ∀ f : Module.Dual R L, IsCE1Cocycle f → f = 0) : AdObservable L := by
  intro z hz
  have hcoc : IsCE1Cocycle (B z) := by
    intro x y
    have := hB x z y
    simp only [LinearEquiv.coe_coe] at this
    rw [hz x, map_zero, LinearMap.zero_apply] at this
    exact neg_eq_zero.mp this.symm
  have : B z = 0 := hH1 _ hcoc
  exact B.injective (by rw [this, map_zero])

/-- **The degree-1 obstruction is exactly observability.** For a Lie algebra
with a perfect Ad-invariant pairing (the duality axiom on a finite truncation),
`H¹(L; R) = 0` iff the adjoint representation has no invariant vector. -/
theorem lie_h1_eq_zero_iff_center_trivial (B : L ≃ₗ[R] Module.Dual R L)
    (hB : IsAdInvariant (B : L →ₗ[R] Module.Dual R L)) :
    (∀ f : Module.Dual R L, IsCE1Cocycle f → f = 0) ↔ AdObservable L :=
  ⟨observable_of_lie_h1_eq_zero B hB, fun hobs _ hf => lie_h1_eq_zero_of_observable B hB hobs hf⟩

end Lie

end QOU.VariationalBicomplex
