import QOU.Transcendental.MathlibExt.CechChernClassReal.ContinuousIntToReal

/-!
# `CechChernClassReal`, step 4 of 13: `realToCircle_apply`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 realToCircle_apply
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension
namespace Cech

/-- `t ↦ exp(it)`, written multiplicatively. -/
noncomputable def realToCircle : Multiplicative ℝ →* Circle where
  toFun t := Circle.exp (Multiplicative.toAdd t)
  map_one' := by simp
  map_mul' a b := by simp [Circle.exp_add]

theorem realToCircle_apply (t : Multiplicative ℝ) :
    realToCircle t = Circle.exp (Multiplicative.toAdd t) := rfl

end Cech
end CentralExtension
