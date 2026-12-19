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
   `L ≃ L^*` (what the axioms supply on each finite Peter–Weyl truncation;
   stated as a bilinear `B` with an explicit inverse `Binv` and its two inverse
   laws, over an arbitrary Lie algebra, not only a free one), the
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

/-! Functionals, forms and endomorphisms are plain functions here, with their
additivity and `R`-homogeneity stated as hypotheses; a perfect pairing
`L ≃ L^*` is a bilinear form `B` together with an explicit inverse
`Binv : (L → R) → L` and its two inverse laws. -/

/-- `f : L → R` is additive and `R`-homogeneous (an `R`-linear functional). -/
def IsLinearFunctional (f : L → R) : Prop :=
  (∀ x y, f (x + y) = f x + f y) ∧ ∀ (r : R) x, f (r • x) = r * f x

/-- `B : L → L → R` is additive and `R`-homogeneous in each argument. -/
def IsBilinear (B : L → L → R) : Prop :=
  (∀ y, IsLinearFunctional fun x => B x y) ∧ ∀ x, IsLinearFunctional (B x)

/-- `D : L → L` is additive and `R`-homogeneous (an `R`-linear endomorphism). -/
def IsLinearEndo (R : Type*) {L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
    (D : L → L) : Prop :=
  (∀ x y, D (x + y) = D x + D y) ∧ ∀ (r : R) x, D (r • x) = r • D x

namespace IsLinearEndo

variable {D E : L → L}

lemma add (hD : IsLinearEndo R D) (hE : IsLinearEndo R E) : IsLinearEndo R (D + E) :=
  ⟨fun x y => by simp only [Pi.add_apply, hD.1, hE.1]; abel,
    fun r x => by simp only [Pi.add_apply, hD.2, hE.2, smul_add]⟩

lemma smul (r : R) (hD : IsLinearEndo R D) : IsLinearEndo R (r • D) :=
  ⟨fun x y => by simp only [Pi.smul_apply, hD.1, smul_add],
    fun s x => by simp only [Pi.smul_apply, hD.2, smul_comm r s]⟩

lemma neg (hD : IsLinearEndo R D) : IsLinearEndo R (-D) :=
  ⟨fun x y => by simp only [Pi.neg_apply, hD.1, neg_add],
    fun r x => by simp only [Pi.neg_apply, hD.2, smul_neg]⟩

lemma sub (hD : IsLinearEndo R D) (hE : IsLinearEndo R E) : IsLinearEndo R (D - E) := by
  rw [sub_eq_add_neg]; exact hD.add hE.neg

lemma zero : IsLinearEndo R (0 : L → L) :=
  ⟨fun _ _ => by simp only [Pi.zero_apply, add_zero], fun _ _ => by simp only [Pi.zero_apply,
    smul_zero]⟩

end IsLinearEndo

lemma IsLinearFunctional.map_zero {f : L → R} (hf : IsLinearFunctional f) : f 0 = 0 := by
  have h := hf.1 0 0
  rw [add_zero] at h
  exact left_eq_add.mp h

lemma IsLinearFunctional.map_neg {f : L → R} (hf : IsLinearFunctional f) (x : L) :
    f (-x) = - f x := by
  have h := hf.2 (-1) x
  rw [neg_one_smul, neg_one_mul] at h
  exact h

namespace IsBilinear

variable {B : L → L → R} (hB : IsBilinear B)
include hB

lemma add_left (a b c : L) : B (a + b) c = B a c + B b c := (hB.1 c).1 a b
lemma smul_left (r : R) (a c : L) : B (r • a) c = r * B a c := (hB.1 c).2 r a
lemma add_right (a b c : L) : B a (b + c) = B a b + B a c := (hB.2 a).1 b c
lemma smul_right (r : R) (a c : L) : B a (r • c) = r * B a c := (hB.2 a).2 r c
lemma zero_left (c : L) : B 0 c = 0 := (hB.1 c).map_zero
lemma neg_left (a c : L) : B (-a) c = - B a c := (hB.1 c).map_neg a
lemma neg_right (a c : L) : B a (-c) = - B a c := (hB.2 a).map_neg c
/-- `x ↦ B x` is additive as a map `L → (L → R)`. -/
lemma add_fun (a b : L) : B (a + b) = B a + B b := funext fun c => hB.add_left a b c
/-- `B 0` is the zero functional. -/
lemma zero_fun : B 0 = 0 := funext fun c => hB.zero_left c

end IsBilinear

/-- A **Chevalley–Eilenberg 1-cocycle** with trivial coefficients: a functional
killing all brackets. With trivial coefficients there are no non-zero
1-coboundaries, so the linear ones form `H¹(L; R)`. -/
def IsCE1Cocycle (f : L → R) : Prop :=
  ∀ x y : L, f ⁅x, y⁆ = 0

/-- **Ad-invariance** of a form `B : L → L → R`:
`B ⁅x, y⁆ z = − B y ⁅x, z⁆`. -/
def IsAdInvariant (B : L → L → R) : Prop :=
  ∀ x y z : L, B ⁅x, y⁆ z = - B y ⁅x, z⁆

/-- The **observability** condition for the adjoint representation: no
non-zero invariant vector, i.e. trivial centre. -/
def AdObservable (L : Type*) [LieRing L] : Prop :=
  ∀ z : L, (∀ x : L, ⁅x, z⁆ = 0) → z = 0

omit [CommRing R] [LieRing L] [LieAlgebra R L] in
/-- A form with a left inverse `Binv` is injective as a map `L → (L → R)`. -/
lemma injective_of_leftInverse {B : L → L → R} {Binv : (L → R) → L}
    (hleft : ∀ x, Binv (B x) = x) {a b : L} (h : B a = B b) : a = b := by
  rw [← hleft a, h, hleft b]

/-- Under a perfect invariant pairing, a 1-cocycle is `B z` for a **central** `z`. -/
theorem cocycle_dual_central (B : L → L → R) (hB : IsBilinear B) (Binv : (L → R) → L)
    (hleft : ∀ x, Binv (B x) = x) (hright : ∀ f, IsLinearFunctional f → B (Binv f) = f)
    (hinv : IsAdInvariant B) {f : L → R} (hlin : IsLinearFunctional f)
    (hf : IsCE1Cocycle f) (x : L) : ⁅x, Binv f⁆ = 0 := by
  apply injective_of_leftInverse hleft
  funext w
  have := hinv x (Binv f) w
  rw [hright f hlin] at this
  rw [this, hf x w, neg_zero, (hB.1 w).map_zero]

/-- **Observability ⇒ `H¹ = 0`.** With a perfect invariant pairing, a trivial
centre forces every linear 1-cocycle to vanish. -/
theorem lie_h1_eq_zero_of_observable (B : L → L → R) (hB : IsBilinear B)
    (Binv : (L → R) → L) (hleft : ∀ x, Binv (B x) = x)
    (hright : ∀ f, IsLinearFunctional f → B (Binv f) = f)
    (hinv : IsAdInvariant B) (hobs : AdObservable L)
    {f : L → R} (hlin : IsLinearFunctional f) (hf : IsCE1Cocycle f) : f = 0 := by
  have hz : Binv f = 0 :=
    hobs _ (cocycle_dual_central B hB Binv hleft hright hinv hlin hf)
  rw [← hright f hlin, hz]
  funext w
  exact (hB.1 w).map_zero

/-- **Converse: `H¹ = 0` ⇒ observability.** If `z` is central then `B z` is a
linear 1-cocycle; it vanishes, so `z = 0`. -/
theorem observable_of_lie_h1_eq_zero (B : L → L → R) (hB : IsBilinear B)
    (Binv : (L → R) → L) (hleft : ∀ x, Binv (B x) = x)
    (hinv : IsAdInvariant B)
    (hH1 : ∀ f : L → R, IsLinearFunctional f → IsCE1Cocycle f → f = 0) :
    AdObservable L := by
  intro z hz
  have hcoc : IsCE1Cocycle (B z) := by
    intro x y
    have := hinv x z y
    rw [hz x, (hB.1 y).map_zero] at this
    exact neg_eq_zero.mp this.symm
  have h0 : B z = B 0 := by
    rw [hH1 _ (hB.2 z) hcoc]
    funext w
    exact ((hB.1 w).map_zero).symm
  exact injective_of_leftInverse hleft h0

/-- **The degree-1 obstruction is exactly observability.** For a Lie algebra
with a perfect Ad-invariant pairing (the duality axiom on a finite truncation),
`H¹(L; R) = 0` iff the adjoint representation has no invariant vector. -/
theorem lie_h1_eq_zero_iff_center_trivial (B : L → L → R) (hB : IsBilinear B)
    (Binv : (L → R) → L) (hleft : ∀ x, Binv (B x) = x)
    (hright : ∀ f, IsLinearFunctional f → B (Binv f) = f)
    (hinv : IsAdInvariant B) :
    (∀ f : L → R, IsLinearFunctional f → IsCE1Cocycle f → f = 0) ↔ AdObservable L :=
  ⟨observable_of_lie_h1_eq_zero B hB Binv hleft hinv,
    fun hobs _ hlin hf => lie_h1_eq_zero_of_observable B hB Binv hleft hright hinv hobs hlin hf⟩

end Lie

end QOU.VariationalBicomplex
