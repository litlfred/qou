import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpSquare
import QOU.Transcendental.MathlibExt.ConvergentSeries.Unit

/-!
# `e^{2πih} e^{−2πih} = 1` as power series

`sS_mul`: the two series multiply to `1`, because their values do.

Archimedean step: T3 `sS_mul`
-/

set_option autoImplicit false

namespace ConvergentSeries

open Filter Topology KZHolonomy.Cabling

theorem sS_mul {r : ℝ} (hr : 0 < r) : sS r hr.le * siS r hr.le = 1 := sub_eq_zero.1 (eq_zero_of_frequently hr _ (Eventually.frequently
  (Eventually.of_forall fun κ hκ => by rw [map_sub, map_mul, (ev_sS _ _).1, (ev_sS _ _).2, sC_mul, map_one, sub_self])))

end ConvergentSeries
