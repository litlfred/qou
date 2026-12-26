/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronLengths
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge
import QOU.Transcendental.TaylorWoodward.ShortEdgeCoefficient
import QOU.Transcendental.TaylorWoodward.ThreeTermComparison
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-!
# The recurrence for isosceles tetrahedra, from a short edge on

The points are `x j = (2 j + 1) h`. From `j = M` on, a solution of the recurrence that starts close to the
oscillating function stays close to it, with an error `O(h + 1 / M)`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {K : Set IsoSpace} {y : IsoSpace}

/-- the recurrence at the edge length `y.1`, with step `2 h` -/
def IRec (h : ℝ) (y : IsoSpace) (U₁ U₀ U₂ : ℝ) : Prop :=
  (Real.sinh y.1 + Real.sinh h) * iG (shift y h) * U₁ + (Real.sinh y.1 - Real.sinh h) * iG (shift y (-h)) * U₂ =
    2 * Real.sinh y.1 * iN h y * U₀

/-- the weight that makes the recurrence symmetric -/
def wt (y : IsoSpace) : ℝ := halfTanh y.1 * iG y

/-- the outer coefficient of the symmetric recurrence -/
def rho (h : ℝ) (y : IsoSpace) : ℝ := edgeRatio y.1 h * (iG (shift y h) / √(iG (shift y (2 * h)) * iG y))

theorem rho_eq {h U : ℝ} (hx : 0 < y.1) (hx2 : 0 < y.1 + 2 * h) (h0 : 0 < iG y) (h2 : 0 < iG (shift y (2 * h))) :
    rho h y * (√(wt (shift y (2 * h))) * U) =
      (Real.sinh y.1 + Real.sinh h) * iG (shift y h) * U * √(halfTanh y.1) / (Real.sinh y.1 * √(iG y)) := by
  have t0 := halfTanh_pos hx
  have t2 := halfTanh_pos hx2
  have q0 := Real.sqrt_pos.2 h0
  have q2 := Real.sqrt_pos.2 h2
  have r0 := Real.sqrt_pos.2 t0
  have r2 := Real.sqrt_pos.2 t2
  have s := Real.sinh_pos_iff.2 hx
  rw [rho, edgeRatio, wt, shift_fst, Real.sqrt_mul t2.le, Real.sqrt_mul h2.le, Real.sqrt_div t0.le]
  generalize √(halfTanh y.1) = a at *
  generalize √(halfTanh (y.1 + 2 * h)) = b at *
  generalize √(iG y) = c at *
  generalize √(iG (shift y (2 * h))) = d at *
  field_simp

end IsoSpace

end

end QOU.TaylorWoodward
