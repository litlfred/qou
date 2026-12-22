import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.M004VolConcaveOn
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# QOU.Knot.M004VolumeMaximum — the regular point IS the m004 volume maximiser

Bean `qou-krvm` (iv), m004 half.

`MultiTetVolumeConcave.m004Vol_maximizer_unique` proves the m004 volume
functional `totalVol` has **at most one** maximiser on the m004 angle polytope.
Uniqueness alone is vacuous without existence. This file supplies existence and
names the maximiser: it is the regular point `(π/3, π/3)²`, two regular ideal
tetrahedra.

The argument is per-tetrahedron. `totalVol` on `Fin 2` is the sum of two
`tetVol` blocks, and Milnor's theorem in the corpus's analytic form
(`IdealTetrahedronConcavity.volChart_isMaxOn_regular`) says each block is
maximised over its own open simplex at `(π/3, π/3)`. The m004 polytope is a
subset of the product of the two simplices, and the regular point lies in it
(`m004_regular_mem`), so the product maximum is attained inside the polytope.
**The edge equation and the m004 symmetry group play no role**: the regular
point maximises each tetrahedron independently and happens to satisfy the gluing
equation. That is why this anchor closes without `optima_coincide`; it is not
true for L6a4, whose symmetric point gives each tetrahedron angles
`(π/4, π/4, π/2)`, which is not the per-tetrahedron maximum.

**What this is not.** `tetVol` is DEFINED as the Lobachevsky sum; that it is the
hyperbolic volume of the ideal tetrahedron is `qou-idvt` T2, open. So the value
`2·Cl₂(π/3)` below is the maximum of the analytic functional, not a proof that
`Vol(4₁) = 2·Cl₂(π/3)`.

Archimedean (ℝ).

-- Ref: [rivin1994] https://doi.org/10.2307/2118572 (volume maximisation on the
--      angle-structure polytope)

Archimedean step: T3 `tetVol_le_regular`. The remaining 3 statement(s) of this file are one per module in the `M004VolumeMaximum/` chain; import `QOU.Transcendental.BraidKnotOctonion.M004VolumeMaximum.TotalVolRegularPoint` for all of them.

-/

namespace QOU.Knot.M004VolumeMaximum

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Knot.MultiTetVolumeConcave
open _root_.IdealTetrahedronConcavity

/-- The regular point of the m004 polytope: two regular ideal tetrahedra. -/
noncomputable def regularPoint : Fin 2 → ℝ × ℝ :=
  ![(Real.pi / 3, Real.pi / 3), (Real.pi / 3, Real.pi / 3)]

/-- Each block of the m004 volume is at most the regular tetrahedron's. -/
theorem tetVol_le_regular {p : ℝ × ℝ} (hp : p ∈ tetSimplex) :
    tetVol p ≤ tetVol ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) :=
  volChart_isMaxOn_regular hp


end QOU.Knot.M004VolumeMaximum
