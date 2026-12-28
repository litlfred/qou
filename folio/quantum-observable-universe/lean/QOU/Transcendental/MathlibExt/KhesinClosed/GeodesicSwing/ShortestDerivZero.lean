import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.TurnJZero

/-!
# A shortest geodesic turns around a point by a bounded angle: `Shortest.deriv_zero`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 Shortest.deriv_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

omit [IsManifold I ∞ M] [T2Space M] in
/-- A shortest curve of length zero has no velocity. -/
lemma Shortest.deriv_zero (hG : IsMetric G) {c : ℝ → M} {x y : M} (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) (hL : (curveLength G c).toReal = 0) :
    ∀ᵐ t : ℝ, t ∈ Icc a b → deriv (fun t => k (c t)) t = 0 := by
  have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
  filter_upwards [h.energy hk h0 h1 hs hG, ha] with t h2 h3 ht
  have h4 := h2 ⟨lt_of_le_of_ne ht.1 h3.symm, ht.2⟩
  rw [hL, zero_pow two_ne_zero] at h4
  by_contra h5
  exact (chartMetric_pos hG hk _ _ h5).ne' h4

end

end MathlibExt.KhesinClosed
