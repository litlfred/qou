import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Channels of a fixed tensor, and the two legs of a coalgebra

Two facts over a commutative ring.

* `TensorProduct.channel_inverse`: if `v ∈ M ⊗ S` is fixed by `σ ⊗ s` and `π σ = a π`, then `s` acts by
  `a⁻¹` on `(π ⊗ 1) v`. Hence a scalar `s` cannot fix a `v` that meets both eigenvalues `q` and `-q⁻¹`
  of `σ`, unless `q + q⁻¹ = 0` (`TensorProduct.rank_one_excluded`).
* `Coalgebra.legs_commute`: `a ↦ χ(a₁) a₂` and `a ↦ a₁ ψ(a₂)` commute.
-/

set_option autoImplicit false

open TensorProduct

variable {R : Type*} [CommRing R]

namespace TensorProduct

variable {M S : Type*} [AddCommGroup M] [Module R M] [AddCommGroup S] [Module R S]

/-- If `v` is fixed by `σ ⊗ s` and `π σ = a π`, then `s` acts by `a⁻¹` on the part `(π ⊗ 1) v`. -/
theorem channel_inverse (σ π : M →ₗ[R] M) (s : S →ₗ[R] S) (a : Rˣ) (v : M ⊗[R] S)
    (hπ : π ∘ₗ σ = (a : R) • π) (hv : TensorProduct.map σ s v = v) :
    s.lTensor M (π.rTensor S v) = ((a⁻¹ : Rˣ) : R) • π.rTensor S v := by
  have h1 : π.rTensor S (TensorProduct.map σ s v) = (a : R) • s.lTensor M (π.rTensor S v) := by
    have : π.rTensor S ∘ₗ TensorProduct.map σ s = (a : R) • (s.lTensor M ∘ₗ π.rTensor S) := by
      refine TensorProduct.ext' fun m t => ?_
      have := LinearMap.congr_fun hπ m
      simp only [LinearMap.comp_apply, LinearMap.smul_apply] at this
      simp [this, smul_tmul']
    exact LinearMap.congr_fun this v
  rw [hv] at h1
  have h2 := congrArg (fun t => ((a⁻¹ : Rˣ) : R) • t) h1
  simp only [smul_smul, a.inv_mul, one_smul] at h2
  exact h2.symm

/-- **Rank one is excluded.** If `s` is a scalar and `v` meets both channels `q` and `-q⁻¹` in parts
that no non-zero scalar kills, then `q + q⁻¹ = 0`. -/
theorem rank_one_excluded (q c : Rˣ) (σ π ρ : M →ₗ[R] M) (v : M ⊗[R] S)
    (hπ : π ∘ₗ σ = (q : R) • π) (hρ : ρ ∘ₗ σ = ((-q⁻¹ : Rˣ) : R) • ρ)
    (hv : TensorProduct.map σ ((c : R) • LinearMap.id) v = v)
    (h1 : ∀ r : R, r • π.rTensor S v = 0 → r = 0) (h2 : ∀ r : R, r • ρ.rTensor S v = 0 → r = 0) :
    (q : R) + ((q⁻¹ : Rˣ) : R) = 0 := by
  have e1 := channel_inverse σ π _ q v hπ hv
  have e2 := channel_inverse σ ρ _ (-q⁻¹) v hρ hv
  rw [LinearMap.lTensor_smul, LinearMap.smul_apply, LinearMap.lTensor_id, LinearMap.id_apply,
    ← sub_eq_zero, ← sub_smul] at e1 e2
  have c1 := h1 _ e1
  have c2 := h2 _ e2
  simp only [inv_neg, inv_inv, Units.val_neg] at c2
  linear_combination c2 - c1

end TensorProduct

namespace Coalgebra

variable {A : Type*} [AddCommGroup A] [Module R A] [Coalgebra R A]

/-- `a ↦ χ(a₁) a₂`, an operator acting through the first leg. -/
noncomputable def onFirst (χ : A →ₗ[R] R) : A →ₗ[R] A :=
  (TensorProduct.lid R A).toLinearMap ∘ₗ χ.rTensor A ∘ₗ Coalgebra.comul

/-- `a ↦ a₁ ψ(a₂)`, an operator acting through the second leg. -/
noncomputable def onSecond (ψ : A →ₗ[R] R) : A →ₗ[R] A :=
  (TensorProduct.rid R A).toLinearMap ∘ₗ ψ.lTensor A ∘ₗ Coalgebra.comul

/-- **The two legs act independently.** -/
theorem legs_commute (χ ψ : A →ₗ[R] R) (a : A) :
    onFirst χ (onSecond ψ a) = onSecond ψ (onFirst χ a) := by
  let G : A ⊗[R] (A ⊗[R] A) →ₗ[R] A :=
    (TensorProduct.lid R A).toLinearMap ∘ₗ
      TensorProduct.map χ ((TensorProduct.rid R A).toLinearMap ∘ₗ ψ.lTensor A)
  have hl : ∀ t : A ⊗[R] A, onFirst χ (TensorProduct.rid R A (ψ.lTensor A t)) =
      G (TensorProduct.assoc R A A A (Coalgebra.comul.rTensor A t)) := by
    intro t
    refine TensorProduct.induction_on t (by simp) (fun x y => ?_) (fun s t hs ht => by
      simp only [map_add, hs, ht])
    have : ∀ s : A ⊗[R] A, ψ y • TensorProduct.lid R A (χ.rTensor A s) =
        G (TensorProduct.assoc R A A A (s ⊗ₜ[R] y)) := by
      intro s
      refine TensorProduct.induction_on s (by simp) (fun x z => ?_) (fun s t hs ht => by
        simp only [map_add, smul_add, add_tmul, hs, ht])
      simp [G, smul_smul, mul_comm]
    have h := this (Coalgebra.comul x)
    simpa only [onFirst, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearMap.lTensor_tmul,
      rid_tmul, map_smul, LinearMap.rTensor_tmul] using h
  have hr : ∀ t : A ⊗[R] A, onSecond ψ (TensorProduct.lid R A (χ.rTensor A t)) =
      G (Coalgebra.comul.lTensor A t) := by
    intro t
    refine TensorProduct.induction_on t (by simp) (fun x y => ?_) (fun s t hs ht => by
      simp only [map_add, hs, ht])
    simp [G, onSecond]
  have h1 := hl (Coalgebra.comul a)
  have h2 := hr (Coalgebra.comul a)
  rw [Coalgebra.coassoc_apply] at h1
  exact h1.trans h2.symm

end Coalgebra

#print axioms TensorProduct.rank_one_excluded
#print axioms Coalgebra.legs_commute
