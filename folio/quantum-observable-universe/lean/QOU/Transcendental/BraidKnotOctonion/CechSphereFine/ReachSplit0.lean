import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ReachSplit
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 13 of 18: `reach_split0`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reach_split0
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}
namespace BoxData
variable {κ : Type} [DecidableEq κ]

theorem reach_split0 (D : BoxData κ) (v : κ) (h : Reach G D.fam) (hc : Covers D.fam) :
    Reach G (D.split0 v).fam ∧ Covers (D.split0 v).fam := by
  have h1 := D.hab v
  have hA : box (D.i v) (D.a v) ((D.a v + 3 * D.b v) / 4) (D.c v) (D.d v) ≤ D.fam v :=
    box_mono le_rfl (by linarith) le_rfl le_rfl (by linarith)
  have hB : box (D.i v) ((3 * D.a v + D.b v) / 4) (D.b v) (D.c v) (D.d v) ≤ D.fam v :=
    box_mono (by linarith) le_rfl le_rfl le_rfl (by linarith)
  have hcov := box_cover0 (i := D.i v) (c := D.c v) (d := D.d v) h1
    (show (3 * D.a v + D.b v) / 4 < (D.a v + 3 * D.b v) / 4 by linarith)
  rw [split0_fam]
  refine ⟨reach_split hA hB hcov D.connFamily ?_ h, covers_split hcov hc⟩
  rw [← split0_fam]; exact (D.split0 v).connFamily
end BoxData
end CentralExtension.Cech
