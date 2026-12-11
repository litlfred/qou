import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.ContDiffPullPot

/-!
# `KhesinHelicityR3`, step 24 of 25: `hasCompactSupport_pushVF`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 hasCompactSupport_pushVF
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory
namespace VolDiffeo
variable (φ : VolDiffeo)

theorem hasCompactSupport_pushVF {ξ : E3 → E3} (hξ : HasCompactSupport ξ) :
    HasCompactSupport (φ.pushVF ξ) := by
  have hK : IsCompact (φ.toFun '' tsupport ξ) :=
    hξ.isCompact.image φ.differentiable_toFun.continuous
  refine hK.of_isClosed_subset isClosed_closure (closure_minimal ?_ hK.isClosed)
  intro y hy
  refine ⟨φ.invFun y, subset_closure ?_, φ.right_inv y⟩
  intro h0
  exact hy (by simp [pushVF, h0])

end VolDiffeo

end QOU.FluidDynamics.KhesinHelicityR3
