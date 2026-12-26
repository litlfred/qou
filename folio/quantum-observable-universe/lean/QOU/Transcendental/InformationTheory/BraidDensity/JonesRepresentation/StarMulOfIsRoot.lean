import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.NormOfIsRoot

/-!
# star mul of isRoot

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `star_mul_of_isRoot`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Jones

variable {r : ℕ}

theorem star_mul_of_isRoot {q : ℂ} (hq : IsRoot r q) : star q * q = 1 := by
  rw [Complex.star_def, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq,
    norm_of_isRoot hq]; simp

end Jones

end QOU.PathTower
