import QOU.Transcendental.BraidsAndKnots.KZEdge.HasDerivAtFE

/-!
# `KZEdge`, step 8 of 13: `hasDerivAt_F_s`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_F_s
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Sol
variable (E A B : R) (hE : NonResonant E)

/-- **The `s`-derivative along the real square.** -/
theorem hasDerivAt_F_s {s ε : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hε : |ε| < 9 / 10) :
    HasDerivAt (fun w : ℝ => F E A B hE w ε)
      (cseries (fun k => deriv (coeff E hE (Mt A B) k) s) ε * cpowA E ε) s := by
  have hεn : ‖(ε : ℂ)‖ < 9 / 10 := by rwa [Complex.norm_real, Real.norm_eq_abs]
  have h := (hasDerivAt_hpar_param E hE (Mt A B) isOpen_U (fun j _ => differentiableOn_Mt A B j)
    (hC A B) (by norm_num) (by norm_num) hθ (hMb A B) hεn).2 _ (ofReal_mem_U hs)
  exact hasDerivAt_comp_ofReal (h.mul_const (cpowA E ε))

end Sol
end QOU.KZ.KZEdge
