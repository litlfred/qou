import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy

/-!
# `KZHalfMonodromy`, step 7 of 11: `hasDerivAt_comp_rho`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `hasDerivAt_comp_rho`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- Pull-back of a KZ solution along `ρ`: `KZ(X,Y)` becomes `KZ(−X−Y, X)`. -/
theorem hasDerivAt_comp_rho {X Y : R} {G : ℂ → R} {v : ℂ} (hv0 : v ≠ 0) (hv1 : v ≠ 1)
    (h : HasDerivAt G (kzΩ X Y (rho v) * G (rho v)) (rho v)) :
    HasDerivAt (fun u => G (rho u)) (kzΩ (-X - Y) X v * G (rho v)) v := by
  have := h.scomp v (hasDerivAt_rho hv0)
  rw [← kzΩ_rho X Y hv0 hv1, smul_mul_assoc]
  exact this

end QOU.KZ.KZHalfMonodromy
