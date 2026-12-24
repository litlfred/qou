import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.QGammaRealLogConvex

/-!
# `QGammaClassicalLimit`, step 10 of 18: `qGammaReal_add_nat`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 qGammaReal_add_nat
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem qGammaReal_add_nat (h0 : 0 < q) (h1 : q < 1) {x : ℝ} (hx : 0 < x) (n : ℕ) :
    qGammaReal q (x + n) = (∏ i ∈ range n, qBracket q (x + i)) * qGammaReal q x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, ← add_assoc, qGammaReal_add_one h0 h1 (by positivity), ih,
      prod_range_succ]; ring

end MathlibExt.QGammaClassicalLimit
