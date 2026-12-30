import QOU.Core.Basic
import QOU.Core.Glossary
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.NatTrans
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Basic
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic


/-!
# QOU.Fermion

Extracted from folio/quantum-observable-universe/lean/ for content-block co-location.
Source: folio/quantum-observable-universe/lean/QOU/Fermion.lean (monolithic).
That file no longer exists — the library was split, and `Fermion` now lives at
  folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverse/Particles.lean
-/

set_option autoImplicit false

open scoped Topology Manifold CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Reeb decomposition** of a differential form on a CR manifold.

    Re-declared from the library module
    `QOU.QuantumObservableUniverse.Particles` so this sibling is a
    self-contained compilation unit — importing the library module would
    collide with this block's own `Fermion` / `Boson` /
    `Boson.total_eq_horizontal` declarations.  Keep field-for-field in
    sync with the library.

    LaTeX: `\label{def:reeb-decomposition}` -/
structure ReebDecomposition (M : Type*) where
  /-- The total form (abstract representative). -/
  total : M → ℝ
  /-- Horizontal component `α_H` satisfying `ι_ξ α_H = 0`. -/
  horizontal : M → ℝ
  /-- Vertical component `α_V = θ ∧ ι_ξ α`. -/
  vertical : M → ℝ
  /-- Decomposition identity: `total = horizontal + vertical`. -/
  decomp : ∀ (p : M), total p = horizontal p + vertical p

/-- **Particle**: a non-zero eigenform of the q-Laplacian, `Δ_q α = λ α`.
    LaTeX: `\label{def:q-harmonic-form}` -/
structure QEigenform (M : Type*) extends ReebDecomposition M where
  /-- The q-Laplacian value `Δ_q(α)` at each point. -/
  q_laplacian : M → ℝ
  /-- The eigenvalue `λ`. -/
  eigenvalue : ℝ
  /-- The eigenform equation: `Δ_q α = λ α`. -/
  q_laplacian_eq : ∀ (p : M), q_laplacian p = eigenvalue * total p
  /-- The form is not zero. -/
  nontrivial : ∃ (p : M), total p ≠ 0

/-- **Fermion**: a particle with a non-trivial component of non-zero
    torus weight.

    The paper's definition (`def:fermion-boson-decomposition`) uses the weight
    split `wt₀`, `wt_{≠0}`; this record carries it through the two-component
    `ReebDecomposition` interface, reading `horizontal` as the weight-zero part
    and `vertical` as the non-zero-weight part.

    LaTeX: `\label{def:fermion}` -/
structure Fermion (M : Type*) extends QEigenform M where
  /-- The non-zero-weight component is non-trivial: `wt_{≠0} α ≠ 0`. -/
  vertical_nontrivial : ∃ (p : M), vertical p ≠ 0

/-- **Boson**: a particle that is `T`-invariant (weight zero).

    The paper's definition (`def:fermion-boson-decomposition`) uses the weight
    split `wt₀`, `wt_{≠0}`; this record carries it through the two-component
    `ReebDecomposition` interface, reading `horizontal` as the weight-zero part
    and `vertical` as the non-zero-weight part.

    LaTeX: `\label{def:boson}` -/
structure Boson (M : Type*) extends QEigenform M where
  /-- The non-zero-weight component vanishes: `wt_{≠0} α = 0`. -/
  purely_horizontal : ∀ (p : M), vertical p = 0

/-- A boson's total form equals its horizontal component. -/
theorem Boson.total_eq_horizontal {M : Type*} (b : Boson M) (p : M) :
    b.total p = b.horizontal p := by
  simpa [b.purely_horizontal p] using b.decomp p

/-- A fermion with eigenvalue `2`: the alternating function `±c` on a two-point fibre, which the
graph Laplacian `f p - f p'` doubles. -/
def alternatingFermion {E : Type*} (e : E) (c : ℝ) (hc : c ≠ 0) : Fermion (E × Bool) where
  total p := if p.2 then c else -c
  horizontal _ := 0
  vertical p := if p.2 then c else -c
  decomp _ := (zero_add _).symm
  q_laplacian p := (if p.2 then c else -c) - if !p.2 then c else -c
  eigenvalue := 2
  q_laplacian_eq p := by cases p.2 <;> simp <;> ring
  nontrivial := ⟨(e, true), by simpa using hc⟩
  vertical_nontrivial := ⟨(e, true), by simpa using hc⟩

end QOU
