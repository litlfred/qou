import QOU.Transcendental.QCalculus.ComplexDilogBridge.CLiTwoOfReal

/-!
# `ComplexDilogBridge`, step 2 of 4: `cLiTwo_reflection_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogBridge.lean`.

Archimedean step: T3 cLiTwo_reflection_ofReal
-/

namespace QOU.Archimedean
open _root_.DilogReflection

open Complex QOU.MathlibExt _root_.QPochhammer
/-- **The Euler reflection identity on the real segment, stated in ℂ.**

Transported from the sorry-free real `LiTwo_reflection'`. This is the set on
which the complex reflection identity is already known — the input to an
identity-theorem continuation, which is the remaining work (`qou-gkco`). -/
theorem cLiTwo_reflection_ofReal {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    cLiTwo (x : ℂ) + cLiTwo (1 - (x : ℂ))
      = (Real.pi : ℂ) ^ 2 / 6
        - Complex.log (x : ℂ) * Complex.log (1 - (x : ℂ)) := by
  have hx1' : (0 : ℝ) ≤ 1 - x := by linarith
  have hsub : (1 : ℂ) - (x : ℂ) = ((1 - x : ℝ) : ℂ) := by push_cast; ring
  rw [hsub, cLiTwo_ofReal, cLiTwo_ofReal, ← Complex.ofReal_log hx0.le,
    ← Complex.ofReal_log hx1']
  have hr := LiTwo_reflection' x hx0 hx1
  have : ((LiTwo x + LiTwo (1 - x) : ℝ) : ℂ)
      = ((Real.pi ^ 2 / 6 - Real.log x * Real.log (1 - x) : ℝ) : ℂ) := by
    exact_mod_cast congrArg (fun r : ℝ => (r : ℂ)) hr
  push_cast at this ⊢
  linear_combination this

/-! ### The continuation: the reflection identity on all of `ball(½, ½)`

The identity theorem, applied on the ball whose analyticity hypotheses are
assembled in `QOU.MathlibExt`. The accumulation set is the real segment
`(0,1)`, transported by `cLiTwo_reflection_ofReal` above.

Why `ball(½,½)` and not the unit ball: for `z` in the unit ball `|1−z|` reaches
2, so `cLiTwo (1−z)` is not given by its series, and `Complex.log` has its
branch cut running through it. See the `…_ball_half` block in
`QOU.MathlibExt.ComplexDilogarithm`. -/

open Filter Topology

end QOU.Archimedean
