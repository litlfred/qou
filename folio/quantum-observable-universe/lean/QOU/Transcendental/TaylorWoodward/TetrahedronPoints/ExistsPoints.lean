/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.PointOfFrame

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `exists_points`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

theorem exists_points {y : EdgeSpace} (h : y ∈ tetDom) : ∃ p : Fin 4 → H3, edges p = y := by
  obtain ⟨x, f, a, b, c, d⟩ := y
  have m := first23_mem h
  have T2 : 0 < triDet f b d := h.2.1.2.2.2
  have g0 := h.2.2
  obtain ⟨⟨h1, h2, h3, h4, h5, h6⟩, -, -⟩ := h
  dsimp only at h1 h2 h3 h4 h5 h6
  have j := jacobi (first23 (x, f, a, b, c, d))
  have gg : gram (first23 (x, f, a, b, c, d)) = gram (x, f, a, b, c, d) := by unfold gram first23 swap12 swap23 swap02; ring
  rw [gg] at j
  have s := Real.sinh_pos_iff.2 h2
  have sq := Real.sinh_sq f
  have ru := Real.sqrt_pos.2 T2
  have rw' := Real.sqrt_pos.2 g0
  have eu := Real.sq_sqrt T2.le
  have ew := Real.sq_sqrt g0.le
  have cx := Real.cosh_pos x
  simp only [faceProd, angleTop, angleNum, first23, swap12, swap23, swap02, Real.cosh_zero] at j
  obtain ⟨k1, k2, k3, k4, k5⟩ := frame_solution (X := Real.cosh x) (A := Real.cosh a) (C := Real.cosh c) (w := √(gram (x, f, a, b, c, d))) 
    (mul_inv_cancel₀ s.ne') (mul_inv_cancel₀ ru.ne') sq (eu.trans rfl) rfl (by rw [eu, ew]; unfold triDet at j ⊢; linear_combination j)
  obtain ⟨p2, e2⟩ := point_of_frame (α := 1) (β := 0) (γ := 0) (δ := 0) one_pos (by norm_num)
  obtain ⟨p3, e3⟩ := point_of_frame (α := Real.cosh f) (β := Real.sinh f) (γ := 0) (δ := 0) (Real.cosh_pos f) (by rw [sq]; ring)
  obtain ⟨p1, e1⟩ := point_of_frame (β := (Real.cosh b * Real.cosh f - Real.cosh d) * (Real.sinh f)⁻¹) (γ := √(triDet f b d) * (Real.sinh f)⁻¹) (δ := 0)
    (Real.cosh_pos b) (by linear_combination k1)
  obtain ⟨p0, e0⟩ := point_of_frame (Real.cosh_pos a) k5
  have inj : ∀ {p q : H3} {l : ℝ}, 0 < l → bil (1 / 2) (coneVec p) (coneVec q) = Real.cosh l → dist p q = l := fun {p q l} hl e => by
    rw [bil_vec] at e
    exact le_antisymm (H3.le_of_cosh_le dist_nonneg hl.le e.le) (H3.le_of_cosh_le hl.le dist_nonneg e.ge)
  refine ⟨![p0, p1, p2, p3], ?_⟩
  have d01 : dist p0 p1 = x := inj h1 (by rw [e0, e1, bil_frame]; linear_combination k4)
  have d23 : dist p2 p3 = f := inj h2 (by rw [e2, e3, bil_frame]; ring)
  have d02 : dist p0 p2 = a := inj h3 (by rw [e0, e2, bil_frame]; ring)
  have d12 : dist p1 p2 = b := inj h4 (by rw [e1, e2, bil_frame]; ring)
  have d03 : dist p0 p3 = c := inj h5 (by rw [e0, e3, bil_frame]; linear_combination k3)
  have d13 : dist p1 p3 = d := inj h6 (by rw [e1, e3, bil_frame]; linear_combination k2)
  simp only [edges, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  rw [d01, d23, d02, d12, d03, d13]

end

end QOU.TaylorWoodward
