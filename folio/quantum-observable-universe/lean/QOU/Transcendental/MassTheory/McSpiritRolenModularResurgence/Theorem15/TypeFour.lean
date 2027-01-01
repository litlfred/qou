import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Theorem15.ExistsDirection

/-!
# McSpirit–Rolen, Theorem 1.5: `type_four`

A step of `Theorem15`.

Archimedean step: T2 type_four
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **Type 4.** Eichler integrals of cusp forms of half-integral weight, for `d > 0`
(errata (e) and (g)). -/
theorem type_four (hF : F.VanishesAtCusps) :
    IsHolQMF F.eichler (2 - ((m : ℂ) + 1 / 2)) {γ ∈ Gamma0 N | 0 < γ.d} F.μ ∧
    ∀ γ ∈ Gamma0 N, 0 < γ.d → γ.c ≠ 0 →
      ObstructionIsBorelSum F.eichler (2 - ((m : ℂ) + 1 / 2)) F.μ γ := by
  refine ⟨F.eichler_isHolQMF, fun γ hγ hd hc => ⟨F.series γ, F.isAsymptoticAt_series hγ hc,
    fun z hz θ h1 h2 => ?_⟩⟩
  have hpi := Real.pi_pos
  set w : ℂ := z + γ.d / γ.c with hw
  have him : 0 < w.im := by simpa [hw, upperHalf] using hz
  obtain ⟨θ', e1, e2, h3⟩ := exists_direction h1
  refine IsBorelLaplaceSum.congr_dir (θ := θ') ?_ e1
  rw [← e2] at h2
  obtain ⟨h4, h5⟩ := abs_lt.1 h3
  have ha0 : 0 < w.arg := by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 him.le) fun h0 => ?_
    exact him.ne' (arg_eq_zero_iff.1 h0.symm).2
  have ha1 : w.arg < π := arg_lt_pi_iff.2 (.inr him.ne')
  have hN : N ≠ 0 := fun h => hc (by
    have h1 : (N : ℤ) ∣ γ.c := hγ
    rw [h] at h1; simpa using h1)
  have hD := F.dualExp_cusp hγ hc
  have hx : (-((γ.d : ℂ) / γ.c)) = ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) := by push_cast; rfl
  have habs : |(m : ℝ) - 3 / 2| ≤ ((m + 2 : ℕ) : ℝ) := by
    have := m.cast_nonneg (α := ℝ)
    rw [abs_le]; push_cast; constructor <;> linarith
  have hb : if 0 < γ.c then w.arg < π / 2 + w.arg - θ' else π / 2 + w.arg - θ' < w.arg := by
    split_ifs with hs
    · have hs' : (0 : ℝ) < γ.c := by exact_mod_cast hs
      have h6 := (mul_pos_iff_of_pos_left hs').1 h2
      by_contra hcon
      exact absurd (Real.cos_nonpos_of_pi_div_two_le_of_le (x := θ') (by linarith)
        (by linarith)) (not_le.2 h6)
    · have hs' : (γ.c : ℝ) < 0 := by exact_mod_cast lt_of_le_of_ne (not_lt.1 hs) hc
      have h6 : Real.cos θ' < 0 := by by_contra h0; push_neg at h0; nlinarith
      by_contra hcon
      exact absurd (Real.cos_nonneg_of_neg_pi_div_two_le_of_le (x := θ') (by linarith)
        (by linarith)) (not_le.2 h6)
  have h6 := F.obstruction_eq hγ hc hd him (b := π / 2 + w.arg - θ') (by linarith)
    (by linarith) hb
  have hzw : -((γ.d : ℂ) / γ.c) + w = z := by rw [hw]; ring
  rw [hzw] at h6
  rw [h6, HalfIntegralCuspForm.series, ← hx]
  refine isBorelLaplaceSum_ray (F.rayDecay_cusp hγ hc) hD (ℓ := m + 2) habs
    (F.summable_b hF hN γ) _ (fun h => by rw [h] at him; simp at him) (by ring) (by linarith)
    (by linarith) ?_
  rw [show w.arg - (π / 2 + w.arg - θ') = θ' - π / 2 by ring, Real.sin_sub_pi_div_two, neg_ne_zero]
  intro h0; rw [h0, mul_zero] at h2; exact h2.false

end QOU.MassTheory.McSpiritRolenModularResurgence
