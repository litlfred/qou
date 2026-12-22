import QOU.Transcendental.BraidsAndKnots.KZ4.FderivOmegayFst

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `Res.Rel.curvature`. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
section Smooth
variable (t)

/-- **Zero curvature** of the four-point KZ connection on the triangle. -/
theorem Res.Rel.curvature (h : t.Rel) {p : ℝ × ℝ} (hp : p ∈ Δ) :
    fderiv ℝ t.Ωy p (1, 0) - fderiv ℝ t.Ωx p (0, 1) = t.Ωx p * t.Ωy p - t.Ωy p * t.Ωx p := by
  rw [fderiv_Ωx_snd t hp, fderiv_Ωy_fst t hp, h.comm_Ωx_Ωy hp, sub_self,
    show (p.2 - p.1) ^ 2 = (p.1 - p.2) ^ 2 by ring, sub_self]

end Smooth
end QOU.KZ.KZ4
