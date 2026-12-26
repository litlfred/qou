import MathlibExt.ConvolutionAlgebra
import Mathlib.RingTheory.Coalgebra.Hom
import Mathlib.RingTheory.Coalgebra.TensorProduct

/-!
# Functionals on a coalgebra and coinner automorphisms

The linear functionals on a coalgebra `C` over a commutative ring `R` form an algebra under
convolution. They act on `C` from both sides: `c ↦ u(c₁) c₂` and `c ↦ c₁ u(c₂)`. An invertible
functional `w` gives the coinner automorphism `c ↦ w⁻¹(c₁) c₂ w(c₃)` of the coalgebra `C`. This file
proves the rules of calculation, which reduce twisting of dual quasi-bialgebras to identities in the
group of invertible functionals.
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit coassoc_apply rTensor_counit_comul lTensor_counit_comul)

namespace DualQuasiBialgebra

variable {R C D E : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup E] [Module R E] [Coalgebra R E]

/-- The linear functionals on `C`, with the convolution product. -/
abbrev Functional (R C : Type*) [CommRing R] [AddCommGroup C] [Module R C] := Convolution R C R

/-- `c ↦ u(c₁) c₂`. -/
noncomputable def actL (u : Functional R C) : C →ₗ[R] C :=
  TensorProduct.lid R C ∘ₗ TensorProduct.map u.lin LinearMap.id ∘ₗ comul

/-- `c ↦ c₁ u(c₂)`. -/
noncomputable def actR (u : Functional R C) : C →ₗ[R] C :=
  TensorProduct.rid R C ∘ₗ TensorProduct.map LinearMap.id u.lin ∘ₗ comul

theorem actL_apply (u : Functional R C) (c : C) :
    actL u c = TensorProduct.lid R C (TensorProduct.map u.lin LinearMap.id (comul c)) := rfl

theorem actR_apply (u : Functional R C) (c : C) :
    actR u c = TensorProduct.rid R C (TensorProduct.map LinearMap.id u.lin (comul c)) := rfl

