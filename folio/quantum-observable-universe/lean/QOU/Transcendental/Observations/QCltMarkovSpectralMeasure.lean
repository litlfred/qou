import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSKolmogorov
import QOU.Core.QCltMarkovLevelOne

/-!
# A probability law for the Markov-trace generator sum, under a spectral hypothesis

Gap (a) of `QCltBerryEsseenCited`: the Markov-trace cumulants `kap (mom T n) r` are cumulants
of a linear functional on the Temperley–Lieb algebra, not of a probability measure. This file
builds the measure under a hypothesis that is stated explicitly, proves the hypothesis is
**necessary** (not just sufficient), discharges it at level `n = 1`, and wires the result to
`FMNCorollary30`.

## Results

Generic (any law on `ℝ`):

* `iterate_deriv_mul`: Leibniz rule for `deriv^[n]` of a product of `C^∞` functions.
* `cumulant_eq_kap`: if `e^{tx}` is `μ`-integrable for **every** `t`, then
  `cumulant μ r = kap (k ↦ ∫ x^k dμ) r` for every `r`. (Mathlib's `cgf` cumulants equal the
  moment–cumulant recursion `kap` of `QCltMarkovCumulantsAllOrders`.)

Generic (real algebra `A`, linear `φ : A → ℝ` with `φ 1 = 1`, `s ∈ A`, finite `Λ ⊂ ℝ`):

* Hypothesis `hann : Π_{λ∈Λ} (s − λ) = 0`, i.e. `s` has a split real spectrum inside `Λ`
  (distinct roots). Write `P_λ = Π_{λ'≠λ}(s − λ')/(λ − λ')` (Lagrange) and `w_λ = φ(P_λ)`.
* `aeval_eq_sum`, `phi_aeval`: `f(s) = Σ_λ f(λ) P_λ`, so `φ(f(s)) = Σ_λ w_λ f(λ)`.
* Under `hpos : ∀ λ ∈ Λ, 0 ≤ w_λ`, `specMeasure = Σ_λ w_λ δ_λ` is a probability measure
  (`specMeasure_isProb`) with `∫ x^k = φ(s^k)` (`specMeasure_moment`) and cumulants
  `kap (k ↦ φ(s^k))` (`specMeasure_cumulant`).
* `exists_law_iff`: **a probability law with all polynomial moments equal to `φ(s^k)`
  exists iff every `w_λ ≥ 0`.** So `hpos` is exactly the right hypothesis, not a convenient
  strengthening.

Temperley–Lieb (`T : MarkovTower δ ε` over `ℝ`, `S_n = Σ_i (e_i − ε)`), under `hann`, `hpos`
for `s = S_n`, `φ = τ_n`:

* `lawS_moment`, `lawS_cumulant`, `lawS_mean`, `lawS_variance` (`= n(δε − ε²)`),
  `lawS_hasMGF`.
* `lawS_uniformCumulantBound`: with `TreeGraphBound T` (a named hypothesis from
  `QCltMarkovTreeBound`, not proved), `UniformCumulantBound (lawS …) n 12 (AB δ ε)`.
* `lawS_kolmogorov`: with `FMNCorollary30` (cited, not proved) as well, for `n ≥ 1` and
  `v = δε − ε² > 0`, `|ℙ[S_n/√(nv) ≤ a] − Φ(a)| ≤ 76.36·A³/(√(v/12))³·√(12/n)`.

Level one (unconditional):

* `ann_one`: `(S_1 + ε)(S_1 − δ + ε) = 0` (from `e_0² = δ e_0`), for `δ ≠ 0`.
* `wS_one_top`, `wS_one_bot`: the weights are `ε/δ` at `δ − ε` and `1 − ε/δ` at `−ε`.
* `level_one_law_iff`: for `δ ≠ 0`, a representing law exists iff `0 ≤ ε/δ ≤ 1`;
  `level_one_law_iff_jones`: at `ε = 1/δ`, iff `δ² ≥ 1`.

