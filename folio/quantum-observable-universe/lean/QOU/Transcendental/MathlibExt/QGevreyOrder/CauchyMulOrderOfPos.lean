import QOU.Transcendental.MathlibExt.QGevreyOrder.TermCoeffLe

/-!
# `QGevreyOrder`, step 37 of 41: `cauchyMul_order_of_pos`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 cauchyMul_order_of_pos
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-- **[MI-2 — PROVED for positive real coefficients] Convolution order =
envelope.**  The conclusion of `cauchyMul_order` on exactly the instances
`noCancellation_of_pos` supplies, so this is a partial discharge of that
theorem's residual `sorry`, not a restatement of it.

`≤` is `cauchyMul_bound` through the two `QGevreyBound` bridges; `≥` is the
Laplace/saddle term selection described in the section header.  The two are glued
by `tendsto_order`.

Checked at the small instances the MI-2 numerics report: `(-1,-1) ↦ -0.5`,
`(-2,-1) ↦ -2/3`, `(2,1) ↦ 2`, `(-3,1) ↦ 1`. -/
theorem cauchyMul_order_of_pos {q s t : ℝ} {a b : ℕ → ℝ}
    (ha : IsQGevreyOrder q s a) (hb : IsQGevreyOrder q t b)
    (hq : 1 < q) (ha0 : ∀ n, 0 < a n) (hb0 : ∀ n, 0 < b n) :
    IsQGevreyOrder q (cauchyEnvelope s t) (cauchyMul a b) := by
  have haR := (isQGevreyOrder_pos ha0).mp ha
  have hbR := (isQGevreyOrder_pos hb0).mp hb
  -- the endpoint selections, used by every degenerate branch
  have hzero : Tendsto
      (fun n : ℕ => 2 * logb q (a ((fun _ : ℕ => 0) n) * b (n - (fun _ : ℕ => 0) n))
        / (n : ℝ) ^ 2) atTop (𝓝 (0 + t)) :=
    tendsto_term ha0 hb0 (fun _ => 0) (tendsto_logb_const (a 0)) (by simpa using hbR)
  have hfull : Tendsto
      (fun n : ℕ => 2 * logb q (a ((fun n : ℕ => n) n) * b (n - (fun n : ℕ => n) n))
        / (n : ℝ) ^ 2) atTop (𝓝 (s + 0)) :=
    tendsto_term ha0 hb0 (fun n => n) haR (by simpa using tendsto_logb_const (q := q) (b 0))
  obtain ⟨k, hk, hterm⟩ :
      ∃ k : ℕ → ℕ, (∀ n, k n ≤ n) ∧
        Tendsto (fun n : ℕ => 2 * logb q (a (k n) * b (n - k n)) / (n : ℝ) ^ 2)
          atTop (𝓝 (cauchyEnvelope s t)) := by
    by_cases hcc : s ≤ 0 ∧ t ≤ 0
    · obtain ⟨hs, ht⟩ := hcc
      have hE : cauchyEnvelope s t = s * t / (s + t) := by
        unfold cauchyEnvelope; exact if_pos ⟨hs, ht⟩
      rw [hE]
      rcases eq_or_lt_of_le (add_nonpos hs ht) with hst0 | hstneg
      · have hs0 : s = 0 := by linarith
        have ht0 : t = 0 := by linarith
        subst hs0; subst ht0
        exact ⟨fun _ => 0, fun n => Nat.zero_le n, by simpa using hzero⟩
      · rcases eq_or_lt_of_le ht with ht0 | htneg
        · refine ⟨fun _ => 0, fun n => Nat.zero_le n, ?_⟩
          rw [show s * t / (s + t) = 0 + t by rw [ht0]; simp]
          exact hzero
        · rcases eq_or_lt_of_le hs with hs0 | hsneg
          · refine ⟨fun n => n, fun n => le_refl n, ?_⟩
            rw [show s * t / (s + t) = s + 0 by rw [hs0]; simp]
            exact hfull
          · -- the genuine interior saddle: `θ = t/(s+t) ∈ (0,1)`
            set θ : ℝ := t / (s + t) with hθdef
            have hstne : s + t ≠ 0 := ne_of_lt hstneg
            have hθ0 : 0 < θ := div_pos_of_neg_of_neg htneg hstneg
            have hθ1 : θ < 1 := by
              rw [hθdef, div_lt_one_iff]
              exact Or.inr (Or.inr ⟨hstneg, by linarith⟩)
            have hfloor_le : ∀ n : ℕ, ⌊θ * (n : ℝ)⌋₊ ≤ n := by
              intro n
              have hle : θ * (n : ℝ) ≤ (n : ℝ) := by
                nlinarith [Nat.cast_nonneg (α := ℝ) n]
              calc ⌊θ * (n : ℝ)⌋₊ ≤ ⌊((n : ℕ) : ℝ)⌋₊ := Nat.floor_le_floor hle
                _ = n := Nat.floor_natCast n
            refine ⟨fun n => ⌊θ * (n : ℝ)⌋₊, hfloor_le, ?_⟩
            have hratioA : Tendsto (fun n : ℕ => ((⌊θ * (n : ℝ)⌋₊ : ℕ) : ℝ) / (n : ℝ))
                atTop (𝓝 θ) :=
              (tendsto_nat_floor_mul_div_atTop (R := ℝ) hθ0.le).comp
                tendsto_natCast_atTop_atTop
            have hratioB : Tendsto
                (fun n : ℕ => ((n - ⌊θ * (n : ℝ)⌋₊ : ℕ) : ℝ) / (n : ℝ))
                atTop (𝓝 (1 - θ)) := by
              refine Tendsto.congr' ?_ ((tendsto_const_nhds (x := (1 : ℝ))).sub hratioA)
              filter_upwards [eventually_ge_atTop 1] with n hn
              have hn0 : ((n : ℝ)) ≠ 0 := by
                have : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
                exact ne_of_gt this
              rw [Nat.cast_sub (hfloor_le n)]
              field_simp
            have huA : Tendsto (fun n : ℕ => ⌊θ * (n : ℝ)⌋₊) atTop atTop :=
              tendsto_nat_floor_atTop.comp
                (Tendsto.const_mul_atTop hθ0 tendsto_natCast_atTop_atTop)
            have huB : Tendsto (fun n : ℕ => n - ⌊θ * (n : ℝ)⌋₊) atTop atTop := by
              refine (tendsto_natCast_atTop_iff (R := ℝ)).mp ?_
              refine tendsto_atTop_mono (f := fun n : ℕ => (1 - θ) * (n : ℝ)) (fun n => ?_)
                (Tendsto.const_mul_atTop (by linarith) tendsto_natCast_atTop_atTop)
              rw [Nat.cast_sub (hfloor_le n)]
              have := Nat.floor_le (mul_nonneg hθ0.le (Nat.cast_nonneg (α := ℝ) n))
              nlinarith
            have hval : s * θ ^ 2 + t * (1 - θ) ^ 2 = s * t / (s + t) := by
              rw [hθdef]; field_simp; ring
            rw [← hval]
            exact tendsto_term ha0 hb0 _
              (tendsto_logb_comp haR huA hratioA) (tendsto_logb_comp hbR huB hratioB)
    · have hE : cauchyEnvelope s t = max s t := by
        unfold cauchyEnvelope; exact if_neg hcc
      rw [hE]
      rcases le_total t s with hts | hst
      · rw [max_eq_left hts]
        exact ⟨fun n => n, fun n => le_refl n, by simpa using hfull⟩
      · rw [max_eq_right hst]
        exact ⟨fun _ => 0, fun n => Nat.zero_le n, by simpa using hzero⟩
  -- squeeze: the selected term bounds below, `cauchyMul_bound` bounds above
  rw [isQGevreyOrder_pos (fun n => cauchyMul_pos ha0 hb0 n)]
  refine tendsto_order.2 ⟨fun c hc => ?_, fun c hc => ?_⟩
  · filter_upwards [hterm.eventually (Ioi_mem_nhds hc)] with n hn
    exact lt_of_lt_of_le hn (term_coeff_le hq ha0 hb0 hk n)
  · have hε : (0 : ℝ) < (c - cauchyEnvelope s t) / 4 := by linarith
    have hbA := qGevreyBound_of_isQGevreyOrder hq ha hε
    have hbB := qGevreyBound_of_isQGevreyOrder hq hb hε
    have hprod := cauchyMul_bound hq hbA hbB
    have hshift := envelope_shift_le s t ((c - cauchyEnvelope s t) / 4) hε.le
    filter_upwards [coeff_le_of_qGevreyBound hq hprod
      (fun n => cauchyMul_pos ha0 hb0 n) hε] with n hn
    linarith
end Positive

end QGevreyOrder
