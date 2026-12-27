import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.QuantumModular.FlipFactor

/-!
# Quantum modularity of the Eichler integral

For `γ ∈ Γ₀(N)` with `d > 0` and `c ≠ 0` the obstruction is `2 / M` times one ray integral of
`f(-d/c + t)`: the one on the side of `w = z + d/c` which meets the cut of `ℂ_γ`. The other ray
integral cancels, because the substitution `t ↦ -1/(c²t)` gives the two sides opposite signs.

Archimedean step: T2 HalfIntegralCuspForm.obstruction_eq
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **The obstruction** is one ray integral. -/
theorem HalfIntegralCuspForm.obstruction_eq {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (hc : γ.c ≠ 0)
    (hd : 0 < γ.d) {w : ℂ} (hw : 0 < w.im) {b : ℝ} (hb0 : 0 < b) (hb1 : b < π)
    (hb : if 0 < γ.c then w.arg < b else b < w.arg) :
    F.eichler (-(γ.d / γ.c) + w) - F.μ γ * ((γ.c : ℂ) * (-(γ.d / γ.c) + w) + γ.d) ^
      (-(2 - ((m : ℂ) + 1 / 2))) * F.eichler (moebius γ (-(γ.d / γ.c) + w)) =
      2 / medConst ((m : ℝ) - 3 / 2) *
        ray (F.at (-(γ.d / γ.c))) ((m : ℝ) - 3 / 2 + 1) ((m : ℝ) - 3 / 2) b w := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  have hM := medConst_ne m
  have hc' : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  have ha0 : 0 < w.arg := by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 hw.le) fun h0 => ?_
    exact hw.ne' (arg_eq_zero_iff.1 h0.symm).2
  have ha1 : w.arg < π := arg_lt_pi_iff.2 (.inr hw.ne')
  -- the two rays, one of them `b`
  obtain ⟨b₁, b₂, h1, h2, h3, h4, h5⟩ : ∃ b₁ b₂ : ℝ, 0 < b₁ ∧ b₁ < w.arg ∧ w.arg < b₂ ∧ b₂ < π ∧
      (if 0 < γ.c then b₂ = b else b₁ = b) := by
    split_ifs at hb with h
    · exact ⟨w.arg / 2, b, by linarith, by linarith, hb, hb1, by rw [if_pos h]⟩
    · exact ⟨b, (w.arg + π) / 2, hb0, hb, by linarith, by linarith, by rw [if_neg h]⟩
  set p : ℝ := (m : ℝ) - 3 / 2 with hp
  set L : ℝ := 2 * Real.log |(γ.c : ℝ)| with hL
  have hG := F.rayDecay_cusp hγ hc
  have hG' : RayDecay (F.at (γ.a / γ.c)) := by
    have ic : (γ⁻¹).c = -γ.c := MathlibExt.SLTwoEntries.inv_c γ
    have id : (γ⁻¹).d = γ.a := MathlibExt.SLTwoEntries.inv_d γ
    have h6 := F.rayDecay_cusp (γ := γ⁻¹) (by
      show (N : ℤ) ∣ (γ⁻¹).c; rw [ic]; exact hγ.neg_right) (by rw [ic]; simpa using hc)
    rw [ic, id] at h6
    convert h6 using 2
    push_cast; rw [div_neg, neg_neg]
  -- the image point
  set w' : ℂ := exp (invFlip L (log w)) with hw'
  have hfl : w' = -(1 / ((γ.c : ℂ) ^ 2 * w)) := by rw [hw', exp_flip hc, exp_log hw0]
  have hinvim : (invFlip L (log w)).im = π - w.arg := by simp [invFlip, log_im]; ring
  have hw'arg : w'.arg = π - w.arg := by
    rw [hw', ← log_im, log_exp, hinvim] <;> rw [hinvim] <;> linarith
  have hw'im : 0 < w'.im := by
    rw [hw', exp_im, hinvim]
    exact mul_pos (Real.exp_pos _) (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith))
  -- the two mean formulas
  have r1 := F.ray_add_ray_eq (x := -(γ.d / γ.c : ℝ)) (by
    rw [show ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = (-((γ.d : ℂ) / γ.c)) by push_cast; rfl]
    exact hG) hw h1 h2 h3 h4
  have r2 := F.ray_add_ray_eq (x := (γ.a / γ.c : ℝ)) (w := w') (by push_cast; exact hG') hw'im
    (b₁ := π - b₂) (b₂ := π - b₁) (by linarith) (by rw [hw'arg]; linarith)
    (by rw [hw'arg]; linarith) (by linarith)
  rw [show ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = (-((γ.d : ℂ) / γ.c)) by push_cast; rfl] at r1
  rw [show ((γ.a / γ.c : ℝ) : ℂ) = (γ.a / γ.c : ℂ) by push_cast; rfl] at r2
  -- the substitution on both rays
  have f1 := ray_flip (G := F.at (-(γ.d / γ.c))) (G' := F.at (γ.a / γ.c)) (p := p) (L := L)
    (C₀ := F.C₀ γ) (F.cusp_flip hγ hc) hw h1 (by linarith) (.inl ⟨rfl, h2⟩)
  have f2 := ray_flip (G := F.at (-(γ.d / γ.c))) (G' := F.at (γ.a / γ.c)) (p := p) (L := L)
    (C₀ := F.C₀ γ) (F.cusp_flip hγ hc) hw (by linarith) h4 (.inr ⟨rfl, h3⟩)
  have g1 := flip_factor γ.c m (.inl rfl) (log w)
  have g2 := flip_factor γ.c m (.inr rfl) (log w)
  rw [← hp, ← hL] at g1 g2
  -- the automorphy factor
  have e1 : (γ.c : ℂ) * (-(γ.d / γ.c) + w) + γ.d = γ.c * w := by field_simp; ring
  have e2 : (((γ.c : ℂ) * w) ^ (-(2 - ((m : ℂ) + 1 / 2)))) = cutPow γ.c (-p) * exp (p * log w) := by
    have h6 := intCast_mul_cpow hc (-p) (ζ := log w) (by rwa [log_im]) (by rwa [log_im])
    rw [exp_log hw0] at h6
    rw [show (-(2 - ((m : ℂ) + 1 / 2))) = -((-p : ℝ) : ℂ) by rw [hp]; push_cast; ring, h6]
    congr 2; push_cast; ring
  have em : moebius γ (-(γ.d / γ.c) + w) = γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * w) := by
    have h : (γ.a : ℂ) * γ.d - γ.b * γ.c = 1 := by exact_mod_cast det_eq γ
    have h' := hw0
    rw [moebius, e1]; field_simp; linear_combination -h
  rw [e1, e2, em, sub_eq_add_neg (γ.a / γ.c : ℂ), ← hfl, F.mu_eq_nu hγ hd]
  have hν : F.ν γ ≠ 0 := norm_pos_iff.1 (by rw [F.norm_nu hd]; exact one_pos)
  have hcp : cutPow γ.c ((m : ℝ) + 1 / 2) ≠ 0 := exp_ne_zero _
  rw [HalfIntegralCuspForm.C₀] at f1 f2
  set A := cutPow γ.c (-p) * exp (p * log w) with hA
  set R₁ := ray (F.at (-(γ.d / γ.c))) (p + 1) p b₁ w
  set R₂ := ray (F.at (-(γ.d / γ.c))) (p + 1) p b₂ w
  set R₁' := ray (F.at (γ.a / γ.c)) (p + 1) p (π - b₁) w'
  set R₂' := ray (F.at (γ.a / γ.c)) (p + 1) p (π - b₂) w'
  have k1 : F.ν γ * A * R₁' = (if 0 < γ.c then ((1 : ℝ) : ℂ) else -((1 : ℝ) : ℂ)) * R₁ := by
    refine mul_left_cancel₀ hcp ?_
    linear_combination A * f1 + R₁ * g1
  have k2 : F.ν γ * A * R₂' = (if 0 < γ.c then ((-1 : ℝ) : ℂ) else -((-1 : ℝ) : ℂ)) * R₂ := by
    refine mul_left_cancel₀ hcp ?_
    linear_combination A * f2 + R₂ * g2
  refine mul_left_cancel₀ hM ?_
  have hMM : medConst p * (2 / medConst p) = 2 := mul_div_cancel₀ _ hM
  split_ifs at h5 k1 k2 with h
  · rw [← h5]; push_cast at k1 k2
    linear_combination -r1 + F.ν γ * A * r2 - k1 - k2 - R₂ * hMM
  · rw [← h5]; push_cast at k1 k2
    linear_combination -r1 + F.ν γ * A * r2 - k1 - k2 - R₁ * hMM

end QOU.MassTheory.McSpiritRolenModularResurgence
