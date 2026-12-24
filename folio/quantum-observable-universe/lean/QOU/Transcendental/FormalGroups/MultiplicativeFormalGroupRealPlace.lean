import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import QOU.Core.MultiplicativeFormalGroupDomain

/-!
# The real place of the multiplicative formal group domain: `log (1 + s)` is additive

The archimedean step of `QOU.Core.MultiplicativeFormalGroupDomain` (the algebraic domain
statement `AdditiveOn` stays in Core): `x ↦ Real.log (1 + x)` is additive on `(-1, ∞)`.
-/

namespace QOU.Core.MultiplicativeFormalGroupDomain

section RealPlace

/-- At the real place the domain `(-1, ∞)` is a full group under `F`: `x ↦ log (1 + x)` is
additive there. -/
theorem log_one_add_additiveOn :
    AdditiveOn (Set.Ioi (-1 : ℝ)) (fun s => Real.log (1 + s)) := by
  intro x hx y hy _
  have hx' : 0 < 1 + x := by have := Set.mem_Ioi.mp hx; linarith
  have hy' : 0 < 1 + y := by have := Set.mem_Ioi.mp hy; linarith
  simp only [one_add_F]
  exact Real.log_mul hx'.ne' hy'.ne'

end RealPlace

end QOU.Core.MultiplicativeFormalGroupDomain
