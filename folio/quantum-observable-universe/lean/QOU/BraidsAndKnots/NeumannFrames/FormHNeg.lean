import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue.IntegralTurnPart

/-!
# `formH_neg`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem formH_neg (g : SL2C) (g' : Fin 2 → Fin 2 → ℂ) : formH (-g) (fun i j => -g' i j) = formH g g' := by
  have hn : ∀ i j, (-g) i j = -(g i j) := fun i j => by simp
  simp only [formH, hn]; ring

end QOU.HyperbolicVolume.Neumann
