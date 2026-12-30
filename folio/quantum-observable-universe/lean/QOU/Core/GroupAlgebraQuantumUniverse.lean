/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.FunctorialQOUModelsAndNaturality
import QOU.Core.TrivialWitness
import QOU.Core.QUModelCausalChirality
import QOU.Core.QuantumUniverseThreeAxioms
import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# The group algebra of a finite group is a quantum universe

`QOU.TrivialWitness` satisfies the axioms of a quantum universe with `A = 𝟙`. Here the category is
again `R-Mod`, and the aether object is the group algebra `A = R[G]`, with basis `e_g`:

* product `e_g e_h = e_{gh}`, coproduct `e_g ↦ e_g ⊗ e_g`, counit `e_g ↦ 1`, antipode
  `e_g ↦ e_{g⁻¹}`;
* Haar integral `∫ e_g = 1` if `g = 1` and `0` otherwise. It is invariant because
  `(id ⊗ ∫) Δ e_g = (∫ e_g) e_g = (∫ e_g) e_1`, and `∫ 1 = 1` over every ring;
* frame coaction `x ↦ e_1 ⊗ x`, natural in `x`.

For `G` finite, `Σ_h e_h ⊗ e_{h⁻¹}` is dual to the pairing `∫ xy`, so `R[G]` is a finite Frobenius
object, and the left and right traces agree because `∫ xy = ∫ yx`. For `G ≠ 1` and `R ≠ 0`,
`e_g - e_1` is non-zero and killed by the counit, so `A` is not the unit.

Main result: `model_nontrivial`, over every non-zero commutative ring. The braiding is the
flip and the twist is the identity, so this is a model at the classical point; a model that sees
`q` is `QOU.QFaithfulWitness`, under hypotheses on `q`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct

namespace QOU.GroupAlgebraQuantumUniverse

open QOU.Core.FunctorialModels

universe w

variable (R : Type w) [CommRing R] (G : Type) [Group G] [DecidableEq G]

/-- The group algebra as a module. -/
abbrev A : Type w := MonoidAlgebra R G

variable {R G} in
/-- The basis vector of a group element. -/
noncomputable def e (g : G) : A R G := MonoidAlgebra.single g 1

/-- The linear map out of `R[G]` with given values on the basis. -/
noncomputable def lift {M : Type w} [AddCommGroup M] [Module R M] (f : G → M) : A R G →ₗ[R] M :=
  Finsupp.lift M R G f ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

variable {R G}

omit [Group G] [DecidableEq G] in
theorem lift_e {M : Type w} [AddCommGroup M] [Module R M] (f : G → M) (g : G) :
    lift R G f (e g) = f g := by
  have : lift R G f (e g) = (Finsupp.single g (1 : R)).sum fun g r => r • f g :=
    Finsupp.lift_apply M R G f _
  exact this.trans ((Finsupp.sum_single_index (h := fun g (r : R) => r • f g)
    (zero_smul R _)).trans (one_smul R _))

omit [DecidableEq G] in
theorem e_mul (g k : G) : (e g * e k : A R G) = e (g * k) := by
  simp only [e, MonoidAlgebra.single_mul_single, one_mul]

