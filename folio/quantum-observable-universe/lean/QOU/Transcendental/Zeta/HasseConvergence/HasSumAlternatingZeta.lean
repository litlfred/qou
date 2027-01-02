import QOU.Transcendental.Zeta.HasseConvergence.HasSumHasseTail
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Core.NewtonDifference
import QOU.Transcendental.Core.EulerTransform
import QOU.Transcendental.Zeta.SondowBound
import QOU.Transcendental.Core.HasseControl
import MathlibExt.HasseNewtonZeta
import QOU.Transcendental.Zeta.HasseNegativeIntegers
import Mathlib.NumberTheory.LSeries.MellinEqDirichlet
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `HasseConvergence`, step 4 of 9: `hasSum_alternating_zeta`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 hasSum_alternating_zeta
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- `Σ_k (−1)^k (k+1)^{−s} = (1 − 2^{1−s}) ζ(s)` for `Re s > 1`. -/
theorem hasSum_alternating_zeta {s : ℂ} (hs : 1 < s.re) :
    HasSum (fun k : ℕ => (-1 : ℂ) ^ k / ((k : ℂ) + 1) ^ s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) := by
  let a : ℕ → ℂ := fun k => 1 / ((k : ℂ) + 1) ^ s
  have hsa : Summable a := by
    have := (summable_nat_add_iff 1).2 (Complex.summable_one_div_nat_cpow.2 hs)
    refine this.congr fun k => ?_
    simp only [a, Nat.cast_add, Nat.cast_one]
  have hA : HasSum a (riemannZeta s) := by
    rw [zeta_eq_tsum_one_div_nat_add_one_cpow hs]; exact hsa.hasSum
  have hodd : ∀ j : ℕ, a (2 * j + 1) = 2 ^ (-s) * a j := fun j => by
    simp only [a]
    rw [show ((2 * j + 1 : ℕ) : ℂ) + 1 = ((2 : ℝ) : ℂ) * (((j : ℝ) + 1 : ℝ) : ℂ) by push_cast; ring,
      Complex.mul_cpow_ofReal_nonneg (by norm_num) (by positivity), Complex.cpow_neg]
    push_cast
    rw [one_div, one_div, mul_inv]
  let b : ℕ → ℂ := fun k => if Odd k then a k else 0
  have hb : HasSum b (2 ^ (-s) * riemannZeta s) := by
    have he : HasSum (fun j : ℕ => b (2 * j)) 0 := by
      convert (hasSum_zero : HasSum (fun _ : ℕ => (0 : ℂ)) 0) using 1
      funext j; simp only [b, if_neg (Nat.not_odd_iff_even.2 (even_two_mul j))]
    have ho : HasSum (fun j : ℕ => b (2 * j + 1)) (2 ^ (-s) * riemannZeta s) := by
      convert hA.mul_left (2 ^ (-s)) using 1
      funext j; simp only [b, if_pos (odd_two_mul_add_one j), hodd]
    have := he.even_add_odd ho
    rwa [zero_add] at this
  have hab := hA.sub (hb.mul_left 2)
  convert hab using 1
  · funext k
    rcases Nat.even_or_odd k with h | h
    · simp only [b, a, h.neg_one_pow, if_neg (Nat.not_odd_iff_even.2 h)]; ring
    · simp only [b, a, h.neg_one_pow, if_pos h]; ring
  · rw [Complex.cpow_sub _ _ two_ne_zero, Complex.cpow_one, Complex.cpow_neg]; ring

end QOU.Transcendental.Zeta.HasseConvergence
