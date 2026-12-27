import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.ClosedCurveEllipse

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `line_crossing`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 line_crossing
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The one crossing of the ellipse with a straight line, in the direction `N`. The numbers `s`,
`t`, `c` solve `τ v = r (cos p + sin q) + c N`. -/
lemma line_crossing {p q v N : E3} (hD : det3 p q v ≠ 0) (hB : det3 N v p ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, ∃ e > 0, ∃ m : ℝ, ∀ r > 0,
      (∀ s' ∈ Icc (0 : ℝ) 1, ∀ τ c : ℝ, 0 ≤ c →
        (τ • v = r • (cos (2 * π * s') • p + sin (2 * π * s') • q) + c • N ↔
          s' = s ∧ τ = r * m ∧ c = r * e)) ∧
      SignType.sign (N ⬝ᵥ (v ⨯₃ ((2 * π * r) • (-sin (2 * π * s) • p + cos (2 * π * s) • q)))) =
        SignType.sign (det3 p q v) := by
  obtain ⟨D, hDe⟩ : ∃ D, D = det3 p q v := ⟨_, rfl⟩
  obtain ⟨A, hAe⟩ : ∃ A, A = det3 N q v := ⟨_, rfl⟩
  obtain ⟨B, hBe⟩ : ∃ B, B = det3 N v p := ⟨_, rfl⟩
  obtain ⟨K, hKe⟩ : ∃ K, K = det3 N p q := ⟨_, rfl⟩
  have hN := det3_smul_eq p q v N
  rw [← hDe, ← hAe, ← hBe, ← hKe] at hN
  rw [← hDe] at hD ⊢
  rw [← hBe] at hB
  have hAB : 0 < A ^ 2 + B ^ 2 := by positivity
  let ρ := √(A ^ 2 + B ^ 2)
  have hρ : 0 < ρ := sqrt_pos.2 hAB
  have hρ2 : ρ ^ 2 = A ^ 2 + B ^ 2 := sq_sqrt hAB.le
  let e := |D| / ρ
  have he : 0 < e := div_pos (abs_pos.2 hD) hρ
  have he2 : e ^ 2 * (A ^ 2 + B ^ 2) = D ^ 2 := by
    rw [← hρ2, div_pow, sq_abs]; field_simp
  obtain ⟨s, hs, hsc, hss, huni⟩ := exists_unique_angle (x := -(e * A / D)) (y := -(e * B / D))
    (by field_simp; linarith) (by
      rw [neg_ne_zero]; exact div_ne_zero (mul_ne_zero he.ne' hB) hD)
  refine ⟨s, hs, e, he, e * K / D, fun r hr => ⟨fun s' hs' τ c hc => ⟨fun h => ?_, ?_⟩, ?_⟩⟩
  · -- the coordinates of the equation
    have h1 : ∀ i, τ * v i = r * (cos (2 * π * s') * p i + sin (2 * π * s') * q i) + c * N i :=
      fun i => by simpa [mul_add] using congrFun h i
    have e1 : r * cos (2 * π * s') * D = -(c * A) := by
      rw [hDe, hAe, det3_expand, det3_expand]
      linear_combination (-(q 1 * v 2 - q 2 * v 1)) * h1 0 - (q 2 * v 0 - q 0 * v 2) * h1 1 -
        (q 0 * v 1 - q 1 * v 0) * h1 2
    have e2 : r * sin (2 * π * s') * D = -(c * B) := by
      rw [hDe, hBe, det3_expand, det3_expand]
      linear_combination (-(v 1 * p 2 - v 2 * p 1)) * h1 0 - (v 2 * p 0 - v 0 * p 2) * h1 1 -
        (v 0 * p 1 - v 1 * p 0) * h1 2
    have e3 : τ * D = c * K := by
      rw [hDe, hKe, det3_expand, det3_expand]
      linear_combination (p 1 * q 2 - p 2 * q 1) * h1 0 + (p 2 * q 0 - p 0 * q 2) * h1 1 +
        (p 0 * q 1 - p 1 * q 0) * h1 2
    have e4 : c = r * e := by
      have h2 : c ^ 2 * (A ^ 2 + B ^ 2) = (r * e) ^ 2 * (A ^ 2 + B ^ 2) := by
        have h3 := cos_sq_add_sin_sq (2 * π * s')
        rw [mul_pow, mul_assoc, he2]
        linear_combination (-(c * A) + r * cos (2 * π * s') * D) * (-e1) +
          (-(c * B) + r * sin (2 * π * s') * D) * (-e2) + r ^ 2 * D ^ 2 * h3
      exact (pow_left_inj₀ hc (mul_pos hr he).le two_ne_zero).1 (mul_right_cancel₀ hAB.ne' h2)
    rw [e4] at e1 e2 e3
    refine ⟨huni s' hs' ?_ ?_, ?_, e4⟩
    · rw [← neg_div, eq_div_iff hD]
      exact mul_left_cancel₀ hr.ne' (by linear_combination e1)
    · rw [← neg_div, eq_div_iff hD]
      exact mul_left_cancel₀ hr.ne' (by linear_combination e2)
    · rw [← mul_div_assoc, eq_div_iff hD]
      linear_combination e3
  · rintro ⟨rfl, rfl, rfl⟩
    rw [hsc, hss]
    refine smul_right_injective _ hD ?_
    change D • _ = D • _
    rw [smul_add, smul_comm D (r * e) N, hN]
    ext i
    simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    field_simp
    ring
  · have h1 : N ⬝ᵥ (v ⨯₃ ((2 * π * r) • (-sin (2 * π * s) • p + cos (2 * π * s) • q))) =
        2 * π * r * (-sin (2 * π * s) * B - cos (2 * π * s) * A) := by
      rw [hBe, hAe, det3_expand, det3_expand]
      simp [cross_apply, dotProduct, Fin.sum_univ_three]
      ring
    have h2 : 2 * π * r * (-sin (2 * π * s) * B - cos (2 * π * s) * A) =
        (2 * π * r * e * (A ^ 2 + B ^ 2) / D ^ 2) * D := by
      rw [hsc, hss]; field_simp; ring
    have h3 : 0 < 2 * π * r * e * (A ^ 2 + B ^ 2) / D ^ 2 := by positivity
    rw [h1, h2, sign_mul, sign_pos h3, one_mul]

end MathlibExt.KhesinClosed
