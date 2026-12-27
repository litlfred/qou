import QOU.Transcendental.MathlibExt.KhesinClosed.Families.FamJn

/-!
# Families of curves that start at the points of the manifold: `speed_rev`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 speed_rev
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
lemma speed_rev {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c : ℝ → M} (hc : PiecewiseC1 I c 1) {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (rev 1 c t) (vel (rev 1 c) t) ≤ C := by
  have h1 := gauge_affine hℓ hc h (c' := rev 1 c) (α := -1) (β := 1) (by norm_num)
    (isOpen_Ioo (a := 0) (b := 1)) (fun t ht => ⟨by linarith [ht.2], by linarith [ht.1]⟩)
    fun t _ => by rw [rev]; congr 1; ring
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h1, h3] with t g1 g3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at g3
  have := g1 ⟨lt_of_le_of_ne ht.1 (Ne.symm g3.1), lt_of_le_of_ne ht.2 g3.2⟩
  simpa using this

end

end MathlibExt.KhesinClosed
