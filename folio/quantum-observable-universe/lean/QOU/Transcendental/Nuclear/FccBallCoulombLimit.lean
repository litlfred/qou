import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import QOU.Core.FccBallCoulombLimit

/-!
# The bulk limit of the FCC site-sum Coulomb energy is the cell reading `c_fcc`: the archimedean step

The algebraic part lives in `QOU.Core.FccBallCoulombLimit` (same namespace). Block
`prop:fcc-site-sum-ball-limit`, issue #14462, structural-gaps dossier item A. The algebraic cell
reading is `QOU.Nuclear.OneDensityOneLength.cell_reading` (`32·π·√2·R³ = 81·A·ℓ³`); this file shows
that the site sum of point charges on the first `A` FCC sites reads the same coefficient as `A → ∞`.

* `fccSiteSumBall_limit` (proved): if the ordered-pair site sum `T_A` is the uniform-ball energy up to
  `O(A)`, `|5ρ_A T_A − 6A²| ≤ K·A·ρ_A`, then `c_E(A) → c` for the cell coefficient `c`
  (`32·p·s·c³ = 81`, `p = π`, `s = √2`), and `|c_E(A) − c|·A^{2/3}` is eventually at most
  `2c(1 + K·ρ₁/6)`: the rate is `A^{−2/3}`.

The bound itself is the premise `FccBallSiteSumBound` (Core, no instance), and
`FccBallSiteSumBound.bound_seq` turns it into the hypothesis here. No measured value appears.

Archimedean step: T2 fccSiteSumBall_limit
-/

namespace QOU.Nuclear.FccBallCoulombLimit

open Filter Topology

/-- The effective Coulomb coefficient of `A` sites with ordered-pair sum `T`, `t = A^{1/3}`, `s = √2`,
at spacing `d = (3/2)ℓ`: `c_E = 9A(A−1)/(5·s·t·T)`. -/
noncomputable def cE (s A t T : ℝ) : ℝ := 9 * A * (A - 1) / (5 * s * t * T)

