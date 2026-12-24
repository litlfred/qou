/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Residues along horizontal lines

Archimedean step: T3 `HasPolarPart.comp_affine`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

variable {f g : ℂ → ℂ} {p : ℂ} {A B : ℂ[X]}

/-- change of the variable `w = c z + d` -/
theorem HasPolarPart.comp_affine {c d q : ℂ} (hc : c ≠ 0) (hq : c * q + d = p) (hf : HasPolarPart f p A) :
    HasPolarPart (fun z => f (c * z + d)) q (A.comp (C c⁻¹ * X)) := by
  obtain ⟨u, hu, he⟩ := hf
  refine ⟨fun z => u (c * z + d), ?_, ?_⟩
  · exact AnalyticAt.comp' (by rw [hq]; exact hu) (by fun_prop)
  · have ht : Tendsto (fun z => c * z + d) (𝓝[≠] q) (𝓝[≠] p) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · rw [← hq]; exact ((by fun_prop : Continuous fun z => c * z + d).tendsto q).mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with z hz h
        exact hz (mul_left_cancel₀ hc (add_right_cancel ((h : c * z + d = p).trans hq.symm)))
    filter_upwards [ht.eventually he] with z hz
    rw [hz, eval_comp, eval_mul, eval_C, eval_X, ← mul_inv]
    congr 3; rw [← hq]; ring

end Complex.LineResidue
