import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison

/-!
# `CechSphereGood`, step 1 of 8: `abs_coord_le_one`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereGood` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_coord_le_one
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
local notation "E3" => EuclideanSpace ℝ (Fin 3)
open CechGerbe

theorem abs_coord_le_one (p : S2) (k : Fin 3) : |p.1 k| ≤ 1 := by
  have hs := sphere_sq p
  rw [abs_le]
  fin_cases k <;> simp <;> constructor <;> nlinarith [sq_nonneg (p.1 0), sq_nonneg (p.1 1),
    sq_nonneg (p.1 2)]
end CentralExtension.Cech
