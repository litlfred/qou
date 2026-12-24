/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarMeromorphic.PoleKillerNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_of`

The state integral is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_of`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem mero_of {F G H : ℂ → ℂ} {a : ℂ} (hF : AnalyticAt ℂ F a) (hG : AnalyticAt ℂ G a) (h : ∀ᶠ ζ in 𝓝[≠] a, G ζ ≠ 0 ∧ H ζ * G ζ = F ζ) : MeromorphicAt H a := by
  refine (hF.meromorphicAt.div hG.meromorphicAt).congr ?_
  filter_upwards [h] with ζ ⟨h1, h2⟩
  rw [Pi.div_apply, ← h2, mul_div_cancel_right₀ _ h1]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
