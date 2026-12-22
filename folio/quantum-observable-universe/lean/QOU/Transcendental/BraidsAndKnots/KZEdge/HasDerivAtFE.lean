import QOU.Transcendental.BraidsAndKnots.KZEdge.HC

/-!
# `KZEdge`, step 7 of 13: `hasDerivAt_F_e`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_F_e
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Sol
variable (E A B : R) (hE : NonResonant E)

/-- **The `ε`-equation along the real square.** -/
theorem hasDerivAt_F_e {s ε : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hε0 : 0 < ε) (hε : ε < 9 / 10) :
    HasDerivAt (fun e : ℝ => F E A B hE s e) (Ωe E A B s ε * F E A B hE s ε) ε := by
  have hεn : ‖(ε : ℂ)‖ < 9 / 10 := by rwa [Complex.norm_real, Real.norm_of_nonneg hε0.le]
  have h := hasDerivAt_hpar_cpowA E hE (Mt A B) (hC A B) (by norm_num) (by norm_num) hθ
    (hMb A B) (ofReal_mem_U hs) (Complex.ofReal_mem_slitPlane.2 hε0) hεn
  have h' := hasDerivAt_comp_ofReal h
  rw [← smul_mul_assoc, smul_cseries_Mx E A B (ofReal_mem_U hs) hεn
    (Complex.ofReal_ne_zero.2 hε0.ne')] at h'
  exact h'

end Sol
end QOU.KZ.KZEdge
