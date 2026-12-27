import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMapChart.IsVarPhase

/-!
# The winding number in the chart is Gauss's linking integral

The angle of the circle map of `η` changes along a curve in the chart by `2π` times the integral of
Gauss's density (`isVar_of_local`, `phase_along`). So for a loop in the chart the winding number is
Gauss's linking integral (`windingNo_eq_gaussInt`).

Archimedean step: T2 windingNo_eq_gaussInt linking integral as a winding number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a L : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve L γ) (hη : ClosedCurve a η)
  (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, γ s ≠ η t)
include hγ hη hd

/-- **In the chart the winding number is Gauss's linking integral.** -/
theorem windingNo_eq_gaussInt {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M E3}
    (hk : k.target = univ) {b : ℝ → M} (hb : ∀ s ∈ Icc 0 L, b s = k.symm (γ s)) :
    windingNo k a η b L = gaussInt L a γ η := by
  have h1 : IsVar (fun s => circleMap k a η (b s)) 0 L (2 * π * gaussInt L a γ η) := by
    refine (isVar_phase hγ hη hd).congr fun s hs => ?_
    have h2 : γ s ∈ k.target := by rw [hk]; exact mem_univ _
    rw [hb s hs, circleMap_of_mem (k.map_target h2), k.right_inv h2]
  have := two_pi_pos.ne'
  rw [windingNo, h1.turn_eq hγ.nonneg, mul_div_cancel_left₀ _ this]

end

end MathlibExt.KhesinClosed
