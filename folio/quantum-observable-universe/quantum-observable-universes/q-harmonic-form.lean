import QOU.Core.Particles
import Mathlib.Data.Real.Basic


/-!
# QOU.QHarmonicForm

Extracted from folio/quantum-observable-universe/lean/ for content-block co-location.
Source: folio/quantum-observable-universe/lean/QOU/QHarmonicForm.lean (monolithic).
That file no longer exists — the library was split, and `QHarmonicForm` now lives at
  folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverse/Particles.lean

**Archimedean realisation.** A q-harmonic form (particle) is the
archimedean realisation of a section in the kernel of the q-Laplacian
`Δ_q = d_q δ_q + δ_q d_q`. The Reeb decomposition and the per-point
q-Laplacian value are evaluated over `ℝ` (matching
`QOU.ReebDecomposition`, whose components are `M → ℝ`).
-/

set_option autoImplicit false

namespace QOU

universe u v

/-- **q-Harmonic form (Particle)**: a section `α` in the kernel of the
    q-Laplacian `Δ_q = d_q δ_q + δ_q d_q`, i.e. `Δ_q α = 0`.

    LaTeX: `\label{def:q-harmonic-form}` -/
structure QHarmonicForm' (M : Type*) extends ReebDecomposition M where
  /-- The q-Laplacian value `Δ_q(α)` at each point. -/
  q_laplacian : M → ℝ
  /-- The q-Laplacian vanishes: `Δ_q α = 0`. -/
  q_laplacian_vanishes : ∀ (p : M), q_laplacian p = 0

/-- Constructive cellular inhabitant of `QHarmonicForm'` on `E × Bool` combining a horizontal
harmonic mode `ωH : E → ℝ` with an alternating Reeb-fiber harmonic mode `±cV`. -/
def cellularQHarmonicForm' {E : Type*} (ωH : E → ℝ) (cV : ℝ) :
    QHarmonicForm' (E × Bool) where
  total p := ωH p.1 + (if p.2 then cV else -cV)
  horizontal p := ωH p.1
  vertical p := if p.2 then cV else -cV
  decomp _ := rfl
  q_laplacian p := (if p.2 then cV else -cV) + (if !p.2 then cV else -cV)
  q_laplacian_vanishes p := by cases p.2 <;> simp

end QOU
