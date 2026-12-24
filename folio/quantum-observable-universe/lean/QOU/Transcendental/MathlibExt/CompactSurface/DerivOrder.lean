import QOU.Transcendental.MathlibExt.CompactSurface.DerivOrder.MeromorphicAtDeriv

/-!
# The order of the derivative of a meromorphic function

`order_deriv`: if `f` has order `n ≠ 0` at `z`, then `f'` has order `n − 1` at `z`.

Archimedean step: T3 order_deriv
-/

set_option autoImplicit false
open Filter Topology

namespace CompactSurface

/-- **The order of a derivative**: a function of order `n ≠ 0` has a derivative of order `n - 1`. -/
theorem order_deriv {f : ℂ → ℂ} {z : ℂ} (hf : MeromorphicAt f z) {n : ℤ} (hn : n ≠ 0)
    (h : meromorphicOrderAt f z = n) : meromorphicOrderAt (deriv f) z = (n - 1 : ℤ) := by
  obtain ⟨g, hg, hg0, hfg⟩ := (meromorphicOrderAt_eq_int_iff hf).1 h
  obtain ⟨h6, h1⟩ := deriv_factor hg hfg
  refine (meromorphicOrderAt_eq_int_iff (meromorphicAt_deriv hf)).2 ⟨_, h6, ?_, h1⟩
  simp only [sub_self, zero_mul, add_zero]
  exact mul_ne_zero (Int.cast_ne_zero.2 hn) hg0

end CompactSurface
