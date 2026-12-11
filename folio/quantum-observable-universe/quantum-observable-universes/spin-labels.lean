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
# QOU.SpinLabels

Extracted from folio/quantum-observable-universe/lean/ for content-block co-location.
Source: folio/quantum-observable-universe/lean/QOU/SpinLabels.lean (monolithic).
That file no longer exists — the library was split, and `SpinLabels` now lives at
  folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverse/Structures.lean
-/

open scoped Topology Manifold CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Spin labels**: the simple objects of a quantum observable universe
    are indexed by half-integer spin labels `j ∈ {0, 1/2, 1, 3/2, ...}`,
    with `V_j` having categorical dimension `2j + 1`.

    By the SU(2) emergence theorem (`thm:su2-emergence`), the gauge group
    of any QOU is `SU(2)`, whose irreducible representations are exactly
    the spin-`j` representations `V_j` with `dim V_j = 2j + 1`.

    LaTeX: `\label{prop:spin-labels}` -/
structure SpinLabels where
  /-- The spin label `j`, represented as twice the spin (so `j = 0, 1, 2, 3, ...`
      corresponds to spin `0, 1/2, 1, 3/2, ...`). -/
  twice_j : ℕ

/-- The categorical dimension of `V_j` is `2j + 1 = twice_j + 1`. -/
def SpinLabels.cat_dim (j : SpinLabels) : ℕ := j.twice_j + 1

/-- **Spin decomposition** in a QOU: the simple objects of `C` are
    indexed by `SpinLabels`, and the fundamental object has spin `1/2`.

    This connects `SpinLabels` to the categorical framework: given a QOU,
    the SU(2) emergence theorem forces the simple objects to be exactly
    the spin-`j` representations.  The fundamental object `V` from the
    QOU has `j = 1/2` (categorical dimension 2). -/
structure SpinDecomposition (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] where
  /-- The simple object in `C` at spin label `j`. -/
  simpleObj : SpinLabels → C
  /-- The fundamental object `V` corresponds to spin `1/2`. -/
  fundamentalObj : C
  /-- `V = V_{1/2}` (the spin-1/2 representation). -/
  fundamental_is_half : fundamentalObj = simpleObj ⟨1⟩
  /-- The adjoint object `Ad(A)` corresponds to spin `1`. -/
  adjointObj : C
  /-- `Ad(A) = V_1` (the spin-1 representation). -/
  adjoint_is_one : adjointObj = simpleObj ⟨2⟩

/-- The fundamental object has spin `1/2` and dimension `2`. -/
theorem SpinLabels.fundamental_dim : (SpinLabels.mk 1).cat_dim = 2 := rfl

/-- The adjoint object has spin `1` and dimension `3`. -/
theorem SpinLabels.adjoint_dim : (SpinLabels.mk 2).cat_dim = 3 := rfl

/-- The trivial object has spin `0` and dimension `1`. -/
theorem SpinLabels.trivial_dim : (SpinLabels.mk 0).cat_dim = 1 := rfl

end QOU

namespace QOU.SpinLabels

/-- **Spin labels.** The fibre dimension `2j + 1` determines the label: the
map `j ↦ 2j + 1` is injective, so `V_{1/2}` is the only simple object of
dimension `2`; the adjoint label `j = 1` has dimension `3`; and the dimensions
of `V_{1/2} ⊗ V_{1/2} ≅ V_0 ⊕ V_1` agree. The classification of simple
type-1 modules by `j` is cited [kassel1995, Ch. VI]. -/
theorem spin_labels :
    Function.Injective QOU.SpinLabels.cat_dim ∧
      (∀ j : QOU.SpinLabels, j.cat_dim = 2 ↔ j.twice_j = 1) ∧
      (QOU.SpinLabels.mk 2).cat_dim = 3 ∧
      (QOU.SpinLabels.mk 1).cat_dim * (QOU.SpinLabels.mk 1).cat_dim
        = (QOU.SpinLabels.mk 0).cat_dim + (QOU.SpinLabels.mk 2).cat_dim := by
  refine ⟨fun a b h => ?_, fun j => ?_, rfl, rfl⟩
  · cases a; cases b; simp only [QOU.SpinLabels.cat_dim, add_left_inj] at h; rw [h]
  · simp [QOU.SpinLabels.cat_dim]

-- Ref: [kassel1995] classification of simple U_q(sl₂)-modules
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/spin-labels.ts
end QOU.SpinLabels
