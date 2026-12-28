import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.VelCseg

/-!
# Cones over spread points: `speed_cseg`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 speed_cseg
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The speed of the segments of a ball of a chart is bounded in every gauge. -/
lemma speed_cseg {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (R : ℝ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ p q : R3, nrm p ≤ R → nrm q ≤ R →
      ∀ t ∈ Icc (0 : ℝ) 1, ℓ (cseg k p q t) (vel (cseg k p q) t) ≤ C := by
  obtain ⟨C, hC, h⟩ := hℓ.on_ball hk R
  refine ⟨C * (2 * |R|), by positivity, fun p q hp hq t ht => ?_⟩
  rw [vel_cseg hk]
  refine (h _ (nrm_segment_le hp hq ht) _).trans (mul_le_mul_of_nonneg_left ?_ hC)
  have h1 := nrm_add_le q (-p)
  rw [nrm_neg, ← sub_eq_add_neg] at h1
  linarith [le_abs_self R]

end

end

end MathlibExt.KhesinClosed
