import QOU.Transcendental.MathlibExt.CechChernClassReal.RealToCircleApply

/-!
# `CechChernClassReal`, step 5 of 13: `continuous_realToCircle`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 continuous_realToCircle
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension
namespace Cech

theorem continuous_realToCircle : Continuous realToCircle :=
  Circle.exp.continuous.comp continuous_toAdd

end Cech
end CentralExtension
