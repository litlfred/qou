import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Time slots on a circle

Finitely many smooth functions `b_j` on the plane whose values along the unit circle have disjoint supports,
one after the other, and integral one (`exists_slots`). They switch on the Hamiltonians of a finite list
one after the other during one turn of the circle.
-/

set_option autoImplicit false

open Set MeasureTheory Complex
open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

/-- The `j`-th bump on the line, of integral one, inside `(-1/2, 1/2)`. -/
def bump (n j : ℕ) : ContDiffBump (-1 / 2 + (2 * j + 1) / (2 * (n + 1)) : ℝ) :=
  ⟨1 / (8 * (n + 1)), 1 / (4 * (n + 1)), by positivity, by
    apply one_div_lt_one_div_of_lt <;> linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]⟩

/-- The left end of the support of the `j`-th bump. -/
def left (n j : ℕ) : ℝ := -1 / 2 + (2 * j + 1) / (2 * (n + 1)) - 1 / (4 * (n + 1))
/-- The right end of the support of the `j`-th bump. -/
def right (n j : ℕ) : ℝ := -1 / 2 + (2 * j + 1) / (2 * (n + 1)) + 1 / (4 * (n + 1))

/-- The normalised bump. -/
def f (n j : ℕ) : ℝ → ℝ := (bump n j).normed volume

theorem f_eq_zero {n j : ℕ} {c : ℝ} (h : c ≤ left n j ∨ right n j ≤ c) : f n j c = 0 := by
  have : c ∉ Function.support (f n j) := by
    rw [f, (bump n j).support_normed_eq, Metric.mem_ball, Real.dist_eq, not_lt]
    change 1 / (4 * ((n : ℝ) + 1)) ≤ _
    unfold left right at h
    rcases h with h | h
    · rw [abs_sub_comm]; exact (by linarith : _ ≤ _).trans (le_abs_self _)
    · exact (by linarith : _ ≤ _).trans (le_abs_self _)
  simpa using this

theorem f_nonneg (n j : ℕ) (c : ℝ) : 0 ≤ f n j c := (bump n j).nonneg_normed c

theorem contDiff_f (n j : ℕ) : ContDiff ℝ ∞ (f n j) := (bump n j).contDiff_normed

