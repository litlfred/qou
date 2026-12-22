import QOU.Transcendental.MathlibExt.CechChernClassReal

/-!
# `CechChernClassReal`, Kummer step 1 of 7: `continuous_kappa`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which this chain follows. Names and namespaces are unchanged.

Archimedean step: T3 continuous_kappa
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension

namespace Cech

variable (n : ℕ)

variable (X : Type) [TopologicalSpace X]

variable [NeZero n]

theorem continuous_kappa : Continuous (kappa n) := continuous_of_discreteTopology

end Cech

end CentralExtension
