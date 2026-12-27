import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.Face

/-!
# The faces are continuous

Archimedean step: T3 continuous_face
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex

theorem continuous_face (i : Fin 4) : Continuous (face (R := ℝ) i) := by
  obtain ⟨L, h, -⟩ := exists_hasFDerivAt_face i
  exact continuous_iff_continuousAt.2 fun r => (h r).continuousAt

end QOU.HyperbolicVolume.Neumann
