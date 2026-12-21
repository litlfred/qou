import QOU.Transcendental.BraidsAndKnots.KZHexagon.OneLtNormOfNormSq

/-!
# `KZHexagon`, step 10 of 14: `norm_rho_lt_one`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_rho_lt_one
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Geometry

theorem norm_rho_lt_one {z : ℂ} (hz : 0 < z.im)
    (h : Complex.normSq (z - 1) < Complex.normSq z) : ‖rho z‖ < 1 := by
  rw [rho_eq (ne_zero_of_im_pos hz).isUnit, Ring.inverse_eq_inv', ← div_eq_mul_inv, norm_div,
    div_lt_one (norm_pos_iff.mpr (ne_zero_of_im_pos hz))]
  exact norm_lt_norm_of_normSq h
end Geometry
end QOU.KZ.KZHexagon
