import MathlibExt.CrossingMoments
import Mathlib.MeasureTheory.Function.L1Space.Integrable
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.InnerProductSpace.Basic

/-!
# Growth of the crossing moments, and the missing `q`-Fock space, for `q > 1`

The matching with all arcs crossing gives the `2n`-th crossing moment at least
`q ^ (n choose 2)`.  This beats `(2n)! c ^ n` for every `c`, so no measure with
these moments has a finite exponential moment.

Two modes with `a i a† j - q a† j a i = δ i j` and a vacuum killed by `a 0` and
`a 1` give the vector `a† 0 a† 1 Ω - a† 1 a† 0 Ω` of squared norm
`2 (1 - q) ‖Ω‖²`, which is negative for `q > 1`.
-/

namespace MathlibExt.CrossingMoments

open Filter MeasureTheory

theorem tendsto_pow_choose_div_factorial {q c : ℝ} (hq : 1 < q) (hc : 0 < c) :
    Tendsto (fun n : ℕ => q ^ n.choose 2 * c ^ n / (n + n).factorial) atTop atTop := by
  have hq0 : 0 < q := by linarith
  -- the ratio of consecutive terms
  have hratio : ∀ᶠ n : ℕ in atTop, 2 * ((n + n + 1) * (n + n + 2) : ℝ) ≤ q ^ n * c := by
    have h1 := (tendsto_pow_const_div_const_pow_of_one_lt 2 hq)
    have h2 : ∀ᶠ n : ℕ in atTop, (n : ℝ) ^ 2 / q ^ n < c / 24 :=
      h1.eventually_lt_const (by positivity)
    filter_upwards [h2, eventually_ge_atTop 1] with n hn hn1
    rw [div_lt_iff₀ (by positivity)] at hn
    have h3 : (1 : ℝ) ≤ n := by exact_mod_cast hn1
    nlinarith
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 hratio
  rw [← tendsto_add_atTop_iff_nat n₀]
  refine tendsto_atTop_of_geom_le (c := 2) (by positivity) one_lt_two fun n => ?_
  have h := hn₀ (n + n₀) (by omega)
  obtain ⟨m, hm⟩ : ∃ m, m = n + n₀ := ⟨_, rfl⟩
  have e : n + 1 + n₀ = m + 1 := by omega
  rw [← hm] at h
  rw [e, ← hm]
  have hf : ((m + 1 + (m + 1)).factorial : ℝ) = (m + m + 1) * (m + m + 2) * (m + m).factorial := by
    have : m + 1 + (m + 1) = m + m + 1 + 1 := by ring
    rw [this, Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
  have hch : (m + 1).choose 2 = m + m.choose 2 := by
    rw [Nat.choose_succ_succ' m 1, Nat.choose_one_right]
  have hfp : (0 : ℝ) < (m + m).factorial := by exact_mod_cast Nat.factorial_pos _
  rw [hf, hch, pow_add, pow_succ, ← mul_div_assoc, div_le_div_iff₀ hfp (by positivity)]
  have hpos : 0 ≤ q ^ m.choose 2 * c ^ m * (m + m).factorial := by positivity
  nlinarith [mul_le_mul_of_nonneg_left h hpos]

/-- The even moments outgrow every geometric sequence. -/
theorem eventually_pow_lt_crossingMoment {q : ℝ} (hq : 1 < q) (c : ℝ) :
    ∀ᶠ n : ℕ in atTop, c ^ n < crossingMoment q (n + n) := by
  have hc : 0 < |c| + 1 := by positivity
  filter_upwards [(tendsto_pow_choose_div_factorial hq (inv_pos.2 hc)).eventually_gt_atTop 1]
    with n hn
  have h1 : (1 : ℝ) ≤ (n + n).factorial := by exact_mod_cast Nat.factorial_pos _
  rw [lt_div_iff₀ (by linarith), one_mul] at hn
  have h2 : 1 < q ^ n.choose 2 * (|c| + 1)⁻¹ ^ n := lt_of_le_of_lt h1 hn
  rw [inv_pow, ← div_eq_mul_inv, lt_div_iff₀ (by positivity), one_mul] at h2
  calc c ^ n ≤ |c ^ n| := le_abs_self _
    _ = |c| ^ n := abs_pow _ _
    _ ≤ (|c| + 1) ^ n := pow_le_pow_left₀ (abs_nonneg _) (by linarith) _
    _ < q ^ n.choose 2 := h2
    _ ≤ _ := pow_le_crossingMoment hq.le n

/-- No measure with the crossing moments has a finite exponential moment. -/
theorem not_integrable_exp {q : ℝ} (hq : 1 < q) {μ : Measure ℝ}
    (hμ : ∀ N : ℕ, ∫ x, x ^ N ∂μ = crossingMoment q N) {t : ℝ} (ht : 0 < t) :
    ¬ Integrable (fun x => Real.exp (t * |x|)) μ := by
  intro hint
  have hle : ∀ (n : ℕ) (x : ℝ), x ^ (n + n) * (t ^ (n + n) / (n + n).factorial) ≤
      Real.exp (t * |x|) := by
    intro n x
    have h := Real.pow_div_factorial_le_exp (t * |x|) (by positivity) (n + n)
    rwa [mul_pow, Even.pow_abs ⟨n, rfl⟩, mul_comm (t ^ _), mul_div_assoc] at h
  have hbound : ∀ n : ℕ, q ^ n.choose 2 * (t ^ 2) ^ n / (n + n).factorial ≤
      ∫ x, Real.exp (t * |x|) ∂μ := by
    intro n
    have h0 : ∀ x : ℝ, 0 ≤ x ^ (n + n) * (t ^ (n + n) / (n + n).factorial) := by
      intro x
      have : 0 ≤ x ^ (n + n) := Even.pow_nonneg ⟨n, rfl⟩ x
      positivity
    have h1 : Integrable (fun x : ℝ => x ^ (n + n) * (t ^ (n + n) / (n + n).factorial)) μ := by
      refine hint.mono' (by fun_prop) (ae_of_all _ fun x => ?_)
      rw [Real.norm_of_nonneg (h0 x)]
      exact hle n x
    have h2 := integral_mono h1 hint (hle n)
    rw [integral_mul_const, hμ] at h2
    refine le_trans ?_ h2
    rw [mul_div_assoc, ← pow_mul, two_mul]
    exact mul_le_mul_of_nonneg_right (pow_le_crossingMoment hq.le n) (by positivity)
  obtain ⟨n, hn⟩ := ((tendsto_pow_choose_div_factorial hq (pow_pos ht 2)).eventually_gt_atTop
    (∫ x, Real.exp (t * |x|) ∂μ)).exists
  exact absurd (hbound n) (not_le.2 hn)

section Fock

variable {𝕜 V : Type*} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]

open scoped InnerProductSpace

/-- The vacuum expectation of two created and two annihilated quanta: the
antisymmetric two-mode vector has squared norm `2 (1 - q) ‖Ω‖²`. -/
theorem norm_antisymmetric_sq (q : ℝ) (a c : Fin 2 → V →ₗ[𝕜] V)
    (hadj : ∀ i x y, ⟪c i x, y⟫_𝕜 = ⟪x, a i y⟫_𝕜)
    (hcomm : ∀ i j x, a i (c j x) - (q : 𝕜) • c j (a i x) = if i = j then x else 0)
    (Ω : V) (hΩ : ∀ i, a i Ω = 0) :
    ‖c 0 (c 1 Ω) - c 1 (c 0 Ω)‖ ^ 2 = 2 * (1 - q) * ‖Ω‖ ^ 2 := by
  have h : ∀ i j x, a i (c j x) = (q : 𝕜) • c j (a i x) + if i = j then x else 0 := by
    intro i j x
    rw [← hcomm i j x]; abel
  have e1 : ⟪c 0 (c 1 Ω) - c 1 (c 0 Ω), c 0 (c 1 Ω) - c 1 (c 0 Ω)⟫_𝕜 =
      ((2 * (1 - q) : ℝ) : 𝕜) * ⟪Ω, Ω⟫_𝕜 := by
    simp only [inner_sub_left, hadj, map_add, map_smul, h, hΩ, map_zero, smul_zero,
      zero_add, inner_sub_right, if_true]
    have h2 : ((2 * (1 - q) : ℝ) : 𝕜) = 2 * (1 - (q : 𝕜)) := by push_cast; ring
    rw [h2]
    simp [inner_smul_right]
    ring
  have e2 := congrArg RCLike.re e1
  rw [RCLike.re_ofReal_mul, inner_self_eq_norm_sq, inner_self_eq_norm_sq] at e2
  exact e2

/-- **No `q`-Fock space for `q > 1`.**  Two modes with the `q`-commutation
relations, with creators adjoint to annihilators, have no nonzero vacuum. -/
theorem no_fock_vacuum {q : ℝ} (hq : 1 < q) (a c : Fin 2 → V →ₗ[𝕜] V)
    (hadj : ∀ i x y, ⟪c i x, y⟫_𝕜 = ⟪x, a i y⟫_𝕜)
    (hcomm : ∀ i j x, a i (c j x) - (q : 𝕜) • c j (a i x) = if i = j then x else 0)
    (Ω : V) (hΩ : ∀ i, a i Ω = 0) : Ω = 0 := by
  have h := norm_antisymmetric_sq q a c hadj hcomm Ω hΩ
  have h1 : ‖Ω‖ ^ 2 ≤ 0 := by nlinarith [sq_nonneg ‖c 0 (c 1 Ω) - c 1 (c 0 Ω)‖, sq_nonneg ‖Ω‖]
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h1 (sq_nonneg _)))

end Fock

end MathlibExt.CrossingMoments
