import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerQMF.HalfIntegralCuspFormObstructionZero

/-!
# `HalfIntegralCuspForm.eichler_isHolQMF`

A step of `EichlerQMF`.

Archimedean step: T2 HalfIntegralCuspForm.eichler_isHolQMF
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **Clause (a), quantum modularity**: the Eichler integral is a holomorphic quantum modular form
of weight `2 - k` for `Γ₀(N)`. -/
theorem HalfIntegralCuspForm.eichler_isHolQMF :
    IsHolQMF F.eichler (2 - ((m : ℂ) + 1 / 2)) {γ ∈ Gamma0 N | 0 < γ.d} F.μ := by
  refine ⟨fun z hz => (F.differentiableAt_eichler hz).differentiableWithinAt, fun γ hγ => ?_⟩
  obtain ⟨hγ, hd⟩ := hγ
  by_cases hc : γ.c = 0
  · exact ⟨fun _ => 0, differentiableOn_const _, fun z _ => (F.obstruction_zero hc hd z).symm⟩
  have hpi := Real.pi_pos
  have hc' : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  have hcr : (γ.c : ℝ) ≠ 0 := by exact_mod_cast hc
  have hG := F.rayDecay_cusp hγ hc
  set x : ℂ := -(γ.d / γ.c) with hx
  have hxr : x = ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) := by rw [hx]; push_cast; rfl
  have him : ∀ z : ℂ, (z - x).im = z.im := fun z => by rw [hxr, sub_im, ofReal_im, sub_zero]
  set K := 2 / medConst ((m : ℝ) - 3 / 2) with hK
  let R : ℝ → ℂ → ℂ := fun b z => K * ray (F.at x) ((m : ℝ) - 3 / 2 + 1) ((m : ℝ) - 3 / 2) b (z - x)
  let h : ℂ → ℂ := fun z => F.eichler z - F.μ γ * ((γ.c : ℂ) * z + γ.d) ^
    (-(2 - ((m : ℂ) + 1 / 2))) * F.eichler (moebius γ z)
  let H : ℂ → ℂ := fun z => if 0 < z.im then h z else R (π / 2) z
  have key : ∀ (b : ℝ) (z : ℂ), 0 < b → b < π → 0 < z.im →
      (if 0 < γ.c then (z - x).arg < b else b < (z - x).arg) → h z = R b z := fun b z h0 h1 hz hb
          => by
    have h2 := F.obstruction_eq hγ hc hd (w := z - x) (by rwa [him]) h0 h1 hb
    rw [← hx, add_sub_cancel] at h2
    exact h2
  have hR : ∀ (b : ℝ) (z : ℂ), 0 < b → b < π → -((z - x) * exp (-(b * I))) ∈ slitPlane →
      DifferentiableAt ℂ (R b) z := fun b z h0 h1 hz => by
    have h2 := (hasDerivAt_ray hG ((m : ℝ) - 3 / 2 + 1) ((m : ℝ) - 3 / 2)
      (Real.sin_pos_of_pos_of_lt_pi h0 h1) hz).differentiableAt
    exact (h2.comp z (f := fun z => z - x) (by fun_prop)).const_mul K
  refine ⟨H, fun z hz => DifferentiableAt.differentiableWithinAt ?_, fun z hz => if_pos hz⟩
  have hcont : ContinuousAt (fun z : ℂ => z - x) z := by fun_prop
  by_cases hz0 : 0 < z.im
  · -- in the upper half-plane: a ray close to the cut
    have hw : 0 < (z - x).im := by rwa [him]
    have hw0 : z - x ≠ 0 := fun h0 => by simp [h0] at hw
    have ha0 : 0 < (z - x).arg := by
      refine lt_of_le_of_ne (arg_nonneg_iff.2 hw.le) fun h0 => ?_
      exact hw.ne' (arg_eq_zero_iff.1 h0.symm).2
    have ha1 : (z - x).arg < π := arg_lt_pi_iff.2 (.inr hw.ne')
    have harg : ContinuousAt (fun z : ℂ => (z - x).arg) z :=
      (continuousAt_arg (.inr hw.ne')).comp (f := fun z : ℂ => z - x) hcont
    have hup : ∀ᶠ y : ℂ in 𝓝 z, 0 < y.im := (isOpen_lt continuous_const continuous_im).mem_nhds hz0
    obtain ⟨b, h0, h1, hne, hev⟩ : ∃ b : ℝ, 0 < b ∧ b < π ∧ Real.sin ((z - x).arg - b) ≠ 0 ∧
        ∀ᶠ y in 𝓝 z, (if 0 < γ.c then (y - x).arg < b else b < (y - x).arg) := by
      split_ifs with hs
      · refine ⟨((z - x).arg + π) / 2, by linarith, by linarith, ?_,
          harg.eventually_lt continuousAt_const (by linarith)⟩
        exact (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)).ne
      · refine ⟨(z - x).arg / 2, by linarith, by linarith, ?_,
          continuousAt_const.eventually_lt harg (by linarith)⟩
        exact (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)).ne'
    refine (hR b z h0 h1 (neg_factor_mem hw0 hne)).congr_of_eventuallyEq ?_
    filter_upwards [hup, hev] with y hy hy2
    show (if 0 < y.im then h y else R (π / 2) y) = R b y
    rw [if_pos hy, key b y h0 h1 hy hy2]
  · -- elsewhere: the ray `arg = π/2`
    have hcz : (γ.c : ℂ) * z + γ.d = γ.c * (z - x) := by
      rw [hx]; field_simp; ring
    have hcut : (z - x).im < 0 ∨ (0 < (γ.c : ℝ) * (z - x).re) := by
      by_contra hcon
      push_neg at hcon
      have h1 : (z - x).im = 0 := le_antisymm (by rw [him]; exact not_lt.1 hz0) hcon.1
      refine hz ⟨(γ.c : ℝ) * (z - x).re, hcon.2, ?_⟩
      rw [hcz]
      conv_lhs => rw [← re_add_im (z - x), h1]
      push_cast; ring
    have hexp : exp (-(((π / 2 : ℝ) : ℂ) * I)) = -I := by
      rw [exp_neg]; push_cast; rw [exp_pi_div_two_mul_I, inv_I]
    have hsl : -((z - x) * exp (-(((π / 2 : ℝ) : ℂ) * I))) ∈ slitPlane := by
      rw [hexp, mul_neg, neg_neg]
      rcases hcut with h1 | h1
      · left; simpa using h1
      · right
        have h2 : (z - x).re ≠ 0 := fun h0 => by rw [h0, mul_zero] at h1; exact lt_irrefl _ h1
        simpa using h2
    refine (hR (π / 2) z (by positivity) (by linarith) hsl).congr_of_eventuallyEq ?_
    have hev : ∀ᶠ y : ℂ in 𝓝 z, (y - x).im < 0 ∨ 0 < (γ.c : ℝ) * (y - x).re := by
      rcases hcut with h1 | h1
      · exact ((continuous_im.continuousAt.comp (f := fun z : ℂ => z - x) hcont).eventually_lt
          continuousAt_const h1).mono fun _ => .inl
      · exact (continuousAt_const.eventually_lt (continuousAt_const.mul
          (continuous_re.continuousAt.comp (f := fun z : ℂ => z - x) hcont)) h1).mono fun _ => .inr
    filter_upwards [hev] with y hy
    show (if 0 < y.im then h y else R (π / 2) y) = R (π / 2) y
    split_ifs with hy0
    · have h1 : 0 < (γ.c : ℝ) * (y - x).re := hy.resolve_left (by rw [him]; linarith)
      refine key (π / 2) y (by positivity) (by linarith) hy0 ?_
      split_ifs with hs
      · have hs' : (0 : ℝ) < γ.c := by exact_mod_cast hs
        have h2 : 0 < (y - x).re := (mul_pos_iff_of_pos_left hs').1 h1
        exact lt_of_abs_lt (abs_arg_lt_pi_div_two_iff.2 (.inl h2))
      · have hs' : (γ.c : ℝ) < 0 := by exact_mod_cast lt_of_le_of_ne (not_lt.1 hs) hc
        have h2 : (y - x).re < 0 := by nlinarith
        by_contra hcon
        have h3 : |(y - x).arg| ≤ π / 2 := by
          rw [abs_of_nonneg (arg_nonneg_iff.2 (by rw [him]; exact hy0.le))]; exact not_lt.1 hcon
        exact absurd (abs_arg_le_pi_div_two_iff.1 h3) (not_le.2 h2)
    · rfl

end QOU.MassTheory.McSpiritRolenModularResurgence
