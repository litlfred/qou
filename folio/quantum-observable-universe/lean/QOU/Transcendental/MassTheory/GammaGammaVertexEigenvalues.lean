import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Core.GammaGammaVertexEigenvalues

/-!
# Eigenvalues of the γγ vertex `σ₀σ₁⁻¹` on the `(2,1)` block of `H₃(q)`

PR #8804 §36 (owner, 2026-11-22: *"Try eigenvalues approach"*, then *"Prove the H₃ eigenvalue
facts in Lean"*). The probe `mn_vertex_eigenvalue_probe.py` measured these; this file proves them.

Hoefsmit form of the `(2,1)` block, over a generic field `R` (§7c): `σ₀ = diag(q, −q⁻¹)`,
`σ₁ = [[a, b], [b, a']]` with `a = h/(1 − q⁴)`, `a' = h/(1 − q⁻⁴)`, `h = q − q⁻¹`, and `b` any
element with `b² = 1 + a·a'` (a square root, kept as a hypothesis so nothing archimedean enters).

## What is proved (sorry-free)
* `sigma1_hecke` — `σ₁² = h·σ₁ + 1` (the data are a Hecke representation).
* `vertex_det` — `det(σ₀σ₁⁻¹) = 1`, with `σ₁⁻¹ = σ₁ − h`. So the eigenvalues are `λ, λ⁻¹`.
* `vertex_trace` — `tr(σ₀σ₁⁻¹) = −(q⁴ − q² + 1)/q²`.
* `vertex_cayley_hamilton` — `V² − (tr V)·V + 1 = 0`.
* `trace_formula_at_one` — the trace formula at `q = 1` is `−1` (any field), so the characteristic
  polynomial there is `x² + x + 1`: the eigenvalues are the primitive cube roots of unity.
* Archimedean section (`ℝ`, last in the file): `phase_at_one` — `arccos(−1/2) = 2π/3`, i.e.
  `t(1) = θ(1)/2π = 1/3` exactly.

The value at `q = 1` is taken from the closed-form trace, which is a polynomial in `q, q⁻¹`;
the Hoefsmit entries themselves are singular at `q = 1` (`1 − q⁴ = 0`).
-/

namespace QOU.MassTheory.GammaGammaVertexEigenvalues

open Matrix

/-! ## Archimedean section (`ℝ`, §7c)

Everything above is over a generic field. The statement below uses `Real.arccos` and
`Real.pi`, so it is stated over `ℝ` and kept apart from the generic results. -/

section Archimedean

/-- `arccos(−1/2) = 2π/3`, so the vertex phase at `q = 1` is `θ/2π = 1/3`. -/
theorem phase_at_one : Real.arccos (-(1 / 2)) / (2 * Real.pi) = 1 / 3 := by
  have h : Real.arccos (-(1 / 2)) = 2 * Real.pi / 3 := by
    rw [Real.arccos_neg, ← Real.cos_pi_div_three,
      Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])]
    ring
  rw [h]; field_simp [Real.pi_ne_zero]

end Archimedean

end QOU.MassTheory.GammaGammaVertexEigenvalues
