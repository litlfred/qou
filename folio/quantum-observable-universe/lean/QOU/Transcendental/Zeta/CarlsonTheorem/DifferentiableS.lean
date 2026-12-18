import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 2 of 15: `differentiable_S`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 differentiable_S
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem differentiable_S : Differentiable ℂ S := fun w => (hasDerivAt_S w).differentiableAt

end QOU.Transcendental.Zeta.CarlsonTheorem
