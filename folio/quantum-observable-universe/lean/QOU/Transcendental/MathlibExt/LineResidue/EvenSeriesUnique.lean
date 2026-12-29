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

/-!
# Residues along horizontal lines

Archimedean step: T3 `even_series_unique`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- a power series in `s²` that vanishes for small `s ≠ 0` has zero coefficients -/
theorem even_series_unique {d : ℕ → ℂ} {r : ℝ} (hr : 0 < r) (h : ∀ s : ℂ, s ≠ 0 → ‖s‖ < r → HasSum (fun l => d l * s ^ (2 * l)) 0) :
    ∀ l, d l = 0 := by
  have h1 : ∀ t : ℂ, t ≠ 0 → ‖t‖ < r ^ 2 → HasSum (fun l => t ^ l • d l) 0 := by
    intro t ht htr
    obtain ⟨s, rfl⟩ := IsAlgClosed.exists_pow_nat_eq t two_pos
    rw [norm_pow] at htr
    refine (h s (fun h0 => ht (by rw [h0]; simp)) (lt_of_pow_lt_pow_left₀ 2 hr.le htr)).congr_fun fun l => ?_
    rw [smul_eq_mul, pow_mul]; ring
  set f : ℂ → ℂ := fun t => ∑' l, t ^ l • d l with hf
  have h2 : HasFPowerSeriesAt f (FormalMultilinearSeries.ofScalars ℂ d) 0 := by
    rw [hasFPowerSeriesAt_iff]
    refine Metric.eventually_nhds_iff.2 ⟨r ^ 2, by positivity, fun t ht => ?_⟩
    rw [dist_zero_right] at ht
    simp only [FormalMultilinearSeries.coeff_ofScalars, zero_add, hf]
    rcases eq_or_ne t 0 with rfl | h0
    · exact (summable_of_ne_finset_zero (s := {0}) fun l hl => by
        rw [zero_pow (by simpa using hl), zero_smul]).hasSum
    · exact (h1 t h0 ht).summable.hasSum
  have h3 : f =ᶠ[𝓝[≠] 0] fun _ => 0 := by
    have : ∀ᶠ t in 𝓝[≠] (0:ℂ), ‖t‖ < r ^ 2 := by
      refine Filter.Eventually.filter_mono nhdsWithin_le_nhds (Metric.eventually_nhds_iff.2 ⟨r ^ 2, by positivity, fun t ht => by simpa using ht⟩)
    filter_upwards [this, self_mem_nhdsWithin] with t ht h0 using (h1 t h0 ht).tsum_eq
  have h4 : f =ᶠ[𝓝 0] fun _ => 0 :=
    (h2.analyticAt.frequently_eq_iff_eventually_eq analyticAt_const).1 h3.frequently
  have h5 := (h2.congr h4).eq_zero
  intro l
  have := congrArg (fun q : FormalMultilinearSeries ℂ ℂ ℂ => q.coeff l) h5
  exact (by simpa using this : d l = (0 : FormalMultilinearSeries ℂ ℂ ℂ).coeff l).trans rfl

end Complex.LineResidue
