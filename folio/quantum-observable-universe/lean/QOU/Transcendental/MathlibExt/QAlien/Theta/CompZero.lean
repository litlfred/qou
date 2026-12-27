import QOU.Transcendental.MathlibExt.QAlien.Theta.CompHolo

/-!
# The theta function as a function of the variable and the direction: `comp_zero`

A step of `Theta`.

Archimedean step: T1 comp_zero
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

variable {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ)

include h

theorem comp_zero {c : ℂ} (hc : c ≠ 0) (n : ℤ) :
    Θ (-c * q ^ n / c) = 0 ∧ deriv (fun z => Θ (z / c)) (-c * q ^ n) ≠ 0 := by
  have h1 : -c * q ^ n / c = -q ^ n := by rw [neg_mul, neg_div, mul_div_cancel_left₀ _ hc]
  refine ⟨h1 ▸ (h.zero n).1, ?_⟩
  have h2 : HasDerivAt Θ (deriv Θ (-q ^ n)) (-c * q ^ n / c) := by
    rw [h1]
    exact (h.analyticAt (neg_ne_zero.2 (zpow_ne_zero n h.q_ne))).differentiableAt.hasDerivAt
  have h3 := h2.comp (-c * q ^ n) ((hasDerivAt_id (-c * q ^ n)).div_const c)
  rw [show (fun z => Θ (z / c)) = Θ ∘ fun z => id z / c from rfl, h3.deriv]
  exact mul_ne_zero (h.zero n).2 (one_div_ne_zero hc)

end IsTheta

end MathlibExt.QAlien
