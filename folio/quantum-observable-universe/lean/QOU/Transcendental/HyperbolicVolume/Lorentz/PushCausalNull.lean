import QOU.Transcendental.HyperbolicVolume.Lorentz.PushTNonneg

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `push_causal_null`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `push_causal_null`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

section Push
variable {X O : ℝ × ℂ × ℝ}

/-- The pushed vertex `X − pushT·O` is future null. -/
theorem push_causal_null (hOc : Causal O) (hO : 0 < Q O) :
    Causal (X - pushT X O • O) ∧ Q (X - pushT X O • O) = 0 := by
  have hOa : 0 < O.1 := by
    rcases hOc.2.1.lt_or_eq with h | h
    · exact h
    · rw [Q_eq_norm, ← h, zero_mul] at hO; nlinarith [sq_nonneg ‖O.2.1‖]
  have hOd : 0 < O.2.2 := by
    rcases hOc.2.2.lt_or_eq with h | h
    · exact h
    · rw [Q_eq_norm, ← h, mul_zero] at hO; nlinarith [sq_nonneg ‖O.2.1‖]
  -- at `s = X.c / O.c` the `c` entry vanishes, so `Q ≤ 0`; the same for `a`
  have hc : Q (X - (X.2.2 / O.2.2) • O) ≤ 0 := by
    have : (X - (X.2.2 / O.2.2) • O).2.2 = 0 := by
      simp only [Prod.snd_sub, Prod.smul_snd, smul_eq_mul]; field_simp; ring
    rw [Q_eq_norm, this, mul_zero]; nlinarith [sq_nonneg ‖(X - (X.2.2 / O.2.2) • O).2.1‖]
  have ha : Q (X - (X.1 / O.1) • O) ≤ 0 := by
    have : (X - (X.1 / O.1) • O).1 = 0 := by
      simp only [Prod.fst_sub, Prod.smul_fst, smul_eq_mul]; field_simp; ring
    rw [Q_eq_norm, this, zero_mul]; nlinarith [sq_nonneg ‖(X - (X.1 / O.1) • O).2.1‖]
  obtain ⟨hD, hsc⟩ := pushT_le hO _ hc
  obtain ⟨-, hsa⟩ := pushT_le hO _ ha
  have hnull : Q (X - pushT X O • O) = 0 := by
    have h1 := Q_push_mul (X := X) (O := O) (pushT X O)
    have h2 : Q O * pushT X O - Bf X O = -Real.sqrt (disc X O) := by
      rw [pushT, mul_div_cancel₀ _ hO.ne']; ring
    rw [h2, neg_sq, Real.sq_sqrt hD, sub_self] at h1
    exact (mul_eq_zero.1 h1).resolve_left hO.ne'
  refine ⟨⟨hnull.ge, ?_, ?_⟩, hnull⟩
  · simp only [Prod.fst_sub, Prod.smul_fst, smul_eq_mul]
    rw [le_div_iff₀ hOa] at hsa; linarith
  · simp only [Prod.snd_sub, Prod.smul_snd, smul_eq_mul]
    rw [le_div_iff₀ hOd] at hsc; linarith

end Push
end QOU.HyperbolicVolume
