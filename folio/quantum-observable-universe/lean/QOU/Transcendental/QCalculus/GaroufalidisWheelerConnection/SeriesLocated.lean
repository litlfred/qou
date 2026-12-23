import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs
import QOU.Core.CutLimit
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareSeriesSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DurfeeTermBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BilateralTermSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceNumTermSummable

/-!
# `GaroufalidisWheelerConnection`, step 110 of 111: `series_located`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 series_located
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)

/-- Every series defined here is located: the partial sums, read through any continuous real
functional `φ` (for instance the real or the imaginary part), converge to `φ` of the sum as a cut.
`laplaceNum` runs over `ℤ`; its partial sums take the terms `k` and `−k−1` together. -/
theorem series_located (φ : ℂ →L[ℝ] ℝ) {r : ℂ} (hr0 : r ≠ 0) (hr : ‖r‖ < 1) :
    (∀ ξ, ConvergesTo (fun n => φ (∑ k ∈ range n, kernelCoeff r k * ξ ^ k)) (φ (kernelSeries r ξ))) ∧
    (∀ ξ, ‖ξ‖ < 1 →
      ConvergesTo (fun n => φ (∑ k ∈ range n, squareCoeff r k * ξ ^ k)) (φ (squareSeries r ξ))) ∧
    (∀ m, ConvergesTo (fun n => φ (∑ k ∈ range n, durfeeTerm r m k)) (φ (durfeeSum r m))) ∧
    ConvergesTo (fun n => φ (∑ k ∈ range n, r ^ (k + 1) / (1 - r ^ (k + 1)))) (φ (lambertSum r)) ∧
    (∀ m, ConvergesTo (fun n => φ (∑ k ∈ range n, bilateralTerm r m k)) (φ (bilateralSum r m))) ∧
    (∀ x l, x ≠ 0 → l ≠ 0 → ConvergesTo (fun n => φ (∑ k ∈ range n, (laplaceNumTerm r x l k +
      laplaceNumTerm r x l (-((k : ℤ) + 1))))) (φ (laplaceNum r x l))) ∧
    (∀ t, ConvergesTo (fun n => φ (∑ k ∈ range n,
      (-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * cCoef (r ^ 4) k * t ^ k)) (φ (logSeries r t))) ∧
    ∀ s, ConvergesTo (fun n => φ (∑ k ∈ range n, (-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) *
      ((qPoch (r ^ 4) k)⁻¹) ^ 2 * s ^ (k + 1))) (φ (inverseSquareSeries r s)) := by
  have key : ∀ {f : ℕ → ℂ}, Summable f →
      ConvergesTo (fun n => φ (∑ k ∈ range n, f k)) (φ (∑' k, f k)) := by
    intro f hf
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    have h := (φ.continuous.tendsto _).comp hf.hasSum.tendsto_sum_nat
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h ε hε
    exact ⟨N, fun n hn => hN n hn⟩
  have gauss : ∀ {c : ℕ → ℂ} {C : ℝ}, (∀ k, ‖c k‖ ≤ C * ‖r‖ ^ (k ^ 2) * 2 ^ k) → ∀ t : ℂ,
      Summable fun k => c k * t ^ k := by
    intro c C hc t
    have h := (summable_gauss (norm_pos_iff.2 hr0) hr
      (show (0 : ℝ) < 2 * (‖t‖ + 1) by positivity)).mul_left C
    refine Summable.of_norm_bounded h fun k => ?_
    rw [norm_mul, norm_pow, mul_pow, ← mul_assoc, ← mul_assoc]
    exact mul_le_mul (hc k) (pow_le_pow_left₀ (norm_nonneg _) (by linarith) k) (by positivity)
      ((norm_nonneg _).trans (hc k))
  have expo : ∀ k : ℕ, ‖r ^ (2 * (k : ℤ) ^ 2 + 2 * k)‖ ≤ ‖r‖ ^ (k ^ 2) := by
    intro k
    rw [show 2 * (k : ℤ) ^ 2 + 2 * k = (2 * k ^ 2 + 2 * k : ℕ) by push_cast; ring, zpow_natCast,
      norm_pow]
    exact pow_le_pow_of_le_one (norm_nonneg _) hr.le (by nlinarith)
  refine ⟨fun ξ => key (kernelSeries_summable hr0 hr ξ),
    fun ξ hξ => key (squareSeries_summable hr0 hr hξ),
    fun m => key (durfeeTerm_bound hr0 hr m).of_norm, key ?_,
    fun m => key (bilateralTerm_summable hr0 hr m).of_norm, fun x l hx hl => ?_, fun t => key ?_,
    fun s => key ?_⟩
  · have h := ((summable_geometric_of_lt_one (norm_nonneg r) hr).mul_right (1 - ‖r‖)⁻¹)
    refine Summable.of_norm_bounded h fun k => ?_
    have h1 : 0 < 1 - ‖r‖ := by linarith
    have h2 : 1 - ‖r‖ ≤ ‖1 - r ^ (k + 1)‖ := by
      have := norm_sub_norm_le 1 (r ^ (k + 1))
      rw [norm_one, norm_pow] at this
      have h3 : ‖r‖ ^ (k + 1) ≤ ‖r‖ := pow_le_of_le_one (norm_nonneg r) hr.le (Nat.succ_ne_zero k)
      linarith
    rw [norm_div, norm_pow, div_eq_mul_inv]
    exact mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hr.le (Nat.le_succ k))
      (inv_anti₀ h1 h2) (by positivity) (by positivity)
  · have s := laplaceNumTerm_summable hr0 hr hx hl
    have s1 : Summable fun n : ℕ => laplaceNumTerm r x l n := s.comp_injective Nat.cast_injective
    have s2 : Summable fun n : ℕ => laplaceNumTerm r x l (-((n : ℤ) + 1)) :=
      s.comp_injective (i := fun n : ℕ => -((n : ℤ) + 1)) fun a b h => by simpa using h
    unfold laplaceNum
    rw [tsum_of_nat_of_neg_add_one s1 s2, ← s1.tsum_add s2]
    exact key (s1.add s2)
  · obtain ⟨C, h0, hC⟩ := cCoef_bound (norm_pow_four_lt hr)
    refine gauss (C := C) (fun k => ?_) t
    have hk : (k : ℝ) + 1 ≤ 2 ^ k := by exact_mod_cast Nat.lt_two_pow_self (n := k)
    rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]
    calc _ ≤ ‖r‖ ^ (k ^ 2) * (C * (k + 1)) :=
          mul_le_mul (expo k) (hC k) (norm_nonneg _) (by positivity)
      _ ≤ ‖r‖ ^ (k ^ 2) * (C * 2 ^ k) := by gcongr
      _ = _ := by ring
  · obtain ⟨K, h1, hK⟩ := exists_inv_bound (norm_pow_four_lt hr)
    have h := (gauss (C := K ^ 2) (c := fun k => (-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) *
      ((qPoch (r ^ 4) k)⁻¹) ^ 2) (fun k => ?_) s).mul_right s
    · exact h.congr fun k => by rw [pow_succ s k, mul_assoc]
    · rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow]
      calc _ ≤ ‖r‖ ^ (k ^ 2) * K ^ 2 := mul_le_mul (expo k)
            (pow_le_pow_left₀ (norm_nonneg _) (hK k) 2) (by positivity) (by positivity)
        _ ≤ K ^ 2 * ‖r‖ ^ (k ^ 2) * 2 ^ k := by
            rw [mul_comm]; exact le_mul_of_one_le_right (by positivity) (one_le_pow₀ one_le_two)

end QOU.QCalculus.GaroufalidisWheelerConnection
