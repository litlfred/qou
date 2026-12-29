import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6CuspExpansion.Type6Obstruction

/-!
# McSpirit–Rolen, Theorem 1.5: the Type-6 expansion at a rational cusp

A step of `Theorem15`.

Archimedean step: T2 type6_asymptotic
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open MathlibExt.EisensteinHalf
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The Type-6 function has the expansion of its obstruction, the singular part taken away. -/
theorem type6_asymptotic {γ : SL2Z} (hc : γ.c ≠ 0) {φ : PowerSeries ℂ}
    (hφ : ∀ (θ : ℝ) (w : ℂ), 0 < w.im → 0 < Real.cos (θ - w.arg) →
      0 < (γ.c : ℝ) * Real.cos θ → IsBorelLaplaceSum φ θ w
        (type6 (-(γ.d / γ.c) + w) - (γ.c * w)⁻¹ * type6 (moebius γ (-(γ.d / γ.c) + w)) -
          (type6SingularAt γ.c w - (γ.c * w)⁻¹))) :
    IsAsymptoticAt (fun z => type6 z - type6SingularAt γ.c (z + γ.d / γ.c))
      (-(γ.d / γ.c : ℝ)) φ := by
  intro N
  have hpi := Real.pi_pos
  obtain ⟨θ, h1, h2⟩ : ∃ θ : ℝ, 0 < Real.cos (θ - π / 2) ∧ 0 < (γ.c : ℝ) * Real.cos θ := by
    rcases lt_or_gt_of_ne hc with h | h
    · refine ⟨3 * π / 4, Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩, ?_⟩
      exact mul_pos_of_neg_of_neg (by exact_mod_cast h)
        (Real.cos_neg_of_pi_div_two_lt_of_lt (by linarith) (by linarith))
    · refine ⟨π / 4, Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩, ?_⟩
      exact mul_pos (by exact_mod_cast h) (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩)
  have hx : ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = -((γ.d : ℂ) / γ.c) := by push_cast; rfl
  have hW := watson (φ := φ) (θ := θ) (f := fun t : ℝ =>
    type6 (-(γ.d / γ.c) + I * t) - (γ.c * (I * t))⁻¹ * type6 (moebius γ (-(γ.d / γ.c) + I * t)) -
          (type6SingularAt γ.c (I * t) - (γ.c * (I * t))⁻¹)) (by
      filter_upwards [self_mem_nhdsWithin] with t ht
      have ht : 0 < t := ht
      refine hφ θ _ (by simpa using ht) ?_ h2
      rwa [mul_comm I, arg_real_mul _ ht, arg_I]) N
  set b : ℕ → ℂ := fun n => -4 * (ArithmeticFunction.sigma 0 n : ℂ) with hb
  have hs : ∀ z : ℂ, 0 < z.im → HasSum (fun n : ℕ => b n * exp (2 * π * I * n * z))
      (type6 z - 1) := fun z hz => by
    have := (type6_summable (z := z) hz).hasSum.mul_left (-4)
    rw [show type6 z - 1 = -4 * ∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * qpow n z by
      rw [type6]; ring]
    exact this.congr_fun fun n => by rw [hb, qpow]; ring
  have hbq : QCoeff b := by
    refine ⟨by simp [hb], fun y hy => ?_⟩
    have h := (hs (I * y) (by simpa using hy)).summable.norm
    refine h.congr fun n => ?_
    rw [norm_mul, norm_exp]
    congr 2
    simp [mul_re, mul_im]; ring
  have hF := flat_of_qseries hbq hs hc (-1) N
  refine (hW.add hF).congr' ?_ .rfl
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht : 0 < t := ht
  have hw : (I * t : ℂ) ≠ 0 := by simp [ht.ne']
  have hcC : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  have e1 : (γ.c : ℂ) * (-(γ.d / γ.c) + I * (t : ℂ)) + γ.d = γ.c * (I * (t : ℂ)) :=
    MathlibExt.MoebiusAtCusp.denom_eq (mul_inv_cancel₀ hcC) _
  rw [hx, e1, zpow_neg_one,
    show -((γ.d : ℂ) / γ.c) + I * t + γ.d / γ.c = I * t by ring]
  ring

end QOU.MassTheory.McSpiritRolenModularResurgence
