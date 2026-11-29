import QOU.Observations.QCltMarkovJonesLawS

/-!
# Faithfulness of the spin chain at `δ ≥ 2`, and the unconditional law of `S_n`

At `q > 0`, `δ = q + q⁻¹ ≥ 2`:

* `le_qint`: the Chebyshev numbers satisfy `k ≤ [k]`, so `[k] ≠ 0` for every `k ≥ 1`.
* `nondegenerate_jones`: every Markov trace `T : MarkovTower δ δ⁻¹` has a nondegenerate trace
  form at every level (`TemperleyLiebMarkov.nondegenerate_iff`).
* `rep_injective`: the spin-chain representation `rep` of `TL_{n+1}(δ)` is injective. No
  diagram basis is needed: if `rep x = 0` then `τ_n(x y) = trM(rep x · rep y) = 0` for every
  `y` (`tau_eq_trM`), so `x` lies in the radical, which is `0`.
* **`exists_ann_TLFin`**: there is a finite `Λ ⊂ ℝ` with `Π_{λ∈Λ}(S_n − λ) = 0` in
  `TL_{n+1}(δ)` — the hypothesis `hann` of `QCltMarkovJonesLawS` — pulled back from the
  spectral theorem for the symmetric matrix `sMat` (`exists_ann`) along the injective `rep`.
* **`lawS_kolmogorov_unconditional`**: for every `T : MarkovTower δ δ⁻¹` and `n ≥ 1` there is
  `Λ` with `hann`, `lawS T n Λ` a probability law with moments `τ_n(S_n^k)`, and the
  Berry–Esseen bound, assuming only the cited `FMNCorollary30`.

The root-of-unity case `δ = 2 cos(π/k)` is not covered: there the trace form is degenerate
(`TemperleyLiebMarkov.not_nondegenerate`) and the argument here does not apply.

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127; [wenzl1988]
-/

namespace QOU.Observations.QCltMarkovJonesFaithful

open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLSpinChainMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesLawS
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound

/-! ## 1. Chebyshev numbers at `δ ≥ 2` -/

theorem le_qint_aux {δ : ℝ} (h2 : 2 ≤ δ) (k : ℕ) :
    (k : ℝ) ≤ qint δ k ∧ qint δ k + 1 ≤ qint δ (k + 1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    obtain ⟨h1, h2'⟩ := ih
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have hpos : 0 ≤ qint δ (k + 1) := by linarith
    refine ⟨by push_cast; linarith, ?_⟩
    rw [show k + 1 + 1 = k + 2 from rfl, qint_add_two]
    nlinarith

/-- At `δ ≥ 2`, `k ≤ [k]`. -/
theorem le_qint {δ : ℝ} (h2 : 2 ≤ δ) (k : ℕ) : (k : ℝ) ≤ qint δ k :=
  (le_qint_aux h2 k).1

theorem qint_ne_zero {δ : ℝ} (h2 : 2 ≤ δ) {k : ℕ} (hk : 1 ≤ k) : qint δ k ≠ 0 := by
  have h := le_qint h2 k
  have : (1 : ℝ) ≤ k := by exact_mod_cast hk
  intro h0; linarith

/-! ## 2. Nondegeneracy and faithfulness -/

section Jones

variable {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)

include hq hδ in
/-- **Every Markov trace at `(δ, δ⁻¹)`, `δ = q + q⁻¹`, `q > 0`, is nondegenerate.** -/
theorem nondegenerate_jones (T : MarkovTower δ δ⁻¹) (n : ℕ) : Nondegenerate T n :=
  (nondegenerate_iff T (mul_inv_cancel₀ (delta_ne_zero hq hδ)) n).2 fun _ hk _ =>
    qint_ne_zero (two_le_delta hq hδ) (by omega)

/-- **The spin-chain representation of `TL_{n+1}(δ)` is faithful.** -/
theorem rep_injective (n : ℕ) : Function.Injective (rep hq hδ n) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  set T := spinMarkovTower q hq.ne' hδ (delta_ne_zero hq hδ)
  refine nondegenerate_jones hq hδ T n x fun y => ?_
  rw [tau_eq_trM hq hδ T, map_mul, hx, zero_mul, map_zero]

include hq hδ in
/-- **`hann` inside `TL_{n+1}(δ)`.** Some finite `Λ ⊂ ℝ` annihilates `S_n`. -/
theorem exists_ann_TLFin (n : ℕ) :
    ∃ Λ : Finset ℝ, aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0 := by
  obtain ⟨Λ, hΛ⟩ := exists_ann hq hδ (n := n)
  refine ⟨Λ, rep_injective hq hδ n ?_⟩
  rw [← aeval_algHom_apply, map_zero]
  exact hΛ

include hq hδ in
/-- **Berry–Esseen for `lawS`, conditional only on the cited `FMNCorollary30`.** For
`q > 0`, `δ = q + q⁻¹`, every Markov trace `T` at `(δ, δ⁻¹)` and `n ≥ 1`, there is a finite
`Λ` annihilating `S_n` in `TL_{n+1}(δ)`; `lawS T n Λ` is a probability law with moments
`τ_n(S_n^k)`, and its distribution function at scale `√(n v)`, `v = 1 − δ⁻²`, is within
`76.36·A³/(√(v/12))³·√(12/n)` of `Φ`. -/
theorem lawS_kolmogorov_unconditional (hFMN : FMNCorollary30) (T : MarkovTower δ δ⁻¹)
    {n : ℕ} (hn : 1 ≤ n) :
    ∃ Λ : Finset ℝ, aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0 ∧
      IsProbabilityMeasure (lawS T n Λ) ∧ (∀ k : ℕ, ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k) ∧
      ∀ a : ℝ, |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨Λ, hΛ⟩ := exists_ann_TLFin hq hδ n
  exact ⟨Λ, hΛ, lawS_kolmogorov_jones' hq hδ T hFMN hΛ hn⟩

end Jones

end QOU.Observations.QCltMarkovJonesFaithful
