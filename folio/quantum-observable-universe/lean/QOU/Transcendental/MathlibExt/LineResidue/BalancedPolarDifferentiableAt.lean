/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import MathlibExt.BalancedPolarPart

/-!
# Residues along horizontal lines

Archimedean step: T3 `balancedPolar_differentiableAt`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- The balanced polar part is differentiable away from `a` and `b`. -/
theorem balancedPolar_differentiableAt {b a s : ℂ} (A : ℂ[X]) (ha : s ≠ a) (hb : s ≠ b) : DifferentiableAt ℂ (fun s => balancedPolar A (s - a)⁻¹ (s - b)⁻¹) s := by
  have h1 : DifferentiableAt ℂ (fun s => (s - a)⁻¹) s := (by fun_prop : DifferentiableAt ℂ (fun s => s - a) s).inv (sub_ne_zero.2 ha)
  have h2 : DifferentiableAt ℂ (fun s => (s - b)⁻¹) s := (by fun_prop : DifferentiableAt ℂ (fun s => s - b) s).inv (sub_ne_zero.2 hb)
  unfold balancedPolar
  exact ((h1.sub h2).const_mul _).add (DifferentiableAt.fun_sum fun r _ => (h1.pow _).const_mul _)

end Complex.LineResidue
