import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint
import QOU.Transcendental.MathlibExt.KhesinClosed.Wind

/-!
# The linking number with a small cell: `speed_rev'`

One step towards `link_cell_le`; see `CellBound.lean`.

Archimedean step: T1 speed_rev'
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma speed_rev' {f : ℝ → R3} {E : ℝ} (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv f t) ≤ E) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (rev 1 f) t) ≤ E := by
  filter_upwards [ae_affine h (neg_ne_zero.2 one_ne_zero) 1] with t h1 ht
  have h2 : deriv (rev 1 f) t = -deriv f (1 - t) := deriv_comp_const_sub f 1 t
  have e : (-1 : ℝ) * t + 1 = 1 - t := by ring
  rw [e] at h1
  rw [h2, ← neg_one_smul ℝ, nrm_smul, abs_neg, abs_one, one_mul]
  exact h1 ⟨by linarith [ht.2], by linarith [ht.1]⟩

end

end MathlibExt.KhesinClosed
