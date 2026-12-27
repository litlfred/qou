import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorSubmanifold

/-!
# Deforming a manifold with boundary into its interior (bean qou-uw6b, item 2)

A homotopy that starts at the identity, ends inside a subset `U` and keeps `U` inside `U` makes
`M` and `U` homotopy equivalent, so `U` is simply connected when `M` is
(`simplyConnectedSpace_of_inwardDeformation`). Applied to `U = interiorPoints I M` this gives
item 2: the interior of a simply connected manifold with boundary is simply connected, for any
manifold that has such a deformation. For a compact smooth manifold with boundary one exists:
the flow of an inward-pointing vector field, or a collar (Brown 1962). That existence is not proved
here; it is the hypothesis `D`. With empty boundary `InwardDeformation.ofUniv` supplies it.

-- Ref: [brown1962-collar] M. Brown, Locally flat imbeddings of topological manifolds, Ann. of Math. 75 (1962) 331--341, Theorem 2
-/

set_option autoImplicit false

open CategoryTheory

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]

/-- A deformation of `M` into a subset `U`: a homotopy that starts at the identity, ends inside
`U`, and keeps `U` inside `U` at every time. -/
structure InwardDeformation (U : Set M) where
  H : C(unitInterval × M, M)
  start : ∀ x, H (0, x) = x
  into : ∀ x, H (1, x) ∈ U
  stays : ∀ t x, x ∈ U → H (t, x) ∈ U

namespace InwardDeformation

variable {U : Set M} (D : InwardDeformation U)

/-- The end map `M → U`. -/
def retr : C(M, U) where
  toFun x := ⟨D.H (1, x), D.into x⟩
  continuous_toFun := by fun_prop

/-- `D.H` as a homotopy from the identity of `M` to `incl ∘ retr`. -/
def homotopyM : (ContinuousMap.id M).Homotopy (((⟨Subtype.val, continuous_subtype_val⟩ : C(U, M))).comp D.retr) where
  toFun := D.H
  map_zero_left x := D.start x
  map_one_left x := rfl

/-- `D.H` restricted to `U`, as a homotopy from the identity of `U` to `retr ∘ incl`. -/
def homotopyU : (ContinuousMap.id U).Homotopy (D.retr.comp ((⟨Subtype.val, continuous_subtype_val⟩ : C(U, M)))) where
  toFun p := ⟨D.H (p.1, p.2), D.stays p.1 p.2 p.2.2⟩
  continuous_toFun := by fun_prop
  map_zero_left x := Subtype.ext (D.start x)
  map_one_left x := rfl

/-- `M` and `U` are homotopy equivalent. -/
def homotopyEquiv : ContinuousMap.HomotopyEquiv M U where
  toFun := D.retr
  invFun := ⟨Subtype.val, continuous_subtype_val⟩
  left_inv := ⟨D.homotopyM.symm⟩
  right_inv := ⟨D.homotopyU.symm⟩

end InwardDeformation

/-- **A subset that `M` deforms into is simply connected when `M` is.** -/
theorem simplyConnectedSpace_of_inwardDeformation [SimplyConnectedSpace M] {U : Set M}
    (D : InwardDeformation U) : SimplyConnectedSpace U := by
  obtain ⟨e⟩ := SimplyConnectedSpace.equiv_unit (X := M)
  exact ⟨⟨(FundamentalGroupoidFunctor.equivOfHomotopyEquiv
    (X := TopCat.of M) (Y := TopCat.of U) D.homotopyEquiv).symm.trans e⟩⟩

/-- With no boundary to move away from, the identity homotopy is a deformation into `univ`. -/
def InwardDeformation.ofUniv : InwardDeformation (Set.univ : Set M) where
  H := ⟨fun p => p.2, by fun_prop⟩
  start _ := rfl
  into _ := trivial
  stays _ _ _ := trivial

section Interior

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {N : Type*} [TopologicalSpace N] [ChartedSpace H N] [IsManifold I 1 N]

/-- **Item 2.** If a simply connected manifold with boundary deforms into its interior, the
interior is simply connected. -/
theorem simplyConnectedSpace_interiorOpens [SimplyConnectedSpace N]
    (D : InwardDeformation (interiorPoints I N)) : SimplyConnectedSpace (interiorOpens I N) :=
  simplyConnectedSpace_of_inwardDeformation D

end Interior

end MathlibExt.KhesinClosed
