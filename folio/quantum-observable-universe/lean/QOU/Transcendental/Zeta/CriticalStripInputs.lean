import QOU.Transcendental.Zeta.GammaDuplicationCut
import QOU.Transcendental.Zeta.GammaReflectionCut
import QOU.Transcendental.Zeta.StirlingWallisCut
import QOU.Transcendental.Zeta.AdelicFunctionalEquation
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# Named analytic inputs of the critical strip `0 < Re s < 1`

The adelic functional equation is assembled for real `t > 1` in `AdelicFunctionalEquation`. The
strip needs analysis that is not yet read as located cuts. This file states each such result as a
field of a structure (a hypothesis, never an axiom), so a theorem that uses it carries the
hypothesis in its type and nothing is hidden. Each field is a true statement about `ζ` and `Γ`;
none is proved here. They are the admitted crossings listed in
`docs/coordination/critical-strip-inputs-registry.md`.

* `EtaStripContinuation`: on `0 < s < 1` the Dirichlet eta partial sums form a located cut
  whose point is `(1 − 2^{1−s}) ζ(s)` (the continuation to the strip as a cut; alternating series
  error `≤ (n+1)^{-s}`). Paid down by `HasseConvergence` (owner: Hasse thread).
* `StripFunctionalEquation`: `ζ(1 − s) = 2 (2π)^{-s} cos(πs/2) Γ(s) ζ(s)` for `0 < s < 1`, real form.
  Mathlib: `riemannZeta_one_sub`.
* `GaussMultiplicationCut`: general `n`; the cases `n = 1, 2` are proved
  (`GammaDuplicationCut`), the constant `(n−1)/2 · log (2π)` is the Stirling–Wallis cut.
* `StripGrowthBound`: convexity bound for `ζ` on `0 ≤ Re s ≤ 1`, `|Im s| ≥ 1`
  (Phragmén–Lindelöf; see `ZetaGrowth` for the Carlson-type bound at `Re s ≥ 0`).
* `GammaVerticalDecay`: `‖Γ(σ + it)‖ ≤ C e^{-π|t|/2} (1+|t|)^{σ-1/2}` on a vertical strip.
* `EtaRate`: the eta cut has the explicit rate `(n+1)^{-s}`.

`strip_functional_equation_cut` is the conditional statement: given `StripFunctionalEquation`
and the proved reflection cut, `ζ(1−s)` and the Γ-side expression are equal as real numbers, and
the reflection cut gives the Γ-pair constant. Sorry-free, no axioms.

Literature: Titchmarsh, *The Theory of the Riemann Zeta-Function* §§2.1, 2.3, 5.1;
Edwards, *Riemann's Zeta Function* §1.6; Tate (1950) thesis. Archimedean step: T2.
-/

namespace QOU.Transcendental.Zeta.CriticalStripInputs

open QOU.Core.CutLimit

/-- Continuation to the strip, as a located cut of the Dirichlet eta partial sums. -/
structure EtaStripContinuation : Prop where
  eta_cut : ∀ {s : ℝ}, 0 < s → s < 1 →
    ConvergesTo
      (fun n : ℕ => ∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ k * ((k : ℝ) + 1) ^ (-s))
      ((1 - 2 ^ (1 - s)) * (riemannZeta (s : ℂ)).re)

/-- Explicit alternating-series rate for the eta cut on the strip. -/
structure EtaRate : Prop where
  rate : ∀ {s : ℝ}, 0 < s → s < 1 → ∀ n : ℕ,
    |(∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ k * ((k : ℝ) + 1) ^ (-s))
      - (1 - 2 ^ (1 - s)) * (riemannZeta (s : ℂ)).re| ≤ ((n : ℝ) + 2) ^ (-s)

/-- The functional equation on the strip, real form. -/
structure StripFunctionalEquation : Prop where
  fe : ∀ {s : ℝ}, 0 < s → s < 1 →
    (riemannZeta ((1 - s : ℝ) : ℂ)).re =
      2 * (2 * Real.pi) ^ (-s) * Real.cos (Real.pi * s / 2) * Real.Gamma s *
        (riemannZeta (s : ℂ)).re

/-- Gauss multiplication for general `n` as a located cut. -/
structure GaussMultiplicationCut : Prop where
  mult : ∀ {n : ℕ} {s : ℝ}, 1 ≤ n → 0 < s → s ≤ 1 / (n : ℝ) →
    ConvergesTo
      (fun m : ℕ => (∑ k ∈ Finset.range n,
          Real.BohrMollerup.logGammaSeq (s + (k : ℝ) / n) (m + 1))
        - Real.BohrMollerup.logGammaSeq ((n : ℝ) * s) (m + 1))
      (((n : ℝ) - 1) / 2 * Real.log (2 * Real.pi) + (1 / 2 - (n : ℝ) * s) * Real.log n)

/-- Convexity-type growth of `ζ` on the closed strip, away from the pole. -/
structure StripGrowthBound : Prop where
  growth : ∀ {ε : ℝ}, 0 < ε → ∃ C : ℝ, 0 < C ∧ ∀ s : ℂ,
    0 ≤ s.re → s.re ≤ 1 → 1 ≤ |s.im| →
      ‖riemannZeta s‖ ≤ C * (1 + |s.im|) ^ ((1 - s.re) / 2 + ε)

/-- Vertical decay of `Γ` on a bounded vertical strip. -/
structure GammaVerticalDecay : Prop where
  decay : ∀ {a b : ℝ}, 0 < a → a ≤ b → ∃ C : ℝ, 0 < C ∧ ∀ s : ℂ,
    a ≤ s.re → s.re ≤ b → 1 ≤ |s.im| →
      ‖Complex.Gamma s‖ ≤ C * Real.exp (-(Real.pi / 2) * |s.im|) * (1 + |s.im|) ^ (s.re - 1 / 2)

/-- **The strip functional equation, with its Γ-pair as a located cut.** Given the strip
functional equation as a hypothesis, the two sides agree as reals, and (proved) the Γ-pair of
the reflection cut converges to `log π − log sin(π s)`. -/
theorem strip_functional_equation_cut (H : StripFunctionalEquation) {s : ℝ} (h0 : 0 < s)
    (h1 : s < 1) :
    (riemannZeta ((1 - s : ℝ) : ℂ)).re =
        2 * (2 * Real.pi) ^ (-s) * Real.cos (Real.pi * s / 2) * Real.Gamma s *
          (riemannZeta (s : ℂ)).re ∧
      ConvergesTo
        (fun n : ℕ => Real.BohrMollerup.logGammaSeq s (n + 1)
          + Real.BohrMollerup.logGammaSeq (1 - s) (n + 1))
        (Real.log Real.pi - Real.log (Real.sin (Real.pi * s))) :=
  ⟨H.fe h0 h1, QOU.Transcendental.Zeta.GammaReflectionCut.gamma_reflection_convergesTo h0 h1⟩

end QOU.Transcendental.Zeta.CriticalStripInputs