/-- **The bulk limit is `c_fcc`, at rate `A^{−2/3}`.** Here `t_n` is the cube root of `n`
(`t_n² = n^{2/3}`), `ρ_n` the radius of the ball of `n` cells and `T_n` the ordered-pair site sum. -/
theorem fccSiteSumBall_limit (p s : ℝ) (hp : 0 < p) (hs0 : 0 < s) (hs : s ^ 2 = 2)
    (ρ t T : ℕ → ℝ) (Kb c : ℝ) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n)
    (hρ : ∀ n, 1 ≤ n → 2 * p * ρ n ^ 3 = 3 * n) (ht0 : ∀ n, 1 ≤ n → 0 < t n)
    (ht : ∀ n, 1 ≤ n → t n ^ 3 = n)
    (hT : ∀ n, 1 ≤ n → |5 * ρ n * T n - 6 * (n : ℝ) ^ 2| ≤ Kb * n * ρ n)
    (hc0 : 0 < c) (hc : 32 * p * s * c ^ 3 = 81) :
    Tendsto (fun n : ℕ => cE s n (t n) (T n)) atTop (𝓝 c) ∧
      ∀ᶠ n : ℕ in atTop, |cE s n (t n) (T n) - c| * t n ^ 2 ≤ 2 * c * (1 + Kb * ρ 1 / 6) := by
  have h1pos := hρ0 1 le_rfl
  have h1 : 2 * p * ρ 1 ^ 3 = 3 := by have := hρ 1 le_rfl; push_cast at this; linarith
  have hρn : ∀ n, 1 ≤ n → ρ n = ρ 1 * t n := fun n hn =>
    rho_eq p (ρ 1) (ρ n) (t n) n hp h1pos (hρ0 n hn) (ht0 n hn) h1 (hρ n hn) (ht n hn)
  have hcr := c_eq p s (ρ 1) c hp hs0 hs h1pos h1 hc0 hc
  -- the O(A) bound, normalised: |u − 1|·t² ≤ K·ρ₁/6
  have hub : ∀ n : ℕ, 1 ≤ n →
      |5 * ρ n * T n / (6 * (n : ℝ) ^ 2) - 1| * t n ^ 2 ≤ Kb * ρ 1 / 6 := by
    intro n hn
    have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
    have e : 5 * ρ n * T n / (6 * (n : ℝ) ^ 2) - 1 =
        (5 * ρ n * T n - 6 * (n : ℝ) ^ 2) / (6 * (n : ℝ) ^ 2) := by field_simp
    rw [e, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 6 * (n : ℝ) ^ 2), div_mul_eq_mul_div,
      div_le_iff₀ (by positivity)]
    calc |5 * ρ n * T n - 6 * (n : ℝ) ^ 2| * t n ^ 2 ≤ Kb * n * ρ n * t n ^ 2 :=
          mul_le_mul_of_nonneg_right (hT n hn) (sq_nonneg _)
      _ = Kb * ρ 1 / 6 * (6 * (n : ℝ) ^ 2) := by rw [hρn n hn, ← ht n hn]; ring
  -- t → ∞
  have htt : Tendsto t atTop atTop := by
    rw [tendsto_atTop]
    intro M
    obtain ⟨N, hN⟩ := exists_nat_ge (max M 1 ^ 3)
    filter_upwards [eventually_ge_atTop (max N 1)] with n hn
    have hn1 : 1 ≤ n := le_trans (le_max_right _ _) hn
    have hnN : (N : ℝ) ≤ n := by exact_mod_cast le_trans (le_max_left _ _) hn
    have h3 : max M 1 ^ 3 ≤ t n ^ 3 := by rw [ht n hn1]; linarith
    exact le_trans (le_max_left _ _)
      ((pow_le_pow_iff_left₀ (by positivity) (ht0 n hn1).le (by norm_num : (3 : ℕ) ≠ 0)).mp h3)
  -- u → 1
  have hu : Tendsto (fun n : ℕ => 5 * ρ n * T n / (6 * (n : ℝ) ^ 2)) atTop (𝓝 1) := by
    have hlim : Tendsto (fun n : ℕ => Kb * ρ 1 / 6 * (t n ^ 2)⁻¹) atTop (𝓝 0) := by
      have : Tendsto (fun n : ℕ => (t n ^ 2)⁻¹) atTop (𝓝 0) :=
        tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop (by norm_num : (2 : ℕ) ≠ 0)).comp htt)
      simpa using this.const_mul (Kb * ρ 1 / 6)
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hlim
    filter_upwards [eventually_ge_atTop 1] with n hn
    have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
    have htpos : (0 : ℝ) < t n ^ 2 := by have := ht0 n hn; positivity
    have hb := hub n hn
    rw [Real.norm_eq_abs, ← div_eq_mul_inv, le_div_iff₀ htpos]
    exact hb
  have hcE : ∀ n : ℕ, 1 ≤ n → cE s n (t n) (T n) =
      c * (1 - 1 / (n : ℝ)) / (5 * ρ n * T n / (6 * (n : ℝ) ^ 2)) := by
    intro n hn
    have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
    have ht0n := ht0 n hn
    unfold cE
    rcases eq_or_ne (T n) 0 with h0 | h0
    · simp [h0]
    have hc' : c = 3 * ρ 1 / (2 * s) := by field_simp; linarith
    rw [hc', hρn n hn]
    field_simp
    ring
  refine ⟨?_, ?_⟩
  · have h1n : Tendsto (fun n : ℕ => c * (1 - 1 / (n : ℝ))) atTop (𝓝 (c * (1 - 0))) :=
      (tendsto_const_nhds.sub tendsto_one_div_atTop_nhds_zero_nat).const_mul c
    have hq := h1n.div hu one_ne_zero
    simp only [sub_zero, mul_one, div_one] at hq
    refine hq.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    exact (hcE n hn).symm
  · have hhalf : ∀ᶠ n : ℕ in atTop, |5 * ρ n * T n / (6 * (n : ℝ) ^ 2) - 1| < 1 / 2 := by
      have := (Metric.tendsto_nhds.mp hu) (1 / 2) (by norm_num)
      simpa [Real.dist_eq] using this
    filter_upwards [hhalf, eventually_ge_atTop 1] with n hh hn
    have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
    have ht1 : 1 ≤ t n := by
      by_contra h
      push_neg at h
      have h3 : t n ^ 3 < 1 := pow_lt_one₀ (ht0 n hn).le h (by norm_num)
      rw [ht n hn] at h3
      have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      linarith
    have hinv : 1 / (n : ℝ) * t n ^ 2 ≤ 1 := by
      rw [← ht n hn, div_mul_eq_mul_div, one_mul, div_le_one (by positivity)]
      nlinarith
    rw [hcE n hn]
    set u := 5 * ρ n * T n / (6 * (n : ℝ) ^ 2) with hu_def
    have hB := hub n hn
    rw [← hu_def] at hB
    set B := Kb * ρ 1 / 6
    have hu0 : 1 / 2 < u := by have := (abs_lt.mp hh).1; linarith
    have hupos : 0 < u := by linarith
    have e2 : c * (1 - 1 / (n : ℝ)) / u - c = c * ((1 - u) - 1 / (n : ℝ)) / u := by
      field_simp
      ring
    rw [e2, abs_div, abs_of_pos hupos, abs_mul, abs_of_pos hc0, div_mul_eq_mul_div,
      div_le_iff₀ hupos]
    have htri : |(1 - u) - 1 / (n : ℝ)| ≤ |u - 1| + 1 / (n : ℝ) := by
      calc |(1 - u) - 1 / (n : ℝ)| ≤ |1 - u| + |1 / (n : ℝ)| := abs_sub _ _
        _ = |u - 1| + 1 / (n : ℝ) := by
          rw [abs_sub_comm, abs_of_pos (by positivity : (0 : ℝ) < 1 / (n : ℝ))]
    have ht2 : 0 ≤ t n ^ 2 := sq_nonneg _
    have hB0 : 0 ≤ B := le_trans (by positivity) hB
    calc c * |(1 - u) - 1 / (n : ℝ)| * t n ^ 2
        ≤ c * ((|u - 1| + 1 / (n : ℝ)) * t n ^ 2) := by
          rw [mul_assoc]
          exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right htri ht2) hc0.le
      _ = c * (|u - 1| * t n ^ 2 + 1 / (n : ℝ) * t n ^ 2) := by ring
      _ ≤ c * (B + 1) := by gcongr
      _ ≤ 2 * c * (1 + B) * u := by
          have hp' : 0 < c * (1 + B) := mul_pos hc0 (by linarith)
          nlinarith [mul_nonneg hp'.le (by linarith : (0 : ℝ) ≤ 2 * u - 1)]

end QOU.Nuclear.FccBallCoulombLimit
