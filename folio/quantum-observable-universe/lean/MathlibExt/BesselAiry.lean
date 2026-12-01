import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# MathlibExt.BesselAiry — the Bessel function `J_ν` and the Airy function `Ai` as power series

Mathlib (this revision) has neither the Bessel function of the first kind nor the Airy function;
a grep for `bessel` / `airy` hits only "Bessel's inequality". This file supplies both, as real
power series, with the summability that makes the `tsum` definitions honest.

* `besselSeries ν x = Σ_m x^m / (m! Γ(m+ν+1))` — summable for **every** real `ν` and `x`
  (`besselSeries_summable`). Mathlib's `Real.Gamma` vanishes at the poles `0, −1, −2, …`
  (`Real.Gamma_neg_nat_eq_zero`), so `1/Γ` in Lean is the entire function `1/Γ` of analysis:
  no case split on `ν` is needed.
* `besselJ ν t = (t/2)^ν · besselSeries ν (−(t/2)²)` for `t > 0`, i.e. the classical
  `J_ν(t) = Σ_m (−1)^m (t/2)^{2m+ν} / (m! Γ(m+ν+1))` (DLMF 10.2.2).
* `airyAi x = Ai(0)·f(x) + Ai'(0)·g(x)` with the two Maclaurin solutions
  `f = Σ a_k x^{3k}`, `g = Σ b_k x^{3k+1}` of `y'' = x y` (DLMF 9.4.1), where
  `a_0 = b_0 = 1`, `a_{k+1} = a_k/((3k+2)(3k+3))`, `b_{k+1} = b_k/((3k+3)(3k+4))`, and
  `Ai(0) = 3^{−2/3}/Γ(2/3)`, `Ai'(0) = −3^{−1/3}/Γ(1/3)` (DLMF 9.2.3–9.2.4).
  Both series are summable on all of `ℝ` (`airyF_summable`, `airyG_summable`), by the bound
  `a_k, b_k ≤ 1/k!`.

-- Ref: [dlmf] §9.2, §9.4.1, §10.2.2.

Consumer: `QOU/Transcendental/BraidKnotOctonion/JohanssonBesselEdge.lean`, which states Johansson's Lemma 3.9
(Airy-scale asymptotics of `J_x(2√α)`) over these definitions.

§7c: the Bessel and Airy functions of the cited lemma are real-analytic functions of a real
variable, so `ℝ` is the base ring the source uses.
-/

namespace MathlibExt.BesselAiry

open Real Filter Topology
open scoped Nat

/-! ## Bessel -/

/-- The entire power series `Σ_m x^m / (m! Γ(m+ν+1))`. `J_ν(t) = (t/2)^ν · besselSeries ν (−(t/2)²)`. -/
noncomputable def besselSeriesTerm (ν x : ℝ) (m : ℕ) : ℝ :=
  x ^ m / ((m ! : ℝ) * Gamma (m + ν + 1))

/-- The series `Σ_m x^m / (m! Γ(m+ν+1))`. -/
noncomputable def besselSeries (ν x : ℝ) : ℝ := ∑' m, besselSeriesTerm ν x m

/-- For `s ≥ 2`, `Γ(s) ≥ 1` (monotonicity of `Γ` on `[2, ∞)` and `Γ(2) = 1`). -/
theorem one_le_Gamma_of_two_le {s : ℝ} (hs : 2 ≤ s) : 1 ≤ Gamma s := by
  have h2 : Gamma 2 = 1 := Real.Gamma_two
  rcases eq_or_lt_of_le hs with h | h
  · rw [← h, h2]
  · have := Real.Gamma_strictMonoOn_Ici (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hs) h
    linarith

/-- **The Bessel series converges for every real order and argument.** Eventually
`m + ν + 1 ≥ 2`, so `Γ(m+ν+1) ≥ 1` and the term is dominated by `|x|^m/m!`. -/
theorem besselSeries_summable (ν x : ℝ) : Summable (besselSeriesTerm ν x) := by
  refine Summable.of_norm_bounded_eventually (Real.summable_pow_div_factorial |x|) ?_
  obtain ⟨N, hN⟩ := exists_nat_ge (1 - ν)
  refine Nat.cofinite_eq_atTop ▸ Filter.eventually_atTop.mpr ⟨N, fun m hm => ?_⟩
  have hmN : (N : ℝ) ≤ m := by exact_mod_cast hm
  have hG : 1 ≤ Gamma (m + ν + 1) := one_le_Gamma_of_two_le (by linarith)
  have hfac : (0 : ℝ) < (m ! : ℝ) := by exact_mod_cast Nat.factorial_pos m
  rw [besselSeriesTerm, Real.norm_eq_abs, abs_div, abs_mul, abs_pow,
    abs_of_pos hfac, abs_of_pos (by linarith : (0 : ℝ) < Gamma (m + ν + 1))]
  apply div_le_div_of_nonneg_left (pow_nonneg (abs_nonneg x) m) hfac
  nlinarith

/-- **Bessel function of the first kind**, `J_ν(t) = Σ_m (−1)^m (t/2)^{2m+ν}/(m! Γ(m+ν+1))`,
for real order `ν` and argument `t > 0` (where `(t/2)^ν` is the real power). -/
noncomputable def besselJ (ν t : ℝ) : ℝ := (t / 2) ^ ν * besselSeries ν (-(t / 2) ^ 2)

/-- `J_ν(t)` is the sum of the classical termwise series. -/
theorem besselJ_hasSum (ν t : ℝ) :
    HasSum (fun m : ℕ => (t / 2) ^ ν * besselSeriesTerm ν (-(t / 2) ^ 2) m) (besselJ ν t) :=
  (besselSeries_summable ν _).hasSum.mul_left _

/-! ## Airy -/

