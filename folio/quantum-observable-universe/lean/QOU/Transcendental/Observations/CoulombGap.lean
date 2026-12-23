import QOU.Transcendental.Observations.CoulombLevels

/-!
# Below zero, only the ladder

For `q > 0` off the ladder (`q (n + ν) ≠ b` for all `n`) the operator `1 − (c − q²) K` is bounded below
on the whole form space (`defect_bounded_below`). On the Laguerre functions `S_n` of scale `q` it is
diagonal, with entries `2 (q (n + ν) − b) ∫ S_n²/r`. The absolute values of these entries are at least
a fixed multiple of `2 q (n + ν) ∫ S_n²/r`, which is the energy norm of the operator without the
`1/r` term. Changing the signs of the coefficients turns the first list into its absolute values.

Archimedean step: T3 defect_bounded_below
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombGap

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The level defect `2 (q (n + ν) − ν β)`. -/
noncomputable def defect (ℓ : ℕ) (β q : ℝ) (n : ℕ) : ℝ :=
  2 * (q * (n + ((ℓ : ℝ) + 1)) - ((ℓ : ℝ) + 1) * β)

/-- Off the ladder the defects are uniformly comparable to those without the `1/r` term. -/
theorem defect_ratio {q : ℝ} (hq : 0 < q)
    (hn : ∀ n : ℕ, q * (n + ((ℓ : ℝ) + 1)) ≠ ((ℓ : ℝ) + 1) * β) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ n, ρ * defect ℓ 0 q n ≤ |defect ℓ β q n| := by
  have h0 : ∀ n, 0 < defect ℓ 0 q n := fun n => by
    simp only [defect, mul_zero, sub_zero]; positivity
  obtain ⟨M, hM⟩ := exists_nat_gt (4 * |((ℓ : ℝ) + 1) * β| / (2 * q))
  let f : ℕ → ℝ := fun n => |defect ℓ β q n| / defect ℓ 0 q n
  have hf : ∀ n, 0 < f n := fun n =>
    div_pos (abs_pos.2 (mul_ne_zero two_ne_zero (sub_ne_zero.2 (hn n)))) (h0 n)
  obtain ⟨m, _, hm⟩ := Finset.exists_min_image (Finset.range (M + 1)) f ⟨0, by simp⟩
  refine ⟨min (1 / 2) (f m), lt_min (by norm_num) (hf m), fun n => ?_⟩
  rcases Nat.lt_or_ge n (M + 1) with h | h
  · calc _ ≤ f n * defect ℓ 0 q n := mul_le_mul_of_nonneg_right
          ((min_le_right _ _).trans (hm n (Finset.mem_range.2 h))) (h0 n).le
      _ = _ := div_mul_cancel₀ _ (h0 n).ne'
  · refine (mul_le_mul_of_nonneg_right (min_le_left _ _) (h0 n).le).trans ?_
    refine le_trans ?_ (le_abs_self _)
    have h1 : (M : ℝ) ≤ n := by exact_mod_cast (Nat.le_succ M).trans h
    rw [div_lt_iff₀ (by positivity)] at hM
    have h2 : (M : ℝ) * (2 * q) ≤ n * (2 * q) := mul_le_mul_of_nonneg_right h1 (by positivity)
    have h3 := le_abs_self (((ℓ : ℝ) + 1) * β)
    have h4 : 0 ≤ q * ((ℓ : ℝ) + 1) := by positivity
    simp only [defect, mul_zero, sub_zero]
    nlinarith

/-- The Laguerre function `n` of scale `q` in the form space. -/
noncomputable abbrev S (ℓ : ℕ) (β κ : ℝ) {q : ℝ} (hq : 0 < q) (n : ℕ) : formSpace ℓ β κ :=
  core ℓ β κ hq (lg ℓ q n)

