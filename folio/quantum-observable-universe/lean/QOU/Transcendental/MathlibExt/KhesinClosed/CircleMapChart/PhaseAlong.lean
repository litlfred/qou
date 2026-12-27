import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMapChart.IsVarOfLocal

/-!
# The winding number in the chart is Gauss's linking integral: `phase_along`

One step towards `windingNo_eq_gaussInt`; see `CircleMapChart.lean`.

Archimedean step: T2 phase_along
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a L : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve L γ) (hη : ClosedCurve a η)
  (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, γ s ≠ η t)
include hγ hη hd

/-- The angle of the circle map along a curve in `ℝ³`. -/
lemma phase_along {s : ℝ} (hs : s ∈ Icc 0 L) : ∀ᶠ t in 𝓝[Icc 0 L] s,
    phase a η (γ t) = phase a η (γ s) * Circle.exp (∫ u in s..t, 2 * π * lineDens a γ η u) := by
  obtain ⟨N, hN, hV⟩ := hη.exists_dir' (hd s hs)
  filter_upwards [cpot_along hγ hη hd hN hs hV] with t ht
  rw [phase_eq hη hN ht.1, phase_eq hη hN hV, ← Circle.exp_add,
    intervalIntegral.integral_const_mul]
  congr 1
  linarith [ht.2]

end

end MathlibExt.KhesinClosed
