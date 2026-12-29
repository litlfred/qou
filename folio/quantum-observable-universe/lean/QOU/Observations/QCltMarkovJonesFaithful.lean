import HeckeTemperleyLieb.TLSpinChainMarkovTrace
import Mathlib.Tactic.Linarith

/-!
# Algebraic Faithfulness of the `U_q(sl₂)` Spin Chain at `δ ≥ 2` over Any Ordered Field

Over any ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `ℝ` imports,
`0` `MeasureTheory` imports), at `q > 0`, `δ = q + q⁻¹ ≥ 2`:

* `two_le_delta`, `delta_ne_zero`: AM–GM bound `2 ≤ q + q⁻¹` and non-vanishing `δ ≠ 0`.
* `le_qint`, `qint_ne_zero`: Chebyshev numbers satisfy `k ≤ [k]`, so `[k] ≠ 0` for every `k ≥ 1`.
* `nondegenerate_jones`: every Markov trace `T : MarkovTower δ δ⁻¹` has a nondegenerate trace
  form at every level (`TemperleyLiebMarkov.nondegenerate_iff`).
* `spinRepQ_injective`: the `U_q(sl₂)` spin-chain representation `spinRepQ (mul_inv_cancel₀ hq.ne') hδ n` of
  `TL_{n+1}(δ)` on `(K²)^{⊗(n+1)}` is **injective** over every ordered field `K`.

The real spectral measure and Berry–Esseen corollaries (`exists_ann_TLFin`,
`lawS_kolmogorov_unconditional`) live in `QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal`.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127; [wenzl1988]
-/

namespace QOU.Observations.QCltMarkovJonesFaithful

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLSpinChainMarkov

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- AM–GM bound `2 ≤ q + q⁻¹` for `q > 0` over any ordered field `K`. -/
protected theorem two_le_delta {q δ : K} (hq : 0 < q) (hδ : δ = q + q⁻¹) : 2 ≤ δ := by
  have hsq : 0 ≤ (q - 1) ^ 2 := sq_nonneg (q - 1)
  have hmul : 2 * q ≤ q ^ 2 + 1 := by linarith
  have hdiv : 2 ≤ (q ^ 2 + 1) / q := (le_div_iff₀ hq).mpr hmul
  have heq : (q ^ 2 + 1) / q = q + q⁻¹ := by
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (q) * (mul_inv_cancel₀ hq.ne')
  rwa [hδ, ← heq]

protected theorem delta_ne_zero {q δ : K} (hq : 0 < q) (hδ : δ = q + q⁻¹) : δ ≠ 0 := by
  have h2 := QCltMarkovJonesFaithful.two_le_delta hq hδ
  linarith

/-! ## 1. Chebyshev numbers at `δ ≥ 2` -/

theorem le_qint_aux {δ : K} (h2 : 2 ≤ δ) (k : ℕ) :
    (k : K) ≤ qint δ k ∧ qint δ k + 1 ≤ qint δ (k + 1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    obtain ⟨h1, h2'⟩ := ih
    have hk : (0 : K) ≤ k := Nat.cast_nonneg k
    have hpos : 0 ≤ qint δ (k + 1) := by linarith
    refine ⟨by push_cast; linarith, ?_⟩
    rw [show k + 1 + 1 = k + 2 from rfl, qint_add_two]
    nlinarith

/-- At `δ ≥ 2`, `k ≤ [k]` over any ordered field `K`. -/
theorem le_qint {δ : K} (h2 : 2 ≤ δ) (k : ℕ) : (k : K) ≤ qint δ k :=
  (le_qint_aux h2 k).1

theorem qint_ne_zero {δ : K} (h2 : 2 ≤ δ) {k : ℕ} (hk : 1 ≤ k) : qint δ k ≠ 0 := by
  have h := le_qint h2 k
  have : (1 : K) ≤ k := by exact_mod_cast hk
  intro h0; linarith

/-! ## 2. Nondegeneracy and faithfulness over any ordered field -/

/-- **Every Markov trace at `(δ, δ⁻¹)`, `δ = q + q⁻¹`, `q > 0`, is nondegenerate.** -/
theorem nondegenerate_jones {q : K} (hq : 0 < q) {δ : K} (hδ : δ = q + q⁻¹)
    (T : MarkovTower δ δ⁻¹) (n : ℕ) : Nondegenerate T n :=
  (nondegenerate_iff T (mul_inv_cancel₀ (QCltMarkovJonesFaithful.delta_ne_zero hq hδ)) n).2 fun _ hk _ =>
    qint_ne_zero (QCltMarkovJonesFaithful.two_le_delta hq hδ) (by omega)

/-- **The `U_q(sl₂)` spin-chain representation `spinRepQ` of `TL_{n+1}(δ)` is faithful**
over any ordered field `K` at `q > 0`, `δ = q + q⁻¹`. -/
theorem spinRepQ_injective {q : K} (hq : 0 < q) {δ : K} (hδ : δ = q + q⁻¹) (n : ℕ) :
    Function.Injective (spinRepQ (mul_inv_cancel₀ hq.ne') hδ n) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  set T := spinMarkovTower (mul_inv_cancel₀ hq.ne') hδ
    (mul_inv_cancel₀ (QCltMarkovJonesFaithful.delta_ne_zero hq hδ))
  refine nondegenerate_jones hq hδ T n x fun y => ?_
  simp only [T, spinMarkovTower, LinearMap.smul_apply, LinearMap.comp_apply,
    AlgHom.toLinearMap_apply, map_mul, hx, zero_mul, map_zero, smul_zero]

end OrderedField

end QOU.Observations.QCltMarkovJonesFaithful
