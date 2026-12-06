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

* **Proved** `strip_functional_equation` (real form of `ζ(1−s) = 2(2π)^{-s} cos(πs/2) Γ(s) ζ(s)`, from
  Mathlib's `riemannZeta_one_sub`), `gauss_multiplication_cut` (general `n`, `GaussMultiplicationCut`),
  the eta partial sums as a located cut (`EtaStripCut`), the Γ reflection and duplication cuts, the
  Stirling–Wallis constant, and `strip_functional_equation_cut`.
* **Admitted as a hypothesis**, never an axiom, each a true statement:
  `EtaIdentification` (the eta limit is `(1 − 2^{1−s}) ζ(s)`; Hasse/Dirichlet, H4),
  `StripGrowthBound` (convexity bound; Phragmén–Lindelöf), `GammaVerticalDecay` (Stirling in a strip).
* `eta_strip_continuation` is conditional on `EtaIdentification`.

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

/-- Continuation to the strip as a located cut, from the proved eta cut and the identification. -/
theorem eta_strip_continuation (H : EtaIdentification) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    ConvergesTo
      (fun n : ℕ => ∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ k * ((k : ℝ) + 1) ^ (-s))
      ((1 - 2 ^ (1 - s)) * (riemannZeta (s : ℂ)).re) := by
  obtain ⟨L, hL⟩ := QOU.Transcendental.Zeta.EtaStripCut.eta_partial_sums_cut h0
  rwa [← H.ident h0 h1 L hL]

/-- **The functional equation on the strip, real form: PROVED** from Mathlib's
`riemannZeta_one_sub` (no longer an admitted crossing). -/
theorem strip_functional_equation {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    (riemannZeta ((1 - s : ℝ) : ℂ)).re =
      2 * (2 * Real.pi) ^ (-s) * Real.cos (Real.pi * s / 2) * Real.Gamma s *
        (riemannZeta (s : ℂ)).re := by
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

/-- Gauss multiplication for general `n`: **PROVED** (`GaussMultiplicationCut`). -/
theorem gauss_multiplication_cut {n : ℕ} {s : ℝ} (hn : 1 ≤ n) (h0 : 0 < s)
    (h1 : s ≤ 1 / (n : ℝ)) :
    ConvergesTo
      (fun m : ℕ => (∑ k ∈ Finset.range n,
          Real.BohrMollerup.logGammaSeq (s + (k : ℝ) / n) (m + 1))
        - Real.BohrMollerup.logGammaSeq ((n : ℝ) * s) (m + 1))
      (((n : ℝ) - 1) / 2 * Real.log (2 * Real.pi) + (1 / 2 - (n : ℝ) * s) * Real.log n) :=
  QOU.Transcendental.Zeta.GaussMultiplicationCut.gauss_multiplication_convergesTo hn h0 h1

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

/-- **The strip functional equation with its Γ-pair as a located cut**, unconditional. -/
theorem strip_functional_equation_cut {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    (riemannZeta ((1 - s : ℝ) : ℂ)).re =
        2 * (2 * Real.pi) ^ (-s) * Real.cos (Real.pi * s / 2) * Real.Gamma s *
          (riemannZeta (s : ℂ)).re ∧
      ConvergesTo
        (fun n : ℕ => Real.BohrMollerup.logGammaSeq s (n + 1)
          + Real.BohrMollerup.logGammaSeq (1 - s) (n + 1))
        (Real.log Real.pi - Real.log (Real.sin (Real.pi * s))) :=
  ⟨strip_functional_equation h0 h1,
    QOU.Transcendental.Zeta.GammaReflectionCut.gamma_reflection_convergesTo h0 h1⟩

end QOU.Transcendental.Zeta.CriticalStripInputs
