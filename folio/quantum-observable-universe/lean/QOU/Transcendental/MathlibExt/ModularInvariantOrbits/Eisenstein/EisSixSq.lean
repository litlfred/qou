import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormPow

/-!
# `G₄` and `G₆` in theta nullvalues: `eis_six_sq`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `eis_six_sq`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {k : ℕ} {f g : ℂ → ℂ}

/-- `G₆² = a E³ + b D` for constants `a`, `b`. -/
theorem eis_six_sq : ∃ a b : ℂ, ∀ τ : ℂ, 0 < τ.im →
    eis (per τ) 6 ^ 2 = a * thE τ ^ 3 + b * thD τ := by
  have h6 := (isForm_eis (k := 6) (by norm_num)).pow 2
  obtain ⟨c, hc, h1⟩ := tendsto_thE_ne
  obtain ⟨d, h2⟩ := h6.tendsto
  have h3 := h6.sub_smul (isForm_thE.pow 3) (d / c ^ 3)
  obtain ⟨b, hb⟩ := h3.eq_mul_thD (by
    have := h2.sub ((h1.pow 3).const_mul (d / c ^ 3))
    rwa [div_mul_cancel₀ _ (pow_ne_zero 3 hc), sub_self] at this)
  exact ⟨d / c ^ 3, b, fun τ h => by linear_combination hb τ h⟩

end

end MathlibExt.ModularInvariantOrbits
