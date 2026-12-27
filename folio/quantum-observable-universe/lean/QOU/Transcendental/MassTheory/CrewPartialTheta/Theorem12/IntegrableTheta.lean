import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelFormula

/-!
# Resurgence of partial theta series: Theorem 1.2: `integrable_theta`

A step of `Theorem12`.

Archimedean step: T2 integrable_theta
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- The integral of formula (3) converges. -/
theorem integrable_theta {g : ℤ → ℂ} (h : EvenPeriodic M g) {b : ℕ} (hb : 0 < b) (α : ℝ) :
    IntegrableOn (fun y : ℝ => theta (four M g) (I * (b * y) / (4 * M ^ 2)) *
      (1 + I * α * y) ^ ((-3 / 2 : ℝ) : ℂ)) (Ioi 0) := by
  obtain ⟨C, ε, hε, hd⟩ := h.four.rayDecay.decay 1 one_pos
  have hM : (0 : ℝ) < M := by exact_mod_cast h.pos
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  set κ : ℝ := b / (4 * M ^ 2) with hκ
  have hκ0 : 0 < κ := by positivity
  have e : ∀ y : ℝ, (I * (b * y) / (4 * M ^ 2) : ℂ) = ((κ * y : ℝ) : ℂ) * I := fun y => by
    rw [hκ]; push_cast; ring
  have hre : ∀ y : ℝ, (1 + I * α * y : ℂ).re = 1 := fun y => by
    rw [show (1 + I * α * y : ℂ) = 1 + I * ((α * y : ℝ) : ℂ) by push_cast; ring]; simp
  simp only [e]
  have hcont : ContinuousOn (fun y : ℝ => theta (four M g) (((κ * y : ℝ) : ℂ) * I) *
      (1 + I * α * y) ^ ((-3 / 2 : ℝ) : ℂ)) (Ioi 0) := fun y hy => by
    have hy' : 0 < y := hy
    refine ContinuousAt.continuousWithinAt (ContinuousAt.mul ?_ ?_)
    · exact ContinuousAt.comp (f := fun y : ℝ => ((κ * y : ℝ) : ℂ) * I)
        (h.four.rayDecay.holo _ (by simpa using mul_pos hκ0 hy')).continuousAt (by fun_prop)
    · exact ContinuousAt.cpow (f := fun y : ℝ => (1 + I * α * y : ℂ)) (by fun_prop)
        continuousAt_const (Or.inl (by rw [hre]; norm_num))
  refine Integrable.mono' ((exp_neg_integrableOn_Ioi 0 (mul_pos hε hκ0)).const_mul |C|)
    (hcont.aestronglyMeasurable measurableSet_Ioi) ?_
  refine (ae_restrict_iff' measurableSet_Ioi).2 (.of_forall fun y hy => ?_)
  have hy' : 0 < y := hy
  have hk : 0 < κ * y := mul_pos hκ0 hy'
  have hn : ‖((κ * y : ℝ) : ℂ) * I‖ = κ * y := by
    rw [norm_mul, norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hk.le]
  have h1 := hd (((κ * y : ℝ) : ℂ) * I) (norm_pos_iff.1 (by rw [hn]; exact hk))
    (by rw [hn, one_mul]; simp)
  rw [hn] at h1
  have h2 : ‖(1 + I * α * y : ℂ) ^ ((-3 / 2 : ℝ) : ℂ)‖ ≤ 1 := by
    have h3 : 1 ≤ ‖(1 + I * α * y : ℂ)‖ := by
      have := abs_re_le_norm (1 + I * α * y : ℂ); rwa [hre, abs_one] at this
    have := norm_cpow_neg_le (z := (1 + I * α * y : ℂ)) (q := 3 / 2) one_pos h3 (by norm_num)
    rwa [Real.one_rpow, ← neg_div] at this
  rw [norm_mul]
  calc _ ≤ ‖theta (four M g) (((κ * y : ℝ) : ℂ) * I)‖ * 1 := by gcongr
    _ ≤ C * Real.exp (-ε * (κ * y + (κ * y)⁻¹)) := by rw [mul_one]; exact h1
    _ ≤ |C| * Real.exp (-ε * (κ * y + (κ * y)⁻¹)) := by gcongr; exact le_abs_self C
    _ ≤ |C| * Real.exp (-(ε * κ) * y) := by
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (abs_nonneg _)
      nlinarith [mul_pos hε (inv_pos.2 hk)]

end QOU.MassTheory.CrewPartialTheta
