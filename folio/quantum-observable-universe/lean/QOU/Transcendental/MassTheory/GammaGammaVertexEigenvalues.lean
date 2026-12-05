import QOU.MassTheory.GammaGammaVertexEigenvalues
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# The γγ vertex phase at `q = 1`

The eigenvalue facts for the γγ vertex `σ₀σ₁⁻¹` on the `(2,1)` block of `H₃(q)` (Hecke relation,
`det = 1`, the closed-form trace, Cayley–Hamilton and the value `−1` of the trace at `q = 1`)
are proved over a commutative ring in `QOU.MassTheory.GammaGammaVertexEigenvalues`. At `q = 1`
the characteristic polynomial is `x² + x + 1`, whose roots are the primitive cube roots of
unity, an algebraic fact. This file keeps only the angle reading of it.

Archimedean step: T2 arccos_neg_half (`arccos(−1/2) = 2π/3`, i.e. the vertex phase at `q = 1`
is `θ/2π = 1/3` exactly).
-/

namespace QOU.MassTheory.GammaGammaVertexEigenvalues

/-- `arccos(−1/2) = 2π/3`, so the vertex phase at `q = 1` is `θ/2π = 1/3`. -/
theorem arccos_neg_half : Real.arccos (-(1 / 2)) = 2 * Real.pi / 3 := by
  rw [Real.arccos_neg, ← Real.cos_pi_div_three,
    Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])]
  ring

theorem phase_at_one : Real.arccos (-(1 / 2)) / (2 * Real.pi) = 1 / 3 := by
  rw [arccos_neg_half]; field_simp [Real.pi_ne_zero]

end QOU.MassTheory.GammaGammaVertexEigenvalues
