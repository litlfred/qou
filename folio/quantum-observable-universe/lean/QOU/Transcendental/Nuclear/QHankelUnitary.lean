import QOU.Core.QHankelInversionEveryItem
import QOU.Core.QHankelPhiCut
import QOU.Core.QHankelLatticeCut
import QOU.Transcendental.MathlibExt.SequenceTransform.UnitaryOfOrthonormal
import QOU.Transcendental.MathlibExt.SequenceTransform.HasSumOfWindow
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfEqTsumEulerTerm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# The q-Hankel transform on square-summable sequences

For real `0 < p < 1` and `0 < t ≤ 1` the numbers `H_n(m, k)` converge as `n → ∞`, and `E_n` converges to
`e = (Q; Q)_∞ > 0`, `Q = p²`. Let `h(m, k)` be the quotient of the limits. The series
`(U c)(k) = Σ_s h(k, s) c(s)` converges for every `c` in `ℓ²(ℤ)`, and `U` is a unitary operator with
`U (U c) = c`.

Archimedean step: T2 q_hankel_unitary
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.QHankelUnitary

open Finset Filter Topology QOU.Core.QHankelInversionCut QOU.Core.QHankelPhiCut
open QOU.Core.QHankelLatticeCut QOU.Core.QHankelEulerCut
open MathlibExt.SequenceTransform

/-- The real sequences on `ℤ` with a finite sum of squares. -/
abbrev L2 : Type := lp (fun _ : ℤ => ℝ) 2

