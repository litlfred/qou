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

/-- **q-Harmonic form (Particle)**: a section in the kernel of `Δ_q`.
    Re-declared from `QOU.QuantumObservableUniverse.Particles` (see the
    note on `ReebDecomposition` above).  Keep field-for-field in sync.
    LaTeX: `\label{def:q-harmonic-form}` -/
structure QHarmonicForm (M : Type*) extends ReebDecomposition M where
  /-- The q-Laplacian value `Δ_q(α)` at each point. -/
  q_laplacian : M → ℝ
  /-- The q-Laplacian vanishes: `Δ_q α = 0`. -/
  q_laplacian_vanishes : ∀ (p : M), q_laplacian p = 0

/-- **Fermion**: a q-harmonic form with a non-trivial component of non-zero
    torus weight.

    The paper's definition (`def:fermion-boson-decomposition`) uses the weight
    split `wt₀`, `wt_{≠0}`; this record carries it through the two-component
    `ReebDecomposition` interface, reading `horizontal` as the weight-zero part
    and `vertical` as the non-zero-weight part.

    LaTeX: `\label{def:fermion}` -/
structure Fermion (M : Type*) extends QHarmonicForm M where
  /-- The non-zero-weight component is non-trivial: `wt_{≠0} α ≠ 0`. -/
  vertical_nontrivial : ∃ (p : M), vertical p ≠ 0

/-- **Boson**: a q-harmonic form that is `T`-invariant (weight zero).

    The paper's definition (`def:fermion-boson-decomposition`) uses the weight
    split `wt₀`, `wt_{≠0}`; this record carries it through the two-component
    `ReebDecomposition` interface, reading `horizontal` as the weight-zero part
    and `vertical` as the non-zero-weight part.

    LaTeX: `\label{def:boson}` -/
structure Boson (M : Type*) extends QHarmonicForm M where
  /-- The non-zero-weight component vanishes: `wt_{≠0} α = 0`. -/
  purely_horizontal : ∀ (p : M), vertical p = 0

/-- A boson's total form equals its horizontal component. -/
theorem Boson.total_eq_horizontal {M : Type*} (b : Boson M) (p : M) :
    b.total p = b.horizontal p := by
  simpa [b.purely_horizontal p] using b.decomp p

/-- Constructive cellular `QHarmonicForm` on a product `E × Bool` of a horizontal edge set `E`
(carrying a harmonic 1-cochain `ωH : E → ℝ` with zero horizontal Laplacian) and a two-sheeted
Reeb fiber (`±cV`, whose discrete vertical Laplacian `(±cV) + (∓cV) = 0` vanishes identically). -/
def cellularReebQHarmonicForm {E : Type*} (ωH : E → ℝ) (cV : ℝ) :
    QHarmonicForm (E × Bool) where
  total p := ωH p.1 + (if p.2 then cV else -cV)
  horizontal p := ωH p.1
  vertical p := if p.2 then cV else -cV
  decomp _ := rfl
  q_laplacian p := (if p.2 then cV else -cV) + (if !p.2 then cV else -cV)
  q_laplacian_vanishes p := by cases p.2 <;> simp

end QOU
