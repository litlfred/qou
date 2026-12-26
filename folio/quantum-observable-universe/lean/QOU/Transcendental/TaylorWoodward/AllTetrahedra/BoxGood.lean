/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.Univ02

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `box_good`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace} {r : ℝ}

/-- moves inside a box of nondegenerate tetrahedra -/
theorem box_good (H : IsPhase Φ) (hB : ∀ y, Box p r y → y ∈ tetDom) {u v : EdgeSpace} (hu : Box p r u) (hv : Box p r v)
    (G : Good Φ univ u) : Good Φ univ v := by
  obtain ⟨x, f, a, b, c, d⟩ := u
  obtain ⟨x', f', a', b', c', d'⟩ := v
  obtain ⟨u1, u2, u3, u4, u5, u6⟩ := hu
  obtain ⟨v1, v2, v3, v4, v5, v6⟩ := hv
  -- the edge 01
  have g1 : Good Φ univ (x', f, a, b, c, d) := G.move_univ H fun t ht => hB _ ⟨abs_uIcc u1 v1 ht, u2, u3, u4, u5, u6⟩
  -- the edge 02
  have m1 := hB (x', f, a, b, c, d) ⟨v1, u2, u3, u4, u5, u6⟩
  have g2 : Good Φ univ (a', d, x', b, c, f) := (univ12 H m1 g1).move_univ H fun t ht =>
    swap12_mem (hB (x', f, t, b, c, d) ⟨v1, u2, abs_uIcc u3 v3 ht, u4, u5, u6⟩)
  have m2 := hB (x', f, a', b, c, d) ⟨v1, u2, v3, u4, u5, u6⟩
  have g2' : Good Φ univ (x', f, a', b, c, d) := univ12 H (swap12_mem m2) g2
  -- the edge 12
  have g3 : Good Φ univ (b', c, a', x', f, d) := (univ02 H m2 g2').move_univ H fun t ht =>
    swap02_mem (hB (x', f, a', t, c, d) ⟨v1, u2, v3, abs_uIcc u4 v4 ht, u5, u6⟩)
  have m3 := hB (x', f, a', b', c, d) ⟨v1, u2, v3, v4, u5, u6⟩
  have g3' : Good Φ univ (x', f, a', b', c, d) := univ02 H (swap02_mem m3) g3
  have g3'' : Good Φ univ (x', f, c, d, a', b') := univ23 H m3 g3'
  have n3 := swap23_mem m3
  -- the edge 03
  have g4 : Good Φ univ (c', b', x', d, a', f) := (univ12 H n3 g3'').move_univ H fun t ht =>
    swap12_mem (swap23_mem (hB (x', f, a', b', t, d) ⟨v1, u2, v3, v4, abs_uIcc u5 v5 ht, u6⟩))
  have m4 := swap23_mem (hB (x', f, a', b', c', d) ⟨v1, u2, v3, v4, v5, u6⟩)
  have g4' : Good Φ univ (x', f, c', d, a', b') := univ12 H (swap12_mem m4) g4
  -- the edge 13
  have g5 : Good Φ univ (d', a', c', x', f, b') := (univ02 H m4 g4').move_univ H fun t ht =>
    swap02_mem (swap23_mem (hB (x', f, a', b', c', t) ⟨v1, u2, v3, v4, v5, abs_uIcc u6 v6 ht⟩))
  have m5 := swap23_mem (hB (x', f, a', b', c', d') ⟨v1, u2, v3, v4, v5, v6⟩)
  -- the edge 23
  have g6 : Good Φ univ (d', a', f, b', c', x') := univ23 H (swap02_mem m5) g5
  have g6' : Good Φ univ (f', x', d', b', c', a') := (univ12 H (swap23_mem (swap02_mem m5)) g6).move_univ H fun t ht =>
    swap12_mem (swap23_mem (swap02_mem (swap23_mem (hB (x', t, a', b', c', d') ⟨v1, abs_uIcc u2 v2 ht, v3, v4, v5, v6⟩))))
  have m6 := hB (x', f', a', b', c', d') ⟨v1, v2, v3, v4, v5, v6⟩
  have g7 : Good Φ univ (d', a', f', b', c', x') := univ12 H (swap12_mem (swap23_mem (swap02_mem (swap23_mem m6)))) g6'
  have g8 : Good Φ univ (d', a', c', x', f', b') := univ23 H (swap23_mem (swap02_mem (swap23_mem m6))) g7
  have g9 : Good Φ univ (x', f', c', d', a', b') := univ02 H (swap02_mem (swap23_mem m6)) g8
  exact univ23 H (swap23_mem m6) g9

end Lab

end

end QOU.TaylorWoodward
