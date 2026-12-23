/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Topology.Algebra.Polynomial
import MathlibExt.PhaseClass
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiAnalyticAtZero
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiClassSum
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.EqZeroOfTendstoInv

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `laurent_class_sum`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- **The polar parts and constant terms cancel in each phase class.** -/
theorem laurent_class_sum (hn : 3 ≤ n) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0)
    (hc : Pairwise fun i j => Nat.Coprime (p i) (p j)) (r : ℤ) {A : ℤ → ℂ[X]} {R : ℤ → ℂ → ℂ}
    (hR : ∀ m, AnalyticAt ℂ (R m) 0) (hA : ∀ (m : ℤ) (u : ℂ), u ≠ 0 → Phi p (m * π * I + u) = (A m).eval u⁻¹ + u * R m u) :
    ∑ m ∈ phaseClass (∏ i, p i) r, A m = 0 := by
  obtain ⟨c, h⟩ := Phi_class_sum p hp hc r
  obtain ⟨h1, h2⟩ := Phi_analyticAt_zero hn p
  refine eq_zero_of_tendsto_inv ?_
  have h3 : AnalyticAt ℂ (fun u => c * Phi p u - ∑ m ∈ phaseClass (∏ i, p i) r, u * R m u) 0 :=
    (analyticAt_const.mul h1).sub (Finset.analyticAt_fun_sum _ fun m _ => analyticAt_id.mul (hR m))
  have h4 := h3.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
  simp only [h2, zero_mul, mul_zero, Finset.sum_const_zero, sub_zero] at h4
  refine h4.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with u hu
  rw [← h u, Finset.sum_congr rfl fun m _ => hA m u hu, Finset.sum_add_distrib, eval_finset_sum]; ring

end QOU.Mass.AndersenMistegard
