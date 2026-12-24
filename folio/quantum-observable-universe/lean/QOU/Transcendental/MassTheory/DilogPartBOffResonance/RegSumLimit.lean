import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne.OffResonanceCrossing
import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne.OffResonanceFirstFactor
import QOU.Transcendental.MassTheory.ArchimedeanLimitBand
import QOU.Transcendental.MathlibExt.DilogPartAConvergence.ArchimedeanLimitIoo
import QOU.Transcendental.MassTheory.DilogPartBOffResonance.RegSumSplit

/-!
# The regularised limit past the branch point

Bean `qou-icx5`. For `0 < x < 1`, as `q → 1⁺` and `n (q - 1) → ∞`,
`(q - 1) · regSum x q n → Li₂(x) - π²/3`,
uniformly over the `q` whose grid `x qᵏ` keeps distance `η (q - 1)` from `1`.

Why the value is `Li₂(x) - π²/3`: by `regSum_split` the sum is a product with argument `x`,
which gives `Li₂(x)`, minus two products whose arguments tend to `1`, which give
`Li₂(1) = π²/6` each. One of the two completes the positive factors, the other is the whole
negative half. The single factors contribute `(q - 1) log(1 - q) → 0`.

A condition on the distance from the zeros is needed: without it the sum is unbounded
(`not_tendsto_boundary_zero`, `DilogPartBWP1Refutation.lean`).
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer
open Finset

