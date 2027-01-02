import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.ThSubTwo

/-!
# The relation under the generators of `Γ₀(5)`: `th_ell`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `th_ell`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The nullvalues at the image under an elliptic element which fixes `(-2 + i) / 5`. -/
theorem th_ell {τ : ℂ} (h : 0 < τ.im) : ∃ w : ℂ, w ^ 2 = -I * (5 * τ + 2) ∧
    th3 ((-2 * τ - 1) / (5 * τ + 2)) = w * th3 τ ∧
    th4 ((-2 * τ - 1) / (5 * τ + 2)) = w * (I * th2 τ) ∧
    th2 ((-2 * τ - 1) / (5 * τ + 2)) = w * -(I * th4 τ) := by
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have h5 : 5 * τ + 2 ≠ 0 := by simpa using lin_ne h (by norm_num : (5 : ℝ) ≠ 0) 2
  have h2 : 2 * τ + 1 ≠ 0 := by simpa using lin_ne h two_ne_zero 1
  have e2 : -1 / τ - 2 = -(2 * τ + 1) / τ := by field_simp; ring
  have e3 : -1 / (-1 / τ - 2) + 2 = (5 * τ + 2) / (2 * τ + 1) := by rw [e2]; field_simp; ring
  have n2 : -1 / τ - 2 ≠ 0 := by rw [e2]; exact div_ne_zero (neg_ne_zero.2 h2) h0
  have n3 : -1 / (-1 / τ - 2) + 2 ≠ 0 := by rw [e3]; exact div_ne_zero h5 h2
  obtain ⟨a, ha, a1, a2, a3⟩ := th_inv h0
  obtain ⟨b, hb, b1, b2, b3⟩ := th_inv n2
  obtain ⟨c, hc, c1, c2, c3⟩ := th_inv n3
  have e4 : (-2 * τ - 1) / (5 * τ + 2) = -1 / (-1 / (-1 / τ - 2) + 2) := by
    rw [e3]; field_simp; ring
  obtain ⟨s1, s2, s3⟩ := th_sub_two (-1 / τ)
  obtain ⟨t1, t2, t3⟩ := th_add_two (-1 / (-1 / τ - 2))
  refine ⟨c * b * a, ?_, ?_, ?_, ?_⟩
  · rw [mul_pow, mul_pow, ha, hb, hc, e3, e2]
    have e5 : (5 * τ + 2) / (2 * τ + 1) * (-(2 * τ + 1) / τ) * τ = -(5 * τ + 2) := by
      generalize 2 * τ + 1 = u at h2; field_simp
    linear_combination (-I) ^ 3 * e5 + I * (5 * τ + 2) * I_sq
  · rw [e4, c1, t2, b1, s2, a1]; ring
  · rw [e4, c2, t1, b3, s3, a2]; ring
  · rw [e4, c3, t3, b2, s1, a3]; ring

end

end MathlibExt.BringSchottkyZeros
