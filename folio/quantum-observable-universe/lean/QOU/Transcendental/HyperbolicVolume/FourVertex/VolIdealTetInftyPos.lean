import QOU.Transcendental.HyperbolicVolume.FourVertex.CrossSubSelf
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `vol_idealTet_infty_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `vol_idealTet_infty_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- **The tetrahedron `∞, u₁, u₂, u₃`, positively oriented, has volume `D(z)`**, where
`z = (u₃ − u₁)/(u₂ − u₁)`. -/
theorem vol_idealTet_infty_pos {u1 u2 u3 : ℂ} (hκ : 0 < cross (u2 - u1) (u3 - u1)) :
    H3.vol (idealTet ![none, some u1, some u2, some u3])
      = ENNReal.ofReal (blochD ((u3 - u1) / (u2 - u1))) := by
  set o := circumcenter u1 u2 u3
  set R := ‖u1 - o‖ with hRdef
  obtain ⟨hR2, hR3⟩ := norm_sub_circumcenter hκ.ne'
  have hu21 : u2 ≠ u1 := fun h => by rw [h, sub_self, cross_eq] at hκ; simp at hκ
  have hu31 : u3 ≠ u1 := fun h => by rw [h, sub_self, cross_sub_self] at hκ; exact lt_irrefl _ hκ
  have hRpos : 0 < R := by
    rcases (norm_nonneg (u1 - o)).lt_or_eq with h | h
    · exact h
    · exfalso
      have h1 : u1 = o := sub_eq_zero.1 (norm_eq_zero.1 h.symm)
      have h2 : u2 = o := sub_eq_zero.1 (norm_eq_zero.1 (hR2.trans h.symm))
      exact hu21 (h2.trans h1.symm)
  have hpol : ∀ u : ℂ, ‖u - o‖ = R → (R : ℂ) * exp ((arg (u - o) : ℂ) * I) = u - o := by
    intro u hu; rw [← hu]; exact norm_mul_exp_arg_mul_I _
  obtain ⟨δ2, h20, h22, he2⟩ := exists_angle_mod (arg (u1 - o)) (arg (u2 - o))
  obtain ⟨δ3, h30, h32, he3⟩ := exists_angle_mod (arg (u1 - o)) (arg (u3 - o))
  set ψ1 := arg (u1 - o)
  have hv1 : o + (R : ℂ) * exp ((ψ1 : ℂ) * I) = u1 := by rw [hpol u1 rfl]; ring
  have hv2 : o + (R : ℂ) * exp (((ψ1 + δ2 : ℝ) : ℂ) * I) = u2 := by rw [he2, hpol u2 hR2]; ring
  have hv3 : o + (R : ℂ) * exp (((ψ1 + δ3 : ℝ) : ℂ) * I) = u3 := by rw [he3, hpol u3 hR3]; ring
  have hδ2 : 0 < δ2 := by
    rcases h20.lt_or_eq with h | h
    · exact h
    · exfalso; apply hu21; rw [← hv2, ← hv1, ← h, add_zero]
  have hδ3 : 0 < δ3 := by
    rcases h30.lt_or_eq with h | h
    · exact h
    · exfalso; apply hu31; rw [← hv3, ← hv1, ← h, add_zero]
  have hκ' : cross (u2 - u1) (u3 - u1) =
      R ^ 2 * (4 * Real.sin (δ2 / 2) * Real.sin ((δ3 - δ2) / 2) * Real.sin (δ2 / 2 + (δ3 - δ2) / 2)) := by
    rw [cross_edge o u1 u2 u3, ← sin_add_sin_sub_sin]
    rw [show u1 - o = (R : ℂ) * exp ((ψ1 : ℂ) * I) by rw [← hv1]; ring,
      show u2 - o = (R : ℂ) * exp (((ψ1 + δ2 : ℝ) : ℂ) * I) by rw [← hv2]; ring,
      show u3 - o = (R : ℂ) * exp (((ψ1 + δ3 : ℝ) : ℂ) * I) by rw [← hv3]; ring,
      cross_exp, cross_exp, cross_exp]
    rw [show ψ1 + δ3 - (ψ1 + δ2) = 2 * ((δ3 - δ2) / 2) by ring,
      show ψ1 + δ3 - ψ1 = 2 * (δ2 / 2) + 2 * ((δ3 - δ2) / 2) by ring,
      show ψ1 + δ2 - ψ1 = 2 * (δ2 / 2) by ring]
    ring
  have hs2 : 0 < Real.sin (δ2 / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hs3 : 0 < Real.sin (δ2 / 2 + (δ3 - δ2) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have h23 : δ2 < δ3 := by
    by_contra hc; push_neg at hc
    have : Real.sin ((δ3 - δ2) / 2) ≤ 0 := by
      have := Real.sin_nonneg_of_nonneg_of_le_pi (x := -((δ3 - δ2) / 2)) (by linarith) (by linarith)
      rw [Real.sin_neg] at this; linarith
    have : cross (u2 - u1) (u3 - u1) ≤ 0 := by
      rw [hκ']
      have : 0 ≤ R ^ 2 * (4 * Real.sin (δ2 / 2) * Real.sin (δ2 / 2 + (δ3 - δ2) / 2)) := by positivity
      nlinarith
    linarith
  have hT := idealTet_infty_eq (o := o) (R := R) rfl hR2 hR3 hκ
  have hM := vol_idealTetrahedron_eq_blochD (o := o) (R := R) (ψ1 := ψ1) (ψ2 := ψ1 + δ2)
    (ψ3 := ψ1 + δ3) hRpos (by linarith) (by linarith) (by linarith)
  rw [idealTetrahedron, hv1, hv2, hv3] at hM
  rw [hT, hM, shape]

end QOU.HyperbolicVolume
