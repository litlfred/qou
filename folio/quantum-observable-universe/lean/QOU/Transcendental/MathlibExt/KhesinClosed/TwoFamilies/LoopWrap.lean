import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.WrapSelf

/-!
# The mean linking number of two families of loops: `loop_wrap`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 loop_wrap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
lemma loop_wrap {K : ℕ} (hK : 0 < K) {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1) {c : ℝ → M}
    (hc : c 1 = c 0) {j : ℕ} (hj : j ≤ K) : c (t (wrap K hK j)) = c (t j) := by
  rcases Nat.lt_or_eq_of_le hj with h | rfl
  · rw [wrap_of_lt hK h]
  · rw [wrap, dif_neg (lt_irrefl _), t0, tK, hc]

end

end MathlibExt.KhesinClosed
