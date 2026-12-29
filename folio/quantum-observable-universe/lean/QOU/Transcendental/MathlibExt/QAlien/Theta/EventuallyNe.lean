import QOU.Transcendental.MathlibExt.QAlien.Theta.CompZero

/-!
# The theta function as a function of the variable and the direction: `eventually_ne`

A step of `Theta`.

Archimedean step: T1 eventually_ne
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

variable {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ)

include h

/-- The zeros of a theta function are isolated. -/
theorem eventually_ne {x : ℂ} (hx : x ≠ 0) : ∀ᶠ z in 𝓝[≠] x, Θ z ≠ 0 := by
  by_cases h0 : ∃ n : ℤ, x = -q ^ n
  · obtain ⟨n, rfl⟩ := h0
    exact (h.analyticAt hx).differentiableAt.hasDerivAt.eventually_ne (h.zero n).2
  · push_neg at h0
    exact ((h.analyticAt hx).continuousAt.eventually_ne (h.ne x hx h0)).filter_mono
      nhdsWithin_le_nhds

end IsTheta

end MathlibExt.QAlien
