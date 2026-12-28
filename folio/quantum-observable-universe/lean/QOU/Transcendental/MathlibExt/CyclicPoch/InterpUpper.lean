import QOU.Transcendental.MathlibExt.CyclicPoch.InterpDeriv
import QOU.Transcendental.MathlibExt.CyclicPoch.UpperDeriv

/-!
# The interpolation on the upper half of the strip

Archimedean step: T3 interp_eq_upper
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex

/-- For `|Re z| < 1` and `Im z > 0`, `interp z = c exp (upperLog z)` with a constant `c ≠ 0`. -/
theorem interp_eq_upper {N : ℕ} (hN : N ≠ 0) :
    ∃ c : ℂ, c ≠ 0 ∧ ∀ z : ℂ, -1 < z.re → z.re < 1 → 0 < z.im → interp N z = c * cexp (upperLog N z) := by
  set S : Set ℂ := {z | (-1 < z.re ∧ z.re < 1) ∧ 0 < z.im}
  have cS : Convex ℝ S := ((convex_halfSpace_re_gt _).inter (convex_halfSpace_re_lt _)).inter (convex_halfSpace_im_gt _)
  have hI : I ∈ S := by simp [S]
  have hd : ∀ z ∈ S, HasDerivAt (fun z => interp N z * cexp (-upperLog N z)) 0 z := fun z hz => by
    refine ((hasDerivAt_interp hN hz.1).mul (hasDerivAt_upperLog hN hz.2).neg.cexp).congr_deriv ?_
    ring
  have oS : IsOpen S := ((isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)).inter
    (isOpen_lt continuous_const continuous_im)
  have hc : ∀ z ∈ S, interp N z * cexp (-upperLog N z) = interp N I * cexp (-upperLog N I) := fun z hz =>
    oS.is_const_of_deriv_eq_zero cS.isPreconnected (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt) (fun w hw => (hd w hw).deriv) hz hI
  refine ⟨interp N I * cexp (-upperLog N I), mul_ne_zero (exp_ne_zero _) (exp_ne_zero (-upperLog N I)), fun z h1 h2 h3 => ?_⟩
  have h := hc z ⟨⟨h1, h2⟩, h3⟩
  unfold interp at h ⊢
  rw [← h, mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one]

end QOU.MathlibExt.CyclicPoch
