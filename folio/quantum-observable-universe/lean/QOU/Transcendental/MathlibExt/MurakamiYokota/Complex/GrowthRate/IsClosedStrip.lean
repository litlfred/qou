import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.DifferentiableAtInterpCHalf
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Clausen.NegCl2Lt

/-!
# The growth rate for small parameters: `isClosed_strip`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `isClosed_strip`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

/-- The growth rate `Re (F(w) / ξ)`. -/
noncomputable def rateC (u w : ℂ) : ℝ := (expoC u w / xiC u).re

/-- The pairs `(u, w)` with `|Re w| ≤ Re u` and `‖u‖ ≤ 1`. -/
def strip : Set (ℂ × ℂ) := {p | ‖p.1‖ ≤ 1 ∧ |p.2.re| ≤ p.1.re}

theorem isClosed_strip : IsClosed strip :=
  (isClosed_le (f := fun p : ℂ × ℂ => ‖p.1‖) (g := fun _ => 1) (by fun_prop) (by fun_prop)).inter
    (isClosed_le (f := fun p : ℂ × ℂ => |p.2.re|) (g := fun p => p.1.re) (by fun_prop)
      (by fun_prop))

end MathlibExt.MurakamiYokota
