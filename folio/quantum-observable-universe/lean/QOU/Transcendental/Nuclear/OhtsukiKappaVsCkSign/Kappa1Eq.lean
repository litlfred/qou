import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic
import QOU.Nuclear.OhtsukiKappaSign

/-!
# `OhtsukiKappaVsCkSign`, step 1 of 11: `kappa1_eq`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T3 kappa1_eq
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign

open Real

/-! ## The DERIVED Ohtsuki closed forms (ℝ instantiation)

Transcendental subgraph (moved 2026-11-27, bean `qou-gfsr`). The positivity
and the sign obstruction are proved over any ordered field in
`QOU.Nuclear.OhtsukiKappaSign`, with `√3` and `π` as ring symbols `s`, `p`.
This module only instantiates them at `s = √3`, `p = π` in `ℝ`. -/

open QOU.QBeta.OhtsukiKappaSign

/-- Ohtsuki `κ₁ = 11√3π/108` (odd rung, ℚ(√3)·π). -/
noncomputable def kappa1 : ℝ := kappa1Sym (Real.sqrt 3) Real.pi
/-- Ohtsuki `κ₂ = 2π²/27` (even rung, ℚ·π²). -/
noncomputable def kappa2 : ℝ := kappa2Sym Real.pi
/-- Ohtsuki `κ₃ = 1081√3π³/21870` (odd rung). -/
noncomputable def kappa3 : ℝ := kappa3Sym (Real.sqrt 3) Real.pi
/-- Ohtsuki `κ₄ = 98π⁴/729` (even rung). -/
noncomputable def kappa4 : ℝ := kappa4Sym Real.pi

theorem kappa1_eq : kappa1 = 11 * Real.sqrt 3 * Real.pi / 108 := rfl

end QOU.QBeta.OhtsukiKappaVsCkSign
