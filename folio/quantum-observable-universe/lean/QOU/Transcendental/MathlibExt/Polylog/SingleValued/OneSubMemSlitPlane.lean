import QOU.Transcendental.MathlibExt.Polylog.Sign

/-!
# `SingleValued`, `one_sub_mem_slitPlane`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 one_sub_mem_slitPlane
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- For `u ≠ 1` on the unit circle `1 - u` is not a real number `≤ 0`. -/
theorem one_sub_mem_slitPlane {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) : 1 - u ∈ slitPlane := by
  rw [mem_slitPlane_iff, sub_re, one_re, sub_im, one_im, zero_sub, neg_ne_zero]
  by_contra h
  push_neg at h
  have h2 : u.re ≤ 1 := hu ▸ re_le_norm u
  exact h1 (Complex.ext (by rw [one_re]; linarith [h.1]) (by rw [one_im, h.2]))

end Polylog
