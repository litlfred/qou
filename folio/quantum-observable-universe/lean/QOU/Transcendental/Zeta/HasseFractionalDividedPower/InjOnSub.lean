import QOU.Transcendental.Zeta.HasseFractionalDividedPower.HasDerivAtSub
import QOU.Transcendental.Zeta.HasseFractionalDividedPower.ImageSub

/-!
# `HasseFractionalDividedPower`: `sub` is injective on `(0, ∞)`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 injOn_sub
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

theorem injOn_sub : InjOn sub (Ioi 0) := by
  intro x _ y _ h
  simp only [sub, sub_right_inj] at h
  simpa using Real.exp_injective h

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
