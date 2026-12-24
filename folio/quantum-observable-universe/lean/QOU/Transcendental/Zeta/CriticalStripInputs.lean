import QOU.Transcendental.Zeta.GammaDuplicationCut
import QOU.Transcendental.Zeta.GammaReflectionCut
import QOU.Transcendental.Zeta.StirlingWallisCut
import QOU.Transcendental.Zeta.EtaStripCut
import QOU.Transcendental.Zeta.GaussMultiplicationCut
import QOU.Transcendental.Zeta.AdelicFunctionalEquation
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# Named analytic inputs of the critical strip `0 < Re s < 1`

The adelic functional equation is assembled for real `t > 1` in `AdelicFunctionalEquation`. The
strip needs more. What is proved, and what is still a hypothesis:

* **Proved** `strip_functional_equation_cut` (real form of `ζ(1−s) = 2(2π)^{-s} cos(πs/2) Γ(s) ζ(s)`, from
  Mathlib's `riemannZeta_one_sub`), `GaussMultiplicationCut.gauss_multiplication_convergesTo` (general `n`),
  the eta partial sums as a located cut (`EtaStripCut`), the Γ reflection and duplication cuts, the
  Stirling–Wallis constant, and `strip_functional_equation_cut`.
* **Admitted as a hypothesis**, never an axiom, each a true statement:
  `EtaIdentification` (the eta limit is `(1 − 2^{1−s}) ζ(s)`; Hasse/Dirichlet, H4),
  `StripGrowthBound` (convexity bound; Phragmén–Lindelöf), `GammaVerticalDecay` (Stirling in a strip).
* `StripThetaContinuation`: the θ-tail continuation to the strip (identity theorem step).
* `EtaStripContinuation` (structure) is the eta-cut-with-identified-point statement; it follows from
  the proved eta cut plus `EtaIdentification`.

Registry: `docs/coordination/critical-strip-inputs-registry.md`. Sorry-free, no axioms.

Literature: Titchmarsh, *The Theory of the Riemann Zeta-Function* §§2.1, 2.3, 5.1;
Edwards, *Riemann's Zeta Function* §1.6; Tate (1950) thesis. Archimedean step: T2.
-/

namespace QOU.Transcendental.Zeta.CriticalStripInputs

open QOU.Core.CutLimit

/-- **The one admitted identification on the strip**: the eta limit (the point of the cut
`EtaStripCut.eta_partial_sums_cut`) is `(1 − 2^{1−s}) ζ(s)` for `0 < s < 1`. This is the
Hasse/Dirichlet step (H4 of `ContinuationBoundary`); `ζ` here is Mathlib's continuation. -/
structure EtaIdentification : Prop where
  ident : ∀ {s : ℝ}, 0 < s → s < 1 → ∀ L : ℝ,
    ConvergesTo
      (fun n : ℕ => ∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ k * ((k : ℝ) + 1) ^ (-s)) L →
      L = (1 - 2 ^ (1 - s)) * (riemannZeta (s : ℂ)).re

/-- Continuation to the strip as a located cut. Follows from the proved eta cut
(`EtaStripCut.eta_partial_sums_cut`) and `EtaIdentification`: the limit is unique
(`ConvergesTo.unique`), so the point is `(1 − 2^{1−s}) ζ(s)`. -/
structure EtaStripContinuation : Prop where
  eta_cut : ∀ {s : ℝ}, 0 < s → s < 1 →
    ConvergesTo
      (fun n : ℕ => ∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ k * ((k : ℝ) + 1) ^ (-s))
      ((1 - 2 ^ (1 - s)) * (riemannZeta (s : ℂ)).re)

/-- **The one remaining analytic-continuation step of the theta proof, admitted.** On the strip
`0 < s < 1` the truncated integrals `∫_1^{N+1} (t^{s/2−1} + t^{(1−s)/2−1}) ψ(t) dt` form a located
cut whose point is `π^{−s/2} Γ(s/2) Re ζ(s) + 1/s + 1/(1−s)`. For `s > 1` this follows from
`MellinThetaZetaCut`, `ThetaPsiInversion` and two elementary integrals; its continuation to the
strip is the identity theorem (H3 of `ContinuationBoundary`) and is true by Mathlib's
`completedRiemannZeta_eq`. Not a cut statement until it is derived from the `s > 1` case. -/
structure StripThetaContinuation : Prop where
  cont : ∀ {s : ℝ}, 0 < s → s < 1 →
    ConvergesTo
      (fun N : ℕ => ∫ t in Set.Ioc (1 : ℝ) ((N : ℝ) + 1),
        (t ^ (s / 2 - 1) + t ^ ((1 - s) / 2 - 1)) *
          ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t)))
      ((1 / Real.pi) ^ (s / 2) * Real.Gamma (s / 2) * (riemannZeta (s : ℂ)).re
        + 1 / s + 1 / (1 - s))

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

/-- **The strip functional equation (real form) with its Γ-pair as a located cut.** The equation
is proved from Mathlib's `riemannZeta_one_sub`; the Γ-pair is the reflection cut. Unconditional. -/
theorem strip_functional_equation_cut {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    (riemannZeta ((1 - s : ℝ) : ℂ)).re =
        2 * (2 * Real.pi) ^ (-s) * Real.cos (Real.pi * s / 2) * Real.Gamma s *
          (riemannZeta (s : ℂ)).re ∧
      ConvergesTo
        (fun n : ℕ => Real.BohrMollerup.logGammaSeq s (n + 1)
          + Real.BohrMollerup.logGammaSeq (1 - s) (n + 1))
        (Real.log Real.pi - Real.log (Real.sin (Real.pi * s))) := by
  refine ⟨?_, QOU.Transcendental.Zeta.GammaReflectionCut.gamma_reflection_convergesTo h0 h1⟩
  have hs : ∀ n : ℕ, (s : ℂ) ≠ -n := by
    intro n h
    have := congrArg Complex.re h
    simp at this
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  have hs' : (s : ℂ) ≠ 1 := by
    intro h; have := congrArg Complex.re h; simp at this; linarith
  have h := riemannZeta_one_sub hs hs'
  have e1 : ((1 - s : ℝ) : ℂ) = 1 - (s : ℂ) := by push_cast; ring
  rw [e1, h]
  have hc : (((2 * Real.pi) ^ (-s) : ℝ) : ℂ) = (2 * (Real.pi : ℂ)) ^ (-(s : ℂ)) := by
    rw [Complex.ofReal_cpow (by positivity)]; push_cast; rfl
  have e2 : (2 : ℂ) * (2 * (Real.pi : ℂ)) ^ (-(s : ℂ)) * Complex.Gamma s
      * Complex.cos ((Real.pi : ℂ) * s / 2) * riemannZeta s
      = ((2 * (2 * Real.pi) ^ (-s) * Real.cos (Real.pi * s / 2) * Real.Gamma s : ℝ) : ℂ)
        * riemannZeta s := by
    rw [← hc, Complex.Gamma_ofReal]; push_cast; ring
  rw [e2, Complex.re_ofReal_mul]

end QOU.Transcendental.Zeta.CriticalStripInputs
