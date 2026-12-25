import QOU.Core.WhiteheadWindowAlgebra
import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.DwNstep

/-!
# Whitehead window Taylor bound (vdV Lemma 2a, signed form) — bean qou-vy77

Second-order Taylor control of `log(2 sin θ)` on `[π/6, 5π/6]`.

The earlier steps of this file are a chain of modules under `WhiteheadWindowTaylor/`, one
archimedean step each (issue #12834).

The telescoping, floor and window lemmas are in `QOU.Core.WhiteheadWindowAlgebra`, over an ordered
commutative ring.

Archimedean step: T3 `stepErr_nonneg`. The remaining 1 statement(s) of this file are one per module in the `WhiteheadWindowTaylor/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.DwWindow` for all of them.

-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem stepErr_nonneg (N : ℕ) (ρ : ℝ) : 0 ≤ stepErr N ρ := by
  unfold stepErr; have := Real.pi_pos; positivity

end QOU.Knot.WhiteheadInner
