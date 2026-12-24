import L6.GlueAlg
open QOU.BraidsAndKnots.RationalAssociator.U4NF QOU.BraidsAndKnots.RationalAssociator QOU.BraidsAndKnots.RationalAssociator.Natural
namespace L6
local notation "U" => U4 7
set_option maxHeartbeats 0 in
/-- **The degree-6 pentagon, from the Lie form.** -/
theorem pentagon_seven_lie :
    Pentagon (1 + phiDeg2 + phiDeg4 + phiDeg6) (t 7 0) (t 7 1) (t 7 3) (t 7 4) (t 7 5) := by
  have hp := pieces (A := a hD) (T := Tgen hD) (rules hD) (Tgen_central hD) hz
  have hd := defect_ev (A := a hD) (T := Tgen hD) (rules hD) (Tgen_central hD) hz
  simp only [subs, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
    ev_append, ev_P12, ev_P13, ev_P23, ev_P24, ev_P34] at hp
  obtain ⟨p0a, p0b, p0c, p1a, p1b, p1c, p2a, p2b, p2c, p3a, p3b, p3c, p4a, p4b, p4c⟩ := hp
  simp only [B2L, B4L, B6L, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    Matrix.cons_val] at hd
  rw [p0a, p0b, p0c, p1a, p1b, p1c, p2a, p2b, p2c, p3a, p3b, p3c, p4a, p4b, p4c] at hd
  unfold Pentagon
  simp only [map_add, map_one, phiDeg2_lie, phiDeg4_lie, phiDeg6_lie, map_smul, map_mul, eval_Bf]
  have f1 : ∀ i : Fin 6, t 7 i ∈ Fil 7 1 := fun i => t_mem_Fil_one i
  have m : ∀ {x y : U}, x ∈ Fil 7 1 → y ∈ Fil 7 1 →
      evL x y B2T ∈ Fil 7 2 ∧ evL x y B4T ∈ Fil 7 4 ∧ evL x y B6T ∈ Fil 7 6 := fun hx hy =>
    ⟨evL_mem hx hy 2 _ deg_B2T, evL_mem hx hy 4 _ deg_B4T, evL_mem hx hy 6 _ deg_B6T⟩
  obtain ⟨m20, m40, m60⟩ := m (f1 0) (add_mem (f1 3) (f1 4))
  obtain ⟨m21, m41, m61⟩ := m (add_mem (f1 1) (f1 3)) (f1 5)
  obtain ⟨m22, m42, m62⟩ := m (f1 3) (f1 5)
  obtain ⟨m23, m43, m63⟩ := m (add_mem (f1 0) (f1 1)) (add_mem (f1 4) (f1 5))
  obtain ⟨m24, m44, m64⟩ := m (f1 0) (f1 3)
  exact alg m20 m40 m60 m21 m41 m61 m22 m42 m62 m23 m43 m63 m24 m44 m64 hd

end L6
