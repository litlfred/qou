import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.ExtRProj

/-!
# extU coe

One step of `ClosedTower.lean`.

Archimedean step: T3 `extU_coe`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-- The inclusion on unitaries. -/
noncomputable def extU (n : ℕ) : unitary (Lev B.toData n) →* unitary (Lev B.toData (n + 1)) where
  toFun g := ⟨extR n g, unitary.map_mem (extR n) g.2⟩
  map_one' := Subtype.ext (map_one (extR n))
  map_mul' _ _ := Subtype.ext (map_mul (extR n) _ _)

theorem extU_coe (n : ℕ) (g : unitary (Lev B.toData n)) :
    (extU B n g : Lev B.toData (n + 1)) = extR n g := rfl

end QOU.PathTower