/-- **The q-Hankel transform on `ℓ²(ℤ)`.** -/
theorem q_hankel_unitary {p t : ℝˣ} (hp0 : 0 < (p : ℝ)) (hp1 : (p : ℝ) < 1) (ht0 : 0 < (t : ℝ)) (ht1 : (t : ℝ) ≤ 1) :
    ∃ (e : ℝ) (H : ℤ → ℤ → ℝ), 0 < e ∧ e = ∏' n : ℕ, (1 - (p : ℝ) ^ 2 * ((p : ℝ) ^ 2) ^ n) ∧
      Tendsto (fun n => qExpEulerSum ((p : ℝ) ^ 2) ((p : ℝ) ^ 2) n) atTop (𝓝 e) ∧
      (∀ m k, Tendsto (fun n => kernel p t m k n) atTop (𝓝 (H m k))) ∧
      (∀ r s, HasSum (fun k => H r k * H k s) (if r = s then e ^ 2 else 0)) ∧
      ∃ U : L2 ≃ₗᵢ[ℝ] L2, (∀ (c : L2) (k : ℤ), HasSum (fun s => H k s / e * c s) (U c k)) ∧ ∀ c, U (U c) = c := by
  have lim_of_cauchy : ∀ {u : ℕ → ℝ}, (∀ ε : ℝ, 0 < ε → ∃ M, ∀ n m, M ≤ n → n ≤ m → |u m - u n| ≤ ε) →
      ∃ l, Tendsto u atTop (𝓝 l) := by
    intro u h
    refine cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff'.mpr fun ε hε => ?_)
    obtain ⟨M, hM⟩ := h (ε / 2) (half_pos hε)
    exact ⟨M, fun n hn => by rw [Real.dist_eq]; linarith [hM M n le_rfl hn]⟩
  have hU : ∀ x : ℝ, 0 < x → IsUnit x := fun x hx => hx.ne'.isUnit
  have hQ0 : 0 < (p : ℝ) ^ 2 := by positivity
  have hQ1 : (p : ℝ) ^ 2 < 1 := by nlinarith
  obtain ⟨e, he⟩ := lim_of_cauchy fun ε hε => qExpEulerSum_cauchy hU hQ0 hQ1 ((p : ℝ) ^ 2) hε
  have hpos : 0 < e := by
    obtain ⟨c, hc, M, hM⟩ := qExpEulerSum_self_eventually_pos hU hQ0 hQ1
    have := le_of_tendsto_of_tendsto' (tendsto_const_nhds (x := c)) (((he.comp (tendsto_add_atTop_nat M))).const_mul 4)
      fun n => hM _ (Nat.le_add_left _ _)
    linarith
  have hk : ∀ m k : ℤ, ∃ l, Tendsto (fun n => kernel p t m k n) atTop (𝓝 l) := fun m k => by
    obtain ⟨l, hl⟩ := lim_of_cauchy fun ε hε => phiBox_cauchy hU hQ0 hQ1 ((p : ℝ) ^ 2 * (t : ℝ) ^ 2)
      (((p ^ 2) ^ (m + k + 1) : ℝˣ) : ℝ) hε
    exact ⟨_, (hl.const_mul _).const_mul _⟩
  choose H hH using hk
  have hsym : ∀ r s, H r s = H s r := fun r s =>
    tendsto_nhds_unique (hH r s) ((hH s r).congr fun n => kernel_symm p t s r n)
  have hwin : ∀ r s, Tendsto (fun M : ℕ => ∑ k ∈ Ico (-(M : ℤ)) M, H r k * H k s) atTop
      (𝓝 (if r = s then e ^ 2 else 0)) := fun r s => by
    refine Metric.tendsto_atTop.mpr fun ε hε => ?_
    obtain ⟨M₀, h0⟩ := q_hankel_inversion_plancherel_every_item hU hp0 hp1 ht0 ht1 (Finsupp.single s 1) r (ε / 2) (half_pos hε)
    refine ⟨M₀, fun M hM => ?_⟩
    obtain ⟨n₀, h1⟩ := h0 M hM
    have hl : Tendsto (fun n => |∑ k ∈ Ico (-(M : ℤ)) M, kernel p t r k n * (∑ u ∈ (Finsupp.single s (1 : ℝ)).support,
        kernel p t k u n * Finsupp.single s (1 : ℝ) u) - qExpEulerSum ((p : ℝ) ^ 2) ((p : ℝ) ^ 2) n ^ 2 * Finsupp.single s (1 : ℝ) r|)
        atTop (𝓝 |∑ k ∈ Ico (-(M : ℤ)) M, H r k * H k s - if r = s then e ^ 2 else 0|) := by
      refine Tendsto.abs (Tendsto.sub (tendsto_finset_sum _ fun k _ => ?_) ?_)
      · simp only [Finsupp.support_single_ne_zero s (one_ne_zero (α := ℝ)), sum_singleton, Finsupp.single_eq_same, mul_one]
        exact (hH r k).mul (hH k s)
      · by_cases hrs : r = s
        · subst hrs; simpa using he.pow 2
        · simp [hrs, Ne.symm hrs]
    have := le_of_tendsto hl (eventually_atTop.mpr ⟨n₀, fun n hn => (h1 n hn).1⟩)
    rw [Real.dist_eq]; linarith
  have hsum : ∀ r s, HasSum (fun k => H r k * H k s) (if r = s then e ^ 2 else 0) := fun r s => by
    have hd : ∀ r, Summable fun k => H r k ^ 2 := fun r => by
      have := hwin r r
      refine (hasSum_of_window (fun k => ?_) this).summable.congr fun k => ?_
      · rw [hsym k r]; exact mul_self_nonneg _
      · rw [hsym k r, sq]
    have h1 : Summable fun k => H r k * H k s := by
      refine Summable.of_norm_bounded ((hd r).add (hd s)) fun k => ?_
      rw [Real.norm_eq_abs, abs_mul, hsym k s, ← sq_abs (H r k), ← sq_abs (H s k)]
      nlinarith [sq_nonneg (|H r k| - |H s k|), sq_nonneg (|H r k|), sq_nonneg (|H s k|)]
    have := tendsto_nhds_unique (h1.hasSum.comp tendsto_window) (hwin r s)
    rw [← this]; exact h1.hasSum
  have hprod : e = ∏' n : ℕ, (1 - (p : ℝ) ^ 2 * ((p : ℝ) ^ 2) ^ n) := by
    have hn : ‖(p : ℝ) ^ 2‖ < 1 := by rwa [Real.norm_of_nonneg hQ0.le]
    have h1 := (MathlibExt.QEulerSeries.summable_eulerTerm hn ((p : ℝ) ^ 2)).of_norm.hasSum.tendsto_sum_nat
    rw [← MathlibExt.QEulerSeries.pochInf_eq_tsum_eulerTerm hn] at h1
    refine tendsto_nhds_unique he (h1.congr fun n => sum_congr rfl fun k _ => ?_)
    have h2 : QOU.Core.QRothe.tri k = k * (k - 1) / 2 := sum_range_id k
    have h3 : QOU.Core.QGammaTower.qPoch ((p : ℝ) ^ 2) k = QOU.Transcendental.Nuclear.QHankelReal.qPoch ((p : ℝ) ^ 2) ((p : ℝ) ^ 2) k :=
      prod_congr rfl fun i _ => by rw [pow_succ']
    rw [MathlibExt.QEulerSeries.eulerTerm, QOU.Transcendental.Nuclear.QHankelReal.qExpEulerTerm, h2, h3]
  refine ⟨e, H, hpos, hprod, he, hH, hsum, unitary_of_orthonormal (h := fun r k => H r k / e)
    (fun r s => congrArg (· / e) (hsym r s)) fun r s => ?_⟩
  have h2 := (hsum r s).div_const (e ^ 2)
  have h3 : (if r = s then e ^ 2 else 0) / e ^ 2 = if r = s then (1 : ℝ) else 0 := by
    split_ifs
    · exact div_self (by positivity)
    · exact zero_div _
  rw [h3] at h2
  exact h2.congr_fun fun k => by field_simp
end QOU.Transcendental.Nuclear.QHankelUnitary
