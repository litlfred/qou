import Mathlib.Algebra.Algebra.Basic

/-!
# Traces of the slot projectors

Algebraic half of bean `qou-brng` (owner's plan of 2026-11-29, rank 4), over any commutative
ring. With `P₊ = k (σ + q⁻¹)` and `P₋ = k (q − σ)` (`k = (q + q⁻¹)⁻¹` passed as a ring element),
`τ(P₊) = k (z + q⁻¹)` and `τ(P₋) = k (q − z)`. The ordering `τ(P₋) < τ(P₊)` and its reading as
binding are in `QOU.Transcendental.Nuclear.ProjectorBridgeOrdering`.
-/

namespace QOU.Nuclear.ProjectorBridge

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `τ(P₊)` for `P₊ = k (σ + q⁻¹)`, `k = (q + q⁻¹)⁻¹` passed as a ring element. -/
theorem tau_Pplus (τ : A →ₗ[R] R) (σ : A) (k qi z : R) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (k • (σ + qi • (1 : A))) = k * (z + qi) := by
  rw [map_smul, map_add, map_smul, hs, h1, smul_eq_mul, smul_eq_mul, mul_one]

/-- `τ(P₋)` for `P₋ = k (q − σ)`. -/
theorem tau_Pminus (τ : A →ₗ[R] R) (σ : A) (k q z : R) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (k • (q • (1 : A) - σ)) = k * (q - z) := by
  rw [map_smul, map_sub, map_smul, hs, h1, smul_eq_mul, smul_eq_mul, mul_one]

end Algebra

end QOU.Nuclear.ProjectorBridge
