/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingSolution.AbsCosTaylor

set_option autoImplicit false

/-!
# The oscillating approximate solution of a three-term recurrence: `wkb_residual`
-/

namespace MathlibExt.ThreeTerm

/-- **The oscillating approximate solution.** -/
theorem wkb_residual {h A₀ A₁ Ap Am θ θ₁ ψ ψp ψm K M : ℝ} (hh : 0 ≤ h) (hK : 0 ≤ K)
    (hAp : |Ap - (A₀ + h * A₁)| ≤ K * h ^ 2) (hAm : |Am - (A₀ - h * A₁)| ≤ K * h ^ 2)
    (hψp : |ψp - (ψ + θ + h * θ₁ / 2)| ≤ K * h ^ 2) (hψm : |ψm - (ψ - θ + h * θ₁ / 2)| ≤ K * h ^ 2)
    (htr : 2 * A₁ * Real.sin θ + A₀ * θ₁ * Real.cos θ = 0)
    (h0 : |A₀| ≤ M) (h1 : |A₁| ≤ M) (hθ : |θ₁| ≤ M) (hh1 : h ≤ 1) :
    |Ap * Real.cos ψp + Am * Real.cos ψm - 2 * Real.cos θ * (A₀ * Real.cos ψ)| ≤
      (2 * K + 4 * M * K + 2 * M ^ 3 + M ^ 2) * h ^ 2 := by
  have hM : 0 ≤ M := (abs_nonneg _).trans h0
  set ε := h * θ₁ / 2 with hε
  have e1 : |ε| ≤ h * M / 2 := by
    rw [hε, abs_div, abs_mul, abs_of_nonneg hh, show |(2 : ℝ)| = 2 by norm_num]
    gcongr
  have e2 : ε ^ 2 ≤ h ^ 2 * M ^ 2 / 4 := by
    rw [← sq_abs]; calc _ ≤ (h * M / 2) ^ 2 := by gcongr
      _ = _ := by ring
  have b (s : ℝ) (hs : |s| ≤ h) : |A₀ + s * A₁| ≤ 2 * M := by
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul]
    have := mul_le_mul (hs.trans hh1) h1 (abs_nonneg _) zero_le_one
    linarith
  -- replace the outer values
  have r (B B' u u' : ℝ) (hB : |B' - B| ≤ K * h ^ 2) (hu : |u' - u| ≤ K * h ^ 2) (hb : |B| ≤ 2 * M) :
      |B' * Real.cos u' - B * Real.cos u| ≤ (K + 2 * M * K) * h ^ 2 := by
    have q1 := abs_cos_add_sub u (u' - u)
    rw [add_sub_cancel] at q1
    have q2 : B' * Real.cos u' - B * Real.cos u =
        (B' - B) * Real.cos u' + B * (Real.cos u' - Real.cos u) := by ring
    rw [q2]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul]
    have q3 := mul_le_mul hB (Real.abs_cos_le_one u') (abs_nonneg _) (by positivity)
    have q4 := mul_le_mul hb (q1.trans hu) (abs_nonneg _) (by positivity)
    linarith
  have p1 := r _ _ _ _ hAp hψp (b h (by rw [abs_of_nonneg hh]))
  have p2 := r _ _ _ _ hAm hψm (by
    have := b (-h) (by rw [abs_neg, abs_of_nonneg hh]); rwa [neg_mul, ← sub_eq_add_neg] at this)
  have p3 := abs_cos_taylor ψ ε
  have p4 : |Real.sin (ψ + ε) - Real.sin ψ| ≤ |ε| := by
    have := abs_cos_add_sub (ψ - Real.pi / 2) ε
    rwa [show ψ - Real.pi / 2 + ε = ψ + ε - Real.pi / 2 by ring, Real.cos_sub_pi_div_two,
      Real.cos_sub_pi_div_two] at this
  have key : Ap * Real.cos ψp + Am * Real.cos ψm - 2 * Real.cos θ * (A₀ * Real.cos ψ) =
      (Ap * Real.cos ψp - (A₀ + h * A₁) * Real.cos (ψ + θ + ε)) +
      (Am * Real.cos ψm - (A₀ - h * A₁) * Real.cos (ψ - θ + ε)) +
      2 * A₀ * Real.cos θ * (Real.cos (ψ + ε) - Real.cos ψ + ε * Real.sin ψ) -
      2 * h * A₁ * Real.sin θ * (Real.sin (ψ + ε) - Real.sin ψ) := by
    have c1 : Real.cos (ψ + θ + ε) = Real.cos (ψ + ε) * Real.cos θ - Real.sin (ψ + ε) * Real.sin θ := by
      rw [← Real.cos_add]; ring_nf
    have c2 : Real.cos (ψ - θ + ε) = Real.cos (ψ + ε) * Real.cos θ + Real.sin (ψ + ε) * Real.sin θ := by
      rw [← Real.cos_sub]; ring_nf
    rw [c1, c2]
    linear_combination (-h * Real.sin ψ) * htr - 2 * A₀ * Real.cos θ * Real.sin ψ * hε
  have t3 : |2 * A₀ * Real.cos θ * (Real.cos (ψ + ε) - Real.cos ψ + ε * Real.sin ψ)| ≤ 2 * M ^ 3 * h ^ 2 := by
    rw [abs_mul, abs_mul, abs_mul, show |(2 : ℝ)| = 2 by norm_num]
    calc _ ≤ 2 * M * 1 * (3 * (h ^ 2 * M ^ 2 / 4)) := by
          gcongr
          · exact Real.abs_cos_le_one θ
          · exact p3.trans (by linarith)
      _ ≤ _ := by nlinarith [mul_nonneg (pow_nonneg hM 3) (sq_nonneg h)]
  have t4 : |2 * h * A₁ * Real.sin θ * (Real.sin (ψ + ε) - Real.sin ψ)| ≤ M ^ 2 * h ^ 2 := by
    rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_of_nonneg hh, show |(2 : ℝ)| = 2 by norm_num]
    calc _ ≤ 2 * h * M * 1 * (h * M / 2) := by
          gcongr
          · exact Real.abs_sin_le_one θ
          · exact p4.trans e1
      _ = _ := by ring
  rw [key]
  refine (abs_sub _ _).trans ?_
  have := abs_add_le ((Ap * Real.cos ψp - (A₀ + h * A₁) * Real.cos (ψ + θ + ε)) +
      (Am * Real.cos ψm - (A₀ - h * A₁) * Real.cos (ψ - θ + ε)))
      (2 * A₀ * Real.cos θ * (Real.cos (ψ + ε) - Real.cos ψ + ε * Real.sin ψ))
  have := abs_add_le (Ap * Real.cos ψp - (A₀ + h * A₁) * Real.cos (ψ + θ + ε))
      (Am * Real.cos ψm - (A₀ - h * A₁) * Real.cos (ψ - θ + ε))
  linarith

end MathlibExt.ThreeTerm