theorem right_lt_left {n i j : ℕ} (h : i < j) : right n i < left n j := by
  have h' : (i : ℝ) + 1 ≤ j := by exact_mod_cast h
  have hn : (0 : ℝ) < n + 1 := by positivity
  unfold left right
  have : (2 * (i : ℝ) + 1) / (2 * (n + 1)) + 1 / (n + 1) ≤ (2 * j + 1) / (2 * (n + 1)) := by
    rw [div_add_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_pos hn hn, mul_nonneg hn.le (sub_nonneg.2 h')]
  have h4 : 1 / (4 * ((n : ℝ) + 1)) = 1 / (n + 1) / 4 := by rw [div_div, mul_comm]
  have : 0 < 1 / ((n : ℝ) + 1) := by positivity
  linarith

theorem left_gt (n j : ℕ) : -1 / 2 < left n j := by
  have hn : (0 : ℝ) < n + 1 := by positivity
  unfold left
  have h1 : 1 / (2 * ((n : ℝ) + 1)) ≤ (2 * j + 1) / (2 * (n + 1)) := by
    apply div_le_div_of_nonneg_right _ (by positivity); linarith [(j.cast_nonneg : (0 : ℝ) ≤ j)]
  have h2 : 1 / (4 * ((n : ℝ) + 1)) < 1 / (2 * (n + 1)) := by
    apply one_div_lt_one_div_of_lt <;> linarith
  linarith

theorem right_lt {n j : ℕ} (hj : j < n) : right n j < 1 / 2 := by
  have h' : (j : ℝ) + 1 ≤ n := by exact_mod_cast hj
  have hn : (0 : ℝ) < n + 1 := by positivity
  unfold right
  have : (2 * (j : ℝ) + 1) / (2 * (n + 1)) + 1 / (4 * (n + 1)) < 1 := by
    rw [div_add_div _ _ (by positivity) (by positivity), div_lt_one (by positivity)]
    nlinarith
  linarith

/-- The primitive of the `j`-th bump. -/
def F (n j : ℕ) (c : ℝ) : ℝ := ∫ x in (-1 : ℝ)..c, f n j x

/-- The primitive has derivative the bump, vanishes before the slot, is `1` after it, and takes values in
`[0, 1]`. -/
theorem F_spec (n j : ℕ) : (∀ c, HasDerivAt (F n j) (f n j c) c) ∧
    (∀ {c : ℝ}, -1 ≤ c → c ≤ left n j → F n j c = 0) ∧ (∀ {c : ℝ}, right n j ≤ c → F n j c = 1) ∧
    ∀ {c : ℝ}, -1 ≤ c → F n j c ∈ Icc (0 : ℝ) 1 := by
  have one : ∀ {c : ℝ}, right n j ≤ c → F n j c = 1 := fun {c} h => by
    unfold F
    rw [intervalIntegral.integral_eq_integral_of_support_subset, f, (bump n j).integral_normed]
    intro x hx
    have h1 := left_gt n j
    by_contra hn
    simp only [mem_Ioc, not_and_or, not_lt, not_le] at hn
    refine hx (f_eq_zero ?_)
    rcases hn with hn | hn
    · left; linarith
    · right; linarith
  refine ⟨fun c => intervalIntegral.integral_hasDerivAt_right
    ((contDiff_f n j).continuous.intervalIntegrable _ _)
    ((contDiff_f n j).continuous.stronglyMeasurableAtFilter _ _) (contDiff_f n j).continuous.continuousAt,
    fun {c} h1 h => ?_, one, fun {c} h1 => ?_⟩
  · unfold F
    rw [intervalIntegral.integral_congr (g := fun _ => 0) fun x hx => ?_]
    · simp
    · rw [uIcc_of_le h1] at hx
      exact f_eq_zero (Or.inl (hx.2.trans h))
  · have hi : ∀ a b, IntervalIntegrable (f n j) volume a b := fun a b =>
      (contDiff_f n j).continuous.intervalIntegrable _ _
    refine ⟨intervalIntegral.integral_nonneg h1 fun x _ => f_nonneg n j x, ?_⟩
    have h2 : F n j (max c (right n j)) = 1 := one (le_max_right _ _)
    rw [← h2]
    unfold F
    have h3 : (0 : ℝ) ≤ ∫ x in c..max c (right n j), f n j x :=
      intervalIntegral.integral_nonneg (le_max_left _ _) fun x _ => f_nonneg n j x
    rw [← intervalIntegral.integral_add_adjacent_intervals (hi (-1) c) (hi c (max c (right n j)))]
    linarith

/-- The `j`-th slot, a smooth function on the plane. -/
def b (n j : ℕ) (e : ℂ) : ℝ := Real.smoothTransition (2 * e.im) * f n j (-e.re) * e.im

theorem contDiff_b (n j : ℕ) : ContDiff ℝ ∞ (b n j) :=
  ((Real.smoothTransition.contDiff.comp (contDiff_const.mul imCLM.contDiff)).mul
    ((contDiff_f n j).comp reCLM.contDiff.neg)).mul imCLM.contDiff

/-- The clock of the `j`-th slot. -/
def σ (n j : ℕ) (θ : ℝ) : ℝ := ∫ x in (0 : ℝ)..θ, b n j (cexp (x * I))

theorem hasDerivAt_σ (n j : ℕ) (θ : ℝ) : HasDerivAt (σ n j) (b n j (cexp (θ * I))) θ := by
  have h : Continuous fun x : ℝ => b n j (cexp (x * I)) :=
    (contDiff_b n j).continuous.comp (by fun_prop)
  exact intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable _ _)
    (h.stronglyMeasurableAtFilter _ _) h.continuousAt

theorem b_exp {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ Real.pi) :
    b n j (cexp (θ * I)) = f n j (-Real.cos θ) * Real.sin θ := by
  have hs := Real.sin_nonneg_of_nonneg_of_le_pi h0 h1
  rw [b, exp_ofReal_mul_I_re, exp_ofReal_mul_I_im]
  by_cases h : f n j (-Real.cos θ) = 0
  · rw [h]; ring
  · have h2 : left n j < -Real.cos θ ∧ -Real.cos θ < right n j := by
      by_contra hn
      simp only [not_and_or, not_lt] at hn
      exact h (f_eq_zero hn)
    have h3 := left_gt n j
    have h4 := right_lt hj
    rw [Real.smoothTransition.one_of_one_le, one_mul]
    nlinarith [Real.sin_sq_add_cos_sq θ]

theorem b_exp' (n j : ℕ) {θ : ℝ} (h0 : Real.pi ≤ θ) (h1 : θ ≤ 2 * Real.pi) :
    b n j (cexp (θ * I)) = 0 := by
  have hs : Real.sin θ ≤ 0 := by
    rw [← Real.sin_sub_two_pi]
    exact Real.sin_nonpos_of_nonpos_of_neg_pi_le (by linarith) (by linarith)
  rw [b, exp_ofReal_mul_I_im, Real.smoothTransition.zero_of_nonpos (by linarith)]
  ring

theorem σ_eq {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ Real.pi) :
    σ n j θ = F n j (-Real.cos θ) := by
  have hF : ∀ x, HasDerivAt (fun x => F n j (-Real.cos x)) (f n j (-Real.cos x) * Real.sin x) x :=
    fun x => by simpa using ((F_spec n j).1 (-Real.cos x)).comp x (Real.hasDerivAt_cos x).neg
  have hc : Continuous fun x : ℝ => f n j (-Real.cos x) * Real.sin x :=
    ((contDiff_f n j).continuous.comp Real.continuous_cos.neg).mul Real.continuous_sin
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hF x)
    (hc.intervalIntegrable 0 θ)
  rw [σ, intervalIntegral.integral_congr (g := fun x => f n j (-Real.cos x) * Real.sin x), this,
    Real.cos_zero, (F_spec _ _).2.1 le_rfl (by linarith [left_gt n j]), sub_zero]
  intro x hx
  rw [uIcc_of_le h0] at hx
  exact b_exp hj hx.1 (hx.2.trans h1)

