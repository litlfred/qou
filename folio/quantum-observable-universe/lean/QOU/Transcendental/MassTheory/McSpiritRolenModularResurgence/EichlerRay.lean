import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormIsAsymptoticAtSeries

/-!
# The Eichler integral near a cusp, as a mean of ray integrals

Archimedean step: T2 HalfIntegralCuspForm.eichler_modularResurgent
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **Clause (a), the resurgence part**: at every cusp `-d/c`, the asymptotic series of the Eichler
integral is modular resurgent, and its median sum is the Eichler integral. -/
theorem HalfIntegralCuspForm.eichler_modularResurgent (hF : F.VanishesAtCusps) {γ : SL2Z}
    (hγ : γ ∈ Gamma0 N) (hc : γ.c ≠ 0) {φ : PowerSeries ℂ}
    (hφ : IsAsymptoticAt F.eichler (-(γ.d / γ.c : ℝ)) φ) :
    IsModularResurgent φ ∧ ∀ z ∈ upperHalf, IsMedianSum φ (π / 2) (z + γ.d / γ.c) (F.eichler z) :=
        by
  rw [hφ.unique (F.isAsymptoticAt_series hγ hc)]
  have hG : RayDecay (F.at ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ)) := by
    rw [show ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = (-((γ.d : ℂ) / γ.c)) by push_cast; rfl]
    exact F.rayDecay_cusp hγ hc
  have hD := F.dualExp_cusp hγ hc
  rw [show (-((γ.d : ℂ) / γ.c)) = ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) by push_cast; rfl] at hD
  have hN : N ≠ 0 := fun h => hc (by
    have h1 : (N : ℤ) ∣ γ.c := hγ
    rw [h] at h1; simpa using h1)
  have hb := F.summable_b hF hN γ
  have habs : |(m : ℝ) - 3 / 2| ≤ ((m + 2 : ℕ) : ℝ) := by
    have := m.cast_nonneg (α := ℝ)
    rw [abs_le]; push_cast; constructor <;> linarith
  have hne : ∀ n : ℕ, (m : ℝ) - 3 / 2 ≠ n := fun n h => by
    have h1 : (2 * m - 3 : ℤ) = 2 * n := by
      have : (2 * m - 3 : ℝ) = 2 * n := by linarith
      exact_mod_cast this
    omega
  have hM := medConst_ne m
  refine ⟨isModularResurgent_raySeries hG hD hb hne (div_ne_zero two_ne_zero hM)
    (F.exists_b_ne hγ), fun z hz => ?_⟩
  set w : ℂ := z + γ.d / γ.c with hw
  have hzw : z = ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) + w := by rw [hw]; push_cast; ring
  have him : 0 < w.im := by
    have h1 : z.im = w.im := by rw [hzw, add_im, ofReal_im, zero_add]
    rw [← h1]; exact hz
  have ha0 : 0 < w.arg := by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 him.le) fun h0 => ?_
    exact him.ne' (arg_eq_zero_iff.1 h0.symm).2
  have ha1 : w.arg < π := arg_lt_pi_iff.2 (.inr him.ne')
  have h1 := isMedianSum_raySeries hG hD (ℓ := m + 2) habs hb
    (2 / medConst ((m : ℝ) - 3 / 2)) him (b₁ := w.arg / 2) (b₂ := (w.arg + π) / 2) (by linarith)
    (by linarith) (by linarith) (by linarith)
  have h2 := F.ray_add_ray_eq hG him (b₁ := w.arg / 2) (b₂ := (w.arg + π) / 2) (by linarith)
    (by linarith) (by linarith) (by linarith)
  rw [← mul_add, h2, ← hzw] at h1
  rwa [← mul_assoc, div_mul_cancel₀ _ hM, mul_div_cancel_left₀ _ two_ne_zero] at h1

end QOU.MassTheory.McSpiritRolenModularResurgence
