import QOU.Transcendental.MathlibExt.Polylog.Clausen.ClausenTwoTwoMul

/-!
# Clausen and Glaisher–Clausen values from the Bernoulli Fourier series

Mathlib (`Mathlib/NumberTheory/ZetaValues.lean`) proves the Fourier expansions of
the Bernoulli polynomials on `[0,1]`. Rewritten with `θ = 2πx ∈ [0, 2π]` they are
the **Glaisher–Clausen ("Sl") values**

    Σ_{n≥1} cos(nθ)/n^{2k}   = (−1)^{k+1} (2π)^{2k}   / (2·(2k)!)   · B_{2k}(θ/2π),
    Σ_{n≥1} sin(nθ)/n^{2k+1} = (−1)^{k+1} (2π)^{2k+1} / (2·(2k+1)!) · B_{2k+1}(θ/2π),

i.e. `Re Li_{2k}(e^{iθ})` and `Im Li_{2k+1}(e^{iθ})` are polynomials in `θ` on
`[0, 2π]` (Lewin, *Polylogarithms and Associated Functions*, §4.1–4.2).
For `k = 1`:

    Σ cos(nθ)/n² = π²/6 − πθ/2 + θ²/4,      Σ sin(nθ)/n³ = π²θ/6 − πθ²/4 + θ³/12.

The complementary series `Cl₂(θ) = Σ sin(nθ)/n²` is *not* polynomial. For it we
prove the duplication formula `Cl₂(2θ) = 2Cl₂(θ) − 2Cl₂(π − θ)`, oddness, the
zeros at `0` and `π`, and `Cl₂(π/2) = Σ_{m≥0} (−1)^m/(2m+1)²` (Catalan's `G`).

## Reconciliation with the corpus

* `clausenTwo` here is indexed from `n = 0` (the `n = 0` term is `sin 0/0 = 0`);
  `clausenTwo_eq_Cl_2` identifies it with `ClausenFunctionMathlibFiller.Cl_2`
  (`ClausenFunctionMathlibFiller.lean`, indexed from `k + 1`). So
  `ClausenFunctionMathlibFiller.Catalan_constant` is the series of `Cl_2_pi_div_two_eq_catalan_series`.
* `QOU.Infra.Clausen.jonquiereWrongParity n K B = −(2π)^n/n! · B`
  (`ClausenSeries.lean`) is the *shape* of the right-hand sides here: at
  `θ = 2π/K` the even value is `(−1)^k/2 · jonquiereWrongParity (2k) K (B_{2k}(1/K))`
  and the odd value `(−1)^k/2 · jonquiereWrongParity (2k+1) K (B_{2k+1}(1/K))`.
  We do not import that file (it pulls in the axiomatic
  `MathlibExt.Polylogarithm` layer); `cos_series_eq_jonquiere_shape` and
  `sin_series_eq_jonquiere_shape` state the identity with that expression written out.

The other archimedean statements of this file are one per module in the `Clausen/` chain; import `QOU.Transcendental.MathlibExt.Polylog.Clausen.Cl2PiDivTwoEqCatalanSeries` for all of them.

The earlier steps of this file are a chain of modules under `Clausen/`, one
archimedean step each (issue #12834).

Archimedean step: T2 clausenTwo_pi_div_two
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **Catalan's constant as `Cl₂(π/2)`.**
`Cl₂(π/2) = Σ_{m≥0} (−1)^m/(2m+1)²` (`= G`, Catalan's constant). -/
theorem clausenTwo_pi_div_two :
    clausenTwo (π / 2) = ∑' m : ℕ, (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2 := by
  set f : ℕ → ℝ := fun n => Real.sin (n * (π / 2)) / (n : ℝ) ^ 2 with hf
  have hs := summable_clausenTwo (π / 2)
  have he : HasSum (fun m : ℕ => f (2 * m)) 0 := by
    refine hasSum_zero.congr_fun (fun m => ?_)
    simp only [hf]
    rw [show ((2 * m : ℕ) : ℝ) * (π / 2) = (m : ℝ) * π by push_cast; ring, Real.sin_nat_mul_pi,
      zero_div]
  have ho : HasSum (fun m : ℕ => f (2 * m + 1))
      (∑' m : ℕ, (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2) := by
    have hso : Summable (fun m : ℕ => f (2 * m + 1)) :=
      hs.comp_injective (fun a b h => by simpa using h)
    have hfun : (fun m : ℕ => f (2 * m + 1)) = fun m : ℕ => (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2 := by
      funext m
      simp only [hf]
      rw [show ((2 * m + 1 : ℕ) : ℝ) * (π / 2) = (m : ℝ) * π + π / 2 by push_cast; ring,
        Real.sin_add_pi_div_two, cos_nat_mul_pi']
      push_cast
      ring
    rw [← hfun]
    exact hso.hasSum
  have h2 := he.even_add_odd ho
  rw [zero_add] at h2
  exact (hasSum_clausenTwo (π / 2)).unique h2

/-! ### Low Bernoulli polynomials -/

/-- The second Bernoulli polynomial: `B₂(x) = x² − x + 1/6` (algebra in `QOU.Core.BernoulliFunLowDegree`). -/
theorem bernoulliFun_two (x : ℝ) : bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
  have := QOU.Core.BernoulliFunLowDegree.eval_bernoulli_two (R := ℝ) x
  simpa [bernoulliFun] using this

/-- The third Bernoulli polynomial: `B₃(x) = x³ − (3/2)x² + (1/2)x`. -/
theorem bernoulliFun_three (x : ℝ) : bernoulliFun 3 x = x ^ 3 - 3 / 2 * x ^ 2 + 1 / 2 * x := by
  have := QOU.Core.BernoulliFunLowDegree.eval_bernoulli_three (R := ℝ) x
  simpa [bernoulliFun] using this

end Polylog.Clausen