/-- Coefficients of the even Maclaurin solution `f = Σ a_k x^{3k}` of `y'' = x y`. -/
noncomputable def airyA : ℕ → ℝ
  | 0 => 1
  | k + 1 => airyA k / ((3 * k + 2) * (3 * k + 3))

/-- Coefficients of the odd Maclaurin solution `g = Σ b_k x^{3k+1}` of `y'' = x y`. -/
noncomputable def airyB : ℕ → ℝ
  | 0 => 1
  | k + 1 => airyB k / ((3 * k + 3) * (3 * k + 4))

theorem airyA_nonneg_le (k : ℕ) : 0 ≤ airyA k ∧ airyA k ≤ 1 / (k ! : ℝ) := by
  induction k with
  | zero => simp [airyA]
  | succ k ih =>
    obtain ⟨h0, h1⟩ := ih
    have hd : (0 : ℝ) < (3 * k + 2) * (3 * k + 3) := by positivity
    have hk : (k + 1 : ℝ) ≤ (3 * k + 2) * (3 * k + 3) := by nlinarith
    refine ⟨div_nonneg h0 hd.le, ?_⟩
    simp only [airyA, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ]
    rw [div_le_div_iff₀ hd (by positivity)]
    calc airyA k * ((k + 1) * (k ! : ℝ)) ≤ (1 / (k ! : ℝ)) * ((k + 1) * k !) := by
          apply mul_le_mul_of_nonneg_right h1; positivity
      _ = (k + 1 : ℝ) := by field_simp
      _ ≤ 1 * ((3 * k + 2) * (3 * k + 3)) := by linarith

theorem airyB_nonneg_le (k : ℕ) : 0 ≤ airyB k ∧ airyB k ≤ 1 / (k ! : ℝ) := by
  induction k with
  | zero => simp [airyB]
  | succ k ih =>
    obtain ⟨h0, h1⟩ := ih
    have hd : (0 : ℝ) < (3 * k + 3) * (3 * k + 4) := by positivity
    have hk : (k + 1 : ℝ) ≤ (3 * k + 3) * (3 * k + 4) := by nlinarith
    refine ⟨div_nonneg h0 hd.le, ?_⟩
    simp only [airyB, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ]
    rw [div_le_div_iff₀ hd (by positivity)]
    calc airyB k * ((k + 1) * (k ! : ℝ)) ≤ (1 / (k ! : ℝ)) * ((k + 1) * k !) := by
          apply mul_le_mul_of_nonneg_right h1; positivity
      _ = (k + 1 : ℝ) := by field_simp
      _ ≤ 1 * ((3 * k + 3) * (3 * k + 4)) := by linarith

/-- The even Airy solution `f(x) = Σ a_k x^{3k}`, `f(0) = 1`, `f'(0) = 0`. -/
noncomputable def airyF (x : ℝ) : ℝ := ∑' k, airyA k * x ^ (3 * k)

/-- The odd Airy solution `g(x) = Σ b_k x^{3k+1}`, `g(0) = 0`, `g'(0) = 1`. -/
noncomputable def airyG (x : ℝ) : ℝ := ∑' k, airyB k * x ^ (3 * k + 1)

theorem airyF_summable (x : ℝ) : Summable (fun k => airyA k * x ^ (3 * k)) := by
  refine Summable.of_norm_bounded (Real.summable_pow_div_factorial (|x| ^ 3)) fun k => ?_
  obtain ⟨h0, h1⟩ := airyA_nonneg_le k
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg h0, abs_pow, pow_mul, div_eq_mul_one_div,
    mul_comm]
  exact mul_le_mul_of_nonneg_left h1 (by positivity)

theorem airyG_summable (x : ℝ) : Summable (fun k => airyB k * x ^ (3 * k + 1)) := by
  refine Summable.of_norm_bounded
    ((Real.summable_pow_div_factorial (|x| ^ 3)).mul_left |x|) fun k => ?_
  obtain ⟨h0, h1⟩ := airyB_nonneg_le k
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg h0, abs_pow, pow_succ, pow_mul]
  calc airyB k * ((|x| ^ 3) ^ k * |x|) ≤ 1 / (k ! : ℝ) * ((|x| ^ 3) ^ k * |x|) :=
        mul_le_mul_of_nonneg_right h1 (by positivity)
    _ = |x| * ((|x| ^ 3) ^ k / k !) := by ring

/-- `Ai(0) = 3^{−2/3} / Γ(2/3)` (DLMF 9.2.3). -/
noncomputable def airyAiZero : ℝ := (3 : ℝ) ^ (-(2 / 3 : ℝ)) / Gamma (2 / 3)

/-- `Ai'(0) = −3^{−1/3} / Γ(1/3)` (DLMF 9.2.4). -/
noncomputable def airyAiPrimeZero : ℝ := -((3 : ℝ) ^ (-(1 / 3 : ℝ)) / Gamma (1 / 3))

/-- **The Airy function** `Ai(x) = Ai(0) f(x) + Ai'(0) g(x)` (DLMF 9.4.1, Maclaurin form). -/
noncomputable def airyAi (x : ℝ) : ℝ := airyAiZero * airyF x + airyAiPrimeZero * airyG x

theorem airyF_zero : airyF 0 = 1 := by
  rw [airyF, tsum_eq_single 0]
  · simp [airyA]
  · intro k hk
    simp [zero_pow (by omega : 3 * k ≠ 0)]

theorem airyG_zero : airyG 0 = 0 := by
  simp [airyG]

/-- The normalisation check: `Ai(0)` is the constant of DLMF 9.2.3. -/
theorem airyAi_zero : airyAi 0 = airyAiZero := by
  simp [airyAi, airyF_zero, airyG_zero]

end MathlibExt.BesselAiry
