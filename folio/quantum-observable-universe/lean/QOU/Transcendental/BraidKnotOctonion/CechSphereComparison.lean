import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres
import MathlibExt.CechGoodRefinement

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Comparing the hemisphere cover with all open covers of `S²` (C2)

Surface case of route R3 (C-5a), step C2. `CechSphereHemispheres` computes
`H²` of the four-hemisphere cover of `S²` as the coefficient group `G`. Whether
that cover computes the full colimit `Ȟ²` over **all** open covers is step C2.
This file states it as the class `HemiComputesCech` and proves the downstream
step C3 from it. The instance is proved in `CechSphereGood` (steps P1 to P4), so
C2 and C3 hold unconditionally once that file is imported.

## Results, all sorry-free

* `Cech.Cover.inf`, `Cover.infLeft`, `Cover.infRight`: the meet of two covers
  of `⊤`, refining both, and `isOpenCover_inf`.
* `cechClass_one_eq`: the trivial class is the same from any two open covers.
* `HemiComputesCech G` (**C2**): `H2.toCech` from the hemisphere cover is a
  bijection onto `Ȟ²(S², G)`. Stated here, proved in `CechSphereGood`.
* `sphereEquiv`, `sphereEquiv_eq_one_iff`, `sphereEquiv_map`: given C2,
  `Ȟ²(S², G) ≃ G`, natural in `G`.
* `isCoverDirected_isOpenCover`, `hemiComputesCech_of_good`: C2 follows once every
  open cover has a good refinement (see `CechGoodRefinement`).
* `kummerSurfaceData_sphere` (**C3**): `KummerSurfaceData` on `S²` over all
  open covers, for `ℤ` and `μ_n`, from the C2 instances.

## What this does NOT do

It does not prove C2 itself. The proof (`CechSameNerve`, `CechSplit`,
`CechSphereBoxes`, `CechSphereFine`, `CechSphereGood`) avoids Leray: it shrinks
the hemispheres to boxes with the same nerve, splits boxes along overlaps (each
split is a bijection on `H²`), and refines any open cover by the Lebesgue number
lemma.

-- Ref: [manuscript] lifting-and-descent, route R3, surface step C2/C3
Bean `qou-skn4`.

Archimedean step: T3 `isOpenCover_inf`. The remaining 6 statement(s) of this file are one per module in the `CechSphereComparison/` chain; import `QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap` for all of them.

-/

namespace CentralExtension.Cech
open CategoryTheory TopologicalSpace CechGerbe

variable {X : Type} [TopologicalSpace X]

/-- The meet of two covers of `⊤ : Opens X`, by pairwise intersections. -/
def Cover.inf (𝒱 𝒲 : Cover.{0} (⊤ : Opens X)) : Cover.{0} (⊤ : Opens X) where
  ι := 𝒱.ι × 𝒲.ι
  obj p := 𝒱.obj p.1 ⊓ 𝒲.obj p.2
  arr _ := homOfLE le_top

def Cover.infLeft (𝒱 𝒲 : Cover.{0} (⊤ : Opens X)) : (Cover.inf 𝒱 𝒲).Refines 𝒱 where
  r := Prod.fst
  f _ := homOfLE inf_le_left
  w _ := Subsingleton.elim _ _

def Cover.infRight (𝒱 𝒲 : Cover.{0} (⊤ : Opens X)) : (Cover.inf 𝒱 𝒲).Refines 𝒲 where
  r := Prod.snd
  f _ := homOfLE inf_le_right
  w _ := Subsingleton.elim _ _

theorem isOpenCover_inf (𝒱 𝒲 : Cover.{0} (⊤ : Opens X)) (h𝒱 : SupForm.IsOpenCover 𝒱)
    (h𝒲 : SupForm.IsOpenCover 𝒲) : SupForm.IsOpenCover (Cover.inf 𝒱 𝒲) := by
  intro x _
  obtain ⟨i, hi⟩ := Opens.mem_iSup.1 (h𝒱 (Set.mem_univ x))
  obtain ⟨j, hj⟩ := Opens.mem_iSup.1 (h𝒲 (Set.mem_univ x))
  exact Opens.mem_iSup.2 ⟨(i, j), ⟨hi, hj⟩⟩


end CentralExtension.Cech
