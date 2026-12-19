/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge.GpcDischargesProtonPinQ0TranscendentalAndCds1

/-!
# Content-Block Formalisation: `thm:grothendieck-period-proton-pin-bridge`

Bundles parts 1–3 of the block from `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge`
and `QOU.Core.GrothendieckPeriodConjecture`. Parts 1–2 are unconditional (Lindemann's
`Transcendental ℚ π` is an explicit hypothesis of the transcendence-degree clause); part 3 takes
the uninstantiated conjecture classes `GrothendieckPeriodConjecture` and `SchanuelConjecture`
as instance hypotheses. `0 sorry`, no `axiom`.
-/

set_option autoImplicit false

universe u

namespace QOU.AppendixSurreals

open Polynomial QOU.Core.GrothendieckPeriod
open QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge

open QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence in
/-- **`thm:grothendieck-period-proton-pin-bridge` (parts 1–3).**

* Part 1 (field-generic, no conjecture): along a non-degenerate rational proton-pin lock,
  `V ∈ ℚ̄ ↔ q₀ ∈ ℚ̄` and `V ∉ ℚ̄ ↔ q₀ ∉ ℚ̄`; a transcendental `V` excludes `q₀ = A(ζ)/B(ζ)`
  for every root of unity `ζ`, and (in `ℝ`) every rational-angle cosine.
