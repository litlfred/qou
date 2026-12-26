/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexMoves.Room

set_option autoImplicit false

/-!
# The asymptotics move around a vertex: `eventually_room`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {S T : Set Lab} {p : EdgeSpace}

/-- the strict triangle inequalities at the three faces at the vertex `1` -/
def Room (N : Lab) : Prop := 3 ≤ N.1 ∧
  (N.1 + 3 ≤ N.2.2.1 + N.2.2.2.1 ∧ N.2.2.1 + 3 ≤ N.1 + N.2.2.2.1 ∧ N.2.2.2.1 + 3 ≤ N.1 + N.2.2.1) ∧
  (N.1 + 3 ≤ N.2.2.2.2.1 + N.2.2.2.2.2 ∧ N.2.2.2.2.1 + 3 ≤ N.1 + N.2.2.2.2.2 ∧ N.2.2.2.2.2 + 3 ≤ N.1 + N.2.2.2.2.1) ∧
  (N.2.1 + 3 ≤ N.2.2.2.1 + N.2.2.2.2.2 ∧ N.2.2.2.1 + 3 ≤ N.2.1 + N.2.2.2.2.2 ∧ N.2.2.2.2.2 + 3 ≤ N.2.1 + N.2.2.2.1)

theorem eventually_room (hp : p ∈ tetDom) : ∀ᶠ z : ℝ × Lab in nearLabels T p, Room z.2 := by
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, -⟩ := hp
  have a := triangle_of_triDet e1 e3 e4 t1
  have b := triangle_of_triDet e1 e5 e6 t2
  have c := triangle_of_triDet e2 e4 e6 t4
  filter_upwards [room (T := T) (p := p) (g := fun y => y.1) (by fun_prop) e1,
    room (T := T) (p := p) (g := fun y => y.2.2.1 + y.2.2.2.1 - y.1) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.1 + y.2.2.2.1 - y.2.2.1) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.1 + y.2.2.1 - y.2.2.2.1) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.2.2.2.2.1 + y.2.2.2.2.2 - y.1) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.1 + y.2.2.2.2.2 - y.2.2.2.2.1) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.1 + y.2.2.2.2.1 - y.2.2.2.2.2) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.2.2.2.1 + y.2.2.2.2.2 - y.2.1) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.2.1 + y.2.2.2.2.2 - y.2.2.2.1) (by fun_prop) (by linarith),
    room (T := T) (p := p) (g := fun y => y.2.1 + y.2.2.2.1 - y.2.2.2.2.2) (by fun_prop) (by linarith)]
    with z h1 h2 h3 h4 h5 h6 h7 h8 h9 h10
  refine ⟨?_, ⟨room_three h1.1 h2.2, room_three h1.1 h3.2, room_three h1.1 h4.2⟩,
    ⟨room_three h1.1 h5.2, room_three h1.1 h6.2, room_three h1.1 h7.2⟩,
    ⟨room_three h1.1 h8.2, room_three h1.1 h9.2, room_three h1.1 h10.2⟩⟩
  have e := h1.2
  simp only [pos, len] at e
  have : (4 : ℝ) < z.2.1 + 1 := lt_of_mul_lt_mul_right e h1.1.le
  have : (3 : ℝ) < z.2.1 := by linarith
  exact_mod_cast this.le

end Lab

end

end QOU.TaylorWoodward
