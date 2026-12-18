import Mathlib.MeasureTheory.Integral.ExpDecay
import QOU.Transcendental.Core.NormedGeometricMajorantLocatedCut
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence

/-!
# McSpirit–Rolen: the Eichler integral, Maass periodic series, and Type-6 `q`-series as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Write `ρ = e^{−π Im z}`, so that `|q| = ρ²` at `z ∈ ℍ`.

* **Eichler integral.** The cusp form's `q`-expansion converges at `z' = i·Im z/2`. Its
  terms therefore tend to `0`, so `‖a_n‖ρ^n ≤ B`. Using `‖n^{1−k}‖ ≤ n`, the Eichler terms
  satisfy `‖a_n n^{1−k} q^n‖ ≤ B·n·ρ^n`.
* **Type 6.** Since `d(n) ≤ n`, `‖d(n) q^n‖ ≤ n ρ^{2n} ≤ n ρ^n`.
* **Maass `s = ½` periodic series.** Put `M = e¹` and `y = Im z / (2M) > 0`. On `t ∈ (0, 1]`,
  `cosh t ≤ M`, so `besselK0 (2π(k+1)y) ≥ ∫_{t ∈ (0,1]} e^{−2π(k+1)yM} dt = ρ^{k+1}`. Summability
  of the Fourier–Whittaker expansion `U.expansion 0 y` therefore bounds `‖A_{k+1}‖ ρ^{k+1} ≤ C`,
  giving the geometric majorant `‖A_{k+1} q^{k+1}‖ ≤ C ρ · ρ^k` on `U.periodic z`.

For the Eichler and Type-6 series put `b = (1+ρ)/2` and `x = ρ/b`; `(n+1)x^n ≤ 1/(1−x)` turns
their bounds into `C b^n`, and `NormedGeometricMajorantLocatedCut` makes the norm of all three
partial-sum errors located cuts converging to `0`.

Archimedean step: T2 mcSpiritRolen_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.McSpiritRolenSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.NormedGeometricMajorantLocatedCut
  QOU.MassTheory.McSpiritRolenModularResurgence Complex MeasureTheory

/-- **The Eichler integral, the Type-6 function, and the `s = ½` Maass periodic series are
located on `ℍ`**: the norm of each partial-sum error is a located cut converging to `0` at a
geometric rate. -/
theorem mcSpiritRolen_convergesTo {N m : ℕ} (F : HalfIntegralCuspForm N m)
    (U : MaassWaveformHalf) {z : ℂ} (hz : z ∈ upperHalf) :
    ConvergesTo (fun n => ‖(∑ k ∈ Finset.range n,
        F.a k * (k : ℂ) ^ (1 - ((m : ℂ) + 1 / 2)) * qpow k z) - F.eichler z‖) 0 ∧
    ConvergesTo (fun n => ‖(1 - 4 * ∑ k ∈ Finset.range n,
        (ArithmeticFunction.sigma 0 k : ℂ) * qpow k z) - type6 z‖) 0 ∧
    ConvergesTo (fun n => ‖(∑ k ∈ Finset.range n,
        U.A (k + 1) * qpow (k + 1) z) - U.periodic z‖) 0 := by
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
  refine ⟨?_, ?_, ?_⟩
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
  · -- Maass `s = 1/2` periodic series: `besselK0 (2π(k+1)y) ≥ ρ^{k+1}` at `y = Im z / (2 e)`
    set M : ℝ := Real.exp 1
    have hM : 0 < M := Real.exp_pos 1
    set y : ℝ := z.im / (2 * M)
    have hy : 0 < y := div_pos him (by positivity)
    have hsy : 0 < Real.sqrt y := Real.sqrt_pos.mpr hy
    have hK0_ge : ∀ X : ℝ, 0 < X → Real.exp (-X * M) ≤ besselK0 X := by
      intro X hX
      unfold besselK0
      have hint : IntegrableOn (fun t : ℝ => Real.exp (-X * Real.cosh t)) (Set.Ioi 0) := by
        refine (integrableOn_exp_mul_Ioi (by linarith : -(X / 2) < 0) 0).mono' ?_ ?_
        · exact (Real.continuous_exp.comp
            (continuous_const.mul Real.continuous_cosh)).aestronglyMeasurable
        · refine Filter.Eventually.of_forall fun t => ?_
          rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
          have hcosh : t / 2 ≤ Real.cosh t := by
            rw [Real.cosh_eq]
            have h1 := Real.add_one_le_exp t
            have h2 := (Real.exp_pos (-t)).le
            linarith
          exact Real.exp_le_exp.mpr (by nlinarith)
      have hsub : ∫ t in Set.Ioc (0 : ℝ) 1, Real.exp (-X * Real.cosh t) ≤
          ∫ t in Set.Ioi (0 : ℝ), Real.exp (-X * Real.cosh t) :=
        setIntegral_mono_set hint
          (Filter.Eventually.of_forall fun t => (Real.exp_pos _).le)
          (Filter.Eventually.of_forall fun t (ht : t ∈ Set.Ioc (0 : ℝ) 1) => ht.1)
      have hlow : ∫ _t in Set.Ioc (0 : ℝ) 1, Real.exp (-X * M) ≤
          ∫ t in Set.Ioc (0 : ℝ) 1, Real.exp (-X * Real.cosh t) := by
        refine setIntegral_mono_on (integrableOn_const (by simp))
          (hint.mono_set Set.Ioc_subset_Ioi_self) measurableSet_Ioc fun t ht => ?_
        have hcoshM : Real.cosh t ≤ M := by
          rw [Real.cosh_eq]
          have h1 : Real.exp t ≤ M := Real.exp_le_exp.mpr ht.2
          have h2 : Real.exp (-t) ≤ M :=
            Real.exp_le_exp.mpr (by linarith [ht.1])
          linarith
        exact Real.exp_le_exp.mpr (by nlinarith)
      have hconst : (∫ _t in Set.Ioc (0 : ℝ) 1, Real.exp (-X * M)) = Real.exp (-X * M) := by
        simp
      linarith
    have hsumZ := (U.expansion 0 y hy).summable
    have hinj : Function.Injective (fun k : ℕ => ((k + 1 : ℕ) : ℤ)) :=
      fun _ _ hij => Nat.succ.inj (Int.ofNat.inj hij)
    have hsumN := hsumZ.comp_injective hinj
    obtain ⟨B', hB'⟩ := hsumN.tendsto_atTop_zero.norm.bddAbove_range
    have hAk : ∀ k : ℕ, ‖U.A (k + 1)‖ * ρ ^ (k + 1) ≤ |B'| / Real.sqrt y := by
      intro k
      have hk_raw := (hB' ⟨k, rfl⟩).trans (le_abs_self B')
      set X : ℝ := 2 * Real.pi * ((k + 1 : ℕ) : ℝ) * y
      have hX : 0 < X := by positivity
      have hne : ((k + 1 : ℕ) : ℤ) ≠ 0 := by omega
      have habs : |(((k + 1 : ℕ) : ℤ) : ℝ)| = ((k + 1 : ℕ) : ℝ) := by
        have hpos : (0 : ℝ) ≤ (((k + 1 : ℕ) : ℤ) : ℝ) := by positivity
        simpa using abs_of_nonneg hpos
      have hexp0 : Complex.exp (2 * (Real.pi : ℂ) * I * ((k + 1 : ℕ) : ℤ) * (0 : ℝ)) = 1 := by
        simp
      have hterm : ‖(if ((k + 1 : ℕ) : ℤ) = 0 then (0 : ℂ) else
          U.A ((k + 1 : ℕ) : ℤ) * ((Real.sqrt y *
            besselK0 (2 * Real.pi * |(((k + 1 : ℕ) : ℤ) : ℝ)| * y) : ℝ) : ℂ) *
            Complex.exp (2 * (Real.pi : ℂ) * I * ((k + 1 : ℕ) : ℤ) * (0 : ℝ)))‖ =
          ‖U.A (k + 1)‖ * (Real.sqrt y * besselK0 X) := by
        rw [if_neg hne, hexp0, mul_one, norm_mul, Complex.norm_real, habs]
        have hK0_nonneg : 0 ≤ Real.sqrt y * besselK0 X :=
          mul_nonneg hsy.le ((Real.exp_pos _).le.trans (hK0_ge X hX))
        rw [Real.norm_eq_abs, abs_of_nonneg hK0_nonneg]
        norm_cast
      have hXM : Real.exp (-X * M) = ρ ^ (k + 1) := by
        rw [hρ, ← Real.exp_nat_mul]
        congr 1
        have hMne : M ≠ 0 := hM.ne'
        dsimp [X, y]
        field_simp [hMne]
      have h1 : ‖U.A (k + 1)‖ * (Real.sqrt y * ρ ^ (k + 1)) ≤ |B'| := by
        dsimp only [Function.comp] at hk_raw
        rw [hterm] at hk_raw
        calc ‖U.A (k + 1)‖ * (Real.sqrt y * ρ ^ (k + 1))
            ≤ ‖U.A (k + 1)‖ * (Real.sqrt y * besselK0 X) := by
              rw [← hXM]
              exact mul_le_mul_of_nonneg_left
                (mul_le_mul_of_nonneg_left (hK0_ge X hX) hsy.le) (norm_nonneg _)
          _ ≤ |B'| := hk_raw
      exact (le_div_iff₀ hsy).mpr (by linarith)
    have h := convergesTo_norm_sub_tsum_of_geometric_majorant
      (f := fun k => U.A (k + 1) * qpow (k + 1) z)
      (C := (|B'| / Real.sqrt y) * ρ) hρ0.le hρ1 fun k => by
        rw [norm_mul, hqz (k + 1), sq, pow_succ ρ k]
        have h1 := hAk k
        have hρk : 0 ≤ ρ * ρ ^ k := by positivity
        calc ‖U.A (k + 1)‖ * (ρ ^ k * ρ * (ρ ^ k * ρ))
            = (‖U.A (k + 1)‖ * ρ ^ (k + 1)) * (ρ * ρ ^ k) := by rw [pow_succ]; ring
          _ ≤ (|B'| / Real.sqrt y) * (ρ * ρ ^ k) :=
              mul_le_mul_of_nonneg_right h1 hρk
          _ = (|B'| / Real.sqrt y) * ρ * ρ ^ k := by ring
    exact h.1

end QOU.Transcendental.McSpiritRolenSeriesLocatedCut
