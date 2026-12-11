import QOU.BringsSurface.BringLiftedGreen
import MathlibExt.Electrical.StellarTower

/-!
# The infinite Kennelly tower over the 24-vertex triangulation of Bring's surface

Level `0` is `liftNet` with its 60 triangles. Each level refines every triangle `1→3` by a
Kennelly star with the share rule `Network.wRule` (half of each side, divided among its
triangles), so the tower is infinite and Kron-exact. At every level the effective resistance
between the ends of an original edge is `203/1026` (both ends ramified) or `1459/5130`
(`lift_tower_edge`).
-/

namespace QOU.Brings.LiftedTriangulation

open MathlibExt.Electrical

theorem triFL_sides_bool :
    triFL.all (fun t => adjF t.1 t.2.1 && adjF t.2.1 t.2.2 && adjF t.1 t.2.2) = true := by
  unfold adjF InTri; decide +kernel

theorem liftNet_sidesPos : liftNet.SidesPos triF := by
  intro t ht
  have h := List.all_eq_true.1 triFL_sides_bool t (List.mem_toFinset.1 ht)
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  simp only [liftNet, if_pos h1, if_pos h2, if_pos h3]
  norm_num

/-- The 24-vertex triangulation as level `0` of a stellar tower. -/
def liftLevel : TriLevel ℚ where
  V := Fin 24
  net := liftNet
  T := triF
  distinct := triF_distinct
  sides := liftNet_sidesPos
  conn := liftNet_connected
  loop := liftNet_loop

/-- **At every level of the infinite Kennelly tower, the original edges keep their resistance:
`203/1026` between ramified vertices, `1459/5130` otherwise.** -/
theorem lift_tower_edge (i j : Fin 24) (h : adjF i j = true) (n : ℕ) :
    (liftLevel.tower.net n).effRes (liftLevel.towerExact.ι n i) (liftLevel.towerExact.ι n j)
      = if i.val < 12 ∧ j.val < 12 then 203 / 1026 else 1459 / 5130 := by
  rw [KronTower.effRes_tower liftLevel.towerExact i j n]
  exact effRes_edge i j (by rw [cT_eq, if_pos h]; norm_num)

end QOU.Brings.LiftedTriangulation
