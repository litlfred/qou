/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli

set_option autoImplicit false

/-!
# The phase of a tetrahedron and its derivative
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the sum of the lengths times the exterior angles -/
def angleSum (y : EdgeSpace) : ℝ := y.1 * edgeAngle y + y.2.1 * edgeAngle (first23 y) + y.2.2.1 * edgeAngle (swap12 y) + y.2.2.2.1 * edgeAngle (swap02 y) +
  y.2.2.2.2.1 * edgeAngle (first03 y) + y.2.2.2.2.2 * edgeAngle (first13 y)

/-- **the phase of a tetrahedron** -/
def phase (y : EdgeSpace) : ℝ := angleSum y - 2 * gvol y

open MathlibExt.SchlafliAlgebra in
theorem phase_deriv (h : y ∈ tetDom) : HasDerivAt (fun t => phase (shift y t)) (edgeAngle y) 0 := by
  obtain ⟨r1, r2, r3, r4, r5, r6⟩ := rates h
  have v := gvol_deriv h
  have i1 : HasDerivAt (fun t : ℝ => y.1 + t) 1 0 := (hasDerivAt_id 0).const_add y.1
  have d := (((((i1.mul r1).add (r2.const_mul y.2.1)).add (r3.const_mul y.2.2.1)).add (r4.const_mul y.2.2.2.1)).add
    (r5.const_mul y.2.2.2.2.1)).add (r6.const_mul y.2.2.2.2.2) |>.sub (v.const_mul 2)
  refine d.congr_deriv ?_
  obtain ⟨⟨h1, h2, h3, h4, h5, h6⟩, -, g⟩ := h
  have rg := Real.sqrt_pos.2 g
  have k : ∀ l : ℝ, 0 < l → mass (pair (Real.cosh l)) = l / (2 * Real.sinh l) := fun l hl => by
    have s := Real.sinh_pos_iff.2 hl
    rw [eq_div_iff (by positivity), mul_comm]; exact mass_pair l
  rw [k _ h1, k _ h2, k _ h3, k _ h4, k _ h5, k _ h6, shift_zero]
  have s1 := Real.sinh_pos_iff.2 h1
  have s2 := Real.sinh_pos_iff.2 h2
  have s3 := Real.sinh_pos_iff.2 h3
  have s4 := Real.sinh_pos_iff.2 h4
  have s5 := Real.sinh_pos_iff.2 h5
  have s6 := Real.sinh_pos_iff.2 h6
  generalize (Rx _ _ _ _ _ _ _ _ : ℝ) = ρ1
  generalize (Ra _ _ _ _ _ _ _ : ℝ) = ρ3
  generalize (Rb _ _ _ _ _ _ _ : ℝ) = ρ4
  generalize (Rc _ _ _ _ _ _ _ : ℝ) = ρ5
  generalize (Rd _ _ _ _ _ _ _ : ℝ) = ρ6
  generalize (Rf _ : ℝ) = ρ2
  generalize Real.sinh y.1 = σ1 at *
  generalize Real.sinh y.2.1 = σ2 at *
  generalize Real.sinh y.2.2.1 = σ3 at *
  generalize Real.sinh y.2.2.2.1 = σ4 at *
  generalize Real.sinh y.2.2.2.2.1 = σ5 at *
  generalize Real.sinh y.2.2.2.2.2 = σ6 at *
  generalize √(gram y) = γ at *
  generalize edgeAngle y = τ
  field_simp
  ring

end EdgeSpace

end

end QOU.TaylorWoodward
