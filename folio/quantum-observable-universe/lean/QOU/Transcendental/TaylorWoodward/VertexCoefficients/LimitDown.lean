/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.LimitUp

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `limit_down`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the limiting relation for two labels moving in opposite ways -/
theorem limit_down (H : y ∈ tetDom) (ψ : ℝ) : down₀ 0 y * Real.cos ψ =
    down₁ 0 y * Real.cos (ψ + (-edgeAngle y + edgeAngle (swap02 y) - edgeAngle (swap02 (swap23 y))) / 2) +
      down₂ 0 y * Real.cos (ψ + (edgeAngle y + edgeAngle (swap02 y) - edgeAngle (swap02 (swap23 y))) / 2) := by
  have k := MathlibExt.Spherical.vertex_down (link H) ψ
  obtain ⟨n1, n2⟩ := half_nonneg H
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, -⟩ := H
  have s1 := Real.sinh_pos_iff.2 e1; have s4 := Real.sinh_pos_iff.2 e4; have s6 := Real.sinh_pos_iff.2 e6
  rw [half_sin e4 e6 (by rwa [triDet_comm]), half_sin e1 e4 t1, half_cos e1 e6 t2, half_cos e1 e4 t1, half_sin e1 e6 t2] at k
  have c0 := single_eq (u := Real.sinh ((y.2.2.2.1 + y.2.1 - y.2.2.2.2.2) / 2) * Real.sinh ((y.2.1 + y.2.2.2.2.2 - y.2.2.2.1) / 2))
    (X := Real.sinh y.1) s4 s6
  have c1 := pair_eq (v := Real.sinh ((y.1 + y.2.2.2.2.2 + y.2.2.2.2.1) / 2) * Real.sinh ((y.1 + y.2.2.2.2.2 - y.2.2.2.2.1) / 2))
    s1 s4 s6 n1
  have c2 := pair_eq (v := Real.sinh ((y.1 + y.2.2.2.2.1 - y.2.2.2.2.2) / 2) * Real.sinh ((y.2.2.2.2.1 + y.2.2.2.2.2 - y.1) / 2))
    s1 s4 s6 n2
  have d0 := Eq.trans (a := down₀ 0 y) (by
    unfold down₀; simp only [add_zero, sub_zero]; rw [mul_comm (Real.sinh ((y.2.2.2.1 + y.2.1 - y.2.2.2.2.2) / 2)), add_comm y.2.1 y.2.2.2.2.2]) c0.symm
  have d1 := Eq.trans (a := down₁ 0 y) (by unfold down₁; simp only [add_zero, sub_zero]; congr 1; ring) c1.symm
  have d2 := Eq.trans (a := down₂ 0 y) (by unfold down₂; simp only [add_zero, sub_zero]; congr 1; ring) c2.symm
  rw [d0, d1, d2]
  linear_combination (√(Real.sinh y.2.2.2.1 * Real.sinh y.2.2.2.2.2) * Real.sinh y.1) * k

end EdgeSpace

end

end QOU.TaylorWoodward
