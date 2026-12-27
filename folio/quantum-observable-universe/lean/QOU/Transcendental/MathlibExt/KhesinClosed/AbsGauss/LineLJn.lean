import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.LineLRev

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `lineL_jn`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 lineL_jn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- The integral along two joined curves. -/
lemma lineL_jn (hF : Homog F) (c c' : ℝ → M) :
    lineL k F (jn c c') = lineL k F c + lineL k F c' := by
  have h1 := lintegral_affine (k := k) hF c (α := 2) (β := 0) (by norm_num) (Ioo 0 1)
  have h2 := lintegral_affine (k := k) hF c' (α := 2) (β := -1) (by norm_num) (Ioo 0 1)
  have e1 : (fun t : ℝ => 2 * t + 0) ⁻¹' Ioo 0 1 = Ioo 0 (1 / 2) := by
    ext t; simp only [mem_preimage, mem_Ioo]; constructor <;> rintro ⟨h, h'⟩ <;>
      constructor <;> linarith
  have e2 : (fun t : ℝ => 2 * t + -1) ⁻¹' Ioo 0 1 = Ioo (1 / 2) 1 := by
    ext t; simp only [mem_preimage, mem_Ioo]; constructor <;> rintro ⟨h, h'⟩ <;>
      constructor <;> linarith
  rw [e1] at h1
  rw [e2] at h2
  have h3 : Ioc (0 : ℝ) 1 = Ioc 0 (1 / 2) ∪ Ioc (1 / 2) 1 :=
    (Ioc_union_Ioc_eq_Ioc (by norm_num) (by norm_num)).symm
  have h0 : ∀ c : ℝ → M, lineL k F c = ∫⁻ t in Ioo (0 : ℝ) 1,
      F (c t) (deriv (fun t => k (c t)) t) :=
    fun c => by rw [lineL, restrict_Icc_eq_Ioo]
  rw [h0 c, h0 c', ← h1, ← h2, h0, ← restrict_Ioc_eq_Ioo, h3, lintegral_union measurableSet_Ioc
    (Ioc_disjoint_Ioc_of_le le_rfl), restrict_Ioc_eq_Ioo, restrict_Ioc_eq_Ioo]
  congr 1
  · refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    have h4 : (fun t => k (jn c c' t)) =ᶠ[𝓝 t] fun t => k (c (2 * t + 0)) := by
      filter_upwards [Iio_mem_nhds ht.2] with r hr
      rw [jn_left _ _ (le_of_lt hr), add_zero]
    rw [h4.deriv_eq, jn_left _ _ ht.2.le, add_zero]
  · refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
    have h4 : ∀ r, 1 / 2 < r → jn c c' r = c' (2 * r + -1) := fun r hr => by
      rw [jn, if_neg (not_le.2 hr)]; congr 1
    have h5 : (fun t => k (jn c c' t)) =ᶠ[𝓝 t] fun t => k (c' (2 * t + -1)) := by
      filter_upwards [Ioi_mem_nhds ht.1] with r hr
      rw [h4 r hr]
    rw [h5.deriv_eq, h4 t ht.1]

end

end MathlibExt.KhesinClosed
