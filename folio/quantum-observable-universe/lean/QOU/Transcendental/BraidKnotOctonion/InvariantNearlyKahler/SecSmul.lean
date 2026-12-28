import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.Geometry.Manifold.MFDeriv.Atlas

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 1 of 30: `sec_smul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.sec_smul`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

/-- A transitive action of a group `G` on a space `M`, with one chart `φ` at a base point `o` in
which each element of `G` acts smoothly. -/
structure ChartedAction (G M : Type) [Group G] [TopologicalSpace M] [MulAction G M] where
  cont : ∀ g : G, Continuous fun x : M => g • x
  φ : OpenPartialHomeomorph M E6
  o : M
  mem : o ∈ φ.source
  zero : φ o = 0
  /-- A choice of an element that moves `o` to `x`. -/
  s : M → G
  hs : ∀ x, s x • o = x
  smooth : ∀ g : G, ContDiffOn ℝ ∞ (fun u => φ (g • φ.symm u))
    (φ.target ∩ {u | g • φ.symm u ∈ φ.source})

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

/-- The space `M` with the atlas of the translates of `φ`. -/
def Space (_ : ChartedAction G M) : Type := M

instance : TopologicalSpace C.Space := inferInstanceAs (TopologicalSpace M)

instance : MulAction G C.Space := inferInstanceAs (MulAction G M)

/-- The base point. -/
def base : C.Space := C.o

/-- The action of `g` as a homeomorphism. -/
def homeo (g : G) : C.Space ≃ₜ C.Space where
  toFun x := g • x
  invFun x := g⁻¹ • x
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := C.cont g
  continuous_invFun := C.cont g⁻¹

/-- The chart `x ↦ φ (g • x)`. -/
def chart (g : G) : OpenPartialHomeomorph C.Space E6 := (C.homeo g).transOpenPartialHomeomorph C.φ

/-- An element that moves `o` to `x`. -/
def sec (x : C.Space) : G := C.s x

theorem sec_smul (x : C.Space) : C.sec x • C.base = x := C.hs x

end ChartedAction

end QOU.Eightfold.ButruilleNK
