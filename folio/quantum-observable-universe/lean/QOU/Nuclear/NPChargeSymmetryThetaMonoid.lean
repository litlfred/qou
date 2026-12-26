import Mathlib.Algebra.Group.Defs

/-!
# Charge symmetry Θ = Δ·G in any monoid

The structural half of `NPChargeSymmetryTheta`: every statement about
`Θ = s0 s1 s0 G` follows from the braid relation, the two-sided inverses, and how
`G` acts on the generators, the pivot `K` and the weight projections `P μ`. No
ring and no coordinates: the explicit `8 × 8` realisation on `V^{⊗3}` is one
instance (`NPChargeSymmetryTheta`). No measured value.
-/

namespace QOU.Nuclear.NPChargeSymmetryThetaMonoid

variable {M : Type*} [Monoid M]

section Inverse
variable (s0 s1 s0i s1i G : M)

/-- `Θ Θ⁻¹ = 1` with `Θ = s0 s1 s0 G`, `Θ⁻¹ = G s0⁻¹ s1⁻¹ s0⁻¹`. -/
theorem theta_mul_inv (h0 : s0 * s0i = 1) (h1 : s1 * s1i = 1) (hG : G * G = 1) :
    (s0 * s1 * s0 * G) * (G * s0i * s1i * s0i) = 1 := by
  simp only [mul_assoc]
  rw [← mul_assoc G G, hG, one_mul, ← mul_assoc s0 s0i, h0, one_mul,
    ← mul_assoc s1 s1i, h1, one_mul, h0]

theorem theta_inv_mul (h0 : s0i * s0 = 1) (h1 : s1i * s1 = 1) (hG : G * G = 1) :
    (G * s0i * s1i * s0i) * (s0 * s1 * s0 * G) = 1 := by
  simp only [mul_assoc]
  rw [← mul_assoc s0i s0, h0, one_mul, ← mul_assoc s1i s1, h1, one_mul,
    ← mul_assoc s0i s0, h0, one_mul, hG]

end Inverse

section Commute
variable (s0 s1 G : M)

/-- **Θ commutes with `s0`.** -/
theorem theta_s0 (hb : s0 * s1 * s0 = s1 * s0 * s1) (hG0 : G * s0 = s1 * G) :
    (s0 * s1 * s0 * G) * s0 = s0 * (s0 * s1 * s0 * G) :=
  calc s0 * s1 * s0 * G * s0
      = s0 * s1 * s0 * s1 * G := by rw [mul_assoc _ G, hG0, ← mul_assoc]
    _ = s0 * (s1 * s0 * s1) * G := by simp only [mul_assoc]
    _ = s0 * (s0 * s1 * s0 * G) := by rw [← hb]; simp only [mul_assoc]

/-- **Θ commutes with `s1`.** -/
theorem theta_s1 (hb : s0 * s1 * s0 = s1 * s0 * s1) (hG1 : G * s1 = s0 * G) :
    (s0 * s1 * s0 * G) * s1 = s1 * (s0 * s1 * s0 * G) :=
  calc s0 * s1 * s0 * G * s1
      = s0 * s1 * s0 * s0 * G := by rw [mul_assoc _ G, hG1, ← mul_assoc]
    _ = (s1 * s0 * s1) * s0 * G := by rw [hb]
    _ = s1 * (s0 * s1 * s0 * G) := by simp only [mul_assoc]

end Commute

section Twist
variable (s0 s1 G X Y : M)

/-- If both generators commute with `Y` and `G X = Y G`, then `Θ X = Y Θ`. Used for the
weight projections (`X = P μ`, `Y = P (-μ)`) and the pivot (`X = K`, `Y = K⁻¹`). -/
theorem theta_twist (hGX : G * X = Y * G) (h0 : s0 * Y = Y * s0) (h1 : s1 * Y = Y * s1) :
    (s0 * s1 * s0 * G) * X = Y * (s0 * s1 * s0 * G) := by
  simp only [mul_assoc]
  rw [hGX, ← mul_assoc s0 Y, h0, mul_assoc, ← mul_assoc s1 Y, h1, mul_assoc,
    ← mul_assoc s0 Y, h0]
  simp only [mul_assoc]

/-- Conjugation form: `Θ X Θ⁻¹ = Y` once `Θ Θ⁻¹ = 1`. -/
theorem theta_twist_conj (Θi : M) (hGX : G * X = Y * G) (h0 : s0 * Y = Y * s0)
    (h1 : s1 * Y = Y * s1) (hΘ : (s0 * s1 * s0 * G) * Θi = 1) :
    (s0 * s1 * s0 * G) * X * Θi = Y := by
  rw [theta_twist s0 s1 G X Y hGX h0 h1, mul_assoc, hΘ, mul_one]

end Twist
end QOU.Nuclear.NPChargeSymmetryThetaMonoid
