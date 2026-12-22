import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ReachSplit0
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 14 of 18: `reach_split1`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reach_split1
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}
namespace BoxData
variable {κ : Type} [DecidableEq κ]

theorem reach_split1 (D : BoxData κ) (v : κ) (h : Reach G D.fam) (hc : Covers D.fam) :
    Reach G (D.split1 v).fam ∧ Covers (D.split1 v).fam := by
  have h1 := D.hcd v
  have h0 := D.hab v
  have hA : box (D.i v) (D.a v) (D.b v) (D.c v) ((D.c v + 3 * D.d v) / 4) ≤ D.fam v :=
    box_mono le_rfl le_rfl le_rfl (by linarith) h0
  have hB : box (D.i v) (D.a v) (D.b v) ((3 * D.c v + D.d v) / 4) (D.d v) ≤ D.fam v :=
    box_mono le_rfl le_rfl (by linarith) le_rfl h0
  have hcov := box_cover1 (i := D.i v) (a := D.a v) (b := D.b v) (c := D.c v) (d := D.d v) h0
    (show (3 * D.c v + D.d v) / 4 < (D.c v + 3 * D.d v) / 4 by linarith)
  rw [split1_fam]
  refine ⟨reach_split hA hB hcov D.connFamily ?_ h, covers_split hcov hc⟩
  rw [← split1_fam]; exact (D.split1 v).connFamily
end BoxData
end CentralExtension.Cech
