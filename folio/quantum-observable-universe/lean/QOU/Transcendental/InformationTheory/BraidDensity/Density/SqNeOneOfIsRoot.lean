import QOU.Transcendental.InformationTheory.BraidDensity.Density.NeZeroOfIsRoot

/-!
# sq ne one of isRoot

One step of `Density.lean`.

Archimedean step: T3 `sq_ne_one_of_isRoot`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

theorem sq_ne_one_of_isRoot {r : ℕ} (h5 : 5 ≤ r) {q : ℂ} (hq : IsRoot r q) : q ^ 2 ≠ 1 := fun h =>
  sq_im_ne_zero (three_le h5) hq (by rw [h]; exact Complex.one_im)

end QOU.PathTower
