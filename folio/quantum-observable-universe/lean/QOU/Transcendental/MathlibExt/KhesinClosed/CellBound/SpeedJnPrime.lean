import QOU.Transcendental.MathlibExt.KhesinClosed.CellBound.SpeedRevPrime

/-!
# The linking number with a small cell: `speed_jn'`

One step towards `link_cell_le`; see `CellBound.lean`.

Archimedean step: T1 speed_jn'
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma speed_jn' {f g : ℝ → R3} {E : ℝ} (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv f t) ≤ E)
    (h' : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv g t) ≤ E) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (jn f g) t) ≤ 2 * E := by
  have h3 : ∀ᵐ t : ℝ, t ∉ ({1 / 2} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 ((countable_singleton _).measure_zero _)
  filter_upwards [ae_affine h two_ne_zero 0, ae_affine h' two_ne_zero (-1), h3] with t h1 h2 h4 ht
  rw [mem_singleton_iff] at h4
  rcases lt_or_gt_of_ne h4 with h5 | h5
  · have e : jn f g =ᶠ[𝓝 t] fun s => f (2 * s) := by
      filter_upwards [Iio_mem_nhds h5] with s hs using jn_left _ _ (le_of_lt hs)
    rw [e.deriv_eq, deriv_comp_mul_left, nrm_smul, abs_two]
    rw [add_zero] at h1
    exact mul_le_mul_of_nonneg_left (h1 ⟨by linarith [ht.1], by linarith⟩) zero_le_two
  · have e : jn f g =ᶠ[𝓝 t] fun s => g (2 * s + -1) := by
      filter_upwards [Ioi_mem_nhds h5] with s hs
      rw [jn, if_neg (not_le.2 hs)]; congr 1
    have h6 : deriv (fun s => g (2 * s + -1)) t = (2 : ℝ) • deriv g (2 * t + -1) := by
      rw [deriv_comp_mul_left (f := fun s => g (s + -1)), deriv_comp_add_const]
    rw [e.deriv_eq, h6, nrm_smul, abs_two]
    exact mul_le_mul_of_nonneg_left (h2 ⟨by linarith, by linarith [ht.2]⟩) zero_le_two

end

end MathlibExt.KhesinClosed
