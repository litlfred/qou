import Mathlib.Data.Complex.Basic

/-!
# `z - x` is not zero for `z` off the real axis and `x` real
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CauchyTransformUnique

theorem sub_ofReal_ne_zero {z : ℂ} (hz : z.im ≠ 0) (x : ℝ) : z - x ≠ 0 := fun h => hz (by
  have := congrArg Complex.im h
  simpa using this)

end QOU.MathlibExt.CauchyTransformUnique
