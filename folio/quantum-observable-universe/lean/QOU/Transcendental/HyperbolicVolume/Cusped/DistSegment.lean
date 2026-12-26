import QOU.Transcendental.HyperbolicVolume.Cusped.Horofunction
import QOU.Transcendental.HyperbolicVolume.Cusped.CoshDist
import QOU.Transcendental.HyperbolicVolume.Straightening.QHyp

/-!
# Balls of hyperbolic space are convex

A nonnegative combination of the vectors of two points `y`, `y'` of `H³` is a positive multiple of the vector of a
point `p`, and `p` is at most as far from any point `x` as the farther of `y` and `y'`.

**Why.** Let `Z = A y + B y'` in unit vectors. Then `⟨Z, Z⟩ = A² + B² + 2 A B cosh d(y, y') ≥ (A + B)²`, and
`⟨Z, x⟩ = A cosh d(y, x) + B cosh d(y', x)`.

Archimedean step: T3 exists_dist_le_of_segment
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Balls are convex.** -/
theorem exists_dist_le_of_segment {y y' x : H3} {D r c : ℝ} (hy : dist y x ≤ D) (hy' : dist y' x ≤ D) (hr : 0 ≤ r)
    (hc : 0 ≤ c) (hrc : 0 < r + c) :
    ∃ p : H3, ∃ k : ℝ, 0 < k ∧ liftH p = k • (r • liftH y + c • liftH y') ∧ dist p x ≤ D := by
  have h1 := y.pos
  have h2 := y'.pos
  have hl : ∀ y : H3, liftH y = y.t • hypVec y := fun y => by
    rw [hypVec, smul_smul, mul_inv_cancel₀ y.pos.ne', one_smul]
  set A := r * y.t with hA
  set B := c * y'.t with hB
  have hA0 : 0 ≤ A := mul_nonneg hr h1.le
  have hB0 : 0 ≤ B := mul_nonneg hc h2.le
  have hAB : 0 < A + B := by
    rcases hr.eq_or_lt with h | h
    · have : 0 < c := by linarith
      exact add_pos_of_nonneg_of_pos hA0 (mul_pos this h2)
    · exact add_pos_of_pos_of_nonneg (mul_pos h h1) hB0
  set Z := A • hypVec y + B • hypVec y' with hZ
  have hZe : r • liftH y + c • liftH y' = Z := by
    rw [hl y, hl y', smul_smul, smul_smul]
  have hQ : (A + B) ^ 2 ≤ Q Z := by
    rw [Q_add, Q_smul, Q_smul, Q_hyp, Q_hyp, Bf_smul, Bf_hypVec]
    nlinarith [mul_nonneg hA0 hB0, Real.one_le_cosh (dist y y')]
  have hQ0 : 0 < Q Z := lt_of_lt_of_le (pow_pos hAB 2) hQ
  have hcau : Causal Z := ((causal_hyp y).smul hA0).add ((causal_hyp y').smul hB0)
  have hD : 0 ≤ D := dist_nonneg.trans hy
  refine ⟨rayPt Z hcau hQ0, (Z.2.2)⁻¹, inv_pos.2 (pos_of_Q_pos hcau hQ0).2, by rw [hZe, liftH_rayPt], ?_⟩
  rw [← abs_of_nonneg hD, ← abs_of_nonneg (dist_nonneg (x := rayPt Z hcau hQ0) (y := x)), ← Real.cosh_le_cosh,
    ← Bf_hypVec, hypVec_rayPt, Bf_smul_left, ← div_eq_inv_mul, div_le_iff₀ (Real.sqrt_pos.2 hQ0)]
  have h3 : A + B ≤ Real.sqrt (Q Z) := Real.le_sqrt_of_sq_le hQ
  have m : ∀ {a : ℝ}, 0 ≤ a → a ≤ D → Real.cosh a ≤ Real.cosh D := fun h h' =>
    Real.cosh_le_cosh.2 (by rwa [abs_of_nonneg h, abs_of_nonneg hD])
  rw [Bf_comm, hZ, Bf_lin, Bf_hypVec, Bf_hypVec, dist_comm x, dist_comm x]
  calc A * Real.cosh (dist y x) + B * Real.cosh (dist y' x) ≤ A * Real.cosh D + B * Real.cosh D :=
        add_le_add (mul_le_mul_of_nonneg_left (m dist_nonneg hy) hA0)
          (mul_le_mul_of_nonneg_left (m dist_nonneg hy') hB0)
    _ = Real.cosh D * (A + B) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h3 (Real.cosh_pos D).le

end QOU.HyperbolicVolume
