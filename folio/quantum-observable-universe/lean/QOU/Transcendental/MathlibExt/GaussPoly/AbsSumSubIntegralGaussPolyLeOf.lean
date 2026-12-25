/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsSumSubIntegralGaussPolyLe

/-!
# Window sum vs integral with any uniform fourth-derivative bound

`abs_sum_sub_integral_gaussPoly_le` with the coefficient-sum constants replaced by any `M` with
`|(p e^{−a x²})⁗| ≤ M` and any `M₀`, `M₁` with `|p e^{−a x²}|, |(p e^{−a x²})′| ≤ M₀, M₁ · e^{−a x²/2}`
for all `x`. The coefficient sums need the degree and coefficients of `gaussD^k p`; bounds obtained
by scaling or term by term (as for the 4₁ model) do not. `abs_gaussPoly_le_half_decay` gives the
coefficient-sum choice of `M₀`, `M₁`.

Archimedean step: T3 abs_sum_sub_integral_gaussPoly_le_of
-/

namespace MathlibExt

open Real Polynomial

theorem abs_sum_sub_integral_gaussPoly_le_of {a M M₀ M₁ : ℝ} (p : ℝ[X]) (α : ℝ) (K : ℕ)
    (hM : ∀ x, |gaussPoly a (gaussDIter a p 4) x| ≤ M)
    (h₀ : ∀ x, |gaussPoly a p x| ≤ M₀ * Real.exp (-a * x ^ 2 / 2))
    (h₁ : ∀ x, |gaussPoly a (gaussDIter a p 1) x| ≤ M₁ * Real.exp (-a * x ^ 2 / 2)) :
    |(∑ j ∈ Finset.range (K + 1), gaussPoly a p (α + j)) - ∫ x in α..(α + K), gaussPoly a p x|
      ≤ (K : ℝ) * M / 720
        + (M₀ / 2 + M₁ / 12)
          * (Real.exp (-a * α ^ 2 / 2) + Real.exp (-a * (α + K) ^ 2 / 2)) := by
  have hEM := abs_integral_sub_composite_le (g := gaussPoly a (gaussDIter a p 0))
    (g₁ := gaussPoly a (gaussDIter a p 1)) (g₂ := gaussPoly a (gaussDIter a p 2))
    (g₃ := gaussPoly a (gaussDIter a p 3)) (g₄ := gaussPoly a (gaussDIter a p 4))
    (a := α) (h := 1) (M := M) one_pos K
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 0) x)
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 1) x)
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 2) x)
    (fun x _ => hasDerivAt_gaussPoly a (gaussDIter a p 3) x)
    (by unfold gaussPoly; fun_prop : Continuous (gaussPoly a (gaussDIter a p 4))).continuousOn
    (fun x _ => hM x)
  simp only [mul_one, one_pow, one_mul, gaussDIter] at hEM
  have e0 := h₀ α
  have e1 := h₀ (α + K)
  have f0 := h₁ α
  have f1 := h₁ (α + K)
  simp only [gaussDIter] at f0 f1
  set S := ∑ j ∈ Finset.range (K + 1), gaussPoly a p (α + j)
  set I := ∫ x in α..(α + K), gaussPoly a p x
  set A := gaussPoly a p α
  set B := gaussPoly a p (α + K)
  set A₁ := gaussPoly a (gaussD a p) α
  set B₁ := gaussPoly a (gaussD a p) (α + K)
  have hEM' : |I - (S - (A + B) / 2 - (B₁ - A₁) / 12)| ≤ (K : ℝ) * M / 720 := by
    convert hEM using 3; ring_nf
  have hsplit : S - I = -(I - (S - (A + B) / 2 - (B₁ - A₁) / 12)) + (A + B) / 2
      + (B₁ - A₁) / 12 := by ring
  rw [hsplit]
  refine (abs_add_le _ _).trans ?_
  refine (add_le_add_right (abs_add_le _ _) _).trans ?_
  rw [abs_neg]
  have hAB : |(A + B) / 2| ≤ (|A| + |B|) / 2 := by
    rw [abs_div, abs_two]; gcongr; exact abs_add_le _ _
  have hAB₁ : |(B₁ - A₁) / 12| ≤ (|A₁| + |B₁|) / 12 := by
    rw [abs_div, abs_of_pos (by norm_num : (0:ℝ) < 12)]; gcongr
    rw [add_comm]; exact abs_sub _ _
  nlinarith [Real.exp_pos (-a * α ^ 2 / 2), Real.exp_pos (-a * (α + ↑K) ^ 2 / 2)]

end MathlibExt
