import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.ChartSpeed

/-!
# The mean linking number of a family of loops with a fixed loop: `exists_chart_speed`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 exists_chart_speed
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
/-- The chart speed of a single curve is bounded. -/
lemma exists_chart_speed {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) (hs : ∀ t ∈ Icc (0 : ℝ) 1, c t ∈ k.source) :
    ∃ E : ℝ, 0 ≤ E ∧ ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (c t)) t) ≤ E := by
  have h1 := preg_of_piecewise hc 0 1 le_rfl one_pos le_rfl
  have h2 : piece c 0 1 = c := funext fun s => by simp [piece]
  rw [h2] at h1
  obtain ⟨-, S, hS, B, hB⟩ := h1 k hk hs
  have h3 : ∀ᵐ t : ℝ, t ∉ insert (0 : ℝ) (insert 1 S) :=
    measure_eq_zero_iff_ae_notMem.1 (((hS.insert _).insert _).measure_zero _)
  refine ⟨max 0 (3 * B), le_max_left _ _, ?_⟩
  filter_upwards [h3] with t h4 ht
  simp only [mem_insert_iff, not_or] at h4
  refine ((nrm_le _).trans ?_).trans (le_max_right _ _)
  exact mul_le_mul_of_nonneg_left (hB t ⟨⟨lt_of_le_of_ne ht.1 (Ne.symm h4.1),
    lt_of_le_of_ne ht.2 h4.2.1⟩, h4.2.2⟩).2 (by norm_num)

end

end MathlibExt.KhesinClosed
