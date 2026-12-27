import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville.ExistsUniformBox

/-!
# Liouville's theorem on a closed 3-manifold: `exists_short`

One step towards `continuous_flow_manifold`; see `ManifoldLiouville.lean`.

Archimedean step: T2 exists_short
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {μ : ThreeForm I M} {ξ : Field I M} {g : ℝ → M → M}
variable [CompactSpace M]

/-- For each `t`, the time `t` is a multiple of a short time. -/
lemma exists_short (t : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ n : ℕ, 0 < n ∧ |t / n| < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (|t| / ε)
  have hn0 : (0 : ℝ) < n := (by positivity : 0 ≤ |t| / ε).trans_lt hn
  refine ⟨n, Nat.cast_pos.1 hn0, ?_⟩
  rw [abs_div, abs_of_pos hn0, div_lt_iff₀ hn0, mul_comm]
  rwa [div_lt_iff₀ hε] at hn

end

end MathlibExt.KhesinClosed
