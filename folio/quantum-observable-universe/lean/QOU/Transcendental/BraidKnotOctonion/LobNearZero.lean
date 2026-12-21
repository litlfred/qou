/-
  Λ NEAR ZERO — the CONSTANT of Euler–Maclaurin — bean `qou-mlgp` (A).

  WHAT THIS PROVES.

      |Λ(b) − (b − b·log(2b))| ≤ b³/3        for 0 < b ≤ 1.

  WHY IT IS THE CRUX.  The Kashaev sum `s_k = −∑_{j≤k} log(2 sin(jπ/N))` is
  turned into an integral by Euler–Maclaurin on `[h, θ]`, `h = π/N`, and the
  closed form of that integral is `Λ(h) − Λ(θ)` plus elementary terms.  The
  `θ` end is harmless; the `h` end carries the whole difficulty, because
  `(1/h)·Λ(h)` is `O(1/h)` and only the *exact* small-`t` behaviour of `Λ`
  makes it cancel against `k·log(2π/N)` and Stirling.  Getting the CONSTANT —
  not merely the rate — is what gap (A) always was.  `−½log(2N sin θ)` is what
  survives the cancellation, and it is visible only at this precision.

  THE PROOF, and why it is not circular.  `Λ' = −log(2 sin)` gives, for
  `0 < ε ≤ b < π`,

      Λ(ε) − Λ(b) = ∫_ε^b log(2 sin t) dt
                  = ∫_ε^b logSinc t dt + ∫_ε^b log(2t) dt

  splitting the integrand at its own singularity: `logSinc t = log(sin t) −
  log t` is BOUNDED (`|logSinc t| ≤ t²/3`, `LogSincNearZero`), and `log(2t)`
  integrates in closed form.  So for every `ε`

      |[Λ(b) − (b − b·log 2b)] − [Λ(ε) + ε·log(2ε) − ε]| ≤ b³/3.

  Letting `ε → 0⁺` kills the second bracket: `Λ` is continuous (Weierstrass
  M-test on the Clausen series — `continuous_Cl_2` below, which the corpus did
  not have) and `x·log x → 0` (`Real.continuous_mul_log`).  No expansion of `Λ`
  is assumed anywhere; the constant is DERIVED from `Λ(0) = 0` plus the
  boundedness of `logSinc`.

  -- Ref: [leitner2026] QOU/Knot/LogSincNearZero.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevReflectionTrapezoid.lean
  -- Ref: [leitner2026] QOU/Archimedean/BlochWignerLobachevsky.lean
-/
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero
import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid
import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid.KashaevErrAddReflect
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Integrability.Basic

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 1 — `Cl₂` and `Λ` are continuous

The corpus defines `Cl_2` as a `tsum` and proves summability, but never
continuity, which the `ε → 0` limit below needs.  The Weierstrass M-test
applies verbatim: `|sin(nθ)/n²| ≤ 1/n²` uniformly in `θ`. 

Archimedean step: T3 continuous_Cl_2. The other statements are one per module in the `LobNearZero/` chain; import `QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero` for all of them.
-/

/-- **`Cl₂` is continuous**, by the Weierstrass M-test against `∑ 1/(k+1)²`. -/
theorem continuous_Cl_2 : Continuous Cl_2 := by
  have hsum : Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2) := by
    have h : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) :=
      Real.summable_one_div_nat_pow.mpr one_lt_two
    have h2 := (summable_nat_add_iff 1).mpr h
    simpa using h2
  have := continuous_tsum
    (f := fun (k : ℕ) (θ : ℝ) => Real.sin (((k : ℝ) + 1) * θ) / ((k : ℝ) + 1) ^ 2)
    (u := fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2)
    (fun k => (Real.continuous_sin.comp (continuous_const.mul continuous_id)).div_const _)
    hsum
    (fun k θ => by
      have hpos : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
      rw [Real.norm_eq_abs, abs_div, abs_of_pos hpos, div_le_div_iff₀ hpos hpos]
      nlinarith [Real.abs_sin_le_one (((k : ℝ) + 1) * θ), hpos])
  exact this

end QOU.Knot.FigureEightVolume
