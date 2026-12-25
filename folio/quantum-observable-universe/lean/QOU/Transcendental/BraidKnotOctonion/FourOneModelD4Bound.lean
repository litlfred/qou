/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneModelWindow
import QOU.Transcendental.MathlibExt.GaussPoly.GaussPolyXPowScale
import QOU.Transcendental.MathlibExt.GaussPoly.AbsGaussPolyOneD4XPowLe

/-!
# The fourth derivative of the 4₁ model polynomial times the Gaussian

For `s > 0`, `a = s²`, and the model polynomial `p = ∑_{i<7} c_i X^i` (`fourOneModelPoly ε`):

  `|(p e^{−a x²})⁗| ≤ ∑_{i<7} |c_i| · s^{4−i} · gaussD4H i`,  uniformly in `x`.

The tower is additive and commutes with constants, so this is `gaussPoly_gaussDIter_X_pow_scale`
plus `abs_gaussPoly_one_D4_X_pow_le` term by term. With `c_i = O(ε^{⌈i/2⌉})` and `s² = √3ε` every
term is `O(ε²)`: the Euler–Maclaurin error of the window sum is `O(W ε²)` against a leading term of
size `ε^{−1/2}`. Used for the `K·N^{−3/2}(log N)^{5/2}` form of the 4₁ `1/N` cut.

Archimedean step: T3 abs_gaussPoly_fourOneModel_D4_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

theorem abs_gaussPoly_fourOneModel_D4_le {s : ℝ} (hs : 0 < s) (ε x : ℝ) :
    |gaussPoly (s ^ 2) (gaussDIter (s ^ 2) (fourOneModelPoly ε) 4) x|
      ≤ ∑ i ∈ Finset.range 7, |fourOneModelCoeff ε i| * (s ^ 4 * (s ^ i)⁻¹ * gaussD4H i) := by
  have hadd : ∀ (a : ℝ) (p q : ℝ[X]) (k : ℕ),
      gaussDIter a (p + q) k = gaussDIter a p k + gaussDIter a q k := by
    intro a p q k
    induction k with
    | zero => rfl
    | succ k ih =>
      simp only [gaussDIter]; rw [ih]; unfold gaussD; rw [derivative_add]; ring
  have hzero : ∀ (a : ℝ) (k : ℕ), gaussDIter a 0 k = 0 := by
    intro a k
    induction k with
    | zero => rfl
    | succ k ih => simp only [gaussDIter]; rw [ih]; unfold gaussD; simp
  have hlin : ∀ (a c : ℝ) (q : ℝ[X]) (k : ℕ),
      gaussDIter a (C c * q) k = C c * gaussDIter a q k := by
    intro a c q k
    induction k with
    | zero => rfl
    | succ k ih =>
      simp only [gaussDIter]; rw [ih]; unfold gaussD
      rw [derivative_mul, derivative_C, zero_mul, zero_add]; ring
  have hsum : ∀ (a : ℝ) (t : Finset ℕ) (f : ℕ → ℝ[X]) (k : ℕ),
      gaussDIter a (∑ i ∈ t, f i) k = ∑ i ∈ t, gaussDIter a (f i) k := by
    intro a t f k
    induction t using Finset.induction_on with
    | empty => simp [hzero]
    | insert j t hj ih => rw [Finset.sum_insert hj, Finset.sum_insert hj, hadd, ih]
  unfold fourOneModelPoly
  rw [hsum]
  simp only [hlin]
  have hev : ∀ (r : ℕ → ℝ[X]), gaussPoly (s ^ 2) (∑ i ∈ Finset.range 7, r i) x
      = ∑ i ∈ Finset.range 7, gaussPoly (s ^ 2) (r i) x := by
    intro r; unfold gaussPoly; rw [eval_finset_sum, Finset.sum_mul]
  rw [hev]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i hi => ?_)
  have hi7 : i ≤ 6 := by rw [Finset.mem_range] at hi; omega
  have hC : gaussPoly (s ^ 2) (C (fourOneModelCoeff ε i) * gaussDIter (s ^ 2) (X ^ i) 4) x
      = fourOneModelCoeff ε i * gaussPoly (s ^ 2) (gaussDIter (s ^ 2) (X ^ i) 4) x := by
    unfold gaussPoly; simp only [eval_mul, eval_C]; ring
  rw [hC, abs_mul, gaussPoly_gaussDIter_X_pow_scale hs.ne' i 4 x, abs_mul,
    abs_of_pos (by positivity : 0 < s ^ 4 * (s ^ i)⁻¹)]
  refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
  exact mul_le_mul_of_nonneg_left (abs_gaussPoly_one_D4_X_pow_le hi7 _) (by positivity)

end QOU.Knot.FigureEightVolume
