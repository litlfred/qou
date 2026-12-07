import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# Endpoint definitions for the TF edge-share no-go

The dihedral-angle closed fraction of an FCC edge and the corpus's open and closed edge shares,
as real functions of `q`: `z_D = q²/[2]_q` (PR 12417), `1/[2]_q` (mirror, PR 12776) and the bar
mean `(z_D + z̄_D)/2`. Definitions only.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

open Real

/-- The dihedral-angle closed fraction of an FCC edge with `t` tetrahedra and `o` octahedra
(`θ_tet = arccos (1/3)`, `θ_oct = π − θ_tet`). -/
noncomputable def angleFraction (t o : ℕ) : ℝ :=
  ((t : ℝ) * arccos (1 / 3) + (o : ℝ) * (π - arccos (1 / 3))) / (2 * π)

/-- The open-link share `z_D = q²/[2]_q = q³/(q² + 1)`. -/
noncomputable def zD (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- The mirror endpoint `1/[2]_q = q/(q² + 1)`. -/
noncomputable def invQ2 (q : ℝ) : ℝ := q / (q ^ 2 + 1)

/-- The bar mean `(z_D + z̄_D)/2 = (q⁴ + 1)/(2q(q² + 1))`. -/
noncomputable def barMean (q : ℝ) : ℝ := (q ^ 4 + 1) / (2 * q * (q ^ 2 + 1))

end QOU.Nuclear.EdgeShareTraceNoGo