## What is NOT proved

* `hann` and `hpos` for `n ≥ 2`. Both are open here. `hann` needs a split real spectrum
  of `S_n`; the library has no finite-dimensionality result for `TLFin`, and no `*`-structure
  on it. `hpos` at the Jones parameter `ε = 1/δ` is Jones' positivity theorem (positive for
  `δ ≥ 2` or `δ = 2cos(π/k)`); for other `δ` the trace is not positive at some level, and by
  `exists_law_iff` no representing law exists there whenever `hann` holds.
  For `δ = q + q⁻¹ ≥ 2`, `ε = 1/δ`, `QCltMarkovJonesPositivity` proves `hpos` and gives the
  Kolmogorov bound for a law built on the spin chain, without `hann`.
  -- Ref: [jones1983]; [wenzl1988] (locators not checked here)
* `TreeGraphBound T` and `FMNCorollary30` are hypotheses, as in their own files.
* At `ε = 0`, `v = 0`, so `lawS_kolmogorov` does not apply (its `hv` fails).

No `sorry`, no axiom, no empirical input.

The earlier steps of this file are a chain of modules under `QCltMarkovSpectralMeasure/`, one
archimedean step each (issue #12834).

Archimedean step: T3 `level_one_law_iff`. The remaining 1 statement(s) of this file are one per module in the `QCltMarkovSpectralMeasure/` chain; import `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones` for all of them.

-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

/-! ## 6. Level one: the hypothesis is discharged, and it is sharp -/

section LevelOne

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-! The algebraic steps (`specOne`, `S_one`, `specOne_ne`, `ann_one`, `wS_one_top`,
`wS_one_bot`) are in `QOU.Core.QCltMarkovLevelOne`, over a commutative ring or a field. -/
export QOU.Core.QCltMarkovLevelOne (specOne S_one specOne_ne ann_one wS_one_top wS_one_bot)

/-- **Level one, sharp.** For `δ ≠ 0`, a probability law on `ℝ` with moments
`∫ x^k = τ_1(S_1^k)` exists iff `0 ≤ ε/δ ≤ 1`. (It is the two-point law
`(1 − ε/δ) δ_{−ε} + (ε/δ) δ_{δ−ε}`.) -/
theorem level_one_law_iff (hδ : δ ≠ 0) :
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧
        ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T 1 k) ↔ (0 ≤ ε / δ ∧ ε / δ ≤ 1) := by
  have h := exists_law_iff (T.τ 1) (s := S (δ := δ) ε 1) (Λ := specOne δ ε)
    (ann_one (ε := ε) hδ) (tau_one T 1)
  simp only [mom] at h ⊢
  rw [h]
  have e1 : specWeight (T.τ 1) (S (δ := δ) ε 1) (specOne δ ε) (δ - ε) = ε / δ := by
    rw [specWeight, ← QOU.Core.LagrangeSpectralWeight.idem_eq_basis, wS_one_top T hδ.isUnit,
      Ring.inverse_eq_inv', div_eq_mul_inv]
  have e2 : specWeight (T.τ 1) (S (δ := δ) ε 1) (specOne δ ε) (-ε) = 1 - ε / δ := by
    rw [specWeight, ← QOU.Core.LagrangeSpectralWeight.idem_eq_basis, wS_one_bot T hδ.isUnit,
      Ring.inverse_eq_inv', div_eq_mul_inv]
  constructor
  · intro hp
    have a := hp (δ - ε) (by simp [specOne])
    have b := hp (-ε) (by simp [specOne])
    rw [e1] at a; rw [e2] at b
    exact ⟨a, by linarith⟩
  · rintro ⟨a, b⟩ l hl
    simp only [specOne, mem_insert, mem_singleton] at hl
    rcases hl with rfl | rfl
    · rw [e2]; linarith
    · rw [e1]; exact a


end LevelOne
end QOU.Observations.QCltMarkovSpectralMeasure
