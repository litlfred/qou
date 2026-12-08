import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogDivOfPos

/-!
# `ComplexRogersDilog`, step 8 of 18: `clog_pentagon_expansions`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_pentagon_expansions
-/

namespace QOU.MathlibExt
open Complex

/-! **On `0 < x, y < 1` every pentagon argument is a positive real.** The five are
`x`, `y`, `(1−x)/(1−xy)`, `1−xy`, `(1−y)/(1−xy)`, and the two `1 − aᵢ` that the Rogers
derivative also needs are `x(1−y)/(1−xy)` and `y(1−x)/(1−xy)`. Their positivity
(`pentagon_args_pos`) is order algebra, proved over an ordered commutative ring in
`QOU.Core.DilogArgumentMaps` and re-exported here. -/
export QOU.Core.DilogArgumentMaps (pentagon_args_pos)

/-- **The three log expansions hold on the positive real square.**

Stated for the two that carry the pentagon's `a₃` term; `a₅`'s companions follow
by the `x ↔ y` symmetry, which is the reflection of §7g's `Z/2`. -/
theorem clog_pentagon_expansions {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (hy0 : 0 < y) (hy1 : y < 1) :
    Complex.log (((1 - x : ℝ) : ℂ) / ((1 - x * y : ℝ) : ℂ))
        = Complex.log ((1 - x : ℝ) : ℂ) - Complex.log ((1 - x * y : ℝ) : ℂ)
      ∧ Complex.log (((x : ℝ) : ℂ) * ((y : ℝ) : ℂ))
        = Complex.log ((x : ℝ) : ℂ) + Complex.log ((y : ℝ) : ℂ) := by
  have hxy : x * y < 1 := by nlinarith
  exact ⟨clog_div_of_pos (by linarith) (by linarith), clog_mul_of_pos hx0 hy0⟩

end QOU.MathlibExt
