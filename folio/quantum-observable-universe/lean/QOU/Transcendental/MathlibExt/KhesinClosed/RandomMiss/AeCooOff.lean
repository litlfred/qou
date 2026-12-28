import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex
import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable

/-!
# Random segments miss a curve: `ae_coo_off`

One step towards `ae_edge_miss`; see `RandomMiss.lean`.

Archimedean step: T2 the cone over a curve is a null set
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
/-- Almost no point of a chart is on a curve. -/
lemma ae_coo_off {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) : ∀ᵐ m : R3, ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm m := by
  obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff hc
  let S : Set ℝ := {t | t ∈ Icc (0 : ℝ) 1 ∧ c t ∈ k.source}
  have h1 : volume {m : R3 | ∃ t ∈ S, ∃ l : ℝ, m = 0 + l • (k (c t) - 0)} = 0 :=
    volume_cone 0 (γ := fun t => k (c t)) hC fun t ht => mdifferentiableAt_iff_differentiableAt.1
      ((hk.mdiff ht.1.2).comp t (hCd t ⟨ht.1.1, ht.2⟩))
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h1] with m hm t ht h
  refine hm ⟨t, ⟨ht, by rw [h]; exact hk.symm_mem _⟩, 1, ?_⟩
  rw [h, hk.right_inv]; simp

end

end

end MathlibExt.KhesinClosed
