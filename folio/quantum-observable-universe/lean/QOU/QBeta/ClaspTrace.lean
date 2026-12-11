import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring

/-!
# The clasp identity behind the eigenphase `α = (z − 1)h/2`

Algebraic half of bean `qou-pdix` (owner's plan of 2026-11-29, rank 2), over any commutative
ring. From `σ² = hσ + 1`, `τ 1 = 1` and `τ σ = z`: `τ(σ²) = 1 + hz`, so
`(τ(σ²) − (1 + h))/2 = (z − 1)h/2`, and `τ(σ² − σ + σ⁻¹) = 1 + (z − 1)h` with `σ⁻¹ = σ − h`.
These rewrite `α`; they do not produce a matrix with spectrum `{e^{±iα}}`. The no-go for such a
matrix is `QOU.Transcendental.QBeta.EigenphaseAlgebraicNoGo`.
-/

namespace QOU.QBeta.EigenphaseNoGo

section Clasp

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `τ(σ²) = 1 + h z`. -/
theorem clasp_trace (τ : A →ₗ[R] R) (σ : A) (h z : R)
    (hq : σ * σ = h • σ + 1) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (σ * σ) = 1 + h * z := by
  rw [hq, map_add, map_smul, hs, h1, smul_eq_mul, add_comm]

/-- `τ(σ²) − (1 + h) = (z − 1) h`: twice the eigenphase is the clasp's Markov defect from `z = 1`. -/
theorem clasp_half_defect (τ : A →ₗ[R] R) (σ : A) (h z : R)
    (hq : σ * σ = h • σ + 1) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (σ * σ) - (1 + h) = (z - 1) * h := by
  rw [clasp_trace τ σ h z hq h1 hs]; ring

/-- `τ(σ² − σ + σ⁻¹) = 1 + (z − 1)h`, with `σ⁻¹ = σ − h`. -/
theorem clasp_combination (τ : A →ₗ[R] R) (σ : A) (h z : R)
    (hq : σ * σ = h • σ + 1) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (σ * σ - σ + (σ - h • 1)) = 1 + (z - 1) * h := by
  rw [map_add, map_sub, map_sub, map_smul, clasp_trace τ σ h z hq h1 hs, hs, h1, smul_eq_mul]
  ring

end Clasp

end QOU.QBeta.EigenphaseNoGo
