import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.IsomOne

/-!
# Quotients of H³ by one Möbius map: `exists_conj_upper`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `exists_conj_upper`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- Every element of `SL₂(ℂ)` is conjugate to an upper triangular one. -/
theorem exists_conj_upper (g : SL2) : ∃ h : SL2, e10 (ent (h * g * h⁻¹)) = 0 := by
  by_cases hγ : e10 (ent g) = 0
  · exact ⟨1, by rw [one_mul, inv_one, mul_one]; exact hγ⟩
  · obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq
      ((e11 (ent g) - e00 (ent g)) ^ 2 + 4 * e10 (ent g) * e01 (ent g)) two_pos
    refine ⟨Jm * Tm (-((s - (e11 (ent g) - e00 (ent g))) / (2 * e10 (ent g)))), ?_⟩
    simp only [ent_mul, ent_inv, adj, Tm, Jm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE]
    field_simp
    linear_combination hs

end QOU.HyperbolicVolume
