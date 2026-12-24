/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatAngles.TopSq

set_option autoImplicit false

/-!
# The angles of a flat tetrahedron: `flat_signs`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

local macro "cos_form" : tactic => `(tactic| (
  simp only [edgeCos, angleTop, angleNum, faceProd, triDet, first23, first13, first03, swap12, swap02, swap23, Real.cosh_zero]
  congr 1 <;> first | ring1 | (congr 1; ring1)))

local macro "unf" : tactic => `(tactic| simp only [gram, angleTop, angleNum, faceProd, triDet, first23, first13, first03, swap12, swap02, swap23, Real.cosh_zero, Real.sinh_sq])

/-- the cosines of the exterior angles of a flat tetrahedron -/
structure Signs (y : EdgeSpace) (p q r : ℝ) : Prop where
  hp : p = 1 ∨ p = -1
  hq : q = 1 ∨ q = -1
  hr : r = 1 ∨ r = -1
  c01 : edgeCos y = p
  c02 : edgeCos (swap12 y) = q
  c12 : edgeCos (swap02 y) = r
  c03 : edgeCos (first03 y) = p * q
  c13 : edgeCos (first13 y) = p * r
  c23 : edgeCos (first23 y) = q * r
  ne : ¬(p = 1 ∧ q = 1 ∧ r = 1)

theorem flat_signs (F : Faces4 y) (g : gram y = 0) : ∃ p q r, Signs y p q r := by
  have e02 : angleTop 0 (swap12 y) ^ 2 = triDet y.1 y.2.2.1 y.2.2.2.1 * triDet y.2.1 y.2.2.1 y.2.2.2.2.1 := by
    rw [top_sq, gram_swap12, g]; simp only [faceProd, swap12, triDet]; ring
  have e12 : angleTop 0 (swap02 y) ^ 2 = triDet y.1 y.2.2.1 y.2.2.2.1 * triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2 := by
    have : gram (swap02 y) = gram y := by unf; ring
    rw [top_sq, this, g]; simp only [faceProd, swap02, triDet]; ring
  have e01 : angleTop 0 y ^ 2 = triDet y.1 y.2.2.1 y.2.2.2.1 * triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2 := by rw [top_sq, g, mul_zero, sub_zero]; rfl
  have m1 := top_mul₁ y
  have m2 := top_mul₂ y
  have m3 := top_mul₃ y
  rw [g, zero_mul, add_zero] at m1 m2 m3
  refine ⟨edgeCos y, edgeCos (swap12 y), edgeCos (swap02 y), ?_, ?_, ?_, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩
  · rw [cos01]; exact cos_sq F.t3 F.t2 e01
  · rw [cos02]; exact cos_sq F.t3 F.t1 e02
  · rw [cos12]; exact cos_sq F.t3 F.t0 e12
  · rw [cos03, cos02, cos01 y]; exact (cos_mul F.t3 F.t2 F.t1 m1).symm
  · rw [cos13, cos12, cos01 y]; exact (cos_mul F.t3 F.t2 F.t0 m2).symm
  · rw [cos23, cos12, cos02]; exact (cos_mul F.t3 F.t1 F.t0 m3).symm
  · rintro ⟨h1, h2, h3⟩
    have pos : ∀ {n T : ℝ}, 0 < T → n / √T = 1 → 0 < n := fun hT h => by
      rw [div_eq_one_iff_eq (Real.sqrt_pos.2 hT).ne'] at h; rw [h]; exact Real.sqrt_pos.2 hT
    rw [cos01] at h1; rw [cos02] at h2; rw [cos12] at h3
    have n1 := pos (mul_pos F.t3 F.t2) h1
    have n2 := pos (mul_pos F.t3 F.t1) h2
    have n3 := pos (mul_pos F.t3 F.t0) h3
    have R := row y
    rw [g] at R
    have := F.t3
    have := mul_pos (Real.cosh_pos y.2.1) n1
    have := mul_pos (Real.cosh_pos y.2.2.2.2.2) n2
    have := mul_pos (Real.cosh_pos y.2.2.2.2.1) n3
    linarith

end EdgeSpace

end

end QOU.TaylorWoodward
