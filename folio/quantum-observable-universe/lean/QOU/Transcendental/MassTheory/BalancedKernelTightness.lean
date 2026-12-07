import QOU.Transcendental.MassTheory.BalancedKernelTightness.SubseqLimitEqSchwinger

/-
# Balanced q-Borel kernel tightness — the Markov leg, PROVED
# (REP attack 2: archimedean (REP) without fibre uniqueness)

The tightness leg of the balanced-kernel weak-convergence campaign
(`docs/audits/2026-08-01-rep-tightness-archimedean.md`, bean qou-ry7x):
the explicit positive kernels with exactly the balanced moments
(Attack B §3, `2026-07-25-qborel-confluence-pos-attack.md`) form a
q-indexed family whose SECOND moment `N^bal_q(3) = q^{−1/2}(1+q)` is
convergent (→ 2! = 2) as q → 1⁺, hence uniformly bounded — and a
uniformly bounded second moment gives uniform tail control by Markov's
inequality: the family is TIGHT in Mathlib's `IsTightMeasureSet` sense.

PROVED here (sorry-free — no new hypothesis is introduced by this leg):

* `tail_measureReal_le` — the Markov second-moment tail bound: a finite
  measure with `∫ s² ∂μ ≤ C` has `μ.real {s | R ≤ |s|} ≤ C/R²`
  (via Mathlib's `mul_meas_ge_le_integral_of_nonneg`).
* `measure_compl_closedBall_le` — the same bound in `ℝ≥0∞` against the
  complement of the compact window `[−R, R]`.
* `isTightMeasureSet_of_integral_sq_le` — a family of probability
  measures on `ℝ` with a single uniform second-moment bound is TIGHT
  (Mathlib `IsTightMeasureSet`, via
  `isTightMeasureSet_of_tendsto_measure_compl_closedBall`).
* `bddAbove_of_tendsto` (= `Filter.Tendsto.bddAbove_range`, composed) +
  `isTightMeasureSet_of_tendsto_integral_sq` — a CONVERGENT second-moment
  sequence is bounded, so a family whose second moments converge (the
  balanced family: `N^bal_{q_n}(3) → 2`, the k = 2 leg of the
  Lean-proved moment confluence) is tight. Tightness is *nearly free*:
  no tail estimate on the kernels themselves is ever needed.

CONDITIONAL composition (the named gap surface, STRICTLY SMALLER than
assuming Fréchet–Shohat wholesale as `BalancedKernelConfluence` does):

* class `ProkhorovSelectionReal` (Mathlib gap, content-bearing, NO
  instance) — Prokhorov/Helly selection: a tight sequence of probability
  measures on `ℝ` has a weakly convergent subsequence. The pinned
  Mathlib has the tightness *definitions* (`IsTightMeasureSet`,
  `TightNormed`) and Lévy–Prokhorov *metrizability*, but not the
  compactness theorem (survey re-confirmed on the pinned oleans;
  `2026-07-25-kernel-convergence-mathlib-gap.md`).
* class `MomentPassageStieltjes` (Mathlib gap, content-bearing, NO
  instance) — moments pass to weak limits when every moment converges
  (uniform integrability of `s^k` from the bounded `s^{2k}` moment;
  Billingsley 3rd ed., Thm. 25.12 + proof of Thm. 30.2).
* `subseq_limit_eq_schwinger` — EVERY subsequential weak limit of a
  family on `[0,∞)` whose moments converge to `{k!}` IS the unit
  Schwinger measure: moment passage identifies the limit's moments,
  and the merged determinacy pin
  (`BalancedKernelConfluence.eq_schwingerMeasure_of_factorial_moments`,
  conditional only on `[CarlemanDeterminacyStieltjes]` with its
  divergence hypothesis Lean-PROVED) forces the limit. No fibre
  uniqueness is used anywhere — the fibre problem is indeterminate at
  `q ≠ 1` (Attack B §3.1); determinacy enters only at the archimedean
  limit sequence `{k!}`.
* `exists_subseq_tendsto_schwinger` — the composed conditional: under
  the three classes, the balanced family (moments → `{k!}`) HAS a
  subsequence converging weakly to the Schwinger measure, and (by
  `subseq_limit_eq_schwinger`) every convergent subsequence has the
  same limit. Tightness — the only analytic input — is the PROVED leg.

NOT proved here (the honest residual):
* the three classical theorems themselves (the classes; no instance
  exists or may be fabricated — §Axiomatization is NOT a Proof);
* the (REP-1) identification of the substrate's OWN kernel with a
  member of the constructed family (a parallel tranche's target).

Base ring (§7c): wall-side `ℝ` throughout — tightness / weak
convergence of Borel measures on `ℝ` is archimedean content by
construction.

Probe: computations/probes/rep_tightness_probe.py (exact second-moment
identity `N^bal(3) = 2 + (√q−1)²/√q`, monotone uniform bound, Markov
tails of both explicit kernels, uniform tightness certificate; 60 dps).

-- Ref: [leitner2026] predicted-spectra, conj:schwinger-measure-computational-time;
--      docs/audits/2026-08-01-rep-tightness-archimedean.md;
--      docs/audits/2026-07-25-qborel-confluence-pos-attack.md §3-§4;
--      Prokhorov: Yu. V. Prokhorov, Theory Probab. Appl. 1 (1956) 157-214,
--      Thm 1.12; Billingsley, Convergence of Probability Measures, 2nd ed.,
--      Thm 5.1; moment passage: Billingsley, Probability and Measure, 3rd
--      ed., Thm 25.12 + Thm 30.2.

The earlier steps of this file are a chain of modules under `BalancedKernelTightness/`, one
archimedean step each (issue #12834).

Archimedean step: T2 exists_subseq_tendsto_schwinger
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat
open QOU.Archimedean.BalancedKernelConfluence

/-- **The composed conditional theorem (REP attack 2, MAIN).** The
balanced kernel family — probability measures on `[0,∞)` with all
moments finite and moments converging to `{k!}` — is TIGHT (proved: the
`k = 2` moment convergence alone suffices, via Markov), hence under
Prokhorov selection a weakly convergent subsequence EXISTS, and under
moment passage + classical Carleman its limit — and the limit of every
other convergent subsequence (`subseq_limit_eq_schwinger`) — IS the unit
Schwinger measure. Archimedean (REP) holds for the constructed family
without any fibre-level uniqueness input. -/
theorem exists_subseq_tendsto_schwinger
    [ProkhorovSelectionReal] [MomentPassageStieltjes]
    [CarlemanDeterminacyStieltjes]
    (μs : ℕ → ProbabilityMeasure ℝ)
    (hsupp : ∀ n, (μs n : Measure ℝ) (Set.Iio 0) = 0)
    (hint : ∀ n k, Integrable (fun s : ℝ => s ^ k) (μs n : Measure ℝ))
    (hmom : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs n : Measure ℝ))
      atTop (𝓝 (k.factorial : ℝ))) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (fun n => μs (φ n)) atTop (𝓝 schwingerProbabilityMeasure) := by
  have htight :
      IsTightMeasureSet (Set.range fun n => (μs n : Measure ℝ)) :=
    isTightMeasureSet_of_tendsto_integral_sq _ (fun n => hint n 2) (hmom 2)
  obtain ⟨φ, hφ, ν, hν⟩ :=
    ProkhorovSelectionReal.exists_subseq_tendsto μs htight
  have hid : ν = schwingerProbabilityMeasure :=
    subseq_limit_eq_schwinger hsupp hint hmom hφ hν
  exact ⟨φ, hφ, hid ▸ hν⟩

end QOU.Archimedean.BalancedKernelTightness
