/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FiveTwoStokesSource

/-!
# The first column of the Stokes matrix `S⁺` of `5₂`

The `q`-difference equation of the series `y^k_μ` has order three, so the vector `(y⁰₁, -y¹₁, y¹₁ + y²₁)` is a
combination of the three rows `(y⁰_μ, y¹_μ, y²_μ)`, `μ = 0, 1, 2`. The coefficients are power series over any
commutative ring, and they are entries of the first column of `S⁺(q)`:

  `-S⁺₃₁`,  `S⁺₂₁ - 3 S⁺₁₁`,  `S⁺₁₁`.

This is the algebraic half of the statement that the first column of `S⁺` connects the state integral of `5₂` with
the state integral of its mirror image. The analytic half is in
`QOU.Transcendental.QCalculus.FiveTwoConnection`.
-/

namespace QCalculus.FiveTwoStokesQSeries

open PowerSeries Finset QDifferenceDuality ArrayThree Mat3

variable (R : Type*) [CommRing R]

/-- **The first column of `S⁺`**, applied to the three rows of series. -/
theorem stokesPlus_column :
    (-(stokesPlus R).a20 * y R 0 0 + ((stokesPlus R).a10 - 3 * (stokesPlus R).a00) * y R 0 1 +
        (stokesPlus R).a00 * y R 0 2 = y R 0 1) ∧
      (-(stokesPlus R).a20 * y R 1 0 + ((stokesPlus R).a10 - 3 * (stokesPlus R).a00) * y R 1 1 +
        (stokesPlus R).a00 * y R 1 2 = -y R 1 1) ∧
      -(stokesPlus R).a20 * y R 2 0 + ((stokesPlus R).a10 - 3 * (stokesPlus R).a00) * y R 2 1 +
        (stokesPlus R).a00 * y R 2 2 = y R 1 1 + y R 2 1 := by
  have h := tr_B_con_A R 0
  have h00 := congrArg Mat3.a00 h
  have h01 := congrArg Mat3.a01 h
  have h02 := congrArg Mat3.a02 h
  have h10 := congrArg Mat3.a10 h
  have h11 := congrArg Mat3.a11 h
  have h12 := congrArg Mat3.a12 h
  have h20 := congrArg Mat3.a20 h
  have h21 := congrArg Mat3.a21 h
  have h22 := congrArg Mat3.a22 h
  simp only [mul, tr, A, B, con, gram, pow_zero, zero_add] at h00 h01 h02 h10 h11 h12 h20 h21 h22
  simp only [stokesPlus, mul, tr, A, B, leftPlus, flip, stokesForm, rightPlus, zero_add]
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (3 * E2 R 0 * y R 0 1 + y R 2 1) * h00 + y R 1 1 * h10 + y R 0 1 * h20
  · linear_combination (3 * E2 R 0 * y R 0 1 + y R 2 1) * h01 + y R 1 1 * h11 + y R 0 1 * h21
  · linear_combination (3 * E2 R 0 * y R 0 1 + y R 2 1) * h02 + y R 1 1 * h12 + y R 0 1 * h22

end QCalculus.FiveTwoStokesQSeries