omit [Group G] [DecidableEq G] in
theorem hom_ext₁ {M : Type w} [AddCommGroup M] [Module R M] {f f' : A R G →ₗ[R] M}
    (h : ∀ g, f (e g) = f' (e g)) : f = f' :=
  MonoidAlgebra.lhom_ext' fun g => LinearMap.ext_ring (h g)

omit [Group G] [DecidableEq G] in
theorem hom_ext₂ {M : Type w} [AddCommGroup M] [Module R M] {f f' : A R G ⊗[R] A R G →ₗ[R] M}
    (h : ∀ g k, f (e g ⊗ₜ e k) = f' (e g ⊗ₜ e k)) : f = f' :=
  TensorProduct.ext (hom_ext₁ fun g => hom_ext₁ fun k => h g k)

omit [Group G] [DecidableEq G] in
theorem hom_ext₃ {M : Type w} [AddCommGroup M] [Module R M]
    {f f' : (A R G ⊗[R] A R G) ⊗[R] A R G →ₗ[R] M}
    (h : ∀ g k l, f ((e g ⊗ₜ e k) ⊗ₜ e l) = f' ((e g ⊗ₜ e k) ⊗ₜ e l)) : f = f' :=
  TensorProduct.ext (hom_ext₂ fun g k => hom_ext₁ fun l => h g k l)

/-- The coefficient of the identity element. -/
noncomputable def haarL : A R G →ₗ[R] R := lift R G fun g => if g = 1 then 1 else 0

theorem haarL_e (g : G) : haarL (e g : A R G) = if g = 1 then 1 else 0 := by
  refine (lift_e (fun g : G => _) g).trans ?_
  split_ifs <;> rfl

variable (R G)

/-- The object `R[G]` of `R-Mod`. -/
noncomputable abbrev Ob : ModuleCat.{w} R := ModuleCat.of R (A R G)

noncomputable def mulM : Ob R G ⊗ Ob R G ⟶ Ob R G := ModuleCat.ofHom (LinearMap.mul' R (A R G))
noncomputable def unitM : 𝟙_ (ModuleCat.{w} R) ⟶ Ob R G :=
  ModuleCat.ofHom (LinearMap.toSpanSingleton R (A R G) (e 1))
noncomputable def comulM : Ob R G ⟶ Ob R G ⊗ Ob R G :=
  ModuleCat.ofHom (lift R G fun g => e g ⊗ₜ[R] e g)
noncomputable def counitM : Ob R G ⟶ 𝟙_ (ModuleCat.{w} R) := ModuleCat.ofHom (lift R G fun _ => (1 : R))
noncomputable def antipodeM : Ob R G ⟶ Ob R G := ModuleCat.ofHom (lift R G fun g => e g⁻¹)
noncomputable def haarM : Ob R G ⟶ 𝟙_ (ModuleCat.{w} R) := ModuleCat.ofHom haarL

variable {R G}
omit [DecidableEq G] in
theorem mulM_e (g k : G) : (mulM R G).hom (e g ⊗ₜ[R] e k) = e (g * k) :=
  (LinearMap.mul'_apply (R := R) (a := (e g : A R G)) (b := e k)).trans (e_mul g k)
omit [DecidableEq G] in
theorem unitM_one : (unitM R G).hom (1 : R) = e 1 := one_smul R (e 1 : A R G)
omit [Group G] [DecidableEq G] in
theorem comulM_e (g : G) : (comulM R G).hom (e g) = e g ⊗ₜ[R] e g :=
  lift_e (fun g : G => (e g ⊗ₜ[R] e g : A R G ⊗[R] A R G)) g
omit [Group G] [DecidableEq G] in
theorem counitM_e (g : G) : (counitM R G).hom (e g) = (1 : R) := lift_e (fun _ : G => (1 : R)) g
omit [DecidableEq G] in
theorem antipodeM_e (g : G) : (antipodeM R G).hom (e g) = e g⁻¹ :=
  lift_e (fun g : G => (e g⁻¹ : A R G)) g
theorem haarM_e (g : G) :
    (haarM R G).hom (e g) = if g = 1 then (1 : R) else 0 := haarL_e g

omit [Group G] [DecidableEq G] in
theorem mor_ext₁ {M : ModuleCat.{w} R} {f f' : Ob R G ⟶ M}
    (h : ∀ g, f.hom (e g) = f'.hom (e g)) : f = f' := ModuleCat.hom_ext (hom_ext₁ h)
omit [Group G] [DecidableEq G] in
theorem mor_ext₂ {M : ModuleCat.{w} R} {f f' : Ob R G ⊗ Ob R G ⟶ M}
    (h : ∀ g k, f.hom (e g ⊗ₜ[R] e k) = f'.hom (e g ⊗ₜ[R] e k)) : f = f' :=
  ModuleCat.hom_ext (hom_ext₂ h)
omit [Group G] [DecidableEq G] in
theorem mor_ext₃ {M : ModuleCat.{w} R} {f f' : (Ob R G ⊗ Ob R G) ⊗ Ob R G ⟶ M}
    (h : ∀ g k l, f.hom ((e g ⊗ₜ[R] e k) ⊗ₜ[R] e l) = f'.hom ((e g ⊗ₜ[R] e k) ⊗ₜ[R] e l)) :
    f = f' := ModuleCat.hom_ext (hom_ext₃ h)

omit [DecidableEq G] in
/-- The commutator `a ↦ x a - a x`, as an endomorphism of the object `R[G]`. -/
noncomputable def adM (x : A R G) : Ob R G ⟶ Ob R G :=
  ModuleCat.ofHom (LinearMap.mulLeft R x - LinearMap.mulRight R x)

omit [DecidableEq G] in
theorem adM_apply (x a : A R G) : (adM x).hom a = x * a - a * x := rfl

omit [DecidableEq G] in
/-- A commutator is a derivation: `[x, a b] = [x, a] b + a [x, b]`. -/
theorem mulM_adM (x : A R G) :
    mulM R G ≫ adM x = adM x ▷ Ob R G ≫ mulM R G + Ob R G ◁ adM x ≫ mulM R G := by
  refine mor_ext₂ fun g k => ?_
  change x * (e g * e k : A R G) - e g * e k * x =
    (x * e g - e g * x) * e k + e g * (x * e k - e k * x)
  noncomm_ring

omit [DecidableEq G] in
/-- The commutator of two commutators: `[x, [y, a]] - [y, [x, a]] = [x y - y x, a]`. -/
theorem adM_comp_sub (x y : A R G) :
    adM y ≫ adM x - adM x ≫ adM y = adM (x * y - y * x) := by
  refine mor_ext₁ fun g => ?_
  change x * (y * (e g : A R G) - e g * y) - (y * e g - e g * y) * x -
    (y * (x * e g - e g * x) - (x * e g - e g * x) * y) = (x * y - y * x) * e g - e g * (x * y - y * x)
  noncomm_ring

/-- `R[G]` as a Hopf object with Haar integral the coefficient of `1`. -/
noncomputable def hopfHaar : HopfHaarData (ModuleCat.{w} R) where
  obj := Ob R G
  mul := mulM R G
  unit := unitM R G
  comul := comulM R G
  counit := counitM R G
  antipode := antipodeM R G
  haarIntegral := haarM R G
  one_mul := by
    apply ModuleCat.hom_ext
    apply TensorProduct.ext
    apply LinearMap.ext_ring
    apply hom_ext₁
    intro g
    change (mulM R G).hom ((unitM R G).hom (1 : R) ⊗ₜ[R] e g) = (1 : R) • e g
    rw [unitM_one, mulM_e, one_mul, one_smul]
  mul_one := by
    apply ModuleCat.hom_ext
    apply TensorProduct.ext
    apply hom_ext₁
    intro g
    apply LinearMap.ext_ring
    change (mulM R G).hom (e g ⊗ₜ[R] (unitM R G).hom (1 : R)) = (1 : R) • e g
    rw [unitM_one, mulM_e, mul_one, one_smul]
  mul_assoc := mor_ext₃ fun g k l => by
    change (mulM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k) ⊗ₜ[R] e l) =
      (mulM R G).hom (e g ⊗ₜ[R] (mulM R G).hom (e k ⊗ₜ[R] e l))
    rw [mulM_e, mulM_e, mulM_e, mulM_e, mul_assoc]
  counit_comul := mor_ext₁ fun g => by
    change ((counitM R G) ▷ Ob R G).hom ((comulM R G).hom (e g)) = (1 : R) ⊗ₜ[R] e g
    rw [comulM_e]
    change (counitM R G).hom (e g) ⊗ₜ[R] e g = _
    rw [counitM_e]
  comul_counit := mor_ext₁ fun g => by
    change (Ob R G ◁ (counitM R G)).hom ((comulM R G).hom (e g)) = e g ⊗ₜ[R] (1 : R)
    rw [comulM_e]
    change e g ⊗ₜ[R] (counitM R G).hom (e g) = _
    rw [counitM_e]
  comul_assoc := mor_ext₁ fun g => by
    change (Ob R G ◁ (comulM R G)).hom ((comulM R G).hom (e g)) =
      (α_ (Ob R G) (Ob R G) (Ob R G)).hom.hom
        (((comulM R G) ▷ Ob R G).hom ((comulM R G).hom (e g)))
    rw [comulM_e]
    change e g ⊗ₜ[R] (comulM R G).hom (e g) =
      (α_ (Ob R G) (Ob R G) (Ob R G)).hom.hom ((comulM R G).hom (e g) ⊗ₜ[R] e g)
    rw [comulM_e]; rfl
  antipode_anti_mul := mor_ext₂ fun g k => by
    change (antipodeM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) =
      (mulM R G).hom ((antipodeM R G).hom (e k) ⊗ₜ[R] (antipodeM R G).hom (e g))
    erw [mulM_e, antipodeM_e, antipodeM_e, antipodeM_e, mulM_e, mul_inv_rev]
  antipode_anti_comul := mor_ext₁ fun g => by
    change (comulM R G).hom ((antipodeM R G).hom (e g)) =
      (antipodeM R G ⊗ₘ antipodeM R G).hom ((β_ (Ob R G) (Ob R G)).hom.hom
        ((comulM R G).hom (e g)))
    rw [antipodeM_e, comulM_e, comulM_e]
    change _ = (antipodeM R G).hom (e g) ⊗ₜ[R] (antipodeM R G).hom (e g)
    rw [antipodeM_e]
  antipode_unit := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change (antipodeM R G).hom ((unitM R G).hom (1 : R)) = (unitM R G).hom (1 : R)
    rw [unitM_one, antipodeM_e, inv_one]
  antipode_counit := mor_ext₁ fun g => by
    change (counitM R G).hom ((antipodeM R G).hom (e g)) = _
    rw [antipodeM_e, counitM_e, counitM_e]
  antipode_haarIntegral := mor_ext₁ fun g => by
    change (haarM R G).hom ((antipodeM R G).hom (e g)) = _
    rw [antipodeM_e, haarM_e, haarM_e]; simp only [inv_eq_one]
  haar_left_invariant := mor_ext₁ fun g => by
    change (ρ_ (Ob R G)).hom.hom ((Ob R G ◁ haarM R G).hom ((comulM R G).hom (e g))) =
      (unitM R G).hom ((haarM R G).hom (e g))
    rw [comulM_e]
    refine (ModuleCat.MonoidalCategory.rightUnitor_hom_apply (R := R) (M := Ob R G) (e g)
      ((haarM R G).hom (e g))).trans ?_
    show ((haarM R G).hom (e g) : R) • (e g : A R G) = ((haarM R G).hom (e g) : R) • (e 1 : A R G)
    rw [haarM_e]; split_ifs with h
    · rw [h]
    · rw [zero_smul, zero_smul]
  haar_right_invariant := mor_ext₁ fun g => by
    change (λ_ (Ob R G)).hom.hom ((haarM R G ▷ Ob R G).hom ((comulM R G).hom (e g))) =
      (unitM R G).hom ((haarM R G).hom (e g))
    rw [comulM_e]
    refine (ModuleCat.MonoidalCategory.leftUnitor_hom_apply (R := R) (M := Ob R G) ((haarM R G).hom (e g))
      (e g)).trans ?_
    show ((haarM R G).hom (e g) : R) • (e g : A R G) = ((haarM R G).hom (e g) : R) • (e 1 : A R G)
    rw [haarM_e]; split_ifs with h
    · rw [h]
    · rw [zero_smul, zero_smul]
  haar_normalisable := by
    have : unitM R G ≫ haarM R G = 𝟙 _ := by
      apply ModuleCat.hom_ext
      apply LinearMap.ext_ring
      change (haarM R G).hom ((unitM R G).hom (1 : R)) = (1 : R)
      rw [unitM_one, haarM_e, if_pos rfl]
    rw [this]; infer_instance

variable (R G)

omit [DecidableEq G] in
/-- The frame coaction `x ↦ e₁ ⊗ x`. -/
theorem unitCoaction_apply (X : ModuleCat.{w} R) (x : X) :
    ((RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X).hom x =
      (e 1 : A R G) ⊗ₜ[R] x := by
  change (unitM R G ▷ X).hom ((λ_ X).inv.hom x) = _
  change (unitM R G).hom (1 : R) ⊗ₜ[R] x = _
  rw [unitM_one]

/-- `(R-Mod, R[G])` as a quantum universe. -/
noncomputable def base : RingFreeQuantumUniverse.{w + 1, w} :=
  letI : QOU.BraidKnot.Balanced.BalancedCategory (ModuleCat.{w} R) :=
    MathlibExt.BalancedCategory.ofSymmetric (ModuleCat.{w} R)
  { C := ModuleCat.{w} R
    hopfHaar := hopfHaar
    aetherCoaction := RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)
    coaction_coassoc := fun X => by
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro x
      change (Ob R G ◁ (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X).hom
          (((RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X).hom x) =
        (α_ (Ob R G) (Ob R G) X).hom.hom ((comulM R G ▷ X).hom
          (((RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X).hom x))
      rw [unitCoaction_apply]
      change (e 1 : A R G) ⊗ₜ[R]
          ((RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X).hom x =
        (α_ (Ob R G) (Ob R G) X).hom.hom ((comulM R G).hom (e 1) ⊗ₜ[R] x)
      rw [unitCoaction_apply, comulM_e]
      rfl
    coaction_counit := fun X => by
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro x
      change (λ_ X).hom.hom ((counitM R G ▷ X).hom
          (((RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X).hom x)) = x
      rw [unitCoaction_apply]
      change (λ_ X).hom.hom ((counitM R G).hom (e 1) ⊗ₜ[R] x) = x
      rw [counitM_e]
      exact (ModuleCat.MonoidalCategory.leftUnitor_hom_apply (R := R) (M := X) 1 x).trans
        (one_smul R x) }

/-- The model of `(R-Mod, R[G])` over `R` whose transcription functor is the identity. -/
noncomputable def model : QUModel.{w + 1, w, w + 1, w, w} R :=
  letI : QOU.BraidKnot.Balanced.BalancedCategory (ModuleCat.{w} R) :=
    MathlibExt.BalancedCategory.ofSymmetric (ModuleCat.{w} R)
  { base := base R G
    D := ModuleCat.{w} R
    transcribe := 𝟭 (ModuleCat.{w} R)
    transcribeMonoidal := (inferInstance : (𝟭 (ModuleCat.{w} R)).Monoidal)
    fibre := 𝟭 (ModuleCat.{w} R)
    transcribedHopfHaar := hopfHaar
    transcribedObjIso := Iso.refl (Ob R G)
    unitEndEquiv := QOU.TrivialWitness.unitEndEquivModuleCat R
    differentialForms := ModuleCat.kernelCone (mulM R G)
    differentialForms_isLimit := ModuleCat.kernelIsLimit _ }

section Truncation

variable [Fintype G]

/-- `1 ↦ Σ_h e_h ⊗ e_{h⁻¹}`. -/
noncomputable def coevM : 𝟙_ (ModuleCat.{w} R) ⟶ Ob R G ⊗ Ob R G :=
  ModuleCat.ofHom (LinearMap.toSpanSingleton R (A R G ⊗[R] A R G) (∑ h : G, e h ⊗ₜ[R] e h⁻¹))

/-- The Frobenius comultiplication `e_g ↦ Σ_h e_{gh} ⊗ e_{h⁻¹}`. -/
noncomputable def frobComulM : Ob R G ⟶ Ob R G ⊗ Ob R G :=
  ModuleCat.ofHom (lift R G fun g => ∑ h : G, e (g * h) ⊗ₜ[R] e h⁻¹)

omit [DecidableEq G] in
theorem coevM_one : (coevM R G).hom (1 : R) = ∑ h : G, (e h : A R G) ⊗ₜ[R] e h⁻¹ :=
  one_smul R (∑ h : G, (e h : A R G) ⊗ₜ[R] e h⁻¹)

variable {G} in
omit [DecidableEq G] in
theorem frobComulM_e (g : G) :
    (frobComulM R G).hom (e g) = ∑ h : G, (e (g * h) : A R G) ⊗ₜ[R] e h⁻¹ :=
  lift_e (fun g : G => (∑ h : G, e (g * h) ⊗ₜ[R] e h⁻¹ : A R G ⊗[R] A R G)) g

variable {G} in
omit [Fintype G] in
/-- `e_x · e_y` has Haar integral `1` if `x = y⁻¹` and `0` otherwise. -/
theorem haar_mul (x y : G) :
    (haarM R G).hom ((mulM R G).hom (e x ⊗ₜ[R] e y)) = if x = y⁻¹ then (1 : R) else 0 := by
  rw [mulM_e, haarM_e]
  simp only [mul_eq_one_iff_eq_inv]

/-- `Σ_h ∫(e_x e_h) • e_{h⁻¹} = e_x`: the pairing `∫(xy)` is perfect on `R[G]`. -/
theorem dual_sum_left (x : G) :
    ∑ h : G, ((haarM R G).hom ((mulM R G).hom (e x ⊗ₜ[R] e h)) : R) • (e h⁻¹ : A R G) = e x := by
  rw [Finset.sum_eq_single x⁻¹]
  · rw [haar_mul, inv_inv, if_pos rfl, one_smul]
  · intro h _ hh
    rw [haar_mul, if_neg (fun k => hh (by rw [k, inv_inv])), zero_smul]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- The mirror identity `Σ_h ∫(e_{h⁻¹} e_x) • e_h = e_x`. -/
theorem dual_sum_right (x : G) :
    ∑ h : G, ((haarM R G).hom ((mulM R G).hom (e h⁻¹ ⊗ₜ[R] e x)) : R) • (e h : A R G) = e x := by
  rw [Finset.sum_eq_single x]
  · rw [haar_mul, if_pos rfl, one_smul]
  · intro h _ hh
    rw [haar_mul, if_neg (fun k => hh (inv_injective k)), zero_smul]
  · intro h; exact absurd (Finset.mem_univ _) h

omit [Fintype G] in
/-- The Haar integral is a trace: `∫ ab = ∫ ba`. -/
theorem haar_comm (a b : A R G) :
    (haarM R G).hom ((mulM R G).hom (a ⊗ₜ[R] b)) =
      (haarM R G).hom ((mulM R G).hom (b ⊗ₜ[R] a)) := by
  have : mulM R G ≫ haarM R G = (β_ (Ob R G) (Ob R G)).hom ≫ mulM R G ≫ haarM R G := by
    refine mor_ext₂ fun g k => ?_
    change (haarM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) =
      (haarM R G).hom ((mulM R G).hom (e k ⊗ₜ[R] e g))
    rw [haar_mul, haar_mul]
    exact if_congr ⟨fun h => by rw [h, inv_inv], fun h => by rw [h, inv_inv]⟩ rfl rfl
  exact congrArg (fun f => f.hom (a ⊗ₜ[R] b)) this

/-- `R[G]` as a Frobenius object, for `G` finite. -/
noncomputable def frob : QOU.FrobeniusHopfData (ModuleCat.{w} R) where
  obj := Ob R G
  mul := mulM R G
  unit := unitM R G
  comul := frobComulM R G
  counit := haarM R G
  antipode := antipodeM R G
  frobeniusForm := haarM R G
  coevaluation := coevM R G
  pairing_snake_left := mor_ext₁ fun x => by
    change (λ_ (Ob R G)).hom.hom (((mulM R G ≫ haarM R G) ▷ Ob R G).hom
      ((α_ (Ob R G) (Ob R G) (Ob R G)).inv.hom ((e x : A R G) ⊗ₜ[R] (coevM R G).hom (1 : R)))) = e x
    rw [coevM_one, tmul_sum, map_sum, map_sum, map_sum]
    exact (dual_sum_left R G x)
  pairing_snake_right := mor_ext₁ fun x => by
    change (ρ_ (Ob R G)).hom.hom ((Ob R G ◁ (mulM R G ≫ haarM R G)).hom
      ((α_ (Ob R G) (Ob R G) (Ob R G)).hom.hom ((coevM R G).hom (1 : R) ⊗ₜ[R] (e x : A R G)))) = e x
    rw [coevM_one, sum_tmul, map_sum, map_sum, map_sum]
    exact (dual_sum_right R G x)
  frobenius_relation := mor_ext₂ fun g k => by
    change (frobComulM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) =
      (Ob R G ◁ mulM R G).hom ((α_ (Ob R G) (Ob R G) (Ob R G)).hom.hom
        ((frobComulM R G).hom (e g) ⊗ₜ[R] (e k : A R G)))
    rw [mulM_e, frobComulM_e, frobComulM_e, sum_tmul, map_sum, map_sum]
    refine Fintype.sum_equiv (Equiv.mulLeft k) _ _ fun h => ?_
    change _ = (e (g * (k * h)) : A R G) ⊗ₜ[R] (mulM R G).hom (e (k * h)⁻¹ ⊗ₜ[R] e k)
    rw [mulM_e, mul_assoc, mul_inv_rev, inv_mul_cancel_right]
  one_mul := (hopfHaar (R := R) (G := G)).one_mul
  mul_one := (hopfHaar (R := R) (G := G)).mul_one
  mul_assoc := (hopfHaar (R := R) (G := G)).mul_assoc
  counit_comul := mor_ext₁ fun g => by
    change (haarM R G ▷ Ob R G).hom ((frobComulM R G).hom (e g)) = (1 : R) ⊗ₜ[R] e g
    rw [frobComulM_e, map_sum, Finset.sum_eq_single g⁻¹]
    · change (haarM R G).hom (e (g * g⁻¹)) ⊗ₜ[R] (e g⁻¹⁻¹ : A R G) = _
      rw [haarM_e, mul_inv_cancel, if_pos rfl, inv_inv]
    · intro h _ hh
      change (haarM R G).hom (e (g * h)) ⊗ₜ[R] (e h⁻¹ : A R G) = _
      rw [haarM_e, if_neg (fun k => hh (eq_inv_of_mul_eq_one_right k))]
      exact zero_tmul _ _
    · intro h; exact absurd (Finset.mem_univ _) h
  comul_counit := mor_ext₁ fun g => by
    change (Ob R G ◁ haarM R G).hom ((frobComulM R G).hom (e g)) = e g ⊗ₜ[R] (1 : R)
    rw [frobComulM_e, map_sum, Finset.sum_eq_single 1]
    · change (e (g * 1) : A R G) ⊗ₜ[R] (haarM R G).hom (e (1 : G)⁻¹) = _
      rw [haarM_e, inv_one, if_pos rfl, mul_one]
    · intro h _ hh
      change (e (g * h) : A R G) ⊗ₜ[R] (haarM R G).hom (e h⁻¹) = _
      rw [haarM_e, if_neg (fun k => hh (inv_eq_one.1 k))]
      exact tmul_zero _ _
    · intro h; exact absurd (Finset.mem_univ _) h
  comul_assoc := mor_ext₁ fun g => by
    change (Ob R G ◁ frobComulM R G).hom ((frobComulM R G).hom (e g)) =
      (α_ (Ob R G) (Ob R G) (Ob R G)).hom.hom
        ((frobComulM R G ▷ Ob R G).hom ((frobComulM R G).hom (e g)))
    rw [frobComulM_e, map_sum, map_sum, map_sum]
    have h1 (h : G) : (Ob R G ◁ frobComulM R G).hom ((e (g * h) : A R G) ⊗ₜ[R] e h⁻¹) =
        ∑ k : G, (e (g * h) : A R G) ⊗ₜ[R] ((e (h⁻¹ * k) : A R G) ⊗ₜ[R] (e k⁻¹ : A R G)) := by
      change (e (g * h) : A R G) ⊗ₜ[R] (frobComulM R G).hom (e h⁻¹) = _
      rw [frobComulM_e, tmul_sum]
    have h2 (h : G) : (α_ (Ob R G) (Ob R G) (Ob R G)).hom.hom
        ((frobComulM R G ▷ Ob R G).hom ((e (g * h) : A R G) ⊗ₜ[R] e h⁻¹)) =
        ∑ k : G, (e (g * k) : A R G) ⊗ₜ[R] ((e (k⁻¹ * h) : A R G) ⊗ₜ[R] (e h⁻¹ : A R G)) := by
      change (α_ (Ob R G) (Ob R G) (Ob R G)).hom.hom
        ((frobComulM R G).hom (e (g * h)) ⊗ₜ[R] (e h⁻¹ : A R G)) = _
      rw [frobComulM_e, sum_tmul, map_sum]
      refine Fintype.sum_equiv (Equiv.mulLeft h) _ _ fun k => ?_
      change (e (g * h * k) : A R G) ⊗ₜ[R] ((e k⁻¹ : A R G) ⊗ₜ[R] (e h⁻¹ : A R G)) =
        (e (g * (h * k)) : A R G) ⊗ₜ[R] ((e ((h * k)⁻¹ * h) : A R G) ⊗ₜ[R] (e h⁻¹ : A R G))
      rw [mul_assoc, mul_inv_rev, inv_mul_cancel_right]
    refine (Finset.sum_congr rfl fun h _ => h1 h).trans
      (Finset.sum_comm.trans (Finset.sum_congr rfl fun h _ => (h2 h).symm))
  antipode_anti_mul := (hopfHaar (R := R) (G := G)).antipode_anti_mul
  antipode_anti_comul := mor_ext₁ fun g => by
    change (frobComulM R G).hom ((antipodeM R G).hom (e g)) =
      (antipodeM R G ⊗ₘ antipodeM R G).hom ((β_ (Ob R G) (Ob R G)).hom.hom
        ((frobComulM R G).hom (e g)))
    rw [antipodeM_e, frobComulM_e, frobComulM_e, map_sum, map_sum]
    refine Fintype.sum_equiv (Equiv.mulLeft g⁻¹) _ _ fun h => ?_
    change _ = (antipodeM R G).hom (e (g⁻¹ * h)⁻¹) ⊗ₜ[R] (antipodeM R G).hom (e (g * (g⁻¹ * h)))
    rw [antipodeM_e, antipodeM_e, inv_inv, mul_inv_cancel_left]
  antipode_unit := (hopfHaar (R := R) (G := G)).antipode_unit
  antipode_counit := (hopfHaar (R := R) (G := G)).antipode_haarIntegral
  antipode_frobeniusForm := (hopfHaar (R := R) (G := G)).antipode_haarIntegral

/-- The left and right categorical traces agree on every endomorphism of `R[G]`. -/
theorem frob_symmetric (f : Ob R G ⟶ Ob R G) :
    (frob R G).leftTrace f = (frob R G).rightTrace f := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext_ring
  change (haarM R G).hom ((mulM R G).hom ((f ▷ Ob R G).hom ((coevM R G).hom (1 : R)))) =
    (haarM R G).hom ((mulM R G).hom ((Ob R G ◁ f).hom ((coevM R G).hom (1 : R))))
  rw [coevM_one, map_sum, map_sum, map_sum, map_sum, map_sum, map_sum]
  refine Fintype.sum_equiv (Equiv.inv G) _ _ fun h => ?_
  change (haarM R G).hom ((mulM R G).hom (f.hom (e h) ⊗ₜ[R] e h⁻¹)) =
    (haarM R G).hom ((mulM R G).hom ((e h⁻¹ : A R G) ⊗ₜ[R] f.hom (e h⁻¹⁻¹)))
  rw [haar_comm, inv_inv]

/-- The whole of `R[G]` is a Frobenius truncation of itself when `G` is finite. -/
noncomputable def truncation : PeterWeylFrobeniusTruncation (model R G).transcribedHopfHaar where
  truncFrob := frob R G
  incl := 𝟙 (Ob R G)
  incl_mono := inferInstanceAs (Mono (𝟙 (Ob R G)))
  frobenius_symmetric := frob_symmetric R G
  ev_compat := by
    change (𝟙 (Ob R G) ⊗ₘ 𝟙 (Ob R G)) ≫ mulM R G ≫ haarM R G = mulM R G ≫ haarM R G
    rw [MonoidalCategory.id_tensorHom_id, Category.id_comp]

end Truncation

/-! ### Non-triviality -/

/-- The augmentation ideal of a Hopf object is non-zero: some non-zero morphism into `A` is
killed by the counit. -/
def HasAugmentation {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
    [Limits.HasZeroMorphisms C] (H : HopfHaarData C) : Prop :=
  ∃ (X : C) (g : X ⟶ H.obj), g ≠ 0 ∧ g ≫ H.counit = 0

/-- If the scalars `End(𝟙)` commute and `A ≅ 𝟙`, the counit of `A` is an isomorphism. -/
theorem isIso_counit_of_iso_unit {C : Type*} [Category C] [MonoidalCategory C]
    [BraidedCategory C] (H : HopfHaarData C) (hcomm : ∀ a b : End (𝟙_ C), a * b = b * a)
    (φ : H.obj ≅ 𝟙_ C) : IsIso H.counit := by
  let t : H.obj ⟶ H.obj := H.comul ≫ H.obj ◁ φ.hom ≫ (ρ_ H.obj).hom
  have ht : t ≫ H.counit = φ.hom := by
    calc t ≫ H.counit
        = H.comul ≫ H.obj ◁ φ.hom ≫ (H.counit ▷ 𝟙_ C) ≫ (ρ_ (𝟙_ C)).hom := by
          simp only [t, Category.assoc, rightUnitor_naturality]
      _ = (H.comul ≫ H.counit ▷ H.obj) ≫ 𝟙_ C ◁ φ.hom ≫ (λ_ (𝟙_ C)).hom := by
          rw [Category.assoc, whisker_exchange_assoc, unitors_equal]
      _ = φ.hom := by rw [H.counit_comul, leftUnitor_naturality, Iso.inv_hom_id_assoc]
  let a : 𝟙_ C ⟶ 𝟙_ C := φ.inv ≫ t ≫ φ.hom
  let b : 𝟙_ C ⟶ 𝟙_ C := φ.inv ≫ H.counit
  have hab : a ≫ b = 𝟙 _ := by simp [a, b, ht]
  have hba : b ≫ a = 𝟙 _ := by
    have := congrArg End.asHom (hcomm (End.of a) (End.of b))
    simp only [End.mul_asHom] at this
    rw [this, hab]
  have hb : IsIso b := ⟨a, hba, hab⟩
  have : H.counit = φ.hom ≫ b := by simp [b]
  rw [this]
  infer_instance

/-- A Hopf object with non-zero augmentation ideal is not isomorphic to the unit. -/
theorem HasAugmentation.not_iso_unit {C : Type*} [Category C] [MonoidalCategory C]
    [BraidedCategory C] [Limits.HasZeroMorphisms C] {H : HopfHaarData C}
    (h : HasAugmentation H) (hcomm : ∀ a b : End (𝟙_ C), a * b = b * a) :
    IsEmpty (H.obj ≅ 𝟙_ C) := by
  refine ⟨fun φ => ?_⟩
  obtain ⟨X, g, hg, h0⟩ := h
  have := isIso_counit_of_iso_unit H hcomm φ
  exact hg ((cancel_mono H.counit).1 (by rw [h0, Limits.zero_comp]))

/-- For `R ≠ 0` and `G ≠ 1` the element `e_g - e_1` spans a non-zero part of the
augmentation ideal of `R[G]`. -/
theorem hasAugmentation [Nontrivial R] [Nontrivial G] :
    HasAugmentation (hopfHaar (R := R) (G := G)) := by
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  let d : 𝟙_ (ModuleCat.{w} R) ⟶ Ob R G :=
    ModuleCat.ofHom (LinearMap.toSpanSingleton R (A R G) (e g - e 1))
  have hd : d.hom (1 : R) = (e g - e 1 : A R G) := one_smul R _
  refine ⟨_, d, fun h => ?_, ?_⟩
  · have h1 : (haarM R G).hom (d.hom (1 : R)) = (0 : R) := by rw [h]; exact map_zero _
    rw [hd, map_sub, haarM_e, haarM_e, if_neg hg, if_pos rfl] at h1
    exact one_ne_zero (neg_eq_zero.1 ((zero_sub (1 : R)).symm.trans h1))
  · apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change (counitM R G).hom (d.hom (1 : R)) = (0 : R)
    rw [hd, map_sub, counitM_e, counitM_e]
    exact sub_self (1 : R)

/-! ### The causal axioms -/

/-- The constant vacuum presheaf `R` with loop value `δ` on a causal prefix lattice. -/
def constVacuum (α : Type) [DistribLattice α] [OrderBot α] (δ : R) :
    QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.{0, w} α where
  ring _ := R
  res _ := RingHom.id R
  res_refl _ := rfl
  res_res _ _ _ := rfl
  δ _ := δ
  res_δ _ := rfl

/-- The constant presheaf glues over joins, so the model satisfies the causal axioms. -/
noncomputable def causal (α : Type) [DistribLattice α] [OrderBot α] (δ : R) :
    QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (model R G) α :=
  .ofRingGluing _ (constVacuum R α δ) fun _ _ _ _ xa _ hab =>
    ⟨xa, ⟨rfl, hab⟩, fun _ hy => hy.1⟩

/-- **The group algebra of a finite group is a non-trivial quantum universe** over every non-zero
commutative ring. For a finite group `G ≠ 1`, the aether object of `model R G` has non-zero
augmentation ideal and is not isomorphic to the unit, it is a finite Frobenius truncation of
itself on which the left and right traces agree, and the causal axioms hold on every causal
prefix lattice (with any loop value, see `causal`). -/
theorem model_nontrivial [Nontrivial R] [Fintype G] [Nontrivial G] :
    HasAugmentation (model R G).transcribedHopfHaar ∧
      IsEmpty ((model R G).transcribedHopfHaar.obj ≅ 𝟙_ (model R G).D) ∧
      Nonempty (PeterWeylFrobeniusTruncation (model R G).transcribedHopfHaar) ∧
      ∀ (α : Type) [DistribLattice α] [OrderBot α],
        Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (model R G) α) := by
  have h := hasAugmentation R G
  refine ⟨h, h.not_iso_unit fun a b => ?_, ⟨truncation R G⟩, fun α _ _ => ⟨causal R G α 0⟩⟩
  apply (QOU.TrivialWitness.unitEndEquivModuleCat R).symm.injective
  rw [map_mul, map_mul, mul_comm]

end QOU.GroupAlgebraQuantumUniverse

namespace QOU.Core.FunctorialModels

universe w

/-! ### The group algebra -/

section GroupAlgebra

open QOU.GroupAlgebraQuantumUniverse MonObj ComonObj HopfObj

variable (R : Type w) [CommRing R] (G : Type) [Group G] [DecidableEq G]

/-- The group algebra is a Hopf object of `R`-modules. -/
noncomputable instance hopfObjGroupAlgebra : HopfObj (Ob R G) where
  one := unitM R G
  mul := mulM R G
  one_mul := (hopfHaar (R := R) (G := G)).one_mul
  mul_one := (hopfHaar (R := R) (G := G)).mul_one
  mul_assoc := (hopfHaar (R := R) (G := G)).mul_assoc
  counit := counitM R G
  comul := comulM R G
  counit_comul := (hopfHaar (R := R) (G := G)).counit_comul
  comul_counit := (hopfHaar (R := R) (G := G)).comul_counit
  comul_assoc := (hopfHaar (R := R) (G := G)).comul_assoc
  mul_comul := mor_ext₂ fun g k => by
    change (comulM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) = _
    rw [mulM_e, comulM_e]
    change _ = (mulM R G ⊗ₘ mulM R G).hom ((tensorμ (Ob R G) (Ob R G) (Ob R G) (Ob R G)).hom
      ((comulM R G).hom (e g) ⊗ₜ[R] (comulM R G).hom (e k)))
    rw [comulM_e, comulM_e]
    change _ = (mulM R G).hom (e g ⊗ₜ[R] e k) ⊗ₜ[R] (mulM R G).hom (e g ⊗ₜ[R] e k)
    rw [mulM_e]
  one_comul := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change (comulM R G).hom ((unitM R G).hom (1 : R)) = (unitM R G).hom (1 : R) ⊗ₜ[R] (unitM R G).hom (1 : R)
    rw [unitM_one, comulM_e]
  mul_counit := mor_ext₂ fun g k => by
    change (counitM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) =
      (λ_ (𝟙_ (ModuleCat.{w} R))).hom.hom ((counitM R G).hom (e g) ⊗ₜ[R] (counitM R G).hom (e k))
    rw [mulM_e, counitM_e, counitM_e, counitM_e]
    exact (one_smul R (1 : R)).symm
  one_counit := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change (counitM R G).hom ((unitM R G).hom (1 : R)) = (1 : R)
    rw [unitM_one, counitM_e]
  antipode := antipodeM R G
  antipode_left := mor_ext₁ fun g => by
    change (mulM R G).hom ((antipodeM R G ▷ Ob R G).hom ((comulM R G).hom (e g))) =
      (unitM R G).hom ((counitM R G).hom (e g))
    rw [comulM_e, counitM_e, unitM_one]
    change (mulM R G).hom ((antipodeM R G).hom (e g) ⊗ₜ[R] e g) = _
    rw [antipodeM_e, mulM_e, inv_mul_cancel]
  antipode_right := mor_ext₁ fun g => by
    change (mulM R G).hom ((Ob R G ◁ antipodeM R G).hom ((comulM R G).hom (e g))) =
      (unitM R G).hom ((counitM R G).hom (e g))
    rw [comulM_e, counitM_e, unitM_one]
    change (mulM R G).hom (e g ⊗ₜ[R] (antipodeM R G).hom (e g)) = _
    rw [antipodeM_e, mulM_e, mul_inv_cancel]

theorem braiding_haar : (β_ (Ob R G) (Ob R G)).hom ≫ mulM R G ≫ haarM R G = mulM R G ≫ haarM R G := by
  refine mor_ext₂ fun g k => ?_
  change (haarM R G).hom ((mulM R G).hom (e k ⊗ₜ[R] e g)) = (haarM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k))
  exact haar_comm R G (e k) (e g)

theorem unitCoaction_coassoc (X : ModuleCat.{w} R) :
    (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X ≫
        Ob R G ◁ (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X =
      (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X ≫ comulM R G ▷ X ≫
        (α_ (Ob R G) (Ob R G) X).hom :=
  (base R G).coaction_coassoc X

theorem unitCoaction_counit (X : ModuleCat.{w} R) :
    (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X ≫ counitM R G ▷ X ≫ (λ_ X).hom = 𝟙 X :=
  (base R G).coaction_counit X

/-- **The group algebra satisfies the three axioms**, with `T = 𝟙`. -/
noncomputable def groupAlgebra : ThreeAxiomUniverse.{w + 1, w} :=
  letI : MathlibExt.BalancedCategory (ModuleCat.{w} R) := MathlibExt.BalancedCategory.ofSymmetric (ModuleCat.{w} R)
  { C := ModuleCat.{w} R
    A := Ob R G
    frame := RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)
    frame_coassoc := unitCoaction_coassoc R G
    frame_counit := unitCoaction_counit R G
    integral := haarM R G
    integral_left := (hopfHaar (R := R) (G := G)).haar_left_invariant
    integral_unit := (hopfHaar (R := R) (G := G)).haar_normalisable
    exchange := by
      change 𝟙 (Ob R G) ▷ Ob R G ≫ (β_ (Ob R G) (Ob R G)).hom ≫ mulM R G ≫ haarM R G = mulM R G ≫ haarM R G
      rw [id_whiskerRight, Category.id_comp, braiding_haar]
    selfAdjoint := rfl }

/-- **Quantum universes exist, with a model over every commutative ring.** The group algebra `R[G]` of any group
satisfies the three axioms, and the pair `(C, A)` is the one under the model `model R G` over `R`. For a finite
group `G ≠ 1` over a non-zero ring the aether object is not the unit, and the causal conditions on the model hold. -/
theorem exists_three_axioms (G : Type) [Group G] [DecidableEq G] :
    (∃ U : ThreeAxiomUniverse.{w + 1, w}, U.toRingFree = (model R G).base) ∧
      (Nontrivial R → Finite G → Nontrivial G →
        HasAugmentation (model R G).transcribedHopfHaar ∧
        IsEmpty ((model R G).transcribedHopfHaar.obj ≅ 𝟙_ (model R G).D) ∧
        ∀ (α : Type) [DistribLattice α] [OrderBot α],
          Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (model R G) α)) :=
  ⟨⟨groupAlgebra R G, rfl⟩, fun _ _ _ => by
    have : Fintype G := Fintype.ofFinite G
    exact ⟨(model_nontrivial R G).1, (model_nontrivial R G).2.1, (model_nontrivial R G).2.2.2⟩⟩

end GroupAlgebra

end QOU.Core.FunctorialModels
