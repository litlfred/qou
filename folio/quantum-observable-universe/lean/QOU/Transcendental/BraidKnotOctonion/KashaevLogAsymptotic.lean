/-
  `log ⟨4₁⟩_N`, ABSOLUTELY — the sandwich stops being relative to the peak.

  Everything in `KashaevTailBound` bounds `⟨4₁⟩_N` as a multiple of the peak
  term `g_{k*}`, and `KashaevPeakValue` evaluates `log g_{k*}`.  This file adds
  the two steps that turn that pair into a statement about `log ⟨4₁⟩_N` alone:

  1. **Take logs of the sandwich.**  Pure monotonicity — the only content is
     that both sides are positive, which `sq_le_kashaevProd_argmax` supplies
     for the peak and `kashaev_pos` for the invariant.

  2. **Make the peak value concrete at `k*`.**  `log_kashaevProd_saddle` is
     stated for any `k` within `π/N` of the saddle and any `M` dominating
     `1/sin²` in between.  At `k* = ⌊5N/6⌋` both are explicit: the offset is
     `rπ/(6N)` where `r = 5N mod 6 ≤ 5`, and `M = 4` because
     `half_le_sin` gives `sin ≥ ½` on the whole of `[π/6, 5π/6]`.

  Note which direction the offset goes.  `⌊5N/6⌋ ≤ 5N/6`, so `θ_{k*} ≤ 5π/6`
  always — the saddle index approaches the saddle angle from BELOW, never from
  above.  That is what puts the whole interval inside `[π/6, 5π/6]` and lets
  `half_le_sin` apply unchanged.

  -- Ref: [leitner2026] QOU/Knot/KashaevPeakValue.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevTailBound.lean

Archimedean step: T2 log_kashaev_le ((2π/N)·log⟨4₁⟩_N against the volume).

Archimedean step: T3 `kashaevProd_argmax_pos`. The remaining 7 statement(s) of this file are one per module in the `KashaevLogAsymptotic/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev` for all of them.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax.KashaevProdLeArgmax
import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- The peak term is positive — it is at least `N²`. -/
theorem kashaevProd_argmax_pos {N : ℕ} (hN : 6 ≤ N) :
    0 < kashaevProd N (5 * N / 6) := by
  have h := sq_le_kashaevProd_argmax hN
  have hNpos : (0 : ℝ) < N := by
    have : 0 < N := by omega
    exact_mod_cast this
  nlinarith

/-! ## The saddle index, concretely

`k* = ⌊5N/6⌋` sits at angle `θ_{k*} = k*π/N = 5π/6 − rπ/(6N)` with
`r = 5N mod 6 ∈ [0, 5]`.  Three facts follow, and all three are what
`log_kashaevProd_saddle` asks for. -/

/-! ## Taking logs of the sandwich

`kashaev_le_argmax_mul` and `le_kashaev` bracket `⟨4₁⟩_N` between two multiples
of the peak.  Logging turns the multiples into additive constants. -/

/-- The explicit constant from `kashaev_le_argmax_mul`, named so it can be
logged. -/
noncomputable def kashaevUpperConst (N w : ℕ) : ℝ :=
  (w : ℝ) / (N : ℝ) ^ 2
  + (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
    / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))
  + (2 + Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2)
  + (2 + Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2)

end QOU.Knot.FigureEightVolume
