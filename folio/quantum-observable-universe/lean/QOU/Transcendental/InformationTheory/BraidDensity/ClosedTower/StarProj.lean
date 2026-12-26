import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ProjSq

/-!
# star proj

One step of `ClosedTower.lean`.

Archimedean step: T3 `star_proj`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem star_proj (n : ℕ) (i : Fin n) : star (proj B n i) = proj B n i := by
  rw [proj, star_smul, star_inv₀, star_δ, star_gen B.real]

end QOU.PathTower
