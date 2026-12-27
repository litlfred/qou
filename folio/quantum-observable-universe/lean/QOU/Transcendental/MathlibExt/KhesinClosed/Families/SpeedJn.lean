import QOU.Transcendental.MathlibExt.KhesinClosed.Families.GaugeAffine

/-!
# Families of curves that start at the points of the manifold: `speed_jn`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 speed_jn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}

omit [MeasurableSpace M] in
lemma speed_jn {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c c' : ℝ → M} (hc : PiecewiseC1 I c 1)
    (hc' : PiecewiseC1 I c' 1) {C D : ℝ} (hC : 0 ≤ C) (hD : 0 ≤ D)
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C)
    (h' : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c' t) (vel c' t) ≤ D) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (jn c c' t) (vel (jn c c') t) ≤ 2 * (C + D) := by
  have h1 := gauge_affine hℓ hc h (c' := jn c c') (α := 2) (β := 0) two_ne_zero
    (isOpen_Ioo (a := 0) (b := 1 / 2)) (fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    fun t ht => by rw [jn_left _ _ ht.2.le, add_zero]
  have h2 := gauge_affine hℓ hc' h' (c' := jn c c') (α := 2) (β := -1) two_ne_zero
    (isOpen_Ioo (a := 1 / 2) (b := 1)) (fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    fun t ht => by rw [jn, if_neg (not_le.2 ht.1)]; congr 1
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1 / 2, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 ((((countable_singleton 1).insert _).insert _).measure_zero _)
  filter_upwards [h1, h2, h3] with t g1 g2 g3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at g3
  have t0 : 0 < t := lt_of_le_of_ne ht.1 (Ne.symm g3.1)
  have t1 : t < 1 := lt_of_le_of_ne ht.2 g3.2.2
  rw [abs_two] at g1 g2
  rcases lt_or_gt_of_ne g3.2.1 with h | h
  · linarith [g1 ⟨t0, h⟩]
  · linarith [g2 ⟨h, t1⟩]

end

end MathlibExt.KhesinClosed
