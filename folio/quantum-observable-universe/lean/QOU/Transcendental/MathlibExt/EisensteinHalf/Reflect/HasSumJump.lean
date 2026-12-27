import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.TendstoLogAdd

/-!
# The jump of the double series: `hasSum_jump`

A step of `Reflect`.

Archimedean step: T2 hasSum_jump
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- **The jump.** For `Re a > 0`, the two sums differ by `2πi / (e^{2πa} - 1)`. -/
theorem hasSum_jump {a : ℂ} (ha : 0 < a.re) :
    HasSum (fun j : ℕ => tau (a + I * j) - tau (-a + I * j))
      (2 * Real.pi * I / (exp (2 * Real.pi * a) - 1)) := by
  have hs := (summable_tau (.inl ha.ne')).sub
    (summable_tau (a := -a) (.inl (by simpa using ha.ne')))
  have ha0 : a ≠ 0 := fun h => by simp [h] at ha
  convert hs.hasSum using 1
  refine tendsto_nhds_unique ?_ hs.hasSum.tendsto_sum_nat
  have hg : ∀ j : ℕ, I / (a + I * j) - I / (-a + I * j) = I * (2 * a / (a ^ 2 + j ^ 2)) :=
    fun j => by
      have h1 : a + I * j ≠ 0 := fun h => by have := congrArg re h; simp at this; linarith
      have h2 : -a + I * j ≠ 0 := fun h => by have := congrArg re h; simp at this; linarith
      have h3 : (a + I * j) * (-a + I * j) = -(a ^ 2 + j ^ 2) := by
        linear_combination (j : ℂ) ^ 2 * I_sq
      have h4 : a ^ 2 + (j : ℂ) ^ 2 ≠ 0 := fun h => mul_ne_zero h1 h2 (by rw [h3, h, neg_zero])
      rw [div_sub_div _ _ h1 h2, h3]; field_simp; ring
  set h : ℕ → ℂ := fun j => I * (2 * a / (a ^ 2 + j ^ 2)) with hh
  have hc := hasSum_coth ha
  have hsucc : HasSum (fun j : ℕ => h (j + 1)) (I * (Real.pi +
      2 * Real.pi / (exp (2 * Real.pi * a) - 1) - 1 / a)) := by
    refine (hc.mul_left I).congr_fun fun j => ?_
    rw [hh]; push_cast; rfl
  have h0 : Tendsto h atTop (𝓝 0) :=
    (tendsto_add_atTop_iff_nat 1).1 hsucc.summable.tendsto_atTop_zero
  have h1 := (hsucc.tendsto_sum_nat.add_const (h 0 / 2)).sub (h0.div_const 2)
  have h2 := (tendsto_log_add a I (mem_slitPlane_iff.2 (.inr (by simp)))).sub
    (tendsto_log_add a (-I) (mem_slitPlane_iff.2 (.inr (by simp))))
  have h3 := h1.sub h2
  have e1 : I * (Real.pi + 2 * Real.pi / (exp (2 * Real.pi * a) - 1) - 1 / a) + h 0 / 2 - 0 / 2 -
      (log I - log (-I)) = 2 * Real.pi * I / (exp (2 * Real.pi * a) - 1) := by
    rw [log_I, log_neg_I, hh]; field_simp; push_cast; ring
  rw [e1] at h3
  refine h3.congr fun N => ?_
  have hT : ∀ (h : ℕ → ℂ) (N : ℕ), ∑ j ∈ Finset.range N, (h j / 2 + h (j + 1) / 2) =
      ∑ j ∈ Finset.range N, h (j + 1) + h 0 / 2 - h N / 2 := fun h N => by
    induction N with
    | zero => simp
    | succ N ih => rw [Finset.sum_range_succ, ih, Finset.sum_range_succ]; ring
  rw [Finset.sum_sub_distrib, sum_tau ha, sum_tau_neg ha, ← hT]
  have h4 : ∑ j ∈ Finset.range N, (h j / 2 + h (j + 1) / 2) =
      ∑ j ∈ Finset.range N, (I / (a + I * j) / 2 + I / (a + I * (j + 1 : ℕ)) / 2) -
      ∑ j ∈ Finset.range N, (I / (-a + I * j) / 2 + I / (-a + I * (j + 1 : ℕ)) / 2) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    have a1 := hg j
    have a2 := hg (j + 1)
    rw [hh]; dsimp only; linear_combination -a1 / 2 - a2 / 2
  rw [h4, show a + -I * N = a - I * N by ring]; ring

end MathlibExt.EisensteinHalf
