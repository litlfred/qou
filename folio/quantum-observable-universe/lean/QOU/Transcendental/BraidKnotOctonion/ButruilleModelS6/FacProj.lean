import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.ContDiffCpx

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 14 of 36: `fac_proj`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.fac_proj`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem fac_proj {y : V7 ℝ} (h : 0 < y 0) (hy : y ⬝ᵥ y = aff u ⬝ᵥ aff u) :
    facE (proj y) = y 0 * facE u := by
  rw [facE, aff_proj h.ne', smul_dotProduct, dotProduct_smul, hy, smul_eq_mul, smul_eq_mul,
    ← mul_assoc, Real.sqrt_mul (mul_self_nonneg _), Real.sqrt_mul_self (inv_pos.mpr h).le, mul_inv,
    inv_inv, facE]

end QOU.Eightfold.ButruilleNK.S6
