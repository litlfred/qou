/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.Topology.Algebra.Polynomial
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.BorelClause
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.BorelClauseUnique
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.CsSetRoot
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.ExistsLevelPolys
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussExpansion
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiAnalyticAtZero
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiEven
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PoleClause
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PolysUnique
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.ResiduesByPhase
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SeifertSphere
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.EvenTaylor

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `andersenMistegardThm2`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- **Andersen–Mistegård, Theorem 2**, for every Seifert fibered homology sphere with the surgery sum as its invariant.

Cited result: arxiv-1811.05376v4#theorem:2 -/
theorem andersenMistegardThm2 (hn : 3 ≤ n) (p : Fin n → ℕ) (h2 : ∀ j, 2 ≤ p j)
    (hc : Pairwise fun i j => Nat.Coprime (p i) (p j)) : AndersenMistegardThm2 (seifertSphere hn p h2 hc) := by
  intro hN
  have hp : ∀ j, p j ≠ 0 := fun j => by have := h2 j; omega
  have hP : ∏ j, p j ≠ 0 := Finset.prod_ne_zero_iff.2 fun j _ => hp j
  obtain ⟨A, q, hA, hq1, hq2, hS⟩ := exists_level_polys hn p hp hc
  obtain ⟨a, ha1, ha2⟩ := even_taylor (Phi_analyticAt_zero hn p).1 (Phi_even (by omega) p)
  set X := seifertSphere hn p h2 hc with hX
  set Q : ℂ → ℂ[X] := fun θ => ∑ m ∈ (Finset.Ico (0 : ℤ) (2 * (∏ j, p j : ℕ))).filter fun m => csRep (∏ j, p j) m = θ, q m with hQ
  have hexp : X.HasAsymptoticExpansion (fun θ => C (-2) * Q θ) (zeroCoeff (∏ j, p j) a) := by
    intro N
    refine (gauss_expansion hn p hp hP ha2 N).congr' ?_ EventuallyEq.rfl
    filter_upwards [eventually_ge_atTop 1] with k hk
    have h1 : X.wrt k = surgerySum p k := rfl
    have h3 : ∑ θ : X.csStar, exp (2 * π * I * k * θ) * (C (-2) * Q θ).eval (k : ℂ)
        = -2 * ∑ θ ∈ csSet p, exp (2 * π * I * k * θ) * (Q θ).eval (k : ℂ) := by
      rw [Finset.mul_sum, ← Finset.sum_coe_sort (csSet p)]
      exact Finset.sum_congr rfl fun θ _ => by rw [eval_mul, eval_C]; ring
    rw [h1, h3, hS k hk, residues_by_phase hn p hp (fun m hm hd => hN m hm hd) hA hq2 k]; ring
  refine ⟨(fun θ => C (-2) * Q θ, zeroCoeff (∏ j, p j) a), ⟨⟨fun θ => ?_, hexp⟩, borelClause X ha1, poleClause hn p h2 hc hN⟩, ?_⟩
  · refine (natDegree_C_mul_le _ _).trans (natDegree_sum_le_of_forall_le _ _ fun m _ => hq1 m)
  · rintro ⟨Z', c'⟩ ⟨⟨-, h1⟩, h3, -⟩
    exact Prod.ext (polys_unique X (Nat.mul_pos four_pos (Nat.pos_of_ne_zero hP)) (csSet_root p hP) h1 hexp) (borelClause_unique X h3 (borelClause X ha1))

end QOU.Mass.AndersenMistegard
