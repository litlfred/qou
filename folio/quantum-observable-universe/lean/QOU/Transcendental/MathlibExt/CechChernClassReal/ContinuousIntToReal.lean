import QOU.Transcendental.MathlibExt.CechChernClassReal.ToAddIntToReal

/-!
# `CechChernClassReal`, step 3 of 13: `continuous_intToReal`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 continuous_intToReal
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension
namespace Cech

theorem continuous_intToReal : Continuous intToReal := continuous_of_discreteTopology

end Cech
end CentralExtension