theorem S_defect (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (m n : ℕ) :
    ⟪S ℓ β κ hq m, S ℓ β κ hq n - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (S ℓ β κ hq n)⟫
      = if m = n then ((defect ℓ β q n * wgt ℓ hq n : ℝ) : ℂ) else 0 := by
  rw [core_defect hκ, toL2_core hκ, lag_inner]
  split_ifs with h
  · rw [h, defect]; push_cast; ring
  · rw [mul_zero]

/-- `∑ a_n S_n`. -/
noncomputable def comb (ℓ : ℕ) (β κ : ℝ) {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a : ℕ → ℂ) :
    formSpace ℓ β κ := ∑ n ∈ F, a n • S ℓ β κ hq n

theorem comb_defect (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a a' : ℕ → ℂ) :
    ⟪comb ℓ β κ hq F a',
        comb ℓ β κ hq F a - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (comb ℓ β κ hq F a)⟫
      = ∑ n ∈ F, (starRingEnd ℂ) (a' n) * a n * ((defect ℓ β q n * wgt ℓ hq n : ℝ) : ℂ) := by
  have e : comb ℓ β κ hq F a - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (comb ℓ β κ hq F a)
      = ∑ n ∈ F, a n • (S ℓ β κ hq n
          - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (S ℓ β κ hq n)) := by
    simp only [comb, map_sum, map_smul, Finset.smul_sum, smul_sub, Finset.sum_sub_distrib]
    congr 1
    exact Finset.sum_congr rfl fun n _ => smul_comm _ _ _
  rw [e, comb, sum_inner]
  refine Finset.sum_congr rfl fun m hm => ?_
  rw [inner_smul_left, inner_sum]
  simp only [inner_smul_right, S_defect hκ hq, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq F m, if_pos hm]
  ring

/-- The energy norm without the `1/r` term is diagonal at scale `q`. -/
theorem comb_norm {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a : ℕ → ℂ) :
    ‖comb ℓ 0 q hq F a‖ ^ 2 = ∑ n ∈ F, ‖a n‖ ^ 2 * (defect ℓ 0 q n * wgt ℓ hq n) := by
  have h := comb_defect (ℓ := ℓ) (β := 0) hq.ne' hq F a a
  rw [show (0 : ℝ) ^ 2 + q ^ 2 - q ^ 2 = 0 by ring, zero_smul, sub_zero,
    inner_self_eq_norm_sq_to_K] at h
  have h2 : ∀ n, (starRingEnd ℂ) (a n) * a n = ((‖a n‖ ^ 2 : ℝ) : ℂ) := fun n => by
    rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  simp only [h2] at h
  refine Complex.ofReal_injective ?_
  rw [Complex.ofReal_pow, Complex.ofReal_sum]
  refine Eq.trans h (Finset.sum_congr rfl fun n _ => ?_)
  rw [← Complex.ofReal_mul]

theorem change_comb {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a : ℕ → ℂ) :
    change (ℓ := ℓ) (β := 0) hq.ne' β κ (comb ℓ 0 q hq F a) = comb ℓ β κ hq F a := by
  simp only [comb, map_sum, map_smul, S, change_core hq.ne' β κ hq]

/-- The combinations of Laguerre functions are dense. -/
theorem comb_dense (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) :
    Dense {v : formSpace ℓ β κ | ∃ F a, v = comb ℓ β κ hq F a} := by
  refine (core_dense hκ hq).mono fun v hv => ?_
  have h1 : (coreSpan ℓ β κ hq) ≤ Submodule.span ℂ (range (S ℓ β κ hq)) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨P, rfl⟩
    have hadd : ∀ P Q : ℝ[X], core ℓ β κ hq (P + Q) = core ℓ β κ hq P + core ℓ β κ hq Q := by
      intro P Q
      refine sub_eq_zero.1 (toL2_injective hκ ?_)
      rw [map_sub, map_add, toL2_core hκ, toL2_core hκ, toL2_core hκ, mul_add, E_add, sub_self]
    have hsm : ∀ (r : ℝ) (P : ℝ[X]), core ℓ β κ hq (r • P) = (r : ℂ) • core ℓ β κ hq P := by
      intro r P
      refine sub_eq_zero.1 (toL2_injective hκ ?_)
      rw [map_sub, map_smul, toL2_core hκ, toL2_core hκ, smul_eq_C_mul,
        show X ^ (ℓ + 1) * (C r * P) = C r * (X ^ (ℓ + 1) * P) by ring, E_smul, sub_self]
    refine Submodule.span_induction
      (p := fun Q _ => core ℓ β κ hq Q ∈ Submodule.span ℂ (range (S ℓ β κ hq))) ?_ ?_ ?_ ?_
      (lag_span (ℓ := ℓ) hq.ne' P)
    · rintro _ ⟨n, rfl⟩; exact Submodule.subset_span ⟨n, rfl⟩
    · have := hsm 0 0
      rw [zero_smul, Complex.ofReal_zero, zero_smul] at this
      show core ℓ β κ hq 0 ∈ _
      rw [this]; exact zero_mem _
    · intro P Q _ _ hP hQ; simp only [hadd]; exact add_mem hP hQ
    · intro r P _ hP; simp only [hsm]; exact Submodule.smul_mem _ _ hP
  obtain ⟨a, ha⟩ := (Finsupp.mem_span_range_iff_exists_finsupp).1 (h1 hv)
  exact ⟨a.support, a, ha.symm⟩

/-- **Off the ladder `1 − (c − q²) K` is bounded below.** -/
theorem defect_bounded_below (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q)
    (hn : ∀ n : ℕ, q * (n + ((ℓ : ℝ) + 1)) ≠ ((ℓ : ℝ) + 1) * β) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ v : formSpace ℓ β κ,
      ρ * ‖v‖ ≤ ‖v - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) v‖ := by
  obtain ⟨ρ, hρ, hr⟩ := defect_ratio hq hn
  set T := change (ℓ := ℓ) (β := 0) hq.ne' β κ with hT
  set M : ℝ := ‖T‖ + 1 with hM
  have hM0 : 0 < M := by positivity
  have hle : ∀ w, ‖T w‖ ≤ M * ‖w‖ := fun w =>
    (T.le_opNorm w).trans (mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _))
  refine ⟨ρ / M ^ 2, by positivity, fun v => ?_⟩
  refine (comb_dense (ℓ := ℓ) (β := β) hκ hq).induction (P := fun v =>
    ρ / M ^ 2 * ‖v‖ ≤ ‖v - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) v‖) ?_
    (isClosed_le (by fun_prop) (by fun_prop)) v
  rintro _ ⟨F, a, rfl⟩
  set D := comb ℓ β κ hq F a
    - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (comb ℓ β κ hq F a) with hD
  let σ : ℕ → ℝ := fun n => SignType.sign (defect ℓ β q n)
  have hσ : ∀ n, |σ n| = 1 ∧ σ n * defect ℓ β q n = |defect ℓ β q n| := by
    intro n
    have h1 : defect ℓ β q n ≠ 0 := mul_ne_zero two_ne_zero (sub_ne_zero.2 (hn n))
    refine ⟨?_, sign_mul_self _⟩
    rcases lt_or_gt_of_ne h1 with h | h
    · simp [σ, sign_neg h]
    · simp [σ, sign_pos h]
  set t := ‖comb ℓ 0 q hq F a‖ with ht
  have ht' : ‖comb ℓ 0 q hq F fun n => (σ n : ℂ) * a n‖ = t := by
    refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 ?_
    rw [comb_norm, comb_norm]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, (hσ n).1, one_mul]
  have h1 : (⟪comb ℓ β κ hq F fun n => (σ n : ℂ) * a n, D⟫).re
      = ∑ n ∈ F, ‖a n‖ ^ 2 * (|defect ℓ β q n| * wgt ℓ hq n) := by
    rw [hD, comb_defect hκ, Complex.re_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [map_mul, Complex.conj_ofReal, mul_assoc, mul_assoc, Complex.re_ofReal_mul, ← mul_assoc,
      show (starRingEnd ℂ) (a n) * a n = ((‖a n‖ ^ 2 : ℝ) : ℂ) by
        rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq],
      ← Complex.ofReal_mul, Complex.ofReal_re, ← (hσ n).2]
    ring
  have h2 : ρ * t ^ 2 ≤ (⟪comb ℓ β κ hq F fun n => (σ n : ℂ) * a n, D⟫).re := by
    rw [h1, ht, comb_norm, Finset.mul_sum]
    refine Finset.sum_le_sum fun n _ => ?_
    have := mul_le_mul_of_nonneg_left (hr n)
      (mul_nonneg (sq_nonneg ‖a n‖) (wgt_pos (ℓ := ℓ) hq n).le)
    calc _ = ‖a n‖ ^ 2 * wgt ℓ hq n * (ρ * defect ℓ 0 q n) := by ring
      _ ≤ _ := this
      _ = _ := by ring
  have h3 : (⟪comb ℓ β κ hq F fun n => (σ n : ℂ) * a n, D⟫).re ≤ M * t * ‖D‖ := by
    refine (Complex.re_le_norm _).trans ((norm_inner_le_norm _ _).trans ?_)
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    rw [← change_comb hq, ← ht']
    exact hle _
  have h4 : ‖comb ℓ β κ hq F a‖ ≤ M * t := by rw [← change_comb hq]; exact hle _
  have h0 : 0 ≤ t := norm_nonneg _
  show ρ / M ^ 2 * ‖comb ℓ β κ hq F a‖ ≤ ‖D‖
  rcases h0.eq_or_lt with h | h
  · have : ‖comb ℓ β κ hq F a‖ = 0 := le_antisymm (by rw [← h, mul_zero] at h4; exact h4)
      (norm_nonneg _)
    rw [this, mul_zero]; exact norm_nonneg _
  · have h5 : ρ * t ≤ M * ‖D‖ := by
      refine le_of_mul_le_mul_right ?_ h
      calc ρ * t * t = ρ * t ^ 2 := by ring
        _ ≤ _ := h2.trans h3
        _ = _ := by ring
    calc ρ / M ^ 2 * ‖comb ℓ β κ hq F a‖ ≤ ρ / M ^ 2 * (M * t) :=
          mul_le_mul_of_nonneg_left h4 (by positivity)
      _ = ρ * t / M := by field_simp
      _ ≤ ‖D‖ := by rw [div_le_iff₀ hM0]; linarith

end QOU.Transcendental.Observations.CoulombGap
