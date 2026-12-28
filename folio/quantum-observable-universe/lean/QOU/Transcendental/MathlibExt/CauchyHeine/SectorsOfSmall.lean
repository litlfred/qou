import QOU.Transcendental.MathlibExt.CauchyHeine.ExistsBorelData

/-!
# A sectorial function that is small compared with 1/t is bounded

One step of the chain in `SeveralSaddles.lean`.

Archimedean step: T3 sectors_of_small
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **Boundedness on the negative axis follows from `t |L(−t)| → 0`**, given the other conditions: `τ L(τ)` has an
asymptotic power series, and its constant term is `0`. -/
theorem sectors_of_small {r A a : ℝ} {L U D : ℂ → ℂ} (r0 : 0 < r) (A0 : 0 < A) (a0 : 0 < a) (haA : a ≤ A)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ L τ)
    (dU : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → 0 ≤ τ.im → DifferentiableAt ℂ U τ)
    (dD : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → τ.im ≤ 0 → DifferentiableAt ℂ D τ)
    (temp : ∃ (K : ℕ) (C : ℝ), ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r →
      (τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C) ∧ (0 ≤ τ.re → 0 ≤ τ.im → ‖τ ^ K * U τ‖ ≤ C) ∧ (0 ≤ τ.re → τ.im ≤ 0 → ‖τ ^ K * D τ‖ ≤ C))
    {g : ℝ → ℝ} {C₀ : ℝ} (hg : ∀ t ∈ Ioc 0 r, t * ‖L (-(t : ℂ))‖ ≤ g t) (hC : ∀ t ∈ Ioc 0 r, g t ≤ C₀)
    (h0 : Tendsto g (𝓝[>] 0) (𝓝 0))
    (jI : ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖L (t * I) - U (t * I)‖ ≤ C * Real.exp (-(A / t)))
    (jN : ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖D (-(t * I)) - L (-(t * I))‖ ≤ C * Real.exp (-(A / t)))
    (jP : ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖U t - D t‖ ≤ C * Real.exp (-(a / t))) : Sectors r A a L U D := by
  obtain ⟨K, C, T⟩ := temp
  have nt : ∀ t : ℝ, 0 < t → ‖(t : ℂ)‖ = t := fun t ht => by rw [norm_real, Real.norm_of_nonneg ht.le]
  have mul : ∀ (f : ℂ → ℂ) (τ : ℂ), ‖τ‖ ≤ r → ‖τ ^ K * f τ‖ ≤ C → ‖τ ^ K * (τ * f τ)‖ ≤ r * C := fun f τ hn h => by
    rw [show τ ^ K * (τ * f τ) = τ * (τ ^ K * f τ) by ring, norm_mul]
    exact mul_le_mul hn h (norm_nonneg _) r0.le
  have jump : ∀ {x y : ℂ} {C e : ℝ} {τ : ℂ}, ‖τ‖ ≤ r → ‖x - y‖ ≤ C * e → ‖τ * x - τ * y‖ ≤ r * C * e := fun hn h => by
    rw [← mul_sub, norm_mul, mul_assoc]
    exact mul_le_mul hn h (norm_nonneg _) r0.le
  have nI : ∀ t : ℝ, 0 < t → ‖(t * I : ℂ)‖ = t := fun t ht => by rw [norm_mul, norm_I, mul_one, nt t ht]
  have sm : ∀ t ∈ Ioc 0 r, ‖(-(t : ℂ)) * L (-(t : ℂ))‖ ≤ g t := fun t ht => by
    rw [norm_mul, norm_neg, nt t ht.1]; exact hg t ht
  obtain ⟨C₁, j1⟩ := jI
  obtain ⟨C₂, j2⟩ := jN
  obtain ⟨C₃, j3⟩ := jP
  have S : Sectors r A a (fun τ => τ * L τ) (fun τ => τ * U τ) (fun τ => τ * D τ) :=
    { r_pos := r0
      A_pos := A0
      a_pos := a0
      diffL := fun τ h0 hn hr => differentiableAt_id.mul (dL τ h0 hn hr)
      diffU := fun τ h0 hn hr hi => differentiableAt_id.mul (dU τ h0 hn hr hi)
      diffD := fun τ h0 hn hr hi => differentiableAt_id.mul (dD τ h0 hn hr hi)
      tempered := ⟨K, r * C, fun τ h0 hn => ⟨fun hr => mul L τ hn ((T τ h0 hn).1 hr),
        fun hr hi => mul U τ hn ((T τ h0 hn).2.1 hr hi), fun hr hi => mul D τ hn ((T τ h0 hn).2.2 hr hi)⟩⟩
      bounded := ⟨C₀, fun t ht => (sm t ht).trans (hC t ht)⟩
      jumpI := ⟨r * C₁, fun t ht => jump (by rw [nI t ht.1]; exact ht.2) (j1 t ht)⟩
      jumpNegI := ⟨r * C₂, fun t ht => jump (by rw [norm_neg, nI t ht.1]; exact ht.2) (j2 t ht)⟩
      jumpPos := ⟨r * C₃, fun t ht => jump (by rw [nt t ht.1]; exact ht.2) (j3 t ht)⟩ }
  obtain ⟨c, -, asy, -⟩ := exists_borel_data S haA
  -- the constant term
  have r2 : 0 < r / 2 := by linarith
  have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, t ∈ Ioc 0 (r / 2) := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds r2)] with t h1 h2 using ⟨h1, h2⟩
  have c0 : c 0 = 0 := by
    obtain ⟨C₄, h⟩ := asy 1
    have lim : Tendsto (fun t : ℝ => g t + C₄ * t ^ 1) (𝓝[>] 0) (𝓝 (0 + 0)) := by
      refine h0.add ?_
      have : Continuous fun t : ℝ => C₄ * t ^ 1 := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    rw [add_zero] at lim
    refine norm_le_zero_iff.1 (ge_of_tendsto lim ?_)
    filter_upwards [ev] with t ht
    have h1 := h t ht
    have h2 := sm t ⟨ht.1, by linarith [ht.2]⟩
    rw [Finset.sum_range_one, pow_zero, mul_one] at h1
    have := norm_sub_norm_le (c 0) ((-(t : ℂ)) * L (-(t : ℂ)))
    rw [norm_sub_rev] at this
    linarith
  obtain ⟨C₅, h5⟩ := asy 2
  have C50 : 0 ≤ C₅ := by
    have := (norm_nonneg _).trans (h5 (r / 2) ⟨r2, le_rfl⟩)
    exact (mul_nonneg_iff_of_pos_right (by positivity)).1 this
  have C00 : 0 ≤ C₀ := (norm_nonneg _).trans ((sm r ⟨r0, le_rfl⟩).trans (hC r ⟨r0, le_rfl⟩))
  refine ⟨r0, A0, a0, dL, dU, dD, ⟨K, C, T⟩, ⟨‖c 1‖ + C₅ * r + C₀ / (r / 2), fun t ht => ?_⟩, ⟨C₁, j1⟩, ⟨C₂, j2⟩, ⟨C₃, j3⟩⟩
  have t0 := ht.1
  have p1 : 0 ≤ C₀ / (r / 2) := by positivity
  have p2 : 0 ≤ C₅ * r := by positivity
  rcases le_total t (r / 2) with h | h
  · have k := h5 t ⟨t0, h⟩
    rw [Finset.sum_range_succ, Finset.sum_range_one, c0, zero_mul, zero_add, pow_one, mul_comm (c 1), ← mul_sub, norm_mul,
      norm_neg, nt t t0] at k
    have k2 : ‖L (-(t : ℂ)) - c 1‖ ≤ C₅ * t := le_of_mul_le_mul_left (k.trans_eq (by ring)) t0
    have k3 := norm_sub_norm_le (L (-(t : ℂ))) (c 1)
    have k4 : C₅ * t ≤ C₅ * r := by gcongr; exact ht.2
    linarith
  · have k := (hg t ht).trans (hC t ht)
    have k2 : ‖L (-(t : ℂ))‖ ≤ C₀ / t := by rw [le_div_iff₀ t0, mul_comm]; exact k
    have k3 : C₀ / t ≤ C₀ / (r / 2) := by gcongr
    linarith [norm_nonneg (c 1)]

end Complex.CauchyHeine
