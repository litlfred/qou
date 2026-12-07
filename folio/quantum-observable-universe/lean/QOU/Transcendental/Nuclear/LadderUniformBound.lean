import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import QOU.Core.LadderUniformBound

/-!
# LadderUniformBound: the archimedean step

The algebraic part of this module lives in `QOU.Core.LadderUniformBound` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `ladder_lt_of_sum_bound` (kept with it, because their statements or proofs are analytic or use it: `prod_one_add_mul_le_one`, `sum_bound_of_ladder_ge`, `ladder_lt_of_sum_bound_exp`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 ladder_lt_of_sum_bound
-/
set_option autoImplicit false

namespace QOU.QBeta.LadderUniformBound

/-- **Weierstrass product bound, division-free form.**  A finite product
`∏(1 + xᵢ)` whose terms have total absolute weight `S < 1` satisfies
`∏(1 + xᵢ) · (1 - S) ≤ 1`.  No sign hypothesis on the `xᵢ`, and no division
anywhere — the `1/(1-S)` reading is the immediate consequence and is stated in
the docstring of `ladder_lt_of_sum_bound` rather than in a type. -/
theorem prod_one_add_mul_le_one (l : List ℝ) (h : (l.map abs).sum < 1) :
    (l.map (fun x => 1 + x)).prod * (1 - (l.map abs).sum) ≤ 1 := by
  induction l with
  | nil => simp
  | cons a t ih =>
      have hsplit : ((a :: t).map abs).sum = |a| + (t.map abs).sum := by simp
      rw [hsplit] at h ⊢
      have ht0 := sum_abs_nonneg t
      have haa := abs_nonneg a
      have htsum : (t.map abs).sum < 1 := by linarith
      have hIH := ih htsum
      have hPt := prod_one_add_pos t htsum
      have hupper : (1 + a) ≤ 1 + |a| := by
        have := le_abs_self a; linarith
      have h1a : 0 < 1 + a := by
        have := neg_abs_le a; linarith
      have hrest : (0:ℝ) ≤ 1 - (|a| + (t.map abs).sum) := by linarith
      simp only [List.map_cons, List.prod_cons]
      nlinarith [mul_nonneg (le_of_lt hPt) hrest, sq_nonneg |a|,
        mul_nonneg haa ht0, mul_nonneg (le_of_lt hPt) (mul_nonneg haa ht0),
        mul_nonneg (le_of_lt hPt) (sq_nonneg |a|)]

/-- **The sign-independent ladder exclusion.**  With the cosine cap and a
uniform bound `S` on the total absolute rung weight, the ladder is strictly
below any requirement `F` with `1 < F · (1 - S)` — equivalently `F > 1/(1-S)`
— for rungs of **either sign**. -/
theorem ladder_lt_of_sum_bound (u α F S : ℝ) (l : List ℝ)
    (hu : 0 < u) (hu2 : u ^ 2 < 1)
    (hS : (l.map abs).sum ≤ S) (hS1 : S < 1) (hF : 1 < F * (1 - S)) :
    Real.cos (α - u / 2) * (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod < F := by
  have hSt1 : (l.map abs).sum < 1 := lt_of_le_of_lt hS hS1
  have hP0 := prod_one_add_pos l hSt1
  have hPle := prod_one_add_mul_le_one l hSt1
  have hd' : (0:ℝ) < 1 - S := by nlinarith
  -- prod * (1 - S) ≤ prod * (1 - sum) ≤ 1 < F * (1 - S), so prod < F
  have hstep : (l.map (fun x => 1 + x)).prod * (1 - S) ≤ 1 := by
    nlinarith [mul_le_mul_of_nonneg_left hS (le_of_lt hP0)]
  have hprodF : (l.map (fun x => 1 + x)).prod < F := by nlinarith
  have hu2p : (0:ℝ) < u ^ 2 := pow_pos hu 2
  have hq : (0:ℝ) < 1 - u ^ 2 := by linarith
  have hqP : (0:ℝ) < (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod := mul_pos hq hP0
  have s1 : Real.cos (α - u / 2) * ((1 - u ^ 2) * (l.map (fun x => 1 + x)).prod)
      ≤ 1 * ((1 - u ^ 2) * (l.map (fun x => 1 + x)).prod) :=
    mul_le_mul_of_nonneg_right (Real.cos_le_one _) (le_of_lt hqP)
  have s2 : (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod
      ≤ 1 * (l.map (fun x => 1 + x)).prod :=
    mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hP0)
  have e : Real.cos (α - u / 2) * (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod
      = Real.cos (α - u / 2) * ((1 - u ^ 2) * (l.map (fun x => 1 + x)).prod) := by
    ring
  rw [e]
  linarith

/-- The contrapositive an agent actually wants: a ladder that DOES reach `F`
forces a total absolute rung weight above `S`.  Reading the corpus numbers into
it is the probe's job, not this file's. -/
theorem sum_bound_of_ladder_ge (u α F S : ℝ) (l : List ℝ)
    (hu : 0 < u) (hu2 : u ^ 2 < 1) (hS1 : S < 1) (hF : 1 < F * (1 - S))
    (hreach : F ≤ Real.cos (α - u / 2) * (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod) :
    S < (l.map abs).sum := by
  by_contra hcon
  push_neg at hcon
  exact absurd hreach (not_le.mpr (ladder_lt_of_sum_bound u α F S l hu hu2 hcon hS1 hF))

/-- **The ladder exclusion via Mathlib's product bound** — an independent route
to `ladder_lt_of_sum_bound`, with no `S < 1` hypothesis and no sign hypothesis
on the rungs. -/
theorem ladder_lt_of_sum_bound_exp (u α F S : ℝ) {ι : Type*} (t : Finset ι)
    (f : ι → ℝ) (hu2 : u ^ 2 < 1)
    (hS : ∑ i ∈ t, |f i| ≤ S) (hF : Real.exp S < F) :
    Real.cos (α - u / 2) * (1 - u ^ 2) * (∏ i ∈ t, (1 + f i)) < F := by
  have hml := Finset.norm_prod_one_add_sub_one_le t f
  simp only [Real.norm_eq_abs] at hml
  set P := ∏ i ∈ t, (1 + f i) with hPdef
  have h1 : |P| - |(1:ℝ)| ≤ |P - 1| := abs_sub_abs_le_abs_sub P 1
  rw [abs_one] at h1
  have hPabs : |P| ≤ Real.exp (∑ x ∈ t, |f x|) := by linarith
  have hmono : Real.exp (∑ x ∈ t, |f x|) ≤ Real.exp S := Real.exp_le_exp.mpr hS
  have hc := Real.abs_cos_le_one (α - u / 2)
  have hq : |1 - u ^ 2| = 1 - u ^ 2 := abs_of_nonneg (by linarith)
  have key : |Real.cos (α - u / 2) * (1 - u ^ 2) * P| ≤ |P| := by
    rw [abs_mul, abs_mul, hq]
    have hcq : |Real.cos (α - u / 2)| * (1 - u ^ 2) ≤ 1 := by
      nlinarith [abs_nonneg (Real.cos (α - u / 2))]
    calc |Real.cos (α - u / 2)| * (1 - u ^ 2) * |P|
        ≤ 1 * |P| := mul_le_mul_of_nonneg_right hcq (abs_nonneg P)
      _ = |P| := one_mul _
  calc Real.cos (α - u / 2) * (1 - u ^ 2) * P
      ≤ |Real.cos (α - u / 2) * (1 - u ^ 2) * P| := le_abs_self _
    _ ≤ |P| := key
    _ ≤ Real.exp (∑ x ∈ t, |f x|) := hPabs
    _ ≤ Real.exp S := hmono
    _ < F := hF

end QOU.QBeta.LadderUniformBound
