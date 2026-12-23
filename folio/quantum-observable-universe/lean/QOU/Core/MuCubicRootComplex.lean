import QOU.Core.MuCubicRootRealPart
import Mathlib.Data.Complex.Basic

/-!
# The non-real roots of the `μ` cubic have real part below `1`

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.BlochWignerPositive`**
(per-theorem transcendental strangler, bean `qou-tnz8`). The name and namespace are kept,
and that module imports this one, so importers are unchanged.

Splitting `s³ − 6s² + 8s − 4 = 0` into real and imaginary parts gives the two polynomial
identities of `QOU.Core.MuCubicRootRealPart.re_lt_one_of_parts`; nothing here uses a limit
or a transcendental function.

-- Ref: [leitner2026] bean qou-tnz8
-/

namespace QOU.Archimedean.BlochWignerPositive

/-- At a non-real root of the `μ` cubic, `Re s < 1`. The polynomial argument is
`QOU.Core.MuCubicRootRealPart.re_lt_one_of_parts`, fed the real and imaginary parts. -/
theorem tau_root_re_lt_one {s : ℂ} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) (him : 0 < s.im) :
    s.re < 1 := by
  have hre := congrArg Complex.re hs
  have hi := congrArg Complex.im hs
  simp [pow_succ, Complex.mul_re, Complex.mul_im] at hre hi
  exact QOU.Core.MuCubicRootRealPart.re_lt_one_of_parts him
    (by linear_combination hre) (by linear_combination hi)

end QOU.Archimedean.BlochWignerPositive
