import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.FormEq

/-!
# Charts onto `ℝ³`, and their orientation

`SmoothChart I k`: `k` is a diffeomorphism of class `C¹` from an open set of `M` onto `ℝ³`. Such a
chart has a sign `σ`: a volume form `μ` is `D(z) · det` in the coordinates, and `D` has the sign `σ`
everywhere, because `ℝ³` is connected (`SmoothChart.exists_sign`).

Archimedean step: T2 chartDensity_ne_zero continuous function without zeros on a connected space
has one sign
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {I} {k : OpenPartialHomeomorph M R3}

lemma chartDensity_ne_zero (hk : SmoothChart I k) {μ : ThreeForm I M} (hμ : ∀ x, μ x ≠ 0)
    (z : R3) : chartDensity μ k z ≠ 0 := by
  intro h0
  refine hμ (k.symm z) ?_
  ext v
  have e : v = ![v 0, v 1, v 2] := by funext i; fin_cases i <;> rfl
  rw [e, form_eq hk μ (hk.symm_mem z), hk.right_inv, h0, mul_zero]
  rfl

end MathlibExt.KhesinClosed
