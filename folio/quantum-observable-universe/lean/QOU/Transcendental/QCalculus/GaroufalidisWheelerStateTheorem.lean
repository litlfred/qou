import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.GwTheorem17b

/-!
# Garoufalidis–Wheeler, Theorem 1.7

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7(b) and §5.5, pp. 46–47.

Part (b): the cocycle of the figure-eight `q`-holonomic module at `S` extends to
`ℂ × (ℂ ∖ (−∞, 0])`, so the cocycle at every `γ` extends to the cut plane of `γ`.

*Why.* By `GWTheorem17b_of_extension` it is enough to extend one bilinear combination `J`. The state
integral extends (`exists_state_extension`), so it remains to see that it equals the residue series,
which is `J` up to a factor without zeros. Both satisfy the same two difference equations. For
`|τ| = 1` near `τ = i`, their difference decays like `10⁻ᵏ` along `ζ + k(b⁻¹ − b)`: the integral over
the line to the left of the pole gains `e^{4πk Im b Re w}`, and the residue of the pole is the constant
term of the series. Two commuting three-term recurrences have no solution that decays so fast
(`LatticeRecursion.block_eq_zero`), so the difference is zero there, and by analyticity everywhere.

Part (a) is `GWTheorem17a_holds`, so Theorem 1.7 holds as stated in `GWTheorem17`.

Archimedean step: T1 gwTheorem17
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- **Garoufalidis–Wheeler, Theorem 1.7.** Cited result: modularqholonomicmodules#theorem:1.7 -/
theorem gwTheorem17 : GWTheorem17 := ⟨GWTheorem17a_holds, gwTheorem17b⟩

end QOU.QCalculus.GaroufalidisWheelerFigureEight
