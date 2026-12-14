import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Invertible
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

/-- **Categorical Lichnerowicz identity** (conditional, as stated): from the
q-Weitzenböck identity `Δ = 𝔇² + C` and the cross-term identification
`C = ¼ Sc_q` on the instanton saddle, `Δ = 𝔇² + ¼ Sc_q`; with `Sc_q = 0`, `Δ = 𝔇²`. -/
theorem categorical_lichnerowicz [Invertible (4 : R)] (Δ D C Sc : A)
    (hW : Δ = D * D + C) (hC : C = (⅟4 : R) • Sc) :
    Δ = D * D + (⅟4 : R) • Sc ∧ (Sc = 0 → Δ = D * D) := by
  subst hW hC
  exact ⟨rfl, fun h => by rw [h, smul_zero, add_zero]⟩

end QOU.CategoricalLichnerowicz
