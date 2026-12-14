import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSKolmogorov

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

Archimedean step: T3 level_one_law_iff_jones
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

/-- The spectrum of `S_1 = e_0 − ε`: `{−ε, δ − ε}`. -/
noncomputable def specOne (δ ε : ℝ) : Finset ℝ := {-ε, δ - ε}

theorem S_one : S (δ := δ) ε 1 = gen (0 : Fin 1) - algebraMap ℝ _ ε := by
  simp [S, QCltMarkovSecondMoment.X]

theorem specOne_ne (hδ : δ ≠ 0) : -ε ≠ δ - ε := by
  intro h; apply hδ; linarith

/-- `(S_1 + ε)(S_1 − δ + ε) = e_0 (e_0 − δ) = 0`. -/
theorem ann_one (hδ : δ ≠ 0) : aeval (S (δ := δ) ε 1) (Lagrange.nodal (specOne δ ε) id) = 0 := by
  rw [Lagrange.nodal, specOne, prod_insert (by simpa using specOne_ne hδ), prod_singleton]
  simp only [map_mul, map_sub, aeval_X, aeval_C, id, S_one, Algebra.algebraMap_eq_smul_one]
  have hsq := e_sq' (K := ℝ) (δ := δ) (0 : Fin 1)
  rw [show gen (δ := δ) (0 : Fin 1) - ε • (1 : TLFin ℝ δ 1) - (δ • 1 - ε • 1)
      = gen 0 - δ • 1 by abel,
    show gen (δ := δ) (0 : Fin 1) - ε • (1 : TLFin ℝ δ 1) - (-ε) • 1 = gen 0 by
      rw [neg_smul, sub_neg_eq_add, sub_add_cancel],
    mul_sub, mul_smul_comm, mul_one]
  exact sub_eq_zero.2 hsq

theorem wS_one_top (hδ : δ ≠ 0) : wS T 1 (specOne δ ε) (δ - ε) = ε / δ := by
  rw [wS, specWeight, specOne, Lagrange.basis_pair_right (v := id) (specOne_ne hδ),
    Lagrange.basisDivisor]
  simp only [map_mul, map_sub, aeval_X, aeval_C, id, S_one, Algebra.algebraMap_eq_smul_one,
    smul_mul_assoc, one_mul]
  rw [show (δ - ε - -ε) = δ by ring, neg_smul, sub_neg_eq_add, sub_add_cancel, map_smul,
    tau_e T, smul_eq_mul]
  field_simp

theorem wS_one_bot (hδ : δ ≠ 0) : wS T 1 (specOne δ ε) (-ε) = 1 - ε / δ := by
  rw [wS, specWeight, specOne, Lagrange.basis_pair_left (v := id) (specOne_ne hδ),
    Lagrange.basisDivisor]
  simp only [map_mul, map_sub, aeval_X, aeval_C, id, S_one, Algebra.algebraMap_eq_smul_one,
    smul_mul_assoc, one_mul]
  rw [show (-ε - (δ - ε)) = -δ by ring]
  simp only [map_smul, map_sub, tau_e T, tau_one T, smul_eq_mul]
  field_simp
  ring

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
  have e1 := wS_one_top T hδ
  have e2 := wS_one_bot T hδ
  simp only [wS] at e1 e2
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

/-- **Level one at the Jones parameter `ε = 1/δ`:** a representing law exists iff `δ² ≥ 1`. -/
theorem level_one_law_iff_jones (hJ : δ * ε = 1) :
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧
        ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T 1 k) ↔ 1 ≤ δ ^ 2 := by
  have hδ : δ ≠ 0 := by rintro rfl; simp at hJ
  rw [level_one_law_iff T hδ]
  have he : ε / δ = 1 / δ ^ 2 := by
    rw [eq_inv_of_mul_eq_one_right hJ]
    field_simp
  rw [he]
  have hp : 0 < δ ^ 2 := by positivity
  constructor
  · rintro ⟨_, b⟩; rwa [div_le_one hp] at b
  · intro h; exact ⟨by positivity, by rwa [div_le_one hp]⟩

end LevelOne

end QOU.Observations.QCltMarkovSpectralMeasure
