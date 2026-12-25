import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.Defs

/-!
# `GaroufalidisWheelerStatePole`, step 4 of 5: `thetaPrime_S`

One archimedean step per module; the overview is in `GaroufalidisWheelerStatePole.lean`.

Archimedean step: T2 thetaPrime_S
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- `θ'/θ` under `τ ↦ −1/τ`. -/
theorem thetaPrime_S {z τ : ℂ} (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    thetaPrime (e z)⁻¹ (e τ) / jacobiTheta (e z)⁻¹ (e τ) =
      τ⁻¹ * (thetaPrime (e (z / τ))⁻¹ (e (-1 / τ)) / jacobiTheta (e (z / τ))⁻¹ (e (-1 / τ))) +
        z / τ - 1 / 2 + τ⁻¹ / 2 := by
  have h0 : τ ≠ 0 := by rintro rfl; simp at hτ
  have hpi : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  have ei : ∀ x, (e x)⁻¹ = e (-x) := fun x => by unfold e; rw [← exp_neg]; congr 1; ring
  have term : ∀ x τ : ℂ, ∀ k : ℤ, jacobiThetaTerm (e x) (e τ) k =
      jacobiTheta₂_term k (x + τ / 2 + 1 / 2) τ := by
    intro x τ k
    have htri : (tri k : ℂ) * 2 = k * (k + 1) := by
      have h2 : ((2 * tri k : ℤ) : ℂ) = ((k * (k + 1) : ℤ) : ℂ) := by rw [two_mul_tri k]
      push_cast at h2; linear_combination h2
    unfold jacobiThetaTerm jacobiTheta₂_term e
    rw [← exp_pi_mul_I, ← exp_int_mul, ← exp_int_mul, ← exp_int_mul, ← exp_add, ← exp_add]
    congr 1
    linear_combination (Real.pi * I * τ) * htri
  have t1 : ∀ x τ : ℂ, jacobiTheta (e x) (e τ) = jacobiTheta₂ (x + τ / 2 + 1 / 2) τ := fun x τ =>
    tsum_congr fun k => term x τ k
  have t2 : ∀ x τ : ℂ, thetaPrime (e x) (e τ) =
      (2 * Real.pi * I)⁻¹ * jacobiTheta₂' (x + τ / 2 + 1 / 2) τ := fun x τ => by
    unfold thetaPrime jacobiTheta₂' jacobiTheta₂'_term
    rw [← tsum_mul_left]
    exact tsum_congr fun k => by rw [term]; field_simp
  have hne := theta_ne_zero hτ hz
  have s1 : -z + τ / 2 + 1 / 2 = (-z + (τ - 1) / 2) + 1 := by ring
  have s2 : -(z / τ) + -1 / τ / 2 + 1 / 2 = (-z + (τ - 1) / 2) / τ := by field_simp; ring
  rw [ei, t1, s1, jacobiTheta₂_add_left, jacobiTheta₂_functional_equation] at hne
  rw [ei, ei, t1, t1, t2, t2, s1, s2, jacobiTheta₂_add_left, jacobiTheta₂'_add_left,
    jacobiTheta₂_functional_equation, jacobiTheta₂'_functional_equation]
  have n1 := right_ne_zero_of_mul hne
  have n2 := left_ne_zero_of_mul hne
  have n3 := left_ne_zero_of_mul n2
  have n4 := right_ne_zero_of_mul n2
  generalize jacobiTheta₂ ((-z + (τ - 1) / 2) / τ) (-1 / τ) = T at n1 ⊢
  generalize jacobiTheta₂' ((-z + (τ - 1) / 2) / τ) (-1 / τ) = T'
  generalize 1 / (-I * τ) ^ (1 / 2 : ℂ) = r at n3 ⊢
  generalize cexp (-Real.pi * I * (-z + (τ - 1) / 2) ^ 2 / τ) = E at n4 ⊢
  field_simp
  ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
