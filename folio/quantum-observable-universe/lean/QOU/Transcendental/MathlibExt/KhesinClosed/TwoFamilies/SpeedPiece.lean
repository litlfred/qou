import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.OffFamPiece

/-!
# The mean linking number of two families of loops: `speed_piece`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 speed_piece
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

omit [MeasurableSpace M] in
lemma speed_piece {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c : ℝ → M} (hc : PiecewiseC1 I c 1) {C : ℝ}
    (hC : 0 ≤ C) (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C) {u v : ℝ} (hu : 0 ≤ u)
    (huv : u < v) (hv : v ≤ 1) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (piece c u v t) (vel (piece c u v) t) ≤ C := by
  have h1 := gauge_affine hℓ hc h (c' := piece c u v) (α := v - u) (β := u) (sub_pos.2 huv).ne'
    (isOpen_Ioo (a := 0) (b := 1)) (fun t ht => by
      have := piece_mem huv.le (Ioo_subset_Icc_self ht)
      rw [mul_comm, add_comm]
      exact ⟨hu.trans this.1, this.2.trans hv⟩) fun t _ => by
        change c (u + t * (v - u)) = _
        rw [mul_comm, add_comm]
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h1, h3] with t h1 h3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at h3
  refine (h1 ⟨lt_of_le_of_ne ht.1 (Ne.symm h3.1), lt_of_le_of_ne ht.2 h3.2⟩).trans ?_
  rw [abs_of_pos (sub_pos.2 huv)]
  exact mul_le_of_le_one_left hC (by linarith)

end

end MathlibExt.KhesinClosed
