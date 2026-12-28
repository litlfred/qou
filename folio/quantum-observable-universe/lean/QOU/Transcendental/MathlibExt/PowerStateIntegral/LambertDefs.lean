import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs

/-!
# `PowerStateIntegral`: two Lambert series, definitions

`L₁ = ∑ qʲ/(1 − qʲ)` and `L₂ = ∑ qʲ/(1 − qʲ)²`. The Eisenstein series of weight two is `1 − 24 L₂`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

noncomputable section

/-- `∑_{j ≥ 1} qʲ/(1 − qʲ)`. -/
def lamOneInf (q : ℂ) : ℂ := ∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1))

/-- `∑_{j ≥ 1} qʲ/(1 − qʲ)²`. -/
def lamTwoInf (q : ℂ) : ℂ := ∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1)) ^ 2

end

end Complex.Faddeev
