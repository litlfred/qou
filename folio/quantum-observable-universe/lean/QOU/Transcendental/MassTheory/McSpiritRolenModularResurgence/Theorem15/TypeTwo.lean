import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Theorem15.HalfIntegralCuspFormRayDecayCuspPrime

/-!
# McSpirit–Rolen, Theorem 1.5: `type_two`

A step of `Theorem15`.

Archimedean step: T2 type_two
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **Type 2.** Cusp forms of half-integral weight. -/
theorem type_two : IsHolQMF F.f ((m : ℂ) + 1 / 2) (Gamma0 N) F.ν ∧
    ∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ObstructionIsBorelSum F.f ((m : ℂ) + 1 / 2) F.ν γ := by
  refine ⟨⟨fun z hz => (F.holo hz).differentiableWithinAt, fun γ hγ => ⟨fun _ => 0,
    differentiableOn_const _, fun z hz => ?_⟩⟩, fun γ hγ hc => ⟨((0 : Polynomial ℂ) :
      PowerSeries ℂ), fun n => ?_, fun z hz θ h1 h2 => ?_⟩⟩
  · rw [← F.modular γ hγ z hz, sub_self]
  · obtain ⟨C, ε, hε, h⟩ := (F.rayDecay_cusp' hγ hc).decay 1 one_pos
    have h1 := isBigO_of_flat (u := fun t => F.at ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) (I * t))
      (C := |C|) (ε := ε) (abs_nonneg C) hε 0 (by
        filter_upwards [self_mem_nhdsWithin] with t ht
        have ht : 0 < t := ht
        have e : ‖I * (t : ℂ)‖ = t := by
          rw [norm_mul, norm_I, one_mul, norm_real, Real.norm_of_nonneg ht.le]
        have h2 := h (I * t) (by simp [ht.ne']) (by rw [e]; simp)
        rw [e] at h2
        rw [Real.rpow_zero, mul_one]
        refine h2.trans (mul_le_mul (le_abs_self C) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le
          (abs_nonneg C))
        nlinarith [mul_pos hε ht]) n
    refine h1.congr (fun t => ?_) fun _ => rfl
    simp [HalfIntegralCuspForm.at]
  · have him : 0 < (z + γ.d / γ.c).im := by simpa [upperHalf] using hz
    have h3 := isBorelLaplaceSum_polynomial 0 h1 fun h => by rw [h] at him; simp at him
    rw [Polynomial.eval_zero] at h3
    rwa [← F.modular γ hγ z hz, sub_self]

end QOU.MassTheory.McSpiritRolenModularResurgence