* Part 2 (no conjecture): weight-0 algebraicity of the `4₁` gluing root and torsion,
  `ℚ`-linear independence of prime logarithms with `½ ln 3 − ln 2 ≠ 0`, the pure-Tate
  relations and `ℚ[π, π²/5, π²/6, 4π³/125] = ℚ[π]` with transcendence degree `1` (given
  Lindemann's `Transcendental ℚ π` as a hypothesis), and the formal-jet algebraic
  independence of `(X, −ln(1−X), Li₂(X))` in `ℚ[[X]]`.
* Part 3 (conditional, hypotheses are uninstantiated conjecture classes): under
  `GrothendieckPeriodConjecture` for the four-period Kummer–Bloch witness the four periods
  are algebraically independent, each of `Vol(4₁)`, `G`, `Vol(5₂)` is transcendental and the
  pinned `q₀` is transcendental; under `SchanuelConjecture ℂ exp`, `z₀ ≠ 0` and `exp z₀` are
  not both algebraic. -/
theorem grothendieck_period_proton_pin_bridge :
    -- Part 1, field-generic
    (∀ {K : Type u} [Field K] [Algebra ℚ K] {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : K},
      q₀ ≠ 0 → q₀ ≠ 1 → Polynomial.aeval q₀ P ≠ 0 → Polynomial.aeval q₀ Q ≠ 0 →
      Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
        Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0 →
      algebraMap ℚ K r_p =
        2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12 →
      (IsAlgebraic ℚ V ↔ IsAlgebraic ℚ q₀) ∧
      (Transcendental ℚ V ↔ Transcendental ℚ q₀) ∧
      (Transcendental ℚ V → ∀ (n : ℕ) (_ : 1 ≤ n) (ζ : K), ζ ^ n = 1 →
        ∀ A B : Polynomial ℚ, q₀ ≠ Polynomial.aeval ζ A / Polynomial.aeval ζ B)) ∧
    -- Part 1, rational-angle cosines (in `ℝ`)
    (∀ {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : ℝ},
      q₀ ≠ 0 → q₀ ≠ 1 → Polynomial.aeval q₀ P ≠ 0 → Polynomial.aeval q₀ Q ≠ 0 →
      algebraMap ℚ ℝ r_p =
        2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12 →
      Transcendental ℚ V → ∀ (k : ℤ) {N : ℕ}, N ≠ 0 →
        q₀ ≠ Real.cos (2 * Real.pi * (k : ℝ) / (N : ℝ))) ∧
    -- Part 2, weight 0
    (∀ {A : Type u} [CommRing A] [Algebra ℚ A] {ω τ : A},
      ω ^ 2 - ω + 1 = 0 → 4 * τ ^ 2 = 3 →
      IsAlgebraic ℚ ω ∧ IsAlgebraic ℚ τ ∧ ¬ AlgebraicIndependent ℚ ![ω, τ]) ∧
    -- Part 2, prime logarithms
    (∀ {ι : Type u} {p : ι → ℕ}, (∀ i, Nat.Prime (p i)) → Function.Injective p →
      LinearIndependent ℚ (fun i => Real.log (p i : ℝ))) ∧
    (1 / 2 : ℝ) * Real.log 3 - Real.log 2 ≠ 0 ∧
    -- Part 2, pure Tate
    (5 * (Real.pi ^ 2 / 5) - Real.pi ^ 2 = 0 ∧
      6 * (Real.pi ^ 2 / 6) - Real.pi ^ 2 = 0 ∧
      125 * (4 * Real.pi ^ 3 / 125) - 4 * Real.pi ^ 3 = 0 ∧
      Algebra.adjoin ℚ ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} :
        Set ℝ) = Algebra.adjoin ℚ ({Real.pi} : Set ℝ)) ∧
    (Transcendental ℚ Real.pi →
      Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ
        ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ)) = 1) ∧
    -- Part 2, formal jets
    AlgebraicIndependent ℚ ![(PowerSeries.X : PowerSeries ℚ), logSeries, dilogSeries] ∧
    -- Part 3, conditional on the Grothendieck period conjecture
    (∀ (vol41 catalanG vol52 q₀ : ℝ)
      [GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)]
      {r_p : ℚ} {P Q : Polynomial ℚ},
      q₀ ≠ 0 → q₀ ≠ 1 → Polynomial.aeval q₀ P ≠ 0 → Polynomial.aeval q₀ Q ≠ 0 →
      algebraMap ℚ ℝ r_p =
        2 * (vol41 / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12 →
      AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] ∧
      Transcendental ℚ vol41 ∧ Transcendental ℚ catalanG ∧ Transcendental ℚ vol52 ∧
      Transcendental ℚ q₀) ∧
    -- Part 3, Schanuel at `n = 1` ⇒ Hermite–Lindemann
    (∀ [SchanuelConjecture ℂ Complex.exp] {z₀ : ℂ}, z₀ ≠ 0 →
      ¬ (IsAlgebraic ℚ z₀ ∧ IsAlgebraic ℚ (Complex.exp z₀))) := by
  obtain ⟨h1, h2, h3, -, -, -, h7⟩ := unconditional_tate_triple_dependencies
  refine ⟨?_, ?_, ?_, ?_, (fourOne_torsion_log_nonzero_and_prime_triple_independent).2,
    ⟨h1, h2, h3, h7⟩, fun hpi => (unconditional_tate_collapses_and_trdeg_one hpi).2.2.2.2,
    formalJet_X_log_dilog_algIndependent, ?_, ?_⟩
  · intro K _ _ r_p P Q q₀ V h0 h1' hP hQ hnd hpin
    obtain ⟨ha, ht⟩ := unconditional_cds1_transcendental_iff h0 h1' hP hQ hnd hpin
    exact ⟨ha, ht, fun hV n hn ζ hζ A B =>
      transcendental_ne_ratFunc_root_of_unity (ht.1 hV) hn hζ A B⟩
  · intro r_p P Q q₀ V h0 h1' hP hQ hpin hV k N hN
    exact unconditional_vol_transcendental_excludes_rational_cos h0 h1' hP hQ hpin hV k hN
  · intro A _ _ ω τ hω hτ
    obtain ⟨hωa, hτa, -, -, hdep⟩ := artin_fourOne_shape_and_torsion_algebraic hω hτ
    exact ⟨hωa, hτa, hdep⟩
  · intro ι p hp hinj
    exact baker_prime_logs_linearIndependent hp hinj
  · intro vol41 catalanG vol52 q₀ _ r_p P Q h0 h1' hP hQ hpin
    obtain ⟨hind, hv, hc, hv5, hq, -⟩ :=
      gpc_discharges_proton_pin_q0_transcendental_and_cds1 vol41 catalanG vol52 q₀
        h0 h1' hP hQ hpin
    exact ⟨hind, hv, hc, hv5, hq⟩
  · intro _ z₀ hz
    exact (schanuel_implies_hermite_lindemann
      ((linearIndependent_unique_iff (v := ![z₀])).2 hz)).1


end QOU.AppendixSurreals
