import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.DVdyEqZeroIffExp
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 9 of 10: `exists_int_dVdy_mul`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_int_dVdy_mul
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


theorem exists_int_dVdy_mul {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0)
    (hc : curve x y = 0) :
    ∃ k : ℤ, dVdy x y * y = -(k * (2 * Real.pi * Complex.I)) := by
  have hneg : (-y) ≠ 0 := neg_ne_zero.mpr hy
  set S : ℂ := Complex.log (1 - y) + Complex.log (1 - x * y) + Complex.log (1 - y / x)
    - 2 * Complex.log (-y) with hS
  -- the exponentiated saddle, from the curve
  have hsad : (1 - y) * (1 - x * y) * (1 - y / x) = y ^ 2 := by
    have := (deformed_saddle_iff_curve x y).mpr hc
    field_simp
    linear_combination -this
  -- so `exp S = 1`
  have hexp : Complex.exp S = 1 := by
    rw [hS]
    rw [Complex.exp_sub, Complex.exp_add, Complex.exp_add,
      Complex.exp_log h1, Complex.exp_log h2, Complex.exp_log h3]
    rw [show (2 : ℂ) * Complex.log (-y) = Complex.log (-y) + Complex.log (-y) by ring,
      Complex.exp_add, Complex.exp_log hneg]
    rw [hsad]
    field_simp
  obtain ⟨k, hk⟩ := Complex.exp_eq_one_iff.mp hexp
  refine ⟨k, ?_⟩
  have hdv : dVdy x y * y = -S := by
    unfold dVdy
    rw [hS]
    field_simp
    ring
  rw [hdv, hk]


end QOU.QBeta.FiveTwoDeformedSaddle
