import QOU.Transcendental.MathlibExt.ScaledGroup.ScaledGroupLe

/-!
# A discrete group of units together with the powers of a homothety, step 6 of 8: `act_scalarUnit_zpow`

The overview is in `QOU.Transcendental.MathlibExt.ScaledGroup`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.act_scalarUnit_zpow`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {Γ : Type} [Group Γ] (f : Γ →* Aˣ)

namespace HomogeneousFunction

instance [Countable Γ] : Countable (scaledGroup f) :=
  have : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  (rangeFactorization_surjective (f := scaledHom f)).countable

theorem act_scalarUnit_zpow {r : ℝ} (hr : 0 < r) (k : ℤ) {y : Herm A} (hy : y ∈ cone A) :
    (action A).act (scalarUnit r hr ^ k) y = r ^ k • y := by
  have h₁ (n : ℕ) {y : Herm A} (hy : y ∈ cone A) :
      (action A).act (scalarUnit r hr ^ n) y = r ^ n • y := by
    induction n with
    | zero => rw [pow_zero, pow_zero, one_smul, (action A).one_act y hy]
    | succ n ih =>
      rw [pow_succ', (action A).mul_act _ _ _ hy, ih, act_scalarUnit, smul_smul, pow_succ']
  obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
  · rw [zpow_natCast, zpow_natCast, h₁ n hy]
  · rw [zpow_neg, zpow_neg, zpow_natCast, zpow_natCast]
    have hr' : 0 < (r ^ n)⁻¹ := inv_pos.2 (pow_pos hr n)
    have h₂ := h₁ n (smul_mem_cone hr' hy)
    rw [smul_smul, mul_inv_cancel₀ (pow_pos hr n).ne', one_smul] at h₂
    have h₃ := (action A).act_inv_act (scalarUnit r hr ^ n) (smul_mem_cone hr' hy)
    rwa [h₂] at h₃

end HomogeneousFunction

end MathlibExt.HermitianSquares
