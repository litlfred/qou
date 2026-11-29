import QOU.BringsSurface.BringElectricalNetwork
import MathlibExt.Electrical.RefinementTower

/-!
# Bring's graph at every level of a Kron-exact refinement tower

Whatever Kron-exact refinement is used to build the levels above Bring's graph `Γ` (for instance the
Kennelly stellar subdivision, `stellar_refine_exact`), the effective resistance between the ends
of an original edge stays `29/60` at every level.
-/

namespace QOU.Brings.Electrical

open MathlibExt.Electrical

/-- **`R = 29/60` on every original edge, at every level of the tower.** -/
theorem bring_tower_edge {T : KronTower ℚ} (X : T.Exact) (e0 : Fin 30 ≃ T.V 0)
    (he0 : ∀ i j, (T.net 0).c (e0 i) (e0 j) = bringNet.c i j)
    (i j : Fin 30) (h : bringNet.c i j ≠ 0) (n : ℕ) :
    (T.net n).effRes (X.ι n (e0 i)) (X.ι n (e0 j)) = 29 / 60 := by
  rw [KronTower.effRes_tower X, Network.effRes_equiv bringNet (T.net 0) e0 he0
    bringNet_liouville, bring_effRes_edge i j h]

end QOU.Brings.Electrical