/-- **The regularised limit past the branch point, off the resonances.** -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem regSum_limit {x η : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hη : 0 < η) :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
      1 < q → q < 1 + δ → δ⁻¹ < n * (q - 1) →
      (∀ k < n, η * (q - 1) ≤ |1 - x * q ^ k|) →
        |(q - 1) * regSum x q n - (LiTwo x - Real.pi ^ 2 / 3)| < ε := by
  intro ε hε
  set l := Real.log x⁻¹ with hl
  have hxi : 1 < x⁻¹ := (one_lt_inv₀ hx0).2 hx1
  have hl0 : 0 < l := Real.log_pos hxi
  set T := LiTwo x - Real.pi ^ 2 / 3 with hT
  obtain ⟨δ₁, hδ₁, band⟩ := archimedeanLimit_band (ε / 16) (by positivity)
  obtain ⟨δ₂, hδ₂, below⟩ := (archimedeanLimit_Ioo hx0 hx1).faddeev_limit (ε / 16)
    (by positivity)
  obtain ⟨δ₃, hδ₃, small⟩ := rescaled_log_factor_small hη (ε / 16) (by positivity)
  obtain ⟨δ₄, hδ₄, small'⟩ := rescaled_log_factor_small (sub_pos.2 hx1) (ε / 16) (by positivity)
  set A := δ₁⁻¹ + δ₂⁻¹ + l + 3 with hA
  have hA0 : 0 < A := by positivity
  set B := ε / (4 * (|T| + 1)) with hB
  have hT0 : 0 < |T| + 1 := by positivity
  have hB0 : 0 < B := by positivity
  set δ := min (min (min δ₁ δ₂) (min δ₃ δ₄)) (min (min (2 * A)⁻¹ B) 1) with hδ
  have hδ0 : 0 < δ := by
    refine lt_min (lt_min (lt_min hδ₁ hδ₂) (lt_min hδ₃ hδ₄)) (lt_min (lt_min ?_ hB0) one_pos)
    positivity
  have le1 : δ ≤ δ₁ := (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have le2 : δ ≤ δ₂ := (min_le_left _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have le3 : δ ≤ δ₃ := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have le4 : δ ≤ δ₄ := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  have leA : δ ≤ (2 * A)⁻¹ := (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have leB : δ ≤ B := (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have leh : δ ≤ 1 := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨δ, hδ0, fun q n hq hqδ hn hoff => ?_⟩
  have hq0 : 0 < q := by linarith only [hq]
  have hr0 : 0 < q - 1 := by linarith only [hq]
  -- pass to `p = 1/q`, with `1 - p = p (q - 1)`
  obtain ⟨p, hp⟩ : ∃ p, p = q⁻¹ := ⟨_, rfl⟩
  have hqp : q * p = 1 := by rw [hp]; exact mul_inv_cancel₀ hq0.ne'
  have hp0 : 0 < p := hp ▸ inv_pos.2 hq0
  have hp1 : p < 1 := hp ▸ inv_lt_one_of_one_lt₀ hq
  have hs0 : 0 < 1 - p := by linarith only [hp1]
  have hsr : 1 - p = p * (q - 1) := by linear_combination -hqp
  have hrs : q - 1 = q * (1 - p) := by linear_combination hqp
  have hsr' : 1 - p < δ := by nlinarith only [hsr, hp1, hr0, hqδ]
  have hp2 : 1 / 2 < p := by nlinarith only [hqp, hqδ, leh, hp0]
  have hnA : A < n * (1 - p) := by
    have h1 : 2 * A ≤ δ⁻¹ := by rw [← inv_inv (2 * A)]; exact inv_anti₀ hδ0 leA
    have h2 : 2 * A < n * (q - 1) := h1.trans_lt hn
    rw [hsr]
    nlinarith only [h2, hp2, hA0]
  have hi1 : 0 < δ₁⁻¹ := inv_pos.2 hδ₁
  have hi2 : 0 < δ₂⁻¹ := inv_pos.2 hδ₂
  -- the crossing index
  obtain ⟨K, hK1, hK2, hKl, -⟩ := exists_resonance_crossing hxi hp0 hp1
  rw [← hl] at hKl
  have hsL : 1 - p ≤ -Real.log p := by linarith only [Real.log_le_sub_one_of_pos hp0]
  have hKs : K * (1 - p) < l :=
    (mul_le_mul_of_nonneg_left hsL (Nat.cast_nonneg K)).trans_lt hKl
  have hKn : K + 2 ≤ n := by
    have h : ((K + 2 : ℕ) : ℝ) * (1 - p) < n * (1 - p) := by
      push_cast; linarith only [hKs, hnA, hA, hi1, hi2, hp0]
    exact_mod_cast (lt_of_mul_lt_mul_right h hs0.le).le
  obtain ⟨m, rfl⟩ : ∃ m, n = K + 1 + (m + 1) := ⟨n - (K + 2), by omega⟩
  have hm : δ₁⁻¹ < m * (1 - p) := by
    push_cast at hnA; linarith only [hKs, hnA, hA, hi2, hp0]
  -- `w` and `z`, the arguments next to the crossing
  have inv_eq : ∀ j : ℕ, x⁻¹ * p ^ j = (x * q ^ j)⁻¹ := fun j => by rw [hp, inv_pow, mul_inv]
  obtain ⟨w, hw⟩ : ∃ w, w = x * q ^ K := ⟨_, rfl⟩
  obtain ⟨z, hz⟩ : ∃ z, z = (x * q ^ (K + 1))⁻¹ := ⟨_, rfl⟩
  rw [inv_eq, ← hw] at hK1
  rw [inv_eq, ← hz] at hK2
  have hw0 : 0 < w := hw ▸ mul_pos hx0 (pow_pos hq0 _)
  have hz0 : 0 < z := hz ▸ inv_pos.2 (mul_pos hx0 (pow_pos hq0 _))
  have hw1 : w < 1 := (one_lt_inv₀ hw0).1 hK1
  have hwz : w * z = p := by
    have h1 : x * q ^ (K + 1) = w * q := by rw [hw, pow_succ]; ring
    rw [hz, h1, mul_inv, ← hp, ← mul_assoc, mul_inv_cancel₀ hw0.ne', one_mul]
  have hpw : p ≤ w := hwz ▸ mul_le_of_le_one_right hw0.le hK2
  have hpz : p ≤ z := hwz ▸ mul_le_of_le_one_left hz0.le hw1.le
  have hw' : η * (1 - p) ≤ 1 - w := by
    have h := hoff K (by omega)
    rw [← hw, abs_of_pos (by linarith only [hw1])] at h
    refine le_trans (mul_le_mul_of_nonneg_left ?_ hη.le) h
    rw [hsr]
    exact mul_le_of_le_one_left hr0.le hp1.le
  have hz' : η * (1 - p) ≤ 1 - z := by
    have h := hoff (K + 1) (by omega)
    have hzz : x * q ^ (K + 1) = z⁻¹ := by rw [hz, inv_inv]
    have h1 : 1 ≤ z⁻¹ := (one_le_inv₀ hz0).2 hK2
    rw [hzz, abs_of_nonpos (by linarith only [h1])] at h
    have h2 := mul_le_mul_of_nonneg_left h hz0.le
    have h3 : z * -(1 - z⁻¹) = 1 - z := by
      have := mul_inv_cancel₀ hz0.ne'
      linear_combination this
    rw [h3] at h2
    refine le_trans ?_ h2
    rw [hsr]
    have := mul_le_mul_of_nonneg_right hpz (mul_pos hη hr0).le
    linarith only [this]
  have hz1 : z < 1 := by linarith only [hz', mul_pos hη hs0]
  set N := K + 1 + (m + 1) with hN
  have hsplit := regSum_split hx0 hx1 hq hp hw hz hw1 hz1 m N
  rw [← hN] at hsplit
  -- the six estimates
  have hq2 : ∀ {y : ℝ}, p ≤ y → y ≤ 1 → p ^ 2 ≤ y * p ∧ y * p ≤ p := fun h1 h2 =>
    ⟨by rw [sq]; exact mul_le_mul_of_nonneg_right h1 hp0.le, mul_le_of_le_one_left hp0.le h2⟩
  have hNq : A < N * (1 - p) := hnA
  have hKs0 : (0 : ℝ) ≤ K * (1 - p) := mul_nonneg (Nat.cast_nonneg K) hs0.le
  have b1 := band p (z * p) m ⟨by linarith only [hsr', le1], hp1, hm, hq2 hpz hK2⟩
  have b2 := band p (w * p) (K + N) ⟨by linarith only [hsr', le1], hp1, by
      rw [Nat.cast_add, add_mul]; linarith only [hNq, hA, hi2, hl0, hKs0], hq2 hpw hw1.le⟩
  have b3 := below p (N + 1) ⟨by linarith only [hsr', le2], hp1, by
      rw [Nat.cast_add, Nat.cast_one, add_mul]; linarith only [hNq, hA, hi1, hl0, hs0]⟩
  have b4 := small p (1 - z) (by linarith only [hsr', le3]) hp1 hz' (by linarith only [hz0])
  have b5 := small p (1 - w) (by linarith only [hsr', le3]) hp1 hw' (by linarith only [hw0])
  have b6 := small' p (1 - x) (by linarith only [hsr', le4]) hp1
    (mul_le_of_le_one_right (sub_pos.2 hx1).le (by linarith only [hp0])) (by linarith only [hx0])
  have hval : (1 - p) * regSum x q N
      = (1 - p) * Real.log (1 - w) + (1 - p) * Real.log (1 - z) + (1 - p) * Real.log (1 - x)
        + (1 - p) * Real.log (partialProductLocal p x (N + 1))
        - (1 - p) * Real.log (partialProductLocal p (w * p) (K + N))
        - (1 - p) * Real.log (partialProductLocal p (z * p) m) := by
    rw [hsplit]; ring
  rw [LiTwo_one] at b1 b2
  rw [Real.norm_eq_abs, abs_lt] at b1 b2 b3
  rw [abs_lt] at b4 b5 b6
  have hmain : |(1 - p) * regSum x q N - T| < 3 * ε / 8 := by
    rw [hval, hT, abs_lt]
    constructor
    · linarith only [b1.2, b2.2, b3.1, b4.1, b5.1, b6.1]
    · linarith only [b1.1, b2.1, b3.2, b4.2, b5.2, b6.2]
  -- replace the factor `1 - p` by `q - 1 = q (1 - p)`
  have hTδ : (q - 1) * |T| < ε / 4 := by
    have h1 : q - 1 < B := by linarith only [hqδ, leB]
    calc (q - 1) * |T| ≤ (q - 1) * (|T| + 1) :=
          mul_le_mul_of_nonneg_left (by linarith only) hr0.le
      _ < B * (|T| + 1) := mul_lt_mul_of_pos_right h1 hT0
      _ = ε / 4 := by rw [hB]; field_simp
  have hq2' : q ≤ 2 := by linarith only [hqδ, leh]
  have e : (q - 1) * regSum x q N - T
      = q * ((1 - p) * regSum x q N - T) + (q - 1) * T := by rw [hrs]; linear_combination T * hqp
  calc |(q - 1) * regSum x q N - T|
      ≤ q * |(1 - p) * regSum x q N - T| + (q - 1) * |T| := by
        rw [e]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul, abs_mul, abs_of_pos hq0, abs_of_pos hr0]
    _ < ε := by nlinarith only [hmain, hTδ, hq2', hq0, hε, abs_nonneg ((1 - p) * regSum x q N - T)]

end QOU.Archimedean
