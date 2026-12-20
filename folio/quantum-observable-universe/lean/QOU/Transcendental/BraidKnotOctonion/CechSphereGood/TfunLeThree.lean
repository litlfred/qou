import QOU.Transcendental.BraidKnotOctonion.CechSphereGood.MulLeOneOfTsgn
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison

/-!
# `CechSphereGood`, step 6 of 8: `tfun_le_three`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereGood` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tfun_le_three
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
local notation "E3" => EuclideanSpace ℝ (Fin 3)
open CechGerbe

theorem tfun_le_three (i : Fin 4) (p : S2) : tfun i p.1 ≤ 3 := by
  rw [tfun_apply]
  linarith [mul_le_one_of_tsgn i 0 p, mul_le_one_of_tsgn i 1 p, mul_le_one_of_tsgn i 2 p]
end CentralExtension.Cech
