import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfShift

/-!
# `QEulerSeries`, step 17 of 21: `pochInf_self_split`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 pochInf_self_split
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [NormOneClass A]
variable [CompleteSpace A]

/-- `(q;q)_∞ = (q;q)_n (q^{n+1};q)_∞`. -/
theorem pochInf_self_split {q : A} (hq : ‖q‖ < 1) (n : ℕ) :
    pochInf q q = qPoch q n * pochInf q (q ^ (n + 1)) := by
  induction n with
  | zero => simp [qPoch]
  | succ n ih =>
    rw [ih, pochInf_shift hq (q ^ (n + 1)), qPoch_succ, ← pow_succ]; ring

end MathlibExt.QEulerSeries
