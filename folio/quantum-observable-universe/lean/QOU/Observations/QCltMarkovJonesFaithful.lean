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

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- AM–GM bound `2 ≤ q + qi` for `q > 0`, `q * qi = 1` over any strict ordered commutative ring `K`. -/
protected theorem two_le_delta {q qi δ : K} (hq : 0 < q) (hqi : q * qi = 1) (hδ : δ = q + qi) :
    2 ≤ δ := by
  have hqi_pos : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le h
    linarith
  have hsq : 0 ≤ (q - 1) ^ 2 := sq_nonneg (q - 1)
  have hmul : 2 * q ≤ q ^ 2 + 1 := by linarith
  have hscale : (2 * q) * qi ≤ (q ^ 2 + 1) * qi := mul_le_mul_of_nonneg_right hmul hqi_pos.le
  have hl : (2 * q) * qi = 2 := by linear_combination 2 * hqi
  have hr : (q ^ 2 + 1) * qi = q + qi := by linear_combination q * hqi
  linarith

protected theorem delta_ne_zero {q qi δ : K} (hq : 0 < q) (hqi : q * qi = 1) (hδ : δ = q + qi) :
    δ ≠ 0 := by
  have h2 := QCltMarkovJonesFaithful.two_le_delta hq hqi hδ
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

/-- At `δ ≥ 2`, `k ≤ [k]` over any strict ordered commutative ring `K`. -/
theorem le_qint {δ : K} (h2 : 2 ≤ δ) (k : ℕ) : (k : K) ≤ qint δ k :=
  (le_qint_aux h2 k).1

theorem qint_ne_zero {δ : K} (h2 : 2 ≤ δ) {k : ℕ} (hk : 1 ≤ k) : qint δ k ≠ 0 := by
  have h := le_qint h2 k
  have : (1 : K) ≤ k := by exact_mod_cast hk
  intro h0; linarith

/-! ## 2. Nondegeneracy and faithfulness over any strict ordered commutative ring -/

/-- **Every Markov trace at `(δ, ε)` (`δ = q + qi`, `q * qi = 1`, `δ * ε = 1`, `q > 0`) is
nondegenerate** whenever `[1], …, [n+1]` are units. -/
theorem nondegenerate_jones {q qi δ ε : K} (hq : 0 < q) (hqi : q * qi = 1) (hδ : δ = q + qi)
    (hε : δ * ε = 1) (T : MarkovTower δ ε) (n : ℕ)
    (hu : ∀ k ≤ n, IsUnit (qint δ (k + 1))) : Nondegenerate T n :=
  (nondegenerate_iff_regular T hε n hu).2 <|
    mem_nonZeroDivisors_of_ne_zero <|
      qint_ne_zero (QCltMarkovJonesFaithful.two_le_delta hq hqi hδ) (by omega)

/-- **The `U_q(sl₂)` spin-chain representation `spinRepQ` of `TL_{n+1}(δ)` is faithful**
over any strict ordered commutative ring `K` at `q > 0`, `q * qi = 1`, `δ = q + qi`, `δ * ε = 1`,
whenever `[1], …, [n+1]` are units. -/
theorem spinRepQ_injective {q qi δ ε : K} (hq : 0 < q) (hqi : q * qi = 1) (hδ : δ = q + qi)
    (hε : δ * ε = 1) (n : ℕ) (hu : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    Function.Injective (spinRepQ hqi hδ n) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  set T := spinMarkovTower hqi hδ hε
  refine nondegenerate_jones hq hqi hδ hε T n hu x fun y => ?_
  simp only [T, spinMarkovTower, LinearMap.smul_apply, LinearMap.comp_apply,
    AlgHom.toLinearMap_apply, map_mul, hx, zero_mul, map_zero, smul_zero]

end OrderedRing

end QOU.Observations.QCltMarkovJonesFaithful
