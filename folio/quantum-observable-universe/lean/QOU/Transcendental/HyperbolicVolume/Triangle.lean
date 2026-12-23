import QOU.Transcendental.HyperbolicVolume.Edges
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.ClausenNonneg

set_option autoImplicit false

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- The closed triangle `(v₁, v₂, v₃)`, positively oriented. -/
def triangle (v1 v2 v3 : ℂ) : Set ℂ :=
  {w | 0 ≤ cross (v2 - v1) (w - v1) ∧ 0 ≤ cross (v3 - v2) (w - v2) ∧ 0 ≤ cross (v1 - v3) (w - v3)}

/-- The open triangle. -/
def openTriangle (v1 v2 v3 : ℂ) : Set ℂ :=
  {w | 0 < cross (v2 - v1) (w - v1) ∧ 0 < cross (v3 - v2) (w - v2) ∧ 0 < cross (v1 - v3) (w - v3)}

/-- Barycentric coordinates: `e₂₃ (v₁ − o) + e₃₁ (v₂ − o) + e₁₂ (v₃ − o) = (e₁₂ + e₂₃ + e₃₁)(w − o)`. -/
theorem barycentric (o v1 v2 v3 w : ℂ) :
    (cross (v3 - v2) (w - v2) : ℂ) * (v1 - o) + (cross (v1 - v3) (w - v3) : ℂ) * (v2 - o)
        + (cross (v2 - v1) (w - v1) : ℂ) * (v3 - o)
      = ((cross (v2 - v1) (w - v1) + cross (v3 - v2) (w - v2) + cross (v1 - v3) (w - v3) : ℝ) : ℂ)
        * (w - o) := by
  apply Complex.ext <;> simp [cross_eq] <;> ring

theorem cross_sum (v1 v2 v3 w : ℂ) :
    cross (v2 - v1) (w - v1) + cross (v3 - v2) (w - v2) + cross (v1 - v3) (w - v3)
      = cross (v2 - v1) (v3 - v1) := by
  simp only [cross_eq, sub_re, sub_im]; ring

/-- A positively oriented triangle with vertices in a closed disc lies in that disc. -/
theorem triangle_subset_closedBall {o v1 v2 v3 : ℂ} {R : ℝ} (hA : 0 < cross (v2 - v1) (v3 - v1))
    (h1 : ‖v1 - o‖ ≤ R) (h2 : ‖v2 - o‖ ≤ R) (h3 : ‖v3 - o‖ ≤ R) :
    triangle v1 v2 v3 ⊆ Metric.closedBall o R := by
  intro w ⟨a, b, c⟩
  rw [Metric.mem_closedBall, dist_eq_norm]
  have hb := barycentric o v1 v2 v3 w
  rw [cross_sum] at hb
  set A := cross (v2 - v1) (v3 - v1)
  have hA' : (A : ℂ) ≠ 0 := by exact_mod_cast hA.ne'
  have hw : w - o = (A : ℂ)⁻¹ * ((cross (v3 - v2) (w - v2) : ℂ) * (v1 - o)
      + (cross (v1 - v3) (w - v3) : ℂ) * (v2 - o) + (cross (v2 - v1) (w - v1) : ℂ) * (v3 - o)) := by
    rw [hb, ← mul_assoc, inv_mul_cancel₀ hA', one_mul]
  have hs : cross (v3 - v2) (w - v2) + cross (v1 - v3) (w - v3) + cross (v2 - v1) (w - v1) = A := by
    have := cross_sum v1 v2 v3 w; linarith
  rw [hw, norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hA]
  have hn : ‖(cross (v3 - v2) (w - v2) : ℂ) * (v1 - o)
      + (cross (v1 - v3) (w - v3) : ℂ) * (v2 - o) + (cross (v2 - v1) (w - v1) : ℂ) * (v3 - o)‖
      ≤ A * R := by
    refine (norm_add₃_le).trans ?_
    simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg a, abs_of_nonneg b,
      abs_of_nonneg c]
    calc _ ≤ cross (v3 - v2) (w - v2) * R + cross (v1 - v3) (w - v3) * R
          + cross (v2 - v1) (w - v1) * R := by gcongr
      _ = A * R := by rw [← hs]; ring
  calc A⁻¹ * _ ≤ A⁻¹ * (A * R) := by gcongr
    _ = R := by field_simp

theorem Cl_2_nonneg {x : ℝ} (h0 : 0 < x) (hx : x ≤ π) : 0 ≤ ClausenFunctionMathlibFiller.Cl_2 x := by
  rw [← QOU.Knot.clausen_eq_series ⟨h0, by linarith [Real.pi_pos]⟩]
  exact QOU.Knot.WhiteheadSaddle.clausen_nonneg h0.le hx

