import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Asymptotic.IsAsymptoticAtOfLarge

/-!
# `IsAsymptoticAt.unique`

A step of `Asymptotic`.

Archimedean step: T2 IsAsymptoticAt.unique
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

/-- **An asymptotic series is unique.** -/
theorem IsAsymptoticAt.unique {g : ℂ → ℂ} {x : ℝ} {φ ψ : PowerSeries ℂ} (h : IsAsymptoticAt g x φ)
    (h' : IsAsymptoticAt g x ψ) : φ = ψ := by
  ext n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have h1 := (h' (n + 1)).sub (h (n + 1))
    have h2 : (fun t : ℝ => (PowerSeries.coeff n φ - PowerSeries.coeff n ψ) * (I * t) ^ n)
        =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ (n + 1) := by
      refine h1.congr_left fun t => ?_
      rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_congr rfl fun j hj => by
        rw [← ih j (Finset.mem_range.1 hj)]]
      ring
    obtain ⟨C, hC⟩ := h2.bound
    by_contra hne
    have hpos : 0 < ‖PowerSeries.coeff n φ - PowerSeries.coeff n ψ‖ :=
      norm_pos_iff.2 (sub_ne_zero.2 hne)
    have hsm : ∀ᶠ t in 𝓝[>] (0 : ℝ),
        t < ‖PowerSeries.coeff n φ - PowerSeries.coeff n ψ‖ / (|C| + 1) :=
      nhdsWithin_le_nhds (Iio_mem_nhds (by positivity))
    obtain ⟨t, h3, h4, h5⟩ := (hC.and (hsm.and self_mem_nhdsWithin)).exists
    have h5' : (0 : ℝ) < t := h5
    rw [norm_mul, norm_pow, norm_mul, norm_I, one_mul, norm_pow, Complex.norm_real,
      Real.norm_of_nonneg h5'.le, pow_succ, mul_comm (t ^ n), ← mul_assoc] at h3
    have h6 := le_of_mul_le_mul_right h3 (by positivity)
    rw [lt_div_iff₀ (by positivity)] at h4
    nlinarith [le_abs_self C]

end QOU.MassTheory.McSpiritRolenModularResurgence
