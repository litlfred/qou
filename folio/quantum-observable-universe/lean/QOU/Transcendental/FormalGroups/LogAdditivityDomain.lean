import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Core.MultiplicativeFormalGroupDomain

/-!
# The domain of additivity of `log` for the multiplicative group law (ℂ place)

Track A of the ln-filtration thread (issue litlfred/qou#12019). The functional equation of the
logarithm for the formal group law `F x y = x + y + x y` is `log (1 + F x y) = log (1 + x) +
log (1 + y)`. Over `ℂ` it does **not** hold on the disc where `log (1 + ·)` converges. It holds
exactly when the arguments add inside `(-π, π]`, and fails by `2πi` otherwise. The failure is the
`ℤ`-torsor of the exponential sequence `0 → 2πiℤ → ℂ → ℂ* → 1`.

Archimedean step: T3 log_F_eq_add_iff (one Mathlib fact, `Complex.log_mul_eq_add_log_iff`).

* `log_F_eq_add_iff`: additivity of `x ↦ log (1 + x)` on the pair `(x, y)` iff
  `arg (1+x) + arg (1+y) ∈ (-π, π]`.
* `exp_log_one_add_F`: `exp` of both sides always agree, so the defect lies in `2πiℤ`.
* `log_F_defect_mem_period`: the defect `log (1 + F x y) − log (1+x) − log (1+y)` is
  `2πi · n` for an integer `n`.

No measured values.

The other archimedean statements of this file are one per module in the `LogAdditivityDomain/` chain; import `QOU.Transcendental.FormalGroups.LogAdditivityDomain.LogFDefectMemPeriod` for all of them.
-/

namespace QOU.Transcendental.FormalGroups.LogAdditivityDomain
open Complex Real QOU.Core.MultiplicativeFormalGroupDomain

theorem log_F_eq_add_iff {x y : ℂ} (hx : 1 + x ≠ 0) (hy : 1 + y ≠ 0) :
    Complex.log (1 + F x y) = Complex.log (1 + x) + Complex.log (1 + y) ↔
      (1 + x).arg + (1 + y).arg ∈ Set.Ioc (-π) π := by
  rw [one_add_F]
  exact Complex.log_mul_eq_add_log_iff hx hy

end QOU.Transcendental.FormalGroups.LogAdditivityDomain
