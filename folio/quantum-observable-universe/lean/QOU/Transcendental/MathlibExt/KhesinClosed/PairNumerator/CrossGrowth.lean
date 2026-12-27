import QOU.Transcendental.MathlibExt.KhesinClosed.PairNumerator.AbsDet3LePrime

/-!
# The volume spanned by the difference of two curves and their velocities: `cross_growth`

One step towards `det_other`; see `PairNumerator.lean`.

Archimedean step: T2 cross_growth
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open QOU.FluidDynamics.KhesinHelicityR3
local infixl:74 " ⨯₃ " => crossProduct

/-- The cross product of `y` and `y'`, if `y` is close to `z + τ k` and `y'` to `k`. -/
theorem cross_growth {z k y y' : E3} {C τ : ℝ} (hC : 1 ≤ C) (hτ : |τ| ≤ 1)
    (h1 : ‖y - z - τ • k‖ ≤ C * τ ^ 2 * (‖z‖ + ‖k‖)) (h2 : ‖y' - k‖ ≤ C * |τ| * (‖z‖ + ‖k‖)) :
    ‖y ⨯₃ y'‖ ≤ 2 * (‖z‖ * ‖k‖) +
      8 * C ^ 2 * (|τ| * (‖z‖ + ‖k‖) * (‖z‖ + ‖k‖ * |τ|)) := by
  set e₁ := y - z - τ • k with he₁
  set e₂ := y' - k with he₂
  set d := ‖z‖
  set κ := ‖k‖
  have hd : 0 ≤ d := norm_nonneg _
  have hκ : 0 ≤ κ := norm_nonneg _
  have ht := abs_nonneg τ
  have e : y ⨯₃ y' = z ⨯₃ k + z ⨯₃ e₂ + τ • (k ⨯₃ e₂) + e₁ ⨯₃ y' := by
    have a1 : y = z + τ • k + e₁ := by rw [he₁]; abel
    have a2 : y' = k + e₂ := by rw [he₂]; abel
    have a3 : y ⨯₃ y' = (z + τ • k) ⨯₃ (k + e₂) + e₁ ⨯₃ y' := by
      conv_lhs => rw [a1]
      rw [map_add, LinearMap.add_apply, ← a2]
    rw [a3]
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, cross_self, smul_zero,
      add_zero]
    abel
  have m0 : |τ| * (d + κ) ≤ d + κ * |τ| := by nlinarith
  have h3 : ‖y'‖ ≤ κ + C * |τ| * (d + κ) := by
    calc ‖y'‖ = ‖k + e₂‖ := by rw [he₂]; congr 1; abel
      _ ≤ _ := (norm_add_le _ _).trans (by gcongr)
  have hτ2 : τ ^ 2 = |τ| * |τ| := by rw [← sq_abs, pow_two]
  have C1 : C ≤ C ^ 2 := by nlinarith
  have hP : 0 ≤ |τ| * (d + κ) := by positivity
  have b1 := norm_cross_le z k
  have b2 : ‖z ⨯₃ e₂‖ ≤ 2 * C ^ 2 * (|τ| * (d + κ) * d) := by
    calc _ ≤ 2 * (d * (C * |τ| * (d + κ))) := (norm_cross_le _ _).trans (by gcongr)
      _ = 2 * C * (|τ| * (d + κ) * d) := by ring
      _ ≤ _ := by gcongr
  have b3 : ‖τ • (k ⨯₃ e₂)‖ ≤ 2 * C ^ 2 * (|τ| * (d + κ) * (κ * |τ|)) := by
    rw [norm_smul, Real.norm_eq_abs]
    calc _ ≤ |τ| * (2 * (κ * (C * |τ| * (d + κ)))) := by
          gcongr; exact (norm_cross_le _ _).trans (by gcongr)
      _ = 2 * C * (|τ| * (d + κ) * (κ * |τ|)) := by ring
      _ ≤ _ := by gcongr
  have b4 : ‖e₁ ⨯₃ y'‖ ≤ 4 * C ^ 2 * (|τ| * (d + κ) * (d + κ * |τ|)) := by
    calc _ ≤ 2 * (C * τ ^ 2 * (d + κ) * (κ + C * |τ| * (d + κ))) :=
          (norm_cross_le _ _).trans (by gcongr)
      _ = 2 * C * (|τ| * (d + κ) * (κ * |τ| + C * |τ| * (|τ| * (d + κ)))) := by rw [hτ2]; ring
      _ ≤ 2 * C * (|τ| * (d + κ) * (C * (d + κ * |τ|) + C * 1 * (d + κ * |τ|))) := by
          have b5 : κ * |τ| ≤ C * (d + κ * |τ|) := by nlinarith [mul_nonneg hκ ht]
          gcongr
      _ = _ := by ring
  rw [e]
  refine (norm_add_le _ _).trans (le_trans (add_le_add ((norm_add_le _ _).trans
    (add_le_add ((norm_add_le _ _).trans (add_le_add b1 b2)) b3)) b4) ?_)
  have hC2 : 0 ≤ C ^ 2 * (|τ| * (d + κ) * (d + κ * |τ|)) := by positivity
  nlinarith

end MathlibExt.KhesinClosed