theorem σ_eq_one {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : Real.pi ≤ θ) (h1 : θ ≤ 2 * Real.pi) :
    σ n j θ = 1 := by
  have h : Continuous fun x : ℝ => b n j (cexp (x * I)) :=
    (contDiff_b n j).continuous.comp (by fun_prop)
  have h2 : σ n j Real.pi = 1 := by
    rw [σ_eq hj Real.pi_pos.le le_rfl, Real.cos_pi, neg_neg]
    exact (F_spec _ _).2.2.1 (by linarith [right_lt hj])
  unfold σ at h2 ⊢
  rw [← intervalIntegral.integral_add_adjacent_intervals (h.intervalIntegrable 0 Real.pi)
    (h.intervalIntegrable _ θ), h2, intervalIntegral.integral_congr (g := fun _ => 0) fun x hx => ?_]
  · simp
  · rw [uIcc_of_le h0] at hx
    exact b_exp' n j hx.1 (hx.2.trans h1)

theorem σ_mem {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * Real.pi) :
    σ n j θ ∈ Icc (0 : ℝ) 1 := by
  rcases le_total θ Real.pi with h | h
  · rw [σ_eq hj h0 h]; exact (F_spec _ _).2.2.2 (by linarith [Real.cos_le_one θ])
  · rw [σ_eq_one hj h h1]; simp

/-- Nothing happens for `θ ≤ π / 3`. -/
theorem σ_eq_zero {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ Real.pi / 3) :
    σ n j θ = 0 := by
  rw [σ_eq hj h0 (by linarith [Real.pi_pos])]
  refine (F_spec _ _).2.1 (by linarith [Real.cos_le_one θ]) ?_
  have : Real.cos (Real.pi / 3) ≤ Real.cos θ :=
    Real.cos_le_cos_of_nonneg_of_le_pi h0 (by linarith [Real.pi_pos]) h1
  rw [Real.cos_pi_div_three] at this
  linarith [left_gt n j]

/-- **The slots are used one after the other.** A slot starts after the earlier ones are finished. -/
theorem σ_order {n i j : ℕ} (hij : i < j) (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * Real.pi)
    (h : σ n i θ ≠ 1) : σ n j θ = 0 := by
  have hi := hij.trans hj
  rcases le_total θ Real.pi with hθ | hθ
  · rw [σ_eq hi h0 hθ] at h
    rw [σ_eq hj h0 hθ]
    have h2 : -Real.cos θ < right n i := by
      by_contra hn; exact h ((F_spec _ _).2.2.1 (not_lt.1 hn))
    exact (F_spec _ _).2.1 (by linarith [Real.cos_le_one θ]) (by linarith [right_lt_left (n := n) hij])
  · exact absurd (σ_eq_one hi hθ h1) h

theorem σ_of_b_ne_zero {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * Real.pi)
    (h : b n j (cexp (θ * I)) ≠ 0) {i : ℕ} (hi : i < n) :
    (i < j → σ n i θ = 1) ∧ (j < i → σ n i θ = 0) := by
  rcases le_total θ Real.pi with hθ | hθ
  · rw [b_exp hj h0 hθ] at h
    have h2 : left n j < -Real.cos θ ∧ -Real.cos θ < right n j := by
      by_contra hn
      simp only [not_and_or, not_lt] at hn
      exact h (by rw [f_eq_zero hn, zero_mul])
    rw [σ_eq hi h0 hθ]
    exact ⟨fun hij => (F_spec _ _).2.2.1 (by linarith [right_lt_left (n := n) hij]),
      fun hij => (F_spec _ _).2.1 (by linarith [Real.cos_le_one θ]) (by linarith [right_lt_left (n := n) hij])⟩
  · exact absurd (b_exp' n j hθ h1) h

end MathlibExt.TimeSlots
