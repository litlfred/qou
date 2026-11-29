import QOU.BringsSurface.BringElectricalNetwork
import MathlibExt.Electrical.SeriesSubdivision

/-!
# Bring's graph at every level of a Kron-exact refinement tower

Whatever Kron-exact refinement is used to build the levels above Bring's graph `Γ` (for instance the
Kennelly stellar subdivision, `stellar_refine_exact`), the effective resistance between the ends
of an original edge stays `29/60` at every level (`bring_tower_edge`).

A concrete infinite tower is repeated series subdivision (`MathlibExt.Electrical.Level.tower`):
`bring_subdiv_edge` gives `29/60` at every one of its levels. (The faces of `Γ` are pentagons, so
the Kennelly 1→3 step does not apply to `Γ` itself.)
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

/-! ## A concrete infinite tower: repeated series subdivision of Bring's graph -/

namespace QOU.Brings.Electrical

open MathlibExt.Electrical

theorem bringNet_connected : bringNet.Connected :=
  bringNet.connected_of_liouville bringNet_liouville

theorem bringNet_loop (i : Fin 30) : bringNet.c i i = 0 := by
  simp [bringNet, cZ]

/-- Bring's graph as level `0` of a tower. -/
def bringLevel : Level ℚ where
  V := Fin 30
  net := bringNet
  conn := bringNet_connected
  loop := bringNet_loop

/-- **Repeated series subdivision of Bring's graph: `R = 29/60` on every original edge at every
level.** -/
theorem bring_subdiv_edge (i j : Fin 30) (h : bringNet.c i j ≠ 0) (n : ℕ) :
    (bringLevel.tower.net n).effRes (bringLevel.towerExact.ι n i)
      (bringLevel.towerExact.ι n j) = 29 / 60 :=
  bring_tower_edge bringLevel.towerExact (Equiv.refl _) (fun _ _ => rfl) i j h n

end QOU.Brings.Electrical
