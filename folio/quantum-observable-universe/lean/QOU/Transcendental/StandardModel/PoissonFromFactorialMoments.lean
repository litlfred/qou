import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Topology.Algebra.InfiniteSum.Order

/-!
# The Poisson law from its factorial moments

The moments are supplied by `QOU.StandardModel.PrescribedCurrentEmission`. No measured value enters.

Archimedean step: T3 poisson_of_factorialMoments

-- Ref: [glauber1951] docs/audits/2026-12-26-photon-emission-law.md
-/

namespace QOU.StandardModel.PrescribedCurrentEmission

/-- **Powers of the mean as factorial moments force the Poisson law.** If `p` is non-negative and
`∑ₘ m (m-1) ⋯ (m-k+1) p m = n ^ k` for every `k`, then `p m = exp (-n) n ^ m / m!`. In particular
`p 0 = exp (-n)`, and the case `k = 0` says that the `p m` sum to one. -/
theorem poisson_of_factorialMoments {p : ℕ → ℝ} (hp : ∀ m, 0 ≤ p m) {n : ℝ}
    (h : ∀ k, HasSum (fun m => (m.descFactorial k : ℝ) * p m) (n ^ k)) (m : ℕ) :
    p m = Real.exp (-n) * n ^ m / m.factorial := by
  have hn : 0 ≤ n := by
    simpa using (h 1).nonneg fun j => mul_nonneg (Nat.cast_nonneg _) (hp j)
  -- the summands `(-1) ^ l * C (m + l, m) * C (j, m + l) * p j`, first without the sign
  let G : ℕ × ℕ → ℝ := fun x => (1 / (m.factorial * x.1.factorial : ℝ)) *
    ((x.2.descFactorial (m + x.1) : ℝ) * p x.2)
  have hG0 : ∀ x, 0 ≤ G x := fun x =>
    mul_nonneg (by positivity) (mul_nonneg (Nat.cast_nonneg _) (hp _))
  have hrow : ∀ l, HasSum (fun j => G (l, j)) (n ^ m / m.factorial * (n ^ l / l.factorial)) := by
    intro l
    have := (h (m + l)).mul_left (1 / ((m.factorial : ℝ) * l.factorial))
    convert this using 1
    rw [pow_add]; field_simp
  have hG : Summable G := by
    rw [summable_prod_of_nonneg hG0]
    refine ⟨fun l => (hrow l).summable, ?_⟩
    simp only [fun l => (hrow l).tsum_eq]
    exact (Real.summable_pow_div_factorial n).mul_left _
  let F : ℕ × ℕ → ℝ := fun x => (-1) ^ x.1 * G x
  have hF : Summable F := by
    refine Summable.of_norm (hG.congr fun x => ?_)
    simp [F, abs_of_nonneg (hG0 x)]
  -- summing over `j` first gives the exponential series
  have h1 : ∑' l, ∑' j, F (l, j) = Real.exp (-n) * n ^ m / m.factorial := by
    have e : ∀ l, ∑' j, F (l, j) = n ^ m / m.factorial * ((-n) ^ l / l.factorial) := by
      intro l
      rw [((hrow l).mul_left ((-1 : ℝ) ^ l)).tsum_eq, neg_pow n l]; ring
    simp only [e, tsum_mul_left]
    rw [Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]; ring
  -- summing over `l` first leaves only `j = m`
  have h2 : ∑' j, ∑' l, F (l, j) = p m := by
    have e : ∀ j, ∑' l, F (l, j) = if j = m then p m else 0 := by
      intro j
      have hc : ∀ l, F (l, j)
          = (j.choose m : ℝ) * p j * ((-1) ^ l * ((j - m).choose l : ℝ)) := by
        intro l
        have h3 : (j.descFactorial (m + l) : ℝ)
            = m.factorial * l.factorial * (j.choose m * (j - m).choose l) := by
          rw [← Nat.descFactorial_mul_descFactorial (Nat.le_add_right m l),
            Nat.add_sub_cancel_left, Nat.descFactorial_eq_factorial_mul_choose,
            Nat.descFactorial_eq_factorial_mul_choose]
          push_cast; ring
        simp only [F, G, h3]
        field_simp
      simp only [hc, tsum_mul_left]
      rw [tsum_eq_sum (s := Finset.range (j - m + 1)) fun l hl => by
        rw [Nat.choose_eq_zero_of_lt (by simpa [Nat.lt_succ_iff] using hl)]; simp]
      have := Int.alternating_sum_range_choose (n := j - m)
      have h4 : ∑ l ∈ Finset.range (j - m + 1), (-1 : ℝ) ^ l * ((j - m).choose l : ℝ)
          = if j - m = 0 then 1 else 0 := by exact_mod_cast this
      rw [h4]
      rcases lt_trichotomy j m with hj | rfl | hj
      · simp [Nat.choose_eq_zero_of_lt hj, hj.ne]
      · simp
      · simp [hj.ne', Nat.sub_ne_zero_of_lt hj]
    simp only [e, tsum_ite_eq]
  rw [← h2, ← h1]
  exact hF.tsum_comm (f := fun l j => F (l, j))

end QOU.StandardModel.PrescribedCurrentEmission