theorem functional_mul_apply (u v : Functional R C) (c : C) :
    (u * v) c = TensorProduct.lid R R (TensorProduct.map u.lin v.lin (comul c)) := by
  rw [Convolution.mul_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => rfl

theorem mul_eq_actL (u v : Functional R C) (c : C) : (u * v) c = v (actL u c) := by
  rw [functional_mul_apply, actL_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp

theorem mul_eq_actR (u v : Functional R C) (c : C) : (u * v) c = u (actR v c) := by
  rw [functional_mul_apply, actR_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp [mul_comm]

@[simp] theorem actL_one : actL (1 : Functional R C) = LinearMap.id := by
  ext c
  rw [actL_apply]
  exact (congrArg _ (rTensor_counit_comul (R := R) c)).trans (by simp)

@[simp] theorem actR_one : actR (1 : Functional R C) = LinearMap.id := by
  ext c
  rw [actR_apply]
  exact (congrArg _ (lTensor_counit_comul (R := R) c)).trans (by simp)

private theorem coassoc_right {M : Type*} [AddCommGroup M] [Module R M]
    (g : C ⊗[R] (C ⊗[R] C) →ₗ[R] M) (f : (C ⊗[R] C) ⊗[R] C →ₗ[R] M)
    (h : f = g ∘ₗ (TensorProduct.assoc R C C C).toLinearMap) (c : C) :
    (f ∘ₗ comul.rTensor C) (comul (R := R) c) = (g ∘ₗ comul.lTensor C) (comul (R := R) c) := by
  rw [h, LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, coassoc_apply,
    LinearMap.comp_apply]

theorem comul_actR (u : Functional R C) (c : C) :
    comul (actR u c) = TensorProduct.map LinearMap.id (actR u) (comul (R := R) c) := by
  have h1 : comul (R := R) ∘ₗ (TensorProduct.rid R C).toLinearMap ∘ₗ
      TensorProduct.map LinearMap.id u.lin =
        ((TensorProduct.rid R (C ⊗[R] C)).toLinearMap ∘ₗ TensorProduct.map LinearMap.id u.lin) ∘ₗ
          comul.rTensor C := by
    ext a b; simp
  have h2 : TensorProduct.map (LinearMap.id : C →ₗ[R] C) (actR u) =
      TensorProduct.map LinearMap.id ((TensorProduct.rid R C).toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id u.lin) ∘ₗ comul.lTensor C := by
    ext a b; rfl
  refine (LinearMap.congr_fun h1 (comul c)).trans ?_
  rw [h2]
  refine coassoc_right _ _ ?_ c
  ext a b d
  simp [TensorProduct.tmul_smul]

theorem comul_actL (u : Functional R C) (c : C) :
    comul (actL u c) = TensorProduct.map (actL u) LinearMap.id (comul (R := R) c) := by
  have h1 : comul (R := R) ∘ₗ (TensorProduct.lid R C).toLinearMap ∘ₗ
      TensorProduct.map u.lin LinearMap.id =
        ((TensorProduct.lid R (C ⊗[R] C)).toLinearMap ∘ₗ TensorProduct.map u.lin LinearMap.id) ∘ₗ
          comul.lTensor C := by
    ext a b; simp
  have h2 : TensorProduct.map (actL u) (LinearMap.id : C →ₗ[R] C) =
      TensorProduct.map ((TensorProduct.lid R C).toLinearMap ∘ₗ
        TensorProduct.map u.lin LinearMap.id) LinearMap.id ∘ₗ comul.rTensor C := by
    ext a b; rfl
  refine (LinearMap.congr_fun h1 (comul c)).trans ?_
  rw [h2]
  refine (coassoc_right _ _ ?_ c).symm
  ext a b d
  simp [TensorProduct.smul_tmul']

theorem map_actR_comul (u : Functional R C) (c : C) :
    TensorProduct.map (actR u) LinearMap.id (comul (R := R) c) =
      TensorProduct.map LinearMap.id (actL u) (comul (R := R) c) := by
  have h1 : TensorProduct.map (actR u) (LinearMap.id : C →ₗ[R] C) =
      TensorProduct.map ((TensorProduct.rid R C).toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id u.lin) LinearMap.id ∘ₗ comul.rTensor C := by
    ext a b; rfl
  have h2 : TensorProduct.map (LinearMap.id : C →ₗ[R] C) (actL u) =
      TensorProduct.map LinearMap.id ((TensorProduct.lid R C).toLinearMap ∘ₗ
        TensorProduct.map u.lin LinearMap.id) ∘ₗ comul.lTensor C := by
    ext a b; rfl
  rw [h1, h2]
  refine coassoc_right _ _ ?_ c
  ext a b d
  simp [TensorProduct.smul_tmul]

theorem actR_mul (u v : Functional R C) (c : C) : actR (u * v) c = actR u (actR v c) := by
  rw [actR_apply u, comul_actR, actR_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp [mul_eq_actR]

theorem actL_mul (u v : Functional R C) (c : C) : actL (u * v) c = actL v (actL u c) := by
  rw [actL_apply v, comul_actL, actL_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp [mul_eq_actL]

theorem actL_actR (u v : Functional R C) (c : C) : actL u (actR v c) = actR v (actL u c) := by
  rw [actL_apply, comul_actR, actL_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp

/-! ### Pullback along coalgebra maps -/

/-- Composition with a coalgebra map, as an algebra map of the functionals. -/
def pull (g : C →ₗc[R] D) : Functional R D →* Functional R C where
  toFun u := Convolution.of (u.lin ∘ₗ (g : C →ₗ[R] D))
  map_one' := by ext c; exact CoalgHomClass.counit_comp_apply g c
  map_mul' u v := by
    ext c
    change (u * v) (g c) = _
    rw [functional_mul_apply, functional_mul_apply, ← CoalgHomClass.map_comp_comul_apply]
    generalize (comul (R := R) c) = t
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => rfl

@[simp] theorem pull_apply (g : C →ₗc[R] D) (u : Functional R D) (c : C) :
    pull g u c = u (g c) := rfl

theorem pull_comp (g : D →ₗc[R] E) (f : C →ₗc[R] D) (u : Functional R E) :
    pull (g.comp f) u = pull f (pull g u) := rfl

theorem map_actR (g : C →ₗc[R] D) (u : Functional R D) (c : C) :
    g (actR (pull g u) c) = actR u (g c) := by
  rw [actR_apply, actR_apply, ← CoalgHomClass.map_comp_comul_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp

theorem map_actL (g : C →ₗc[R] D) (u : Functional R D) (c : C) :
    g (actL (pull g u) c) = actL u (g c) := by
  rw [actL_apply, actL_apply, ← CoalgHomClass.map_comp_comul_apply]
  generalize (comul (R := R) c) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp

/-! ### Coinner automorphisms -/

/-- The coinner automorphism `c ↦ w⁻¹(c₁) c₂ w(c₃)`. -/
noncomputable def coinner (w : (Functional R C)ˣ) : C →ₗc[R] C where
  toLinearMap := actL (w⁻¹ : (Functional R C)ˣ).1 ∘ₗ actR w.1
  counit_comp := by
    ext c
    have h : ∀ x, counit (R := R) x = (1 : Functional R C) x := fun _ => rfl
    rw [LinearMap.comp_apply, LinearMap.comp_apply, h, ← mul_eq_actL, ← mul_eq_actR, mul_one,
      Units.inv_mul, h]
  map_comp_comul := by
    ext c
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, comul_actL, comul_actR]
    have h : ∀ (f g : C →ₗ[R] C) (t : C ⊗[R] C),
        TensorProduct.map f g t = TensorProduct.map f LinearMap.id
          (TensorProduct.map LinearMap.id g t) := fun f g t => by
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.comp_id, LinearMap.id_comp]
    have h' : ∀ (f g : C →ₗ[R] C) (t : C ⊗[R] C),
        TensorProduct.map f g t = TensorProduct.map LinearMap.id g
          (TensorProduct.map f LinearMap.id t) := fun f g t => by
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.comp_id, LinearMap.id_comp]
    have h2 : (actL (w⁻¹ : (Functional R C)ˣ).1 ∘ₗ actR w.1 : C →ₗ[R] C) =
        actR w.1 ∘ₗ actL (w⁻¹ : (Functional R C)ˣ).1 := by
      ext c; exact actL_actR _ _ c
    have h3 : TensorProduct.map (actR w.1) (actL (w⁻¹ : (Functional R C)ˣ).1) (comul (R := R) c) =
        comul (R := R) c := by
      rw [h, ← map_actR_comul, ← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.comp_id]
      have : (actR w.1 ∘ₗ actR (w⁻¹ : (Functional R C)ˣ).1 : C →ₗ[R] C) = LinearMap.id := by
        ext x
        rw [LinearMap.comp_apply, ← actR_mul, Units.mul_inv, actR_one]
      rw [this, TensorProduct.map_id, LinearMap.id_apply]
    conv_lhs => rw [show TensorProduct.map (actL (w⁻¹ : (Functional R C)ˣ).1 ∘ₗ actR w.1)
      (actL (w⁻¹ : (Functional R C)ˣ).1 ∘ₗ actR w.1) = TensorProduct.map
        (actL (w⁻¹ : (Functional R C)ˣ).1) (actR w.1) ∘ₗ TensorProduct.map (actR w.1)
          (actL (w⁻¹ : (Functional R C)ˣ).1) by rw [← TensorProduct.map_comp, ← h2],
      LinearMap.comp_apply, h3, h]

theorem coinner_apply (w : (Functional R C)ˣ) (c : C) :
    coinner w c = actL (w⁻¹ : (Functional R C)ˣ).1 (actR w.1 c) := rfl

@[simp] theorem coinner_one : coinner (1 : (Functional R C)ˣ) = CoalgHom.id R C := by
  ext c
  rw [coinner_apply, inv_one, Units.val_one, actL_one, actR_one]
  rfl

theorem coinner_mul (u v : (Functional R C)ˣ) :
    coinner (u * v) = (coinner u).comp (coinner v) := by
  ext c
  change _ = coinner u (coinner v c)
  rw [coinner_apply, coinner_apply, coinner_apply, mul_inv_rev, Units.val_mul, Units.val_mul,
    actL_mul, actR_mul, actL_actR]

/-- Pullback on invertible functionals. -/
def pullUnits (g : C →ₗc[R] D) : (Functional R D)ˣ →* (Functional R C)ˣ := Units.map (pull g)

theorem pullUnits_comp (g : D →ₗc[R] E) (f : C →ₗc[R] D) (u : (Functional R E)ˣ) :
    pullUnits (g.comp f) u = pullUnits f (pullUnits g u) := Units.ext (pull_comp g f u.1)

@[simp] theorem pullUnits_id (u : (Functional R C)ˣ) : pullUnits (CoalgHom.id R C) u = u :=
  Units.ext rfl

/-- A coalgebra map intertwines coinner automorphisms. -/
theorem comp_coinner (g : C →ₗc[R] D) (w : (Functional R D)ˣ) :
    g.comp (coinner (pullUnits g w)) = (coinner w).comp g := by
  ext c
  change g (coinner _ c) = coinner w (g c)
  rw [coinner_apply, coinner_apply, ← map_actR, ← map_actL]
  rfl

/-- Pullback along a coinner automorphism is conjugation. -/
theorem pullUnits_coinner (w u : (Functional R C)ˣ) : pullUnits (coinner w) u = w⁻¹ * u * w := by
  ext c
  change u.1 (coinner w c) = _
  rw [coinner_apply, ← mul_eq_actL, ← mul_eq_actR]
  rfl

theorem pullUnits_comp_coinner (g : C →ₗc[R] D) (w : (Functional R C)ˣ) (u : (Functional R D)ˣ) :
    pullUnits (g.comp (coinner w)) u = w⁻¹ * pullUnits g u * w := by
  rw [pullUnits_comp, pullUnits_coinner]

end DualQuasiBialgebra
