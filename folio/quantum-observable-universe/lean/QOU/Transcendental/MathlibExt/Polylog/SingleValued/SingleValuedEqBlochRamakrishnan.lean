import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogInv

/-!
# `SingleValued`, `singleValued_eq_blochRamakrishnan`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 singleValued_eq_blochRamakrishnan
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- In even weight `D_n` is the function of the sign theorem. -/
theorem singleValued_eq_blochRamakrishnan {n : ℕ} (hn : Even n) (z : ℂ) : singleValued n z = blochRamakrishnan n z := by
  have h : ∀ w, correctedPolylog n (ramakrishnanCoeff n) w = (ramakrishnanL n w).im := fun w => by
    rw [correctedPolylog, svPart, if_pos hn, imLm_coe, add_im, ofReal_im, add_zero, ramakrishnanL]
    congr 1
    refine Finset.sum_congr rfl fun r hr => ?_
    rw [ramakrishnanCoeff, if_pos (Finset.mem_range.1 hr), neg_pow (Real.log ‖w‖)]
    congr 2; ring
  rw [singleValued, reflectedPolylog, blochRamakrishnan, h, h, hn.add_one.neg_one_pow, neg_one_mul]

end Polylog
