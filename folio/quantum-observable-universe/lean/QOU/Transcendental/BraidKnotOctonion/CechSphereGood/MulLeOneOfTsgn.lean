import QOU.Transcendental.BraidKnotOctonion.CechSphereGood
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison

/-!
# `CechSphereGood`, step 5 of 8: `mul_le_one_of_tsgn`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereGood` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mul_le_one_of_tsgn
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
local notation "E3" => EuclideanSpace ℝ (Fin 3)
open CechGerbe

theorem mul_le_one_of_tsgn (i : Fin 4) (k : Fin 3) (p : S2) : tsgn i k * p.1 k ≤ 1 := by
  have h := abs_coord_le_one p k
  calc tsgn i k * p.1 k ≤ |tsgn i k * p.1 k| := le_abs_self _
    _ = |p.1 k| := by rw [abs_mul, abs_tsgn, one_mul]
    _ ≤ 1 := h
end CentralExtension.Cech
