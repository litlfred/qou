import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# The antipode from an integral and a Frobenius form, for every Hopf algebra

Collins–Duncan (arXiv:1905.00797), after Larson–Sweedler and Radford.  Let `H` be a Hopf algebra
over a commutative ring, `Λ ∈ H` a **left integral** (`y Λ = ε(y) Λ` for all `y`), and `λ : H → R`
linear with `∑ Λ₍₁₎ λ(Λ₍₂₎) = 1`.  Then for every `a`

  `S(a) = ∑ Λ₍₁₎ λ(a Λ₍₂₎)`   (`antipode_eq_integral_formula`),

so the antipode is the composite of the Frobenius data `(λ, Λ)`.  The key step is
`antipode_tmul_one_mul_comul_integral`: `(S(a) ⊗ 1) Δ(Λ) = (1 ⊗ a) Δ(Λ)`.

No finite-dimensionality and no field are assumed: the formula holds whenever such `(Λ, λ)`
exist.  For a finite-dimensional Hopf algebra over a field (for example the small quantum group
`u_q(𝔰𝔩₂)` at a root of unity) Larson–Sweedler supply them.  Sweedler's `H₄` is the worked case
`QOU.LiftingDescent.Sweedler.antipode_eq_frobenius`.

No `sorry`; no empirical input.
-/

namespace QOU.Core.RadfordAntipode

open TensorProduct

variable {R H : Type*} [CommRing R] [Ring H] [HopfAlgebra R H]

local notation "Δ" => CoalgebraStruct.comul (R := R) (A := H)
local notation "ε" => CoalgebraStruct.counit (R := R) (A := H)
local notation "S" => HopfAlgebraStruct.antipode R (A := H)

/-- `π(u ⊗ v) = λ(v) u`. -/
def piLam (lam : H →ₗ[R] R) : H ⊗[R] H →ₗ[R] H :=
  (TensorProduct.rid R H).toLinearMap ∘ₗ lam.lTensor H

@[simp] lemma piLam_tmul (lam : H →ₗ[R] R) (u v : H) : piLam lam (u ⊗ₜ v) = lam v • u := by
  simp [piLam]

lemma piLam_left_mul (lam : H →ₗ[R] R) (x : H) (t : H ⊗[R] H) :
    piLam lam ((x ⊗ₜ (1 : H)) * t) = x * piLam lam t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul u v => simp [Algebra.TensorProduct.tmul_mul_tmul, mul_smul_comm]
  | add a b ha hb => rw [mul_add, map_add, ha, hb, map_add, mul_add]

/-- `Φ(x ⊗ (y ⊗ z)) = S(x) y ⊗ z`. -/
def Phi : H ⊗[R] (H ⊗[R] H) →ₗ[R] H ⊗[R] H :=
  ((LinearMap.mul' R H ∘ₗ (S).rTensor H).rTensor H) ∘ₗ
    (TensorProduct.assoc R H H H).symm.toLinearMap

@[simp] lemma Phi_tmul (x y z : H) : Phi (R := R) (x ⊗ₜ (y ⊗ₜ z)) = (S x * y) ⊗ₜ z := by
  simp [Phi]

/-- `∑ S(a₁) a₂ ⊗ a₃ = 1 ⊗ a`. -/
lemma Phi_comul_comul (a : H) : Phi (R := R) ((Δ).lTensor H (Δ a)) = (1 : H) ⊗ₜ a := by
  rw [← Coalgebra.coassoc_apply, Phi, LinearMap.comp_apply, LinearEquiv.coe_coe,
    LinearEquiv.symm_apply_apply, ← LinearMap.comp_apply (LinearMap.rTensor H _),
    ← LinearMap.rTensor_comp, LinearMap.comp_assoc]
  have : (LinearMap.mul' R H ∘ₗ (S).rTensor H ∘ₗ Δ) =
      Algebra.linearMap R H ∘ₗ ε := by
    ext b; simp [HopfAlgebra.mul_antipode_rTensor_comul_apply]
  rw [this, LinearMap.rTensor_comp, LinearMap.comp_apply, Coalgebra.rTensor_counit_comul]
  simp

variable {Λ : H} (hΛ : ∀ y : H, y * Λ = CoalgebraStruct.counit (R := R) y • Λ)
include hΛ

/-- **Key identity**: `(S(a) ⊗ 1) Δ(Λ) = (1 ⊗ a) Δ(Λ)` for a left integral `Λ`. -/
theorem antipode_tmul_one_mul_comul_integral (a : H) :
    (S a ⊗ₜ (1 : H)) * Δ Λ = ((1 : H) ⊗ₜ a) * Δ Λ := by
  -- `Ψ(x ⊗ w) = (S x ⊗ 1) * w * ΔΛ`
  let Ψ : H ⊗[R] (H ⊗[R] H) →ₗ[R] H ⊗[R] H :=
    LinearMap.mulRight R (Δ Λ) ∘ₗ Phi (R := R)
  have hΨ : ∀ x w, Ψ (x ⊗ₜ w) = (S x ⊗ₜ (1 : H)) * w * Δ Λ := by
    intro x w
    induction w using TensorProduct.induction_on with
    | zero => simp [Ψ]
    | tmul y z => simp [Ψ, Algebra.TensorProduct.tmul_mul_tmul]
    | add u v hu hv => simp only [tmul_add, map_add, hu, hv, mul_add, add_mul]
  have h1 : Ψ ((Δ).lTensor H (Δ a)) = ((1 : H) ⊗ₜ a) * Δ Λ := by
    simp only [Ψ, LinearMap.comp_apply, Phi_comul_comul, LinearMap.mulRight_apply]
  have h2 : Ψ ((Δ).lTensor H (Δ a)) = (S a ⊗ₜ (1 : H)) * Δ Λ := by
    -- `Ψ(x ⊗ Δ y) = ε(y) (S x ⊗ 1) ΔΛ`
    have hstep : Ψ ∘ₗ (Δ).lTensor H =
        (LinearMap.mulRight R (Δ Λ) ∘ₗ (TensorProduct.mk R H H).flip 1 ∘ₗ S) ∘ₗ
          (TensorProduct.rid R H).toLinearMap ∘ₗ (ε).lTensor H := by
      apply TensorProduct.ext'
      intro x y
      simp only [LinearMap.comp_apply, LinearMap.lTensor_tmul, hΨ, LinearEquiv.coe_coe,
        TensorProduct.rid_tmul, LinearMap.mulRight_apply, LinearMap.flip_apply,
        TensorProduct.mk_apply, map_smul, smul_tmul', smul_mul_assoc]
      rw [mul_assoc, ← Bialgebra.comul_mul, hΛ, map_smul, mul_smul_comm]
    rw [show Ψ ((Δ).lTensor H (Δ a)) = (Ψ ∘ₗ (Δ).lTensor H) (Δ a) from rfl, hstep]
    simp [Coalgebra.lTensor_counit_comul]
  rw [← h1, h2]

/-- **The antipode is the Frobenius composite**: `S(a) = ∑ Λ₍₁₎ λ(a Λ₍₂₎)`. -/
theorem antipode_eq_integral_formula (lam : H →ₗ[R] R) (hlam : piLam lam (Δ Λ) = 1) (a : H) :
    S a = piLam lam (((1 : H) ⊗ₜ a) * Δ Λ) := by
  rw [← antipode_tmul_one_mul_comul_integral hΛ, piLam_left_mul, hlam, mul_one]

end QOU.Core.RadfordAntipode
