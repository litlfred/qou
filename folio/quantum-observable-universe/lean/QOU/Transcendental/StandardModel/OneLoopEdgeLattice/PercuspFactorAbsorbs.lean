import QOU.Core.EdgeRowsSatisfiable
import QOU.Core.OneLoopEdgeLatticeAlgebra
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Core.LatticeBasisChange

/-!
# `OneLoopEdgeLattice`, step 1 of 2: `percusp_factor_absorbs`

Split from `QOU.Transcendental.StandardModel.OneLoopEdgeLattice` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OneLoopEdgeLattice.lean`.

Archimedean step: T3 percusp_factor_absorbs
-/

open scoped BigOperators

namespace QOU.OneLoopEdgeLattice

/-! ### The per-cusp factor is a reparametrization -/

/-- **The per-cusp factor `2^{(c-1)/2}` cancels identically.**

If the superseded determinant satisfies `|τ_old| = 2^c |τ|` — which holds on the
default triangulations of `4_1`, `L5a1` and `L6a4`, the three cases the factor
was fitted to — then

  `2^{(c-1)/2} · |τ_old|^{-1/2}  =  2^{-1/2} · |τ|^{-1/2}`

for **every** `c`.  So the law carrying a per-cusp factor and the law carrying
none are the same function on such data, and agreement at `c = 1, 2, 3`
distinguishes nothing.  This is the precise sense in which the "standard
per-cusp Gaussian-integration factor" was a reparametrization: it is exactly the
`c`-dependence needed to undo the `2^c`.

Stated for real `c` and any `t > 0`; the geometric content is `t = |τ|`. -/
theorem percusp_factor_absorbs {t c : ℝ} (ht : 0 < t) :
    (2 : ℝ) ^ ((c - 1) / 2) * ((2 : ℝ) ^ c * t) ^ (-(1 : ℝ) / 2)
      = (2 : ℝ) ^ (-(1 : ℝ) / 2) * t ^ (-(1 : ℝ) / 2) := by
  have h2 : (0 : ℝ) < 2 := by norm_num
  have hpc : (0 : ℝ) < (2 : ℝ) ^ c := Real.rpow_pos_of_pos h2 c
  have hx : (c - 1) / 2 + c * (-(1 : ℝ) / 2) = -(1 : ℝ) / 2 := by ring
  rw [Real.mul_rpow hpc.le ht.le, ← Real.rpow_mul h2.le, ← mul_assoc,
    ← Real.rpow_add h2, hx]

end QOU.OneLoopEdgeLattice
