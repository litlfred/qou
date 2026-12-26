/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge

A tetrahedron with `l₀₂ = l₁₂ = A`, `l₀₃ = l₁₃ = B`, `l₂₃ = f` and `l₀₁ = x`. The cosine of the exterior angle
at the edge `01` is `iN 0 / iG`, and it is smooth down to `x = 0`.
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

/-- `(x, f, A, B)` -/
abbrev IsoSpace : Type := ℝ × (ℝ × ℝ × ℝ)

namespace IsoSpace

/-- the middle coefficient for the step `h` -/
def iN (h : ℝ) (y : IsoSpace) : ℝ :=
  (Real.cosh y.1 + Real.cosh h) * Real.cosh y.2.1 - 2 * Real.cosh y.2.2.1 * Real.cosh y.2.2.2

/-- the product of the two reduced face determinants -/
def iD (y : IsoSpace) : ℝ :=
  (2 * Real.cosh y.2.2.1 ^ 2 - 1 - Real.cosh y.1) * (2 * Real.cosh y.2.2.2 ^ 2 - 1 - Real.cosh y.1)

/-- its root -/
def iG (y : IsoSpace) : ℝ := √(iD y)

/-- the cosine of the exterior angle -/
def ic (y : IsoSpace) : ℝ := iN 0 y / iG y

/-- the domain: positive reduced face determinants, and an angle strictly between `0` and `π` -/
def isoDom : Set IsoSpace := {y | 0 < iD y ∧ iN 0 y ^ 2 < iD y}

theorem contDiff_iN {n : ℕ∞} : ContDiff ℝ n fun z : ℝ × IsoSpace => iN z.1 z.2 := by
  have c := Real.contDiff_cosh (n := n)
  have x := c.comp (contDiff_fst.comp contDiff_snd : ContDiff ℝ n fun z : ℝ × IsoSpace => z.2.1)
  have h := c.comp (contDiff_fst : ContDiff ℝ n fun z : ℝ × IsoSpace => z.1)
  have q : ContDiff ℝ n fun z : ℝ × IsoSpace => z.2.2 := contDiff_snd.comp contDiff_snd
  have f := c.comp (contDiff_fst.comp q)
  have a := c.comp (contDiff_fst.comp (contDiff_snd.comp q))
  have b := c.comp (contDiff_snd.comp (contDiff_snd.comp q))
  exact ((x.add h).mul f).sub ((contDiff_const.mul a).mul b)

end IsoSpace

end

end QOU.TaylorWoodward
