import QOU.Transcendental.MassTheory.BalancedKernelConfluence.BalancedKernelTendstoSchwinger

/-
# Balanced q-Borel kernel confluence — the weak-convergence theorem

The rigorous kernel-convergence statement demanded by
`docs/audits/2026-07-25-qborel-confluence-pos-attack.md` §4 gap 1: from

(i)   per-`n` moment convergence of the balanced q-Borel kernel to
      `(n−1)!` as `q → 1⁺` — proved EXACT (sympy, every order tested;
      `h¹ ≡ 0`, `h²` = the Attack-E target) in the merged probe, taken
      HERE as an explicit hypothesis (`hmom`); its qualitative Lean
      formalization has since landed as
      `BalancedMomentConfluence.tendsto_balancedNormalizerR`, and the
      corollary `balanced_kernel_tendsto_schwinger_of_confluence` there
      discharges `hmom` down to balanced-moment representability;
(ii)  the Fréchet–Shohat method-of-moments theorem — PROVED in
      `BalancedKernelTightness.tendsto_of_hasStieltjesMoments`;
(iii) determinacy of `{k!}` — PROVED in `stieltjesDeterminate_factorial`
      from `MeasureTheory.Measure.ext_of_integral_pow_eq`;

it follows that the balanced kernel family converges weakly to the unit
Schwinger measure `e^{−s}·ds`.

PROVED here (sorry-free):

* `carlemanCondition_factorial` — the general `CarlemanCondition`
  predicate instantiated at `M k = k!`, definitionally the merged
  divergence proof (compose-don't-restate).
* `stieltjesDeterminate_factorial` — the factorial Stieltjes problem is
  determinate. General Carleman determinacy is not needed and is not
  proved here.
* `eq_schwingerMeasure_of_factorial_moments` — any probability measure on
  `[0,∞)` with factorial moments is the Schwinger measure.
* `balanced_kernel_tendsto_schwinger` — any sequence of probability
  measures on `[0,∞)` whose `k`-th moments converge to `k!` converges
  weakly to the Schwinger measure.
* `bindingKernel_measure_eq_schwinger` — the bridge to the
  `BindingKernelSchwingerRepresentation` reduction class: a kernel
  satisfying that class's (open) hypotheses, packaged as a measure with
  the factorial moment data, is the Schwinger measure.

NOT proved here (the honest residual):
* the Lean formalization of the per-`n` balanced moment confluence
  (audit §2; entered as hypothesis `hmom`) — DISCHARGED qualitatively in
  `QOU.Archimedean.BalancedMomentConfluence` (`tendsto_balancedNormalizerR`
  + the `…_of_confluence` corollary): what remains on this leg is the
  (REP) representability hypothesis, not moment convergence;
* the conjecture's own (POS)/(REP) content — that the SUBSTRATE's
  resummation kernel satisfies the moment/positivity hypotheses (audit
  §4 gap 2; at `q ≠ 1` the fibre problem is indeterminate, §3.1, so
  this needs derivation input beyond moments).

Base ring (§7c): wall-side `ℝ` throughout — weak convergence of Borel
measures on `ℝ` is archimedean content by construction.

Literature: the q→1 confluence route outside RSZ is Di Vizio–Zhang
(`divizio-zhang2009`), Ann. Inst. Fourier 59 (2009) 347–392; classical
legs: Fréchet–Shohat (Trans. AMS 33, 1931), Simon (Adv. Math. 137,
1998), Billingsley (3rd ed., Thm. 30.2).

-- Ref: [leitner2026] predicted-spectra, conj:schwinger-measure-computational-time;
--      docs/audits/2026-07-25-qborel-confluence-pos-attack.md §4;
--      docs/audits/2026-07-25-kernel-convergence-mathlib-gap.md;
--      [divizio-zhang2009] q-summation and confluence.

The earlier steps of this file are a chain of modules under `BalancedKernelConfluence/`, one
archimedean step each (issue #12834).

Archimedean step: T3 bindingKernel_measure_eq_schwinger
-/

namespace QOU.Archimedean.BalancedKernelConfluence

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **Bridge to the merged reduction class.** A binding kernel `Kb`
satisfying the (open) hypotheses of
`BorelProperTimeMoment.BindingKernelSchwingerRepresentation` — positivity
and the keystone-forced factorial `ds/s`-moments — determines, once
packaged as a probability measure with the corresponding Stieltjes
moment data, the unit Schwinger measure: the two open conjecture
hypotheses pin the kernel measure uniquely. This closes the loop `moments → measure` that the merged
`kernel_moments_eq_schwinger` (moment-level indistinguishability) left
at the moment level. -/
theorem bindingKernel_measure_eq_schwinger
    (Kb : ℝ → ℝ)
    [QOU.Archimedean.BorelProperTimeMoment.BindingKernelSchwingerRepresentation Kb]
    (μKb : Measure ℝ) (hprob : IsProbabilityMeasure μKb)
    (hsupp : μKb (Set.Iio 0) = 0)
    (hintKb : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) μKb)
    (hrealize : ∀ k : ℕ, ∫ s, s ^ k ∂μKb
      = ∫ s in Set.Ioi (0 : ℝ), s ^ (k + 1) * Kb s / s) :
    μKb = schwingerMeasure := by
  apply eq_schwingerMeasure_of_factorial_moments μKb hprob
  refine ⟨hsupp, fun k => ⟨hintKb k, ?_⟩⟩
  rw [hrealize k,
    QOU.Archimedean.BorelProperTimeMoment.BindingKernelSchwingerRepresentation.moments
      (Kb := Kb) k]

end QOU.Archimedean.BalancedKernelConfluence
