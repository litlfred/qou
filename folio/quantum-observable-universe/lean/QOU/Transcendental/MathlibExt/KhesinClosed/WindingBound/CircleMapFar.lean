import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.CircleMapAlong

/-!
# A bound for the winding number: `circleMap_far`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 circleMap_far
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

omit [T2Space M] [ChartedSpace H M] in
/-- Off the ball of radius `R` of the chart, the circle map of the curve has a positive real part.
-/
lemma circleMap_far {k : OpenPartialHomeomorph M R3} {η : ℝ → R3} (hη : ClosedCurve 1 η) {ρ B R : ℝ}
    (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) (hB0 : 0 ≤ B)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B) (hR : ρ + B < R) {x : M}
    (hx : x ∈ k.source → R ≤ nrm (k x)) : 0 < (circleMap k 1 η x : ℂ).re := by
  by_cases hxs : x ∈ k.source
  · obtain ⟨c, hc, h1⟩ := phase_far hη hB0 hρ hB (x := k x) (by linarith [hx hxs])
    rw [circleMap_of_mem hxs, h1, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
    have h2 : |c| ≤ 1 := hc.trans (by
      rw [mul_one]; exact div_le_one_of_le₀ (by linarith [hx hxs]) (by linarith [hx hxs]))
    have := Real.pi_gt_three
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [(abs_le.1 h2).1], by linarith [(abs_le.1 h2).2]⟩
  · rw [circleMap_of_notMem hxs]; simp

end

end MathlibExt.KhesinClosed
