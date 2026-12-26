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
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.EvenSeriesUnique

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `borelClause_unique`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- The coefficients of the trivial connection are determined by clause 2. -/
theorem borelClause_unique (X : SeifertWRTData) {c c' : ℕ → ℂ} (h : X.BorelClause c) (h' : X.BorelClause c') : c = c' := by
  obtain ⟨r, hr, h⟩ := h
  obtain ⟨r', hr', h'⟩ := h'
  have hG : ∀ l : ℕ, Gamma ((l : ℂ) + 1 / 2) ≠ 0 := fun l => by
    have e : Gamma ((l : ℂ) + 1 / 2) = ((Real.Gamma (l + 1 / 2) : ℝ) : ℂ) := by rw [← Gamma_ofReal]; push_cast; rfl
    rw [e]; exact ofReal_ne_zero.2 (Real.Gamma_pos_of_pos (by positivity)).ne'
  have := even_series_unique (d := fun l => (c l - c' l) / Gamma (l + 1 / 2)) (lt_min hr hr') fun s hs hsr => by
    have h1 := (h s hs (hsr.trans_le (min_le_left _ _))).sub (h' s hs (hsr.trans_le (min_le_right _ _)))
    rw [sub_self] at h1
    exact h1.congr_fun fun l => by ring
  funext l
  exact sub_eq_zero.1 ((div_eq_zero_iff.1 (this l)).resolve_right (hG l))

end QOU.Mass.AndersenMistegard
