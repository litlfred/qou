import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.Defs

/-!
# `GaroufalidisWheelerStatePole`, step 1 of 5: `hasDerivAt_pochInf`

One archimedean step per module; the overview is in `GaroufalidisWheelerStatePole.lean`.

Archimedean step: T2 hasDerivAt_pochInf
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- The value of `(qx; q)_∞` at `x = 1` and its logarithmic derivative there. -/
theorem hasDerivAt_pochInf {q : ℂ} (hq : ‖q‖ < 1) :
    HasDerivAt (fun x => qPochInf (q * x) q)
      (-qPochInf q q * ∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1))) 1 := by
  set f : ℂ → ℂ := fun x => qPochInf (q * x) q
  have df : Differentiable ℂ f :=
    (MathlibExt.QGamma.differentiable_pochInf hq).comp (differentiable_id.const_mul q)
  have hn : ∀ j : ℕ, ‖q ^ (j + 1)‖ < 1 := fun j => by
    rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hq (by omega)
  have f0 : ∀ j : ℕ, f (q ^ j) ≠ 0 := fun j =>
    MathlibExt.QEulerSeries.pochInf_ne_zero hq (by rw [← pow_succ']; exact hn j)
  have h1 : ∀ x, f x = (1 - q * x) * f (q * x) := fun x => by
    show qPochInf (q * x) q = _
    rw [qPochInf_eq_mul_shift _ hq, mul_comm (q * x) q]
  let g : ℂ → ℂ := fun x => x * deriv f x / f x
  have hstep : ∀ j : ℕ, g (q ^ j) = -(q ^ (j + 1) / (1 - q ^ (j + 1))) + g (q ^ (j + 1)) := by
    intro j
    have d1 : HasDerivAt (fun x => (1 - q * x) * f (q * x))
        (-q * f (q * q ^ j) + (1 - q * q ^ j) * (deriv f (q * q ^ j) * q)) (q ^ j) := by
      have a1 : HasDerivAt (fun x : ℂ => 1 - q * x) (-q) (q ^ j) := by
        simpa using ((hasDerivAt_id (q ^ j)).const_mul q).const_sub 1
      have a2 : HasDerivAt (fun x : ℂ => q * x) q (q ^ j) := by
        simpa using (hasDerivAt_id (q ^ j)).const_mul q
      exact a1.mul ((df _).hasDerivAt.comp _ a2)
    have d2 : deriv f (q ^ j) = _ := (d1.congr_of_eventuallyEq (Eventually.of_forall h1)).deriv
    have n1 := f0 (j + 1)
    have n2 := one_sub_pow_ne hq j
    show q ^ j * deriv f (q ^ j) / f (q ^ j) = _ + q ^ (j + 1) * deriv f (q ^ (j + 1)) / f (q ^ (j + 1))
    rw [d2, h1 (q ^ j), ← pow_succ']
    field_simp
    ring
  have hsum : ∀ n : ℕ, g 1 = -(∑ j ∈ Finset.range n, q ^ (j + 1) / (1 - q ^ (j + 1))) + g (q ^ n) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [ih, hstep n, Finset.sum_range_succ]; ring
  have cg : Tendsto (fun n : ℕ => g (q ^ n)) atTop (𝓝 0) := by
    have dd : Differentiable ℂ (deriv f) := fun x =>
      (df.analyticAt x).deriv.differentiableAt
    have f00 : f 0 ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero hq (by simp)
    have : ContinuousAt g 0 :=
      (continuousAt_id.mul dd.continuous.continuousAt).div df.continuous.continuousAt f00
    have h2 := this.tendsto.comp (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq)
    simpa [g] using! h2
  have hS : Summable fun j : ℕ => q ^ (j + 1) / (1 - q ^ (j + 1)) := by
    have hq1 : 0 < 1 - ‖q‖ := by linarith
    refine Summable.of_norm_bounded (g := fun j : ℕ => ‖q‖ ^ j * (1 - ‖q‖)⁻¹)
      ((summable_geometric_of_lt_one (norm_nonneg _) hq).mul_right _) fun j => ?_
    have b1 : 1 - ‖q‖ ≤ ‖1 - q ^ (j + 1)‖ := by
      have := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1))
      rw [norm_one, norm_pow] at this
      have := pow_le_of_le_one (norm_nonneg q) hq.le (Nat.succ_ne_zero j)
      rw [Nat.succ_eq_add_one] at this
      linarith
    rw [norm_div, div_eq_mul_inv, norm_pow]
    exact mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hq.le (Nat.le_succ j))
      (inv_anti₀ hq1 b1) (by positivity) (by positivity)
  have key : g 1 = -∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1)) := by
    have l1 := (hS.hasSum.tendsto_sum_nat.neg).add cg
    rw [add_zero] at l1
    exact tendsto_nhds_unique (tendsto_const_nhds.congr fun n => hsum n) l1
  have f1 : f 1 ≠ 0 := by simpa using f0 0
  have hf1 : f 1 = qPochInf q q := by simp [f]
  refine (df 1).hasDerivAt.congr_deriv ?_
  have : deriv f 1 = f 1 * g 1 := by simp only [g]; field_simp
  rw [this, key, hf1]; ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
