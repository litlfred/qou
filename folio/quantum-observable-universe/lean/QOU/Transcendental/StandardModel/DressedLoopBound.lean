import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

/-!
# Each loop damped by its own photon

The response of the vacuum, with every photon effect kept, stays close to a sum over single loops in which
each loop is damped only by the photon it exchanges with itself. `s` is the coupling times the one-loop
strength.

* `mass_defect`, `exp_defect`: the two elementary estimates behind the comparison of a nearly Gaussian
  average with the Gaussian one.
* `cos_average_close`: the average of a cosine under a law that contains the fraction `r` of a slightly
  narrower Gaussian.
* `dressed_loop_bound`: the resulting bound on the response.

That the photon flux through a loop has such a law, and that the variance taken off is at most
`s * g / (1 - s)`, is proved by hand in `docs/audits/2026-12-29-fine-structure-uniform-bound.md`.

Archimedean step: T2 exp_defect
-/

set_option autoImplicit false

namespace QOU.StandardModel.DressedLoopBound

open Finset

theorem mass_defect (s : ℝ) (h0 : 0 ≤ s) (h1 : s < 1) : 1 - s ≤ √((1 - s) / (1 + s)) := by
  apply Real.le_sqrt_of_sq_le
  rw [le_div_iff₀ (by linarith)]
  nlinarith [mul_nonneg h0 h0, mul_nonneg (mul_nonneg h0 h0) (sub_nonneg.2 h1.le)]

theorem exp_defect (s y : ℝ) (h0 : 0 ≤ s) (hy : 0 ≤ y) :
    Real.exp (-y) ≤ Real.exp (-(y / (1 + s))) ∧ Real.exp (-(y / (1 + s))) - Real.exp (-y) ≤ s := by
  have hp : 0 < 1 + s := by linarith
  obtain ⟨z, hz, rfl⟩ : ∃ z, 0 ≤ z ∧ y = z * (1 + s) := ⟨y / (1 + s), by positivity, by field_simp⟩
  rw [mul_div_cancel_right₀ _ hp.ne']
  refine ⟨Real.exp_le_exp.2 (by nlinarith), ?_⟩
  have e : Real.exp (-(z * (1 + s))) = Real.exp (-z) * Real.exp (-(s * z)) := by
    rw [← Real.exp_add]; congr 1; ring
  have a := Real.add_one_le_exp (-(s * z))
  have b : z * Real.exp (-z) ≤ 1 := by
    have h := Real.add_one_le_exp z
    rw [Real.exp_neg, ← div_eq_mul_inv, div_le_one (Real.exp_pos z)]; linarith
  have c := Real.exp_pos (-z)
  rw [e]
  nlinarith [mul_le_mul_of_nonneg_left b h0]

/-- If the law of the flux contains the fraction `r ≥ 1 - s` of a Gaussian narrower by `1 + s`, the average
of the cosine differs from the Gaussian value `exp (-y)` by at most `2 s`. -/
theorem cos_average_close (s y r c rest : ℝ) (h0 : 0 ≤ s) (hy : 0 ≤ y) (hr : 1 - s ≤ r) (hr1 : r ≤ 1)
    (hc : c = r * Real.exp (-(y / (1 + s))) + rest) (hrest : |rest| ≤ 1 - r) :
    |c - Real.exp (-y)| ≤ 2 * s := by
  obtain ⟨a, b⟩ := exp_defect s y h0 hy
  have hp : 0 < 1 + s := by linarith
  have e1 : Real.exp (-(y / (1 + s))) ≤ 1 := Real.exp_le_one_iff.2 (by simp; positivity)
  have e0 := Real.exp_pos (-(y / (1 + s)))
  obtain ⟨p, q⟩ := abs_le.1 hrest
  have m : (1 - r) * Real.exp (-(y / (1 + s))) ≤ 1 - r := mul_le_of_le_one_right (by linarith) e1
  have m0 : 0 ≤ (1 - r) * Real.exp (-(y / (1 + s))) := mul_nonneg (by linarith) e0.le
  rw [hc, abs_le]
  constructor <;> nlinarith

/-- **The response against the loops damped by their own photon.** `w L` are the loop weights of either sign,
`a L` the squared flux of the background, `c L` the full average of the cosine, `y L` the self-damping,
`V` the variance taken off. -/
theorem dressed_loop_bound {ι : Type*} (S : Finset ι) (w a c y : ι → ℝ) (P V g s : ℝ)
    (h0 : 0 ≤ s) (h1 : s < 1) (ha : ∀ L ∈ S, 0 ≤ a L) (hg : ∑ L ∈ S, |w L| * a L ≤ g)
    (hc : ∀ L ∈ S, |c L - Real.exp (-y L)| ≤ 2 * s)
    (hP : P = ∑ L ∈ S, w L * a L * c L - V) (hV0 : 0 ≤ V) (hV : V ≤ s * g / (1 - s)) :
    |P - ∑ L ∈ S, w L * a L * Real.exp (-y L)| ≤ 3 * (s * g / (1 - s)) := by
  have hr : 0 < 1 - s := by linarith
  have g0 : 0 ≤ g := (sum_nonneg fun L hL => mul_nonneg (abs_nonneg _) (ha L hL)).trans hg
  have k : |∑ L ∈ S, w L * a L * c L - ∑ L ∈ S, w L * a L * Real.exp (-y L)| ≤ 2 * (s * g) := by
    rw [← sum_sub_distrib]
    calc _ ≤ ∑ L ∈ S, |w L * a L * c L - w L * a L * Real.exp (-y L)| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ L ∈ S, |w L| * a L * (2 * s) := sum_le_sum fun L hL => by
          rw [← mul_sub, abs_mul, abs_mul, abs_of_nonneg (ha L hL)]
          exact mul_le_mul_of_nonneg_left (hc L hL) (mul_nonneg (abs_nonneg _) (ha L hL))
      _ = (∑ L ∈ S, |w L| * a L) * (2 * s) := (sum_mul _ _ _).symm
      _ ≤ g * (2 * s) := mul_le_mul_of_nonneg_right hg (by linarith)
      _ = 2 * (s * g) := by ring
  have k2 : s * g ≤ s * g / (1 - s) := le_div_self (mul_nonneg h0 g0) hr (by linarith)
  have k3 := mul_nonneg h0 g0
  obtain ⟨p, q⟩ := abs_le.1 k
  rw [hP, abs_le]
  constructor <;> linarith

end QOU.StandardModel.DressedLoopBound
