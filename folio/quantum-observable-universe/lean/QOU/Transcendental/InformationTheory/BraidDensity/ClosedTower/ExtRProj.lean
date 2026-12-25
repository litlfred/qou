import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.CommutatorMemCl

/-!
# extR proj

One step of `ClosedTower.lean`.

Archimedean step: T3 `extR_proj`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-! ## One more strand -/

theorem extR_proj (n : ℕ) (i : Fin n) : extR (n + 1) (proj B n i) = proj B (n + 1) i.castSucc := by
  rw [proj, map_smul, proj, gen_castSucc]; rfl

end QOU.PathTower
