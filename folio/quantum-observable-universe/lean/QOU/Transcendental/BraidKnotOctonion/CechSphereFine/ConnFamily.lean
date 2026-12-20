import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.BoxCover1
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 6 of 18: `connFamily`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 connFamily
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

/-! ### Box families -/

/-- A family of boxes inside the core boxes. -/
structure BoxData (κ : Type) where
  i : κ → Fin 4
  a : κ → ℝ
  b : κ → ℝ
  c : κ → ℝ
  d : κ → ℝ
  hab : ∀ j, a j < b j
  hcd : ∀ j, c j < d j
  ha : ∀ j, -3 ≤ a j
  hb : ∀ j, b j ≤ 3
  hc : ∀ j, -3 ≤ c j
  hd : ∀ j, d j ≤ 3

namespace BoxData

variable {κ : Type} [DecidableEq κ]

/-- The boxes of a box family. -/
noncomputable def fam (D : BoxData κ) (j : κ) : Opens S2 :=
  box (D.i j) (D.a j) (D.b j) (D.c j) (D.d j)

omit [DecidableEq κ] in
theorem connFamily (D : BoxData κ) : ConnFamily D.fam := connFamily_of_lc (box_isLC _ _ _ _ _)
end BoxData
end CentralExtension.Cech
