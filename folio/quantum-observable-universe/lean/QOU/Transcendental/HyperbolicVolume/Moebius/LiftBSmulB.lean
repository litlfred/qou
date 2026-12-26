import QOU.Transcendental.HyperbolicVolume.Moebius.LiftBNeZero

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `liftB_smulB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `liftB_smulB`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem liftB_smulB (g : SL2) (b : Option ℂ) :
    ∃ r : ℝ, 0 < r ∧ liftB (smulB g b) = r • hermAct (ent g) (liftB b) := by
  set N := hermAct (ent g) (liftB b) with hN
  have hc : Causal N := causal_hermAct g (causal_liftB b)
  have hq : Q N = 0 := by rw [hN, Q_hermAct_SL, Q_liftB]
  have hne : N ≠ 0 := hermAct_ne_zero g (liftB_ne_zero b)
  by_cases h0 : N.2.2 = 0
  · have hw : N.2.1 = 0 := by
      rw [Q_eq_norm, h0, mul_zero, zero_sub, neg_eq_zero] at hq
      exact norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hq)
    have ha : 0 < N.1 := by
      rcases hc.2.1.lt_or_eq with h | h
      · exact h
      · exact absurd (Prod.ext h.symm (Prod.ext hw h0)) hne
    refine ⟨N.1⁻¹, inv_pos.2 ha, ?_⟩
    rw [smulB, ← hN, if_pos h0]
    obtain ⟨a, w, c⟩ := N
    simp only at h0 hw ha ⊢
    simp [liftB, h0, hw, ha.ne']
  · have hcp : 0 < N.2.2 := lt_of_le_of_ne hc.2.2 (Ne.symm h0)
    refine ⟨N.2.2⁻¹, inv_pos.2 hcp, ?_⟩
    rw [smulB, ← hN, if_neg h0]
    obtain ⟨a, w, c⟩ := N
    simp only at h0 hcp hq ⊢
    simp only [liftB, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · rw [Q_eq_norm] at hq; simp only at hq
      rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hcp]
      field_simp; linarith
    · rw [Complex.real_smul, div_eq_inv_mul]; push_cast; ring
    · field_simp

end QOU.HyperbolicVolume
