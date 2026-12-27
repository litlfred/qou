import Mathlib.Analysis.Complex.Basic
import QOU.Core.CuspLinkCoord

/-!
# The interior of a tile is open

The points strictly inside a tile of a cusp link form an open set, because the coordinates in a tile are continuous.

Archimedean step: T3 isOpen_coord_pos

-- Ref: [thurston1978] Ch. 4 (the link of a cusp)
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core QOU.Core.IdealGluingCombinatorics QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord
open QOU.Core.CuspLinkPoint

/-- **The interior of a tile is open**, here as the set of translations that keep `z` inside. -/
theorem isOpen_coord_pos {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
    (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C) (j₀ : LinkIdx G pair c₀) (z : ℂ) :
    IsOpen {y : ℂ | ∀ k, k ≠ j₀.1.1.2 → 0 < coord W g₀ j₀ (z + y) k} := by
  have hcont : ∀ k, Continuous fun y : ℂ => coord W g₀ j₀ (z + y) k := fun k => by
    unfold coord
    split_ifs
    · exact continuous_const
    · unfold PlaneTriangle.cross
      refine Continuous.div_const ?_ _
      have h1 : ∀ v : ℂ, Continuous fun y : ℂ => (z + y - v).re := fun v => Complex.continuous_re.comp (by fun_prop)
      have h2 : ∀ v : ℂ, Continuous fun y : ℂ => (z + y - v).im := fun v => Complex.continuous_im.comp (by fun_prop)
      exact (continuous_const.mul (h2 _)).sub (continuous_const.mul (h1 _))
  simp only [Set.setOf_forall]
  exact isOpen_iInter_of_finite fun k => isOpen_iInter_of_finite fun _ => isOpen_lt continuous_const (hcont k)

end QOU.HyperbolicVolume.Angled
