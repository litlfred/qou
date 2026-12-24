/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.TriDetNonneg

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `edges_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

theorem edges_mem {p : Fin 4 → H3} (h : gram (edges p) ≠ 0) : edges p ∈ tetDom := by
  have g := gram_pos h
  have h01 := dist_pos' h (show (0 : Fin 4) ≠ 1 by decide)
  have s := Real.sinh_pos_iff.2 h01
  have j := jacobi (edges p)
  have hd : 0 < faceProd (edges p) := by
    rw [j]; exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (pow_pos s 2) g)
  have t1 : 0 ≤ triDet (dist (p 0) (p 1)) (dist (p 0) (p 2)) (dist (p 1) (p 2)) := by
    have a := dist_triangle (p 0) (p 1) (p 2)
    have b := dist_triangle (p 1) (p 0) (p 2)
    have c := dist_triangle_right (p 0) (p 1) (p 2)
    rw [dist_comm (p 1) (p 0)] at b
    exact triDet_nonneg c a b
  have t2 : 0 ≤ triDet (dist (p 0) (p 1)) (dist (p 0) (p 3)) (dist (p 1) (p 3)) := by
    have a := dist_triangle (p 0) (p 1) (p 3)
    have b := dist_triangle (p 1) (p 0) (p 3)
    have c := dist_triangle_right (p 0) (p 1) (p 3)
    rw [dist_comm (p 1) (p 0)] at b
    exact triDet_nonneg c a b
  have hd' : 0 < triDet (dist (p 0) (p 1)) (dist (p 0) (p 2)) (dist (p 1) (p 2)) *
      triDet (dist (p 0) (p 1)) (dist (p 0) (p 3)) (dist (p 1) (p 3)) := hd
  refine mem_tetDom ⟨h01, dist_pos' h (by decide), dist_pos' h (by decide), dist_pos' h (by decide), dist_pos' h (by decide), dist_pos' h (by decide)⟩
    ⟨h01, pos_of_mul_pos_left hd' t2, pos_of_mul_pos_right hd' t1, ?_⟩
  rw [j]; exact lt_add_of_pos_right _ (mul_pos (pow_pos s 2) g)

end

end QOU.TaylorWoodward