/-- **One edge.** The positive fan minus the negative fan of an arc `2θ ∈ (0, 2π)` contributes
`Л(θ) = Cl₂(2θ)/2`, in every case: acute (`θ < π/2`), right, and obtuse (`Л(π − θ) = −Л(θ)`). -/
theorem edge_contribution {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hπ : θ < π) :
    (∫⁻ w in posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w) ≠ ⊤ ∧
    (∫⁻ w in negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w) ≠ ⊤ ∧
    (∫⁻ w in posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w).toReal
      - (∫⁻ w in negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w).toReal
      = ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2 := by
  rw [lintegral_posFan hR h0 hπ, lintegral_negFan hR h0 hπ]
  refine ⟨by split_ifs <;> simp, by split_ifs <;> simp, ?_⟩
  rcases lt_trichotomy θ (π / 2) with h | h | h
  · rw [if_pos h, if_neg (by linarith), ENNReal.toReal_ofReal
      (div_nonneg (Cl_2_nonneg (by linarith) (by linarith)) (by norm_num))]
    simp
  · rw [if_neg (by linarith), if_neg (by linarith), h, show 2 * (π / 2) = π by ring,
      ClausenFunctionMathlibFiller.Cl_2_pi]
    simp
  · rw [if_neg (by linarith), if_pos h, ENNReal.toReal_ofReal
      (div_nonneg (Cl_2_nonneg (by linarith) (by linarith)) (by norm_num))]
    rw [show 2 * (π - θ) = 2 * π - 2 * θ by ring, QOU.Knot.Cl_2_two_pi_sub]
    simp; ring

/-- The sign identity, with any value in place of `1`. -/
theorem fan_sign_identity' {M : Type*} [AddCommMonoid M] (x : M) {s1 s2 s3 K12 K23 K31 : ℝ}
    (hrel : K23 * s1 + K31 * s2 + K12 * s3 = 0) (harea : 0 < K12 + K23 + K31)
    (h1 : s1 ≠ 0) (h2 : s2 ≠ 0) (h3 : s3 ≠ 0)
    (g12 : s2 - s1 + K12 ≠ 0) (g23 : s3 - s2 + K23 ≠ 0) (g31 : s1 - s3 + K31 ≠ 0) :
    (if 0 < s2 - s1 + K12 ∧ 0 < s3 - s2 + K23 ∧ 0 < s1 - s3 + K31 then x else 0)
      + ((if s1 < 0 ∧ 0 < s2 ∧ s2 - s1 + K12 < 0 then x else 0)
        + (if s2 < 0 ∧ 0 < s3 ∧ s3 - s2 + K23 < 0 then x else 0)
        + (if s3 < 0 ∧ 0 < s1 ∧ s1 - s3 + K31 < 0 then x else 0))
    = (if 0 < s1 ∧ s2 < 0 ∧ 0 < s2 - s1 + K12 then x else 0)
      + (if 0 < s2 ∧ s3 < 0 ∧ 0 < s3 - s2 + K23 then x else 0)
      + (if 0 < s3 ∧ s1 < 0 ∧ 0 < s1 - s3 + K31 then x else 0) := by
  have h := congrArg (fun n : ℕ => n • x) (fan_sign_identity hrel harea h1 h2 h3 g12 g23 g31)
  simpa only [add_smul, ite_smul, one_smul, zero_smul] using h

/-- `sin x + sin y − sin(x + y) = 4 sin(x/2) sin(y/2) sin((x+y)/2)`. -/
theorem sin_add_sin_sub_sin (p q : ℝ) :
    Real.sin (2 * p) + Real.sin (2 * q) - Real.sin (2 * p + 2 * q)
      = 4 * Real.sin p * Real.sin q * Real.sin (p + q) := by
  rw [show 2 * p + 2 * q = 2 * (p + q) by ring, Real.sin_two_mul, Real.sin_two_mul,
    Real.sin_two_mul, Real.sin_add, Real.cos_add]
  linear_combination (-2 * Real.cos q * Real.sin q) * Real.sin_sq_add_cos_sq p
    + (-2 * Real.cos p * Real.sin p) * Real.sin_sq_add_cos_sq q

theorem measurableSet_openTriangle (v1 v2 v3 : ℂ) : MeasurableSet (openTriangle v1 v2 v3) :=
  (measurableSet_lt_cross _ _ 0).inter ((measurableSet_lt_cross _ _ 0).inter
    (measurableSet_lt_cross _ _ 0))

theorem measurable_heightDensity (o : ℂ) (R : ℝ) : Measurable (heightDensity o R) := by
  unfold heightDensity; fun_prop

theorem exp_add_two_pi (x : ℝ) : exp (((x + 2 * π : ℝ) : ℂ) * I) = exp ((x : ℂ) * I) := by
  have : (((x + 2 * π : ℝ)) : ℂ) * I = (x : ℂ) * I + 2 * π * I := by push_cast; ring
  rw [this, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]

end QOU.HyperbolicVolume
