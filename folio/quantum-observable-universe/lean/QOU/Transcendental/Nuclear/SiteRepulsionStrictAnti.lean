import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The repulsion of two charges on lattice sites falls strictly with their distance

Archimedean step: T3 `siteRepulsion_strictAnti`

Two charges spread with range `a` repel by `V(r) = (κ/r)(1 - e^{-r/a}(1 + r/(2a)))`. With `x = r/a`
the derivative has the sign of `x² + 2x + 2 - 2eˣ`, which is negative for `x > 0`. With
`QOU.Nuclear.NuclearSpacingIndependence.pairSum_determines_spacing` this says that the Coulomb energy
of charges on the sites fixes the spacing of the sites.
-/

namespace QOU.Transcendental.Nuclear.SiteRepulsionStrictAnti

/-- The pair energy of two charges of strength `κ` and range `a` at distance `r`. -/
noncomputable def siteRepulsion (κ a r : ℝ) : ℝ :=
  κ / r * (1 - Real.exp (-(r / a)) * (1 + r / (2 * a)))

theorem siteRepulsion_strictAnti {κ a : ℝ} (hκ : 0 < κ) (ha : 0 < a) :
    ∀ r r' : ℝ, 0 < r → r < r' → siteRepulsion κ a r' < siteRepulsion κ a r := by
  have hder : ∀ r : ℝ, 0 < r → HasDerivAt (siteRepulsion κ a)
      (κ * Real.exp (-(r / a)) / (2 * r ^ 2) *
        ((r / a) ^ 2 + 2 * (r / a) + 2 - 2 * Real.exp (r / a))) r := by
    intro r hr
    have h1 : HasDerivAt (fun r : ℝ => κ / r) (-κ / r ^ 2) r := by
      have h0 := (hasDerivAt_const r κ).div (hasDerivAt_id r) hr.ne'
      exact h0.congr_deriv (by simp)
    have h2 : HasDerivAt (fun r : ℝ => Real.exp (-(r / a))) (Real.exp (-(r / a)) * (-(1 / a))) r :=
      ((hasDerivAt_id r).div_const a).neg.exp
    have h3 : HasDerivAt (fun r : ℝ => 1 + r / (2 * a)) (1 / (2 * a)) r :=
      ((hasDerivAt_id r).div_const (2 * a)).const_add 1
    have h := h1.mul ((h2.mul h3).const_sub 1)
    refine h.congr_deriv ?_
    simp only [Pi.mul_apply]
    have he : Real.exp (-(r / a)) * Real.exp (r / a) = 1 := by
      rw [← Real.exp_add]; simp
    have e1 : κ * Real.exp (-(r / a)) / (2 * r ^ 2) *
        ((r / a) ^ 2 + 2 * (r / a) + 2 - 2 * Real.exp (r / a))
        = κ / (2 * r ^ 2) * (Real.exp (-(r / a)) * ((r / a) ^ 2 + 2 * (r / a) + 2)
          - 2 * (Real.exp (-(r / a)) * Real.exp (r / a))) := by ring
    rw [e1, he]
    field_simp
    ring
  have hanti : StrictAntiOn (siteRepulsion κ a) (Set.Ioi 0) := by
    refine strictAntiOn_of_deriv_neg (convex_Ioi 0)
      (fun r hr => (hder r hr).continuousAt.continuousWithinAt) fun r hr => ?_
    rw [interior_Ioi] at hr
    have hr0 : (0 : ℝ) < r := hr
    rw [(hder r hr0).deriv]
    have hx : 0 < r / a := div_pos hr0 ha
    have hq := Real.sum_le_exp_of_nonneg hx.le 4
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at hq
    have hx3 : 0 < (r / a) ^ 3 := pow_pos hx 3
    norm_num at hq
    exact mul_neg_of_pos_of_neg (by positivity) (by nlinarith)
  exact fun r r' hr hrr => hanti hr (hr.trans hrr) hrr

end QOU.Transcendental.Nuclear.SiteRepulsionStrictAnti
