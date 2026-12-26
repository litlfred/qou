/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.AngleStructure.Triangulation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The angles of a singular similarity structure

The structure, and the sines of its angles. The overview is in `RivinSimilarityStructure.lean`.

Archimedean step: T3 sin_angle_pos (the sign of the sine).
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.RivinSimilarityStructure

open MathlibExt.AngleStructure

variable {F : Type*}

/-- The angles of a singular similarity structure. -/
structure SimilarityStructure (F : Type*) where
  /-- The angle at a corner. -/
  angle : F × ZMod 3 → ℝ
  angle_pos : ∀ c, 0 < angle c
  angle_sum : ∀ f, ∑ i, angle (f, i) = Real.pi

/-- The angles are in `(0, π)`, so their sines are positive. -/
theorem sin_angle_pos (x : SimilarityStructure F) (s : F × ZMod 3) : 0 < Real.sin (x.angle s) := by
  obtain ⟨f, i⟩ := s
  refine Real.sin_pos_of_pos_of_lt_pi (x.angle_pos _) ?_
  have h1 := Triangulation.sum_face x.angle f i
  rw [x.angle_sum f] at h1
  have h2 := x.angle_pos (f, i + 1)
  have h3 := x.angle_pos (f, i + 2)
  linarith

end QOU.BraidKnotOctonion.RivinSimilarityStructure
