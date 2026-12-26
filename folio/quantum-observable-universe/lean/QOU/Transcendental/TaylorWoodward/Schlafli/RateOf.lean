/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.First23Mem

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `rate_of`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the general step for one edge: `e` moves it to the first place -/
theorem rate_of {e : EdgeSpace → EdgeSpace} (h : y ∈ tetDom) (hm : e y ∈ tetDom) (hg : gram (e y) = gram y) {N' Q' R : ℝ}
    (hN : HasDerivAt (fun t => angleTop 0 (e (shift y t))) (Real.sinh y.1 * N') 0)
    (hQ : HasDerivAt (fun t => faceProd (e (shift y t))) (Real.sinh y.1 * Q') 0)
    (r : -(N' * faceProd (e y) - angleTop 0 (e y) * Q' / 2) = R * faceProd (e y)) :
    HasDerivAt (fun t => edgeAngle (e (shift y t))) (Real.sinh y.1 * R / (Real.sinh (e y).1 * √(gram y))) 0 := by
  refine angle_rate (S := Real.sinh y.1) (R := R) hN hQ ?_ (Real.sinh_pos_iff.2 hm.1.1) h.2.2 ?_ ?_
  · rw [shift_zero]; exact dd_pos (tetDom_subset hm)
  · rw [shift_zero, ← hg]; exact jacobi (e y)
  · rw [shift_zero]; linear_combination Real.sinh y.1 * r

end EdgeSpace

end

end QOU.TaylorWoodward
