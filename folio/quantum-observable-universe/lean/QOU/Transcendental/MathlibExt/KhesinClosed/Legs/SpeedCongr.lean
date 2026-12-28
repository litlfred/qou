import QOU.Transcendental.MathlibExt.KhesinClosed.Legs.PiecewiseC1Congr

/-!
# Paths from all points into an open set: `speed_congr`

One step towards `exists_legs`; see `Legs.lean`.

Archimedean step: T1 speed_congr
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

lemma speed_congr (ℓ : Gauge I M) {c c' : ℝ → M} {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C)
    (he : ∀ t ∈ Icc (0 : ℝ) 1, c' t = c t) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c' t) (vel c' t) ≤ C := by
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h, h3] with t g1 g3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at g3
  refine (gauge_vel_congr ℓ ?_).trans_le (g1 ht)
  filter_upwards [Icc_mem_nhds (lt_of_le_of_ne ht.1 (Ne.symm g3.1)) (lt_of_le_of_ne ht.2 g3.2)]
    with r hr using he r hr

end

end

end MathlibExt.KhesinClosed
