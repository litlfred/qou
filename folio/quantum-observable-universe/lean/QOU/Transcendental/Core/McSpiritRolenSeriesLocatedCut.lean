import QOU.Transcendental.Core.NormedGeometricMajorantLocatedCut
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence

/-!
# McSpirit–Rolen: the Eichler integral and the Type-6 `q`-series as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Write `ρ = e^{−π Im z}`, so that `|q| = ρ²` at `z ∈ ℍ`.

* **Eichler integral.** The cusp form's `q`-expansion converges at `z' = i·Im z/2`. Its
  terms therefore tend to `0`, so `‖a_n‖ρ^n ≤ B`. Using `‖n^{1−k}‖ ≤ n`, the Eichler terms
  satisfy `‖a_n n^{1−k} q^n‖ ≤ B·n·ρ^n`.
* **Type 6.** Since `d(n) ≤ n`, `‖d(n) q^n‖ ≤ n ρ^{2n} ≤ n ρ^n`.

In both cases put `b = (1+ρ)/2` and `x = ρ/b`. The bound `(n+1)x^n ≤ 1/(1−x)` turns these
into a geometric majorant `C b^n`, and `NormedGeometricMajorantLocatedCut` makes the norm of
the error a located cut converging to `0`. For Type 6 the error of `1 − 4 S_n` is `4‖S_n − S‖`.

Archimedean step: T2 mcSpiritRolen_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.McSpiritRolenSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.NormedGeometricMajorantLocatedCut
  QOU.MassTheory.McSpiritRolenModularResurgence Complex

/-- **The Eichler integral and the Type-6 function are located on `ℍ`**: the norm of the
partial-sum error is a located cut converging to `0` at a geometric rate. -/
theorem mcSpiritRolen_convergesTo {N m : ℕ} (F : HalfIntegralCuspForm N m) {z : ℂ}
    (hz : z ∈ upperHalf) :
    ConvergesTo (fun n => ‖(∑ k ∈ Finset.range n,
        F.a k * (k : ℂ) ^ (1 - ((m : ℂ) + 1 / 2)) * qpow k z) - F.eichler z‖) 0 ∧
    ConvergesTo (fun n => ‖(1 - 4 * ∑ k ∈ Finset.range n,
        (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z) - type6 z‖) 0 := by
  have him : 0 < z.im := hz
  have hqn : ∀ (n : ℕ) (w : ℂ), ‖qpow n w‖ = Real.exp (-2 * Real.pi * w.im) ^ n := by
    intro n w
    rw [qpow, Complex.norm_exp, ← Real.exp_nat_mul]
    congr 1
    simp [Complex.mul_im, Complex.mul_re]
    ring_nf
  set ρ : ℝ := Real.exp (-Real.pi * z.im) with hρ
  have hρ0 : 0 < ρ := Real.exp_pos _
  have hρ1 : ρ < 1 := by
    rw [hρ, ← Real.exp_zero, Real.exp_lt_exp]; nlinarith [Real.pi_pos]
  have hqz : ∀ n : ℕ, ‖qpow n z‖ = (ρ ^ n) ^ 2 := fun n => by
    rw [hqn, hρ, ← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_nat_mul]
    congr 1; push_cast; ring
  set b : ℝ := (1 + ρ) / 2 with hb
  have hb0 : 0 < b := by positivity
  have hb1 : b < 1 := by rw [hb]; linarith
  set x : ℝ := ρ / b with hx
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x < 1 := by rw [hx, div_lt_one hb0, hb]; linarith
  have hlin : ∀ k : ℕ, ((k : ℝ) + 1) * ρ ^ k ≤ 1 / (1 - x) * b ^ k := by
    intro k
    have h1 : ((k : ℝ) + 1) * x ^ k ≤ ∑ j ∈ Finset.range (k + 1), x ^ j := by
      calc ((k : ℝ) + 1) * x ^ k = ∑ _j ∈ Finset.range (k + 1), x ^ k := by simp
        _ ≤ ∑ j ∈ Finset.range (k + 1), x ^ j := Finset.sum_le_sum fun j hj =>
            pow_le_pow_of_le_one hx0 hx1.le (by simp at hj; omega)
    have h2 := (summable_geometric_of_lt_one hx0 hx1).sum_le_tsum (Finset.range (k + 1))
      (fun j _ => pow_nonneg hx0 j)
    rw [tsum_geometric_of_lt_one hx0 hx1, ← one_div] at h2
    have hρk : ρ ^ k = x ^ k * b ^ k := by rw [← mul_pow, hx, div_mul_cancel₀ _ hb0.ne']
    rw [hρk]
    have hbk := pow_pos hb0 k
    calc ((k : ℝ) + 1) * (x ^ k * b ^ k) = ((k : ℝ) + 1) * x ^ k * b ^ k := by ring
      _ ≤ 1 / (1 - x) * b ^ k := by gcongr; linarith
  constructor
  · -- coefficient bound from convergence at `z' = i Im z / 2`
    set z' : ℂ := I * ((z.im / 2 : ℝ) : ℂ) with hz'
    have hz'm : z' ∈ upperHalf := by
      show 0 < z'.im
      simp [hz']; linarith
    have hqz' : ∀ n : ℕ, ‖qpow n z'‖ = ρ ^ n := fun n => by
      rw [hqn, hρ]; congr 1; simp [hz']; ring_nf
    have hsum := (F.qExpansion z' hz'm).summable
    obtain ⟨B, hB⟩ := (hsum.tendsto_atTop_zero.norm.bddAbove_range)
    have hBk : ∀ k : ℕ, ‖F.a k‖ * ρ ^ k ≤ B := fun k => by
      have := hB ⟨k, rfl⟩; simpa [norm_mul, hqz'] using this
    have hcpow : ∀ k : ℕ, ‖(k : ℂ) ^ (1 - ((m : ℂ) + 1 / 2))‖ ≤ (k : ℝ) + 1 := by
      intro k
      rcases Nat.eq_zero_or_pos k with rfl | hk
      · by_cases h0 : (1 - ((m : ℂ) + 1 / 2)) = 0
        · rw [h0]; simp
        · rw [Nat.cast_zero, Complex.zero_cpow h0]; simp
      · rw [Complex.norm_natCast_cpow_of_pos hk]
        have hre : (1 - ((m : ℂ) + 1 / 2)).re ≤ 1 := by
          simp; linarith [(Nat.cast_nonneg m : (0:ℝ) ≤ m)]
        calc (k : ℝ) ^ (1 - ((m : ℂ) + 1 / 2)).re ≤ (k : ℝ) ^ (1 : ℝ) :=
              Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hk) hre
          _ = k := Real.rpow_one _
          _ ≤ (k : ℝ) + 1 := by linarith
    have h := convergesTo_norm_sub_tsum_of_geometric_majorant (f := fun k =>
      F.a k * (k : ℂ) ^ (1 - ((m : ℂ) + 1 / 2)) * qpow k z) (C := |B| * (1 / (1 - x)))
      hb0.le hb1 fun k => by
        rw [norm_mul, norm_mul, hqz]
        have hρk := pow_nonneg hρ0.le k
        have hρk1 : ρ ^ k ≤ 1 := pow_le_one₀ hρ0.le hρ1.le
        calc ‖F.a k‖ * ‖(k : ℂ) ^ (1 - ((m : ℂ) + 1 / 2))‖ * (ρ ^ k) ^ 2
            ≤ ‖F.a k‖ * ((k : ℝ) + 1) * (ρ ^ k * ρ ^ k) := by
              rw [sq]; gcongr; exact hcpow k
          _ = (‖F.a k‖ * ρ ^ k) * (((k : ℝ) + 1) * ρ ^ k) := by ring
          _ ≤ |B| * (1 / (1 - x) * b ^ k) :=
              mul_le_mul ((hBk k).trans (le_abs_self B)) (hlin k) (by positivity) (abs_nonneg B)
          _ = |B| * (1 / (1 - x)) * b ^ k := by ring
    exact h.1
  · have h := convergesTo_norm_sub_tsum_of_geometric_majorant (f := fun k =>
      (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z) (C := 1 / (1 - x)) hb0.le hb1 fun k => by
        rw [norm_mul, hqz, Complex.norm_natCast]
        have hd : (ArithmeticFunction.sigma 0 k : ℝ) ≤ k := by
          have := Nat.card_divisors_le_self k
          simp only [ArithmeticFunction.sigma_zero_apply]
          exact_mod_cast this
        have hρk := pow_nonneg hρ0.le k
        have hρk1 : ρ ^ k ≤ 1 := pow_le_one₀ hρ0.le hρ1.le
        calc (ArithmeticFunction.sigma 0 k : ℝ) * (ρ ^ k) ^ 2 ≤ k * (ρ ^ k * 1) := by
              rw [sq]
              exact mul_le_mul hd (mul_le_mul_of_nonneg_left hρk1 hρk) (by positivity)
                (Nat.cast_nonneg k)
          _ ≤ ((k : ℝ) + 1) * ρ ^ k := by nlinarith
          _ ≤ 1 / (1 - x) * b ^ k := hlin k
    have hS := tendstoEps_of_convergesTo h.1
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := hS (ε / 4) (by positivity)
    refine ⟨N, fun n hn => ?_⟩
    have e : (1 - 4 * ∑ k ∈ Finset.range n, (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z)
        - type6 z = -4 * ((∑ k ∈ Finset.range n, (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z)
          - ∑' k, (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z) := by
      rw [type6]; ring
    have h4 := hN n hn
    simp only [sub_zero, abs_norm] at h4 ⊢
    rw [e]
    calc ‖-4 * ((∑ k ∈ Finset.range n, (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z)
          - ∑' k, (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z)‖
        = 4 * ‖(∑ k ∈ Finset.range n, (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z)
          - ∑' k, (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z‖ := by
          rw [norm_mul, norm_neg]; norm_num
      _ < 4 * (ε / 4) := by gcongr
      _ = ε := by ring

end QOU.Transcendental.McSpiritRolenSeriesLocatedCut
