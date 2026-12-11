import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# QOU.Transcendental.MathlibExt.BesselAiryReal — Bessel `J_ν` and Airy `Ai` Real Power Series

Real-analytic `Gamma`-normalised `tsum` layer behind the transcendental boundary (`qou-dk7p`);
the generic `[Field K]` / strict-ordered-field Maclaurin coefficient recurrences and factorial
bounds live in `MathlibExt/BesselAiry.lean`.

-- Ref: [johansson2001] K. Johansson, Ann. Probab. 29 (2001) 1–35, Lemma 3.9 (Bessel/Airy power series).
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

/-- Real specialisation of `airyACoeff`. -/
noncomputable def airyA : ℕ → ℝ
  | 0 => 1
  | k + 1 => airyA k / ((3 * k + 2) * (3 * k + 3))

/-- Real specialisation of `airyBCoeff`. -/
noncomputable def airyB : ℕ → ℝ
  | 0 => 1
  | k + 1 => airyB k / ((3 * k + 3) * (3 * k + 4))

theorem airyA_nonneg_le (k : ℕ) : 0 ≤ airyA k ∧ airyA k ≤ 1 / (k ! : ℝ) := by
  have heq : ∀ n : ℕ, airyA n = airyACoeff (K := ℝ) n := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => simp [airyA, airyACoeff, ih]
  simpa [heq k] using airyACoeff_nonneg_le (K := ℝ) k

theorem airyB_nonneg_le (k : ℕ) : 0 ≤ airyB k ∧ airyB k ≤ 1 / (k ! : ℝ) := by
  have heq : ∀ n : ℕ, airyB n = airyBCoeff (K := ℝ) n := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => simp [airyB, airyBCoeff, ih]
  simpa [heq k] using airyBCoeff_nonneg_le (K := ℝ) k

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
