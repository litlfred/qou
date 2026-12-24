/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatAngles.FlatSigns

set_option autoImplicit false

/-!
# The angles of a flat tetrahedron: `gram_deriv`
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

/-- the derivative of the Gram determinant along the first edge -/
theorem gram_deriv (y : EdgeSpace) (s : ℝ) : HasDerivAt (fun s => gram (shift y s)) (-(2 * Real.sinh (y.1 + s) * angleTop 0 (first23 (shift y s)))) s := by
  have hx : HasDerivAt (fun s : ℝ => Real.cosh (y.1 + s)) (Real.sinh (y.1 + s)) s := by
    simpa using ((hasDerivAt_id s).const_add y.1).cosh
  obtain ⟨x, f, a, b, c, d⟩ := y
  have k : ∀ s, gram (shift ((x, f, a, b, c, d) : EdgeSpace) s) = (1 - Real.cosh f ^ 2) * Real.cosh (x + s) ^ 2 +
      (-2 * (Real.cosh b * Real.cosh a + Real.cosh d * Real.cosh c) + 2 * Real.cosh f * (Real.cosh a * Real.cosh d + Real.cosh c * Real.cosh b)) * Real.cosh (x + s) +
      (-(1 - (Real.cosh a ^ 2 + Real.cosh c ^ 2 + Real.cosh b ^ 2 + Real.cosh d ^ 2 + Real.cosh f ^ 2) + 2 * (Real.cosh a * Real.cosh f * Real.cosh c + Real.cosh b * Real.cosh f * Real.cosh d) +
        ((Real.cosh a * Real.cosh d) ^ 2 + (Real.cosh c * Real.cosh b) ^ 2) - 2 * (Real.cosh a * Real.cosh d * (Real.cosh c * Real.cosh b)))) := fun s => by
    simp only [gram, shift]; ring
  refine ((((hx.pow 2).const_mul (1 - Real.cosh f ^ 2)).add (hx.const_mul _)).add_const _).congr_of_eventuallyEq (Eventually.of_forall k) |>.congr_deriv ?_
  simp only [angleTop, angleNum, first23, swap12, swap23, swap02, shift, Real.cosh_zero]
  push_cast
  ring

end EdgeSpace

end

end QOU.TaylorWoodward
