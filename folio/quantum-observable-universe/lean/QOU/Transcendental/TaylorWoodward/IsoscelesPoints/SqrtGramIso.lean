/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPoints.HalfTanhMul

set_option autoImplicit false

/-!
# The asymptotics nearLabels isosceles tetrahedra, for all labels: `sqrt_gram_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation IsoSpace

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

/-- the amplitude at an isosceles tetrahedron -/
theorem sqrt_gram_iso (h : toEdge y ∈ tetDom) : √(gram (toEdge y)) = sinCoef ic y * wt y := by
  have P := pos_of_mem h
  have d := (mem_iff P).1 h
  have s := Real.sinh_pos_iff.2 P.1.1
  have c := cosh_sub_pos P.1.1
  have G := iG_pos d
  have hG : iG y ^ 2 = iD y := Real.sq_sqrt d.1.le
  have t : halfTanh y.1 = (Real.cosh y.1 - 1) / Real.sinh y.1 := by rw [← halfTanh_mul]; field_simp
  have n := sne_pos (ic_sq_lt d)
  have nn : sinCoef ic y ^ 2 = 1 - ic y ^ 2 := Real.sq_sqrt (by linarith [ic_sq_lt d])
  have t0 : 0 < halfTanh y.1 := by rw [t]; positivity
  rw [Real.sqrt_eq_iff_mul_self_eq h.2.2.le (by unfold wt; positivity)]
  have j := jacobi (toEdge y)
  rw [dd_iso, num_iso] at j
  have e : iN 0 y = ic y * iG y := by rw [ic]; field_simp
  rw [e] at j
  have k : Real.sinh y.1 ^ 2 * gram (toEdge y) = (Real.cosh y.1 - 1) ^ 2 * (iD y * sinCoef ic y ^ 2) := by
    rw [nn, ← hG]
    have : (toEdge y).1 = y.1 := rfl
    rw [this, ← hG] at j
    linear_combination -j
  have : gram (toEdge y) = ((Real.cosh y.1 - 1) ^ 2 * (iD y * sinCoef ic y ^ 2)) / Real.sinh y.1 ^ 2 := by rw [← k]; field_simp
  rw [this, wt, t, ← hG]
  field_simp

end IsoSpace

end

end QOU.TaylorWoodward
