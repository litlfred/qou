import QOU.Core.Particles
import Mathlib.Data.Real.Basic


/-!
# QOU.QEigenform

Extracted from folio/quantum-observable-universe/lean/ for content-block co-location.
Source: folio/quantum-observable-universe/lean/QOU/QHarmonicForm.lean (monolithic).
That file no longer exists — the library was split, and `QEigenform` now lives at
  folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverse/Particles.lean

**Archimedean realisation.** A particle is the archimedean realisation of a non-zero
eigenform of the q-Laplacian `Δ_q = d_q δ_q + δ_q d_q`. The Reeb decomposition and the per-point
q-Laplacian value are evaluated over `ℝ` (matching
`QOU.ReebDecomposition`, whose components are `M → ℝ`).
-/

set_option autoImplicit false

namespace QOU

universe u v

/-- **Particle**: a non-zero eigenform of the q-Laplacian, `Δ_q α = λ α`.
    LaTeX: `\label{def:q-harmonic-form}` -/
structure QEigenform' (M : Type*) extends ReebDecomposition M where
  /-- The q-Laplacian value `Δ_q(α)` at each point. -/
  q_laplacian : M → ℝ
  /-- The eigenvalue `λ`. -/
  eigenvalue : ℝ
  /-- The eigenform equation: `Δ_q α = λ α`. -/
  q_laplacian_eq : ∀ (p : M), q_laplacian p = eigenvalue * total p
  /-- The form is not zero. -/
  nontrivial : ∃ (p : M), total p ≠ 0

/-- The harmonic mode `ωH : E → ℝ`, constant along a two-point fibre, as a particle with
eigenvalue `0`. The graph Laplacian of the fibre is `f p - f p'`. -/
def cellularHarmonicParticle {E : Type*} (ωH : E → ℝ) (e : E) (he : ωH e ≠ 0) :
    QEigenform' (E × Bool) where
  total p := ωH p.1
  horizontal p := ωH p.1
  vertical _ := 0
  decomp _ := (add_zero _).symm
  q_laplacian p := ωH p.1 - ωH p.1
  eigenvalue := 0
  q_laplacian_eq p := by rw [sub_self, zero_mul]
  nontrivial := ⟨(e, true), he⟩

end QOU
