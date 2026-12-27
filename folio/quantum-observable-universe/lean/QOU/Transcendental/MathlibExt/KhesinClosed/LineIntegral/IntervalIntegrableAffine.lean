import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.IntegralAffine

/-!
# The integral of a potential along a curve: `intervalIntegrable_affine`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 intervalIntegrable_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma intervalIntegrable_affine (α : OneForm I M) (c : ℝ → M) {k : ℝ} (d u v : ℝ) (hk : k ≠ 0)
    (h : IntervalIntegrable (fun s => α (c (k * s + d)) (vel (fun s => c (k * s + d)) s)) volume
      u v) :
    IntervalIntegrable (fun t => α (c t) (vel c t)) volume (k * u + d) (k * v + d) := by
  simp only [form_affine α c d _ hk] at h
  have h1 := (h.const_mul k⁻¹)
  simp only [← mul_assoc, inv_mul_cancel₀ hk, one_mul] at h1
  have e : ∀ u, k * u / k = u := fun u => mul_div_cancel_left₀ u hk
  rw [← e u, ← e v] at h1
  have h2 := (IntervalIntegrable.comp_mul_left_iff (f := fun x => α (c (x + d)) (vel c (x + d)))
    hk).1 h1
  have h3 := h2.comp_add_right (-d)
  have e' : ∀ x, x + -d + d = x := fun x => by ring
  simp only [sub_neg_eq_add] at h3
  convert h3 using 3 <;> rw [e']

end defs

end

end MathlibExt.KhesinClosed
