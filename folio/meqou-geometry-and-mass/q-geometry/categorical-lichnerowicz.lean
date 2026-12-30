import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel

namespace QOU.CategoricalLichnerowicz

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Squaring `𝔇 = q⁻¹∇ + ħ_q ι_ξ∇` is bookkeeping:
`𝔇² = q⁻²∇² + q⁻¹ħ_q{∇, ι_ξ∇} + ħ_q²(ι_ξ∇)²`. -/
theorem dirac_sq (p h : R) (N J : A) :
    (p • N + h • J) * (p • N + h • J)
      = (p * p) • (N * N) + (p * h) • (N * J + J * N) + (h * h) • (J * J) := by
  simp only [add_mul, mul_add, smul_mul_smul_comm, smul_add]
  rw [mul_comm h p]
  abel

/-- **Categorical Lichnerowicz identity** (conditional, curvature-endomorphism
form): from the q-Weitzenböck identity `Δ = 𝔇² + C` and the identification
`C = −c(R_q)` of its curvature term with minus the Clifford image of the spinor
curvature, `Δ = 𝔇² − c(R_q)`; where `c(R_q) = 0`, `Δ = 𝔇²`. Ring-first: no
scalar `¼` is assumed, the curvature term is an element of `A`. -/
theorem categorical_lichnerowicz (Δ D C cR : A)
    (hW : Δ = D * D + C) (hC : C = -cR) :
    Δ = D * D - cR ∧ (cR = 0 → Δ = D * D) := by
  subst hW hC
  exact ⟨(sub_eq_add_neg _ _).symm, fun h => by rw [h, neg_zero, add_zero]⟩

end QOU.CategoricalLichnerowicz
