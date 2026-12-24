/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Shifts of a simplex: the definition

The overview is in `QOU.Transcendental.SimplexShift`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.SimplexShift

open Finset

variable {ι : Type*} [Fintype ι]

/-- The factor of the coordinate `v`: `exp (∑ u, S v u * p u)`. -/
noncomputable def factor (S : ι → ι → ℝ) (p : ι → ℝ) (v : ι) : ℝ := Real.exp (∑ u, S v u * p u)

/-- **The shift of a point of the simplex**: the coordinate `v` is multiplied by `exp (∑ u, S v u * p u)`,
and then all are divided by their sum. On the edge `{v, u}` it moves `log (p v / p u)` by `S v u`. -/
noncomputable def shift (S : ι → ι → ℝ) (p : ι → ℝ) (v : ι) : ℝ :=
  p v * factor S p v / ∑ u, p u * factor S p u

end QOU.Archimedean.SimplexShift
