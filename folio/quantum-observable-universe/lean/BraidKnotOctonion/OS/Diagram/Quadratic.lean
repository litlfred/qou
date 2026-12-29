/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Tactic.LinearCombination

/-!
# Solving `z = q - q⁻¹`

Over the free quadratic extension `R[q] / (q² - z q - 1)` the parameter `z` has the form `q - q⁻¹`.
The constant term is an `R`-linear retraction.
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open Polynomial

noncomputable section

variable {R : Type*} [CommRing R] (z : R)

/-- `q² - z q - 1` -/
def quadPoly : R[X] := X ^ 2 + (C (-z) * X + C (-1))

theorem quadPoly_monic : (quadPoly z).Monic :=
  monic_X_pow_add ((degree_linear_le).trans_lt (by norm_num))

/-- `R[q] / (q² - z q - 1)` -/
abbrev Quad := AdjoinRoot (quadPoly z)

/-- The class of `q`. -/
def qr : Quad z := AdjoinRoot.root (quadPoly z)

theorem qr_mul : qr z * (qr z - algebraMap R (Quad z) z) = 1 := by
  have h : AdjoinRoot.mk (quadPoly z) (X ^ 2 + (C (-z) * X + C (-1))) = 0 := AdjoinRoot.mk_self
  have h2 : qr z ^ 2 + (-algebraMap R (Quad z) z * qr z + -1) = 0 := by
    rw [map_add, map_add, map_mul, map_pow, AdjoinRoot.mk_X, AdjoinRoot.mk_C, AdjoinRoot.mk_C,
      map_neg, map_neg, map_one] at h
    exact h
  linear_combination h2

/-- The constant term. -/
def quadRetr : Quad z →ₗ[R] R := (lcoeff R 0).comp (AdjoinRoot.modByMonicHom (quadPoly_monic z))

theorem quadRetr_one : quadRetr z 1 = 1 := by
  nontriviality R
  have h : (1 : Quad z) = AdjoinRoot.mk (quadPoly z) 1 := (map_one _).symm
  rw [quadRetr, LinearMap.comp_apply, h, AdjoinRoot.modByMonicHom_mk,
    (modByMonic_eq_self_iff (quadPoly_monic z)).2]
  · simp
  · rw [degree_one, quadPoly, degree_add_eq_left_of_degree_lt, degree_X_pow]
    · norm_num
    · rw [degree_X_pow]; exact degree_linear_le.trans_lt (by norm_num)

end

end QOU.OrientedSkein.Diagram
