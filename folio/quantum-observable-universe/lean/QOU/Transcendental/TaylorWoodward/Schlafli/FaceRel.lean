/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.MassEdge

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `face_rel`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the three relations of a face -/
theorem face_rel {C : Fin 3 → Fin 3 → ℝ} (U : Unital C) {x y z : ℝ} (h1 : C 0 1 = x) (h2 : C 0 2 = y) (h3 : C 1 2 = z) :
    2 * (moment C 0 + x * moment C 1 + y * moment C 2) = mass (pair z) ∧
    2 * (x * moment C 0 + moment C 1 + z * moment C 2) = mass (pair y) ∧
    2 * (y * moment C 0 + z * moment C 1 + moment C 2) = mass (pair x) := by
  have d := U.diag
  have s := U.symm
  refine ⟨?_, ?_, ?_⟩
  · have := parts_mass U 0
    rw [Fin.sum_univ_three, d, h1, h2, one_mul] at this
    rw [this, pair_ext (C := drop C 0) (c := z) (d _) h3 ((s _ _).trans h3) (d _)]
  · have := parts_mass U 1
    rw [Fin.sum_univ_three, d, s 1 0, h1, h3, one_mul] at this
    rw [this, pair_ext (C := drop C 1) (c := y) (d _) h2 ((s _ _).trans h2) (d _)]
  · have := parts_mass U 2
    rw [Fin.sum_univ_three, d, s 2 0, s 2 1, h2, h3, one_mul] at this
    rw [this, pair_ext (C := drop C 2) (c := x) (d _) h1 ((s _ _).trans h1) (d _)]

end EdgeSpace

end

end QOU.TaylorWoodward
