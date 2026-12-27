import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMapChart.PhaseAlong

/-!
# The winding number in the chart is Gauss's linking integral: `isVar_phase`

One step towards `windingNo_eq_gaussInt`; see `CircleMapChart.lean`.

Archimedean step: T2 isVar_phase
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a L : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve L γ) (hη : ClosedCurve a η)
  (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, γ s ≠ η t)
include hγ hη hd

lemma isVar_phase : IsVar (fun s => phase a η (γ s)) 0 L (2 * π * gaussInt L a γ η) := by
  obtain ⟨h1, h2⟩ := lineDens_data hγ hη hd
  rw [h2, ← intervalIntegral.integral_const_mul]
  exact isVar_of_local hγ.nonneg (h1.const_mul _) fun s hs => phase_along hγ hη hd hs

end

end MathlibExt.KhesinClosed
