import QOU.Transcendental.MassTheory.KohnoTwoPoint.HalfTurnLogDeriv

/-!
# `KohnoTwoPoint`, step 2 of 5: `exchange_eq_conj_rCheck`

Split from `QOU.Transcendental.MassTheory.KohnoTwoPoint` so that each module carries one archimedean step.
The file's overview is in `KohnoTwoPoint.lean`. Statement and proof unchanged.

Archimedean step: T3 exchange_eq_conj_rCheck
-/

open Set
namespace QOU.Mass.KohnoTwoPoint
section Analysis

theorem exchange_eq_conj_rCheck (c : ℂ) (hq : Complex.exp c ^ 2 + 1 ≠ 0) :
    flip * halfMonodromy c =
      Complex.exp (-c / 2) •
        (conjInv (Complex.exp c) * rCheck (Complex.exp c) * conj (Complex.exp c)) := by
  rw [exchange_eq_classical,
    classicalExchange_eq_conj (Complex.exp_ne_zero c).isUnit (Ne.isUnit hq)]

end Analysis
end QOU.Mass.KohnoTwoPoint
