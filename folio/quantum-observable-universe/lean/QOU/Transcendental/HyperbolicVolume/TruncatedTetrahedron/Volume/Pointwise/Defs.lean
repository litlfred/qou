import QOU.Core.HyperbolicVolume.TruncatedChain
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSymmetry

/-!
# The truncated tetrahedron as a sum of signed cones: definitions

Definitions for `Pointwise.lean`.
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

/-- The point `K i + s i j • K j` of the edge from `i` to `j`. -/
noncomputable def edgePt (K : Fin 4 → ℝ × ℂ × ℝ) (s : Fin 4 → Fin 4 → ℝ) (x : Fin 4 × Fin 4) : ℝ × ℂ × ℝ :=
  K x.1 + s x.1 x.2 • K x.2

/-- The vertices and the points of the edges. -/
noncomputable def pts (K : Fin 4 → ℝ × ℂ × ℝ) (s : Fin 4 → Fin 4 → ℝ) : Pt → ℝ × ℂ × ℝ :=
  Sum.elim K (edgePt K s)

/-- The signed cone with the first vertex `q`. -/
noncomputable def apex (K : Fin 4 → ℝ × ℂ × ℝ) (s : Fin 4 → Fin 4 → ℝ) (q : ℝ × ℂ × ℝ) (p : H3)
    (a b c : Pt) : ℝ := coneSign ![q, pts K s a, pts K s b, pts K s c] p

end QOU.HyperbolicVolume.TruncatedTetrahedron
