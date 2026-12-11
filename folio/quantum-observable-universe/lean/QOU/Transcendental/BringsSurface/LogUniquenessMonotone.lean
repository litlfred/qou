import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Uniqueness of the logarithm, monotone form

The same as the continuous form with "monotone on `(0, ∞)`" in place of continuity. Part of
row 9b; overview in `QOU.Transcendental.BringsSurface.LogTraceCharacterisation`.

Archimedean step: T3 eq_mul_log_of_monotoneOn
-/

namespace QOU.Brings.LogTrace

open Real Finset

/-- **Uniqueness of the logarithm (monotone form).** -/
theorem eq_mul_log_of_monotoneOn (f : ℝ → ℝ)
    (hmul : ∀ x y, 0 < x → 0 < y → f (x * y) = f x + f y)
    (hm : MonotoneOn f (Set.Ioi 0)) :
    ∀ x, 0 < x → f x = f (Real.exp 1) * Real.log x := by
  set g : ℝ → ℝ := fun t => f (Real.exp t)
  have hadd : ∀ s t, g (s + t) = g s + g t := by
    intro s t; simp only [g, Real.exp_add]; exact hmul _ _ (Real.exp_pos s) (Real.exp_pos t)
  have hg : Monotone g := fun s t hst =>
    hm (Real.exp_pos s) (Real.exp_pos t) (Real.exp_le_exp.mpr hst)
  -- additive and monotone on `ℝ` means linear
  have hlin : ∀ t, g t = g 1 * t := by
    intro t
    have hm := hg
    -- additive maps are `ℚ`-linear
    let G : ℝ →+ ℝ := { toFun := g, map_zero' := by
                          have := hadd 0 0; simp at this; linarith
                        map_add' := hadd }
    have hq : ∀ r : ℚ, g r = g 1 * r := by
      intro r
      have := map_ratCast_smul G ℚ ℚ r (1 : ℝ)
      rw [Rat.smul_def, mul_one, Rat.smul_def] at this
      simp only [Rat.cast_id] at this
      have e : G (r : ℝ) = g r := rfl
      have e1 : G 1 = g 1 := rfl
      rw [e, e1] at this
      rw [this, mul_comm]
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · -- g t < g 1 * t : pick a rational r with t < r and g 1 * r < ... ; use monotonicity
      have h1 : 0 ≤ g 1 := by
        have := hm (show (0:ℝ) ≤ 1 by norm_num)
        have h0 : g 0 = 0 := G.map_zero
        linarith
      rcases eq_or_lt_of_le h1 with h0 | hpos
      · -- slope zero: g constant zero on ℚ, so on ℝ by monotonicity squeeze
        obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show t - 1 < t by linarith)
        have := hm hr2.le
        rw [hq r, ← h0] at this
        rw [← h0] at hlt
        linarith
      · obtain ⟨r, hr1, hr2⟩ :=
          exists_rat_btwn (show g t / g 1 < t by
            rw [div_lt_iff₀ hpos]; linarith)
        have := hm hr2.le
        rw [hq r] at this
        rw [div_lt_iff₀ hpos] at hr1
        linarith
    · have h1 : 0 ≤ g 1 := by
        have := hm (show (0:ℝ) ≤ 1 by norm_num)
        have h0 : g 0 = 0 := G.map_zero
        linarith
      rcases eq_or_lt_of_le h1 with h0 | hpos
      · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show t < t + 1 by linarith)
        have := hm hr1.le
        rw [hq r, ← h0] at this
        rw [← h0] at hgt
        linarith
      · obtain ⟨r, hr1, hr2⟩ :=
          exists_rat_btwn (show t < g t / g 1 by
            rw [lt_div_iff₀ hpos]; linarith)
        have := hm hr1.le
        rw [hq r] at this
        rw [lt_div_iff₀ hpos] at hr2
        linarith
  intro x hx
  have := hlin (Real.log x)
  simp only [g, Real.exp_log hx] at this
  exact this

end QOU.Brings.LogTrace
