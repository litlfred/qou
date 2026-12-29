import MathlibExt.HaagDualityRestriction
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FreeModule.Basic

/-!
# Haag duality holds in the standard models

Follow-up to `MathlibExt/HaagDualityRestriction.lean` (attack E2, litlfred/qou PR #14220,
issue #14213). That file derives presheaf restriction from the axiom `HaagDual X Y`. This file
checks that the axiom is satisfiable and not degenerate: it holds for every pair of objects in two
standard monoidal categories.

* `haagDual_types` — sets (`Type u`, cartesian product), every `X, Y`. Only the constant maps
  of `Y` are used.
* `commutant_lTensor_eq_rTensor_of_dual_pair` — modules over any commutative ring `R`, whenever
  `W` admits a dual pair `(w₀, φ)` with `φ w₀ = 1`: a linear map on `V ⊗ W` commuting with all
  `1 ⊗ g` is `f ⊗ 1`. Only the rank-one maps `g = φ(·) • w` are used.
* `commutant_lTensor_eq_rTensor` — free modules over any commutative ring `R` (in particular
  every vector space over a field, with no finiteness assumption): tensor-factor double commutant
  (`End V ⊗ 1 = (1 ⊗ End W)′`).
* `haagDual_moduleCat` — the same statement as `HaagDual` in `ModuleCat R` for any free `W`.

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
    refine ⟨TypeCat.ofHom fun x => (F (x, y₀)).1, ?_⟩
    ext p
    all_goals
      obtain ⟨x, y⟩ := p
      have h := ConcreteCategory.congr_hom (hF (TypeCat.ofHom fun (_ : Y) => y)) (show X ⊗ Y from (x, y₀))
      simp only [types_comp_apply, whiskerLeft_apply] at h
      first | exact (congrArg (fun z : X × Y => z.1) h).symm | exact (congrArg (fun z : X × Y => z.2) h).symm
  · refine ⟨𝟙 X, ?_⟩
    ext p <;> exact (hY ⟨(show X × Y from p).2⟩).elim

/-! ## Free modules over a commutative ring -/

section Linear

variable {R : Type u} {V W : Type*} [CommRing R] [AddCommGroup V] [Module R V]
  [AddCommGroup W] [Module R W]

/-- The rank-one map `φ(·) • w` acts on `V ⊗ W` by contracting with `φ` and tensoring with `w`. -/
theorem lTensor_smulRight (φ : Module.Dual R W) (w : W) (t : V ⊗[R] W) :
    (φ.smulRight w).lTensor V t = TensorProduct.rid R V (φ.lTensor V t) ⊗ₜ w := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul v x => simp [smul_tmul]
  | add s t hs ht => simp [hs, ht, add_tmul]

/-- Double commutant for a tensor factor over any commutative ring `R`, given a split dual pair
`(w₀, φ)` on `W` with `φ w₀ = 1`. -/
theorem commutant_lTensor_eq_rTensor_of_dual_pair (w₀ : W) (φ : Module.Dual R W) (hφ : φ w₀ = 1)
    (F : V ⊗[R] W →ₗ[R] V ⊗[R] W)
    (hF : ∀ g : W →ₗ[R] W, F ∘ₗ g.lTensor V = g.lTensor V ∘ₗ F) :
    ∃ f : V →ₗ[R] V, F = f.rTensor W := by
  let f : V →ₗ[R] V :=
    (TensorProduct.rid R V).toLinearMap ∘ₗ φ.lTensor V ∘ₗ F ∘ₗ (TensorProduct.mk R V W).flip w₀
  refine ⟨f, TensorProduct.ext' fun v w => ?_⟩
  have hw : (φ.smulRight w) w₀ = w := by simp [hφ]
  have key := LinearMap.congr_fun (hF (φ.smulRight w)) (v ⊗ₜ w₀)
  simp only [LinearMap.comp_apply, LinearMap.lTensor_tmul, hw] at key
  rw [key, lTensor_smulRight]
  simp [f]

/-- Double commutant for a tensor factor over any commutative ring `R` when `W` is free (in
particular, every vector space over a field, with no finiteness assumption): a linear map on
`V ⊗ W` that commutes with every `1 ⊗ g` is `f ⊗ 1`. -/
theorem commutant_lTensor_eq_rTensor [Module.Free R W] (F : V ⊗[R] W →ₗ[R] V ⊗[R] W)
    (hF : ∀ g : W →ₗ[R] W, F ∘ₗ g.lTensor V = g.lTensor V ∘ₗ F) :
    ∃ f : V →ₗ[R] V, F = f.rTensor W := by
  let b := Module.Free.chooseBasis R W
  by_cases hI : Nonempty (Module.Free.ChooseBasisIndex R W)
  · obtain ⟨i₀⟩ := hI
    exact commutant_lTensor_eq_rTensor_of_dual_pair (b i₀) (b.coord i₀)
      (by simp [Module.Basis.coord_apply]) F hF
  · refine ⟨0, ?_⟩
    have hW : ∀ x : W, x = 0 := by
      intro x
      apply b.repr.injective
      ext i
      exact (hI ⟨i⟩).elim
    have hsub : Subsingleton (V ⊗[R] W) := by
      refine ⟨fun a b => ?_⟩
      have h0 : ∀ t : V ⊗[R] W, t = 0 := by
        intro t
        induction t using TensorProduct.induction_on with
        | zero => rfl
        | tmul v x => rw [hW x, tmul_zero]
        | add s t hs ht => rw [hs, ht, add_zero]
      rw [h0 a, h0 b]
    ext v x
    exact Subsingleton.elim _ _

/-- Haag duality holds in `ModuleCat R` for every region `V` and every free complement `W`
(in particular for all vector spaces over a field). -/
theorem haagDual_moduleCat (V W : ModuleCat.{u} R) [Module.Free R W] : HaagDual V W := by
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
