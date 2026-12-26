import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction
import QOU.Transcendental.InformationTheory.BraidDensity.RegisterCompile

/-!
# ne zero of isRoot

One step of `Density.lean`.

Archimedean step: T3 `ne_zero_of_isRoot`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

theorem ne_zero_of_isRoot {r : ℕ} {q : ℂ} (hq : IsRoot r q) : q ≠ 0 := fun h => by
  have := norm_of_isRoot hq
  rw [h, norm_zero] at this; exact zero_ne_one this

end QOU.PathTower
