import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinReflect
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `KashaevReflectionTrapezoid`, step 2 of 3: `integral_log_two_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_log_two_sin
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller


/-- **`∫_a^b log(2 sin t) dt = Λ(a) − Λ(b)`** for `0 < a ≤ b < π`.

The fundamental theorem of calculus against `hasDerivAt_Lob` (`Λ' = −log(2 sin)`
on `(0, π)`), with the sign flipped out. -/
theorem integral_log_two_sin {a b : ℝ} (ha : 0 < a) (hb : b < π) (hab : a ≤ b) :
    ∫ t in a..b, Real.log (2 * Real.sin t) = Lob a - Lob b := by
  have hmem : ∀ x ∈ Set.uIcc a b, 0 < x ∧ x < π := by
    intro x hx
    rw [Set.uIcc_of_le hab, Set.mem_Icc] at hx
    exact ⟨lt_of_lt_of_le ha hx.1, lt_of_le_of_lt hx.2 hb⟩
  have hderiv : ∀ x ∈ Set.uIcc a b,
      HasDerivAt Lob (-Real.log (2 * Real.sin x)) x := by
    intro x hx
    obtain ⟨h1, h2⟩ := hmem x hx
    exact hasDerivAt_Lob h1 h2
  have hcont : ContinuousOn (fun t : ℝ => -Real.log (2 * Real.sin t))
      (Set.uIcc a b) := by
    intro x hx
    obtain ⟨h1, h2⟩ := hmem x hx
    have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi h1 h2
    have : ContinuousAt (fun t : ℝ => -Real.log (2 * Real.sin t)) x := by
      refine ContinuousAt.neg (ContinuousAt.log ?_ (by positivity))
      exact (continuous_const.mul Real.continuous_sin).continuousAt
    exact this.continuousWithinAt
  have hkey := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv
    hcont.intervalIntegrable
  rw [intervalIntegral.integral_neg] at hkey
  linarith

/-- `s_k = −∑_{j=1}^{k} log(2 sin(jπ/N))`. -/
noncomputable def kashaevLogSum (N k : ℕ) : ℝ :=
  -∑ j ∈ Finset.Ico 1 (k + 1), Real.log (2 * Real.sin ((j : ℝ) * π / N))

/-- The conjectured main term `(N/π)Λ(θ) − ½log(2N sin θ)` of `s_k`. -/
noncomputable def kashaevMainTerm (N k : ℕ) : ℝ :=
  ((N : ℝ) / π) * Lob ((k : ℝ) * π / N)
    - Real.log (2 * N * Real.sin ((k : ℝ) * π / N)) / 2

/-- The error `ε_k` in the conjectured expansion of `s_k`. -/
noncomputable def kashaevErr (N k : ℕ) : ℝ :=
  kashaevLogSum N k - kashaevMainTerm N k


end QOU.Knot.FigureEightVolume
