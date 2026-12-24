import HeckeTemperleyLieb.SymmetrySignAmGm
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` / `Real.sqrt` Specialisation of `SymmetrySignAmGm`

Instantiates `QOU.Hecke.SymmetrySignAmGm.OrderedLogHom ℝ ℝ` with `Real.log` and
supplies the `Real.sqrt` AM–GM corollaries.

Archimedean step: T2 realOrderedLogHom (`Real.log` as an ordered log hom; the AM–GM sign is algebraic).
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.SymmetrySignAmGmReal

open QOU.Hecke.SymmetrySignAmGm

/-- `Real.log` as an `OrderedLogHom ℝ ℝ` on positive real bond weights. -/
noncomputable def realOrderedLogHom : OrderedLogHom ℝ ℝ where
  toFun := Real.log
  map_mul_pos hx hy := Real.log_mul hx.ne' hy.ne'
  le_iff_le hx hy := Real.log_le_log_iff hx hy

/-- Archimedean `p–n` symmetry slope `δ` using `Real.log`. -/
noncomputable def deltaReal (bpp bpn bnn : ℝ) : ℝ :=
  delta Real.log bpp bpn bnn

theorem deltaReal_nonpos_iff {bpp bpn bnn : ℝ}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn) :
    deltaReal bpp bpn bnn ≤ 0 ↔ Real.sqrt (bpp * bnn) ≤ bpn :=
  delta_nonpos_iff realOrderedLogHom hpp hpn hnn
    (Real.sqrt_nonneg _) (Real.sq_sqrt (mul_pos hpp hnn).le)

theorem deltaReal_midpoint_nonpos {bpp bnn : ℝ}
    (hpp : 0 < bpp) (hnn : 0 < bnn) :
    deltaReal bpp ((bpp + bnn) / 2) bnn ≤ 0 :=
  delta_midpoint_nonpos realOrderedLogHom hpp hnn

end QOU.Transcendental.HeckeTemperleyLieb.SymmetrySignAmGmReal
