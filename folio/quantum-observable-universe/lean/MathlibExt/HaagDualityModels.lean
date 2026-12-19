import MathlibExt.HaagDualityRestriction
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Haag duality holds in the standard models

Follow-up to `MathlibExt/HaagDualityRestriction.lean` (attack E2, litlfred/qou PR #14220,
issue #14213). That file derives presheaf restriction from the axiom `HaagDual X Y`. This file
checks that the axiom is satisfiable and not degenerate: it holds for every pair of objects in two
standard monoidal categories.

* `haagDual_types` — sets (`Type u`, cartesian product), every `X, Y`. Only the constant maps
  of `Y` are used.
* `commutant_lTensor_eq_rTensor` — vector spaces over a field, every `V, W`, no finiteness: a
  linear map on `V ⊗ W` commuting with all `1 ⊗ g` is `f ⊗ 1`. Only the rank-one maps
  `g = φ₀(·) • w` are used. This is the tensor-factor case of the double commutant theorem
  (`End V ⊗ 1 = (1 ⊗ End W)′`).
* `haagDual_moduleCat` — the same statement as `HaagDual` in `ModuleCat K`.

Both categories are symmetric, so these models test satisfiability, not the braided case.
No measured value enters.
-/

namespace MathlibExt.HaagDualityModels

open CategoryTheory MonoidalCategory TensorProduct
open MathlibExt.HaagDualityRestriction

universe u

/-! ## Sets -/

/-- Haag duality holds in `Type u` for every region and complement. -/
theorem haagDual_types (X Y : Type u) : HaagDual X Y := by
  intro F hF
  by_cases hY : Nonempty Y
  · obtain ⟨y₀⟩ := hY
    refine ⟨fun x => (F (x, y₀)).1, ?_⟩
    funext p
    obtain ⟨x, y⟩ := p
    have h := congrFun (hF (fun _ => y)) (x, y₀)
    simp only [types_comp_apply, whiskerLeft_apply] at h
    rw [whiskerRight_apply]
    exact h.symm
  · refine ⟨𝟙 X, ?_⟩
    funext p
    exact (hY ⟨p.2⟩).elim

/-! ## Vector spaces -/

section Linear

variable {K : Type u} {V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- The rank-one map `φ(·) • w` acts on `V ⊗ W` by contracting with `φ` and tensoring with `w`. -/
theorem lTensor_smulRight (φ : Module.Dual K W) (w : W) (t : V ⊗[K] W) :
    (φ.smulRight w).lTensor V t = TensorProduct.rid K V (φ.lTensor V t) ⊗ₜ w := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul v x => simp [smul_tmul]
  | add s t hs ht => simp [hs, ht, add_tmul]

/-- Double commutant for a tensor factor: a linear map on `V ⊗ W` that commutes with every
`1 ⊗ g` is `f ⊗ 1`. -/
theorem commutant_lTensor_eq_rTensor (F : V ⊗[K] W →ₗ[K] V ⊗[K] W)
    (hF : ∀ g : W →ₗ[K] W, F ∘ₗ g.lTensor V = g.lTensor V ∘ₗ F) :
    ∃ f : V →ₗ[K] V, F = f.rTensor W := by
  by_cases hW : ∃ w₀ : W, w₀ ≠ 0
  · obtain ⟨w₀, hw₀⟩ := hW
    obtain ⟨φ₀, hφ₀⟩ : ∃ φ : Module.Dual K W, φ w₀ ≠ 0 := by
      by_contra h
      push_neg at h
      exact hw₀ ((Module.forall_dual_apply_eq_zero_iff K w₀).mp h)
    set φ := (φ₀ w₀)⁻¹ • φ₀ with hφdef
    have hφ : φ w₀ = 1 := by simp [hφdef, hφ₀]
    let f : V →ₗ[K] V :=
      (TensorProduct.rid K V).toLinearMap ∘ₗ φ.lTensor V ∘ₗ F ∘ₗ (TensorProduct.mk K V W).flip w₀
    refine ⟨f, TensorProduct.ext' fun v w => ?_⟩
    have hw : (φ.smulRight w) w₀ = w := by simp [hφ]
    have key := LinearMap.congr_fun (hF (φ.smulRight w)) (v ⊗ₜ w₀)
    simp only [LinearMap.comp_apply, LinearMap.lTensor_tmul, hw] at key
    rw [key, lTensor_smulRight]
    simp [f]
  · push_neg at hW
    refine ⟨0, ?_⟩
    have hsub : Subsingleton (V ⊗[K] W) := by
      refine ⟨fun a b => ?_⟩
      have h0 : ∀ t : V ⊗[K] W, t = 0 := by
        intro t
        induction t using TensorProduct.induction_on with
        | zero => rfl
        | tmul v x => rw [hW x, tmul_zero]
        | add s t hs ht => rw [hs, ht, add_zero]
      rw [h0 a, h0 b]
    ext v x
    exact Subsingleton.elim _ _

/-- Haag duality holds in `ModuleCat K` for every region and complement. -/
theorem haagDual_moduleCat (V W : ModuleCat.{u} K) : HaagDual V W := by
  intro F hF
  obtain ⟨f, hf⟩ := commutant_lTensor_eq_rTensor (V := V) (W := W) F.hom (fun g => by
    have := hF (ModuleCat.ofHom g)
    have h2 := congrArg ModuleCat.Hom.hom this
    simpa [ModuleCat.hom_whiskerLeft, eq_comm] using h2)
  refine ⟨ModuleCat.ofHom f, ?_⟩
  ext1
  rw [ModuleCat.hom_whiskerRight]
  exact hf

end Linear

end MathlibExt.HaagDualityModels
