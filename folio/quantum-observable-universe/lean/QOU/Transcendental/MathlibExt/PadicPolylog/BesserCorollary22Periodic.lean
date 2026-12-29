/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.BesserProposition21PerfectRing

/-!
# Besser, Corollary 2.2, for periodic points over a perfect ring

Archimedean step: T3 `besser_corollary_2_2_of_pow_eq`

From `Li_n(α^{p^{j+1}}) = p^n (Li_n(α^{p^j}) - Li_n^{(p)}(α^{p^j}))` and `α^{p^r} = α` one gets
`(1 - p^{rn}) Li_n(α) = p^n w`, with `w` in `W` congruent to `-Li_n^{(p)}(α^{p^{r-1}})` modulo `p`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset Filter Topology WittVector

variable {p : ℕ} [hp : Fact p.Prime] {k : Type*} [CommRing k] [CharP k p]
  [PerfectRing k p] {R : Type*} [NormedCommRing R] [NormOneClass R] [NormedAlgebra ℚ_[p] R]
  [IsUltrametricDist R] [CompleteSpace R]

/-- **Besser, Corollary 2.2**, for `α` with `α^{p^r} = α`. Here `σ` is the inverse Frobenius. -/
theorem besser_corollary_2_2_of_pow_eq (ι : WittVector p k →+* R) (hι : ∀ w, ‖ι w‖ ≤ 1)
    (hdet : ∀ (w : WittVector p k) (m : ℕ), ‖ι w‖ ≤ (p : ℝ) ^ (-m : ℤ) →
        (p : WittVector p k) ^ m ∣ w)
    {n : ℕ}
    (hn : 1 ≤ n)
    {Li : R → R} (hLi : IsColemanPolylog p n Li) {α : WittVector p k} (hα : IsUnit (1 - α)) {r : ℕ}
    (hr : 1 ≤ r) (hαr : α ^ p ^ r = α) :
    ∃ y : WittVector p k, Li (ι α) = ι ((p : WittVector p k) ^ n * y) ∧
      constantCoeff y = -(Ring.inverse (1 - constantCoeff α) *
        finitePolylog p n ((frobeniusEquiv k p).symm (constantCoeff α))) := by
  choose y hy hy' using fun i : ℕ =>
    besser_proposition_2_1_of_detects ι hι hdet hLi (isUnit_one_sub_pow (p := p) hα i)
  have hstep (i : ℕ) : Li (ι (α ^ p ^ (i + 1))) =
      (p : R) ^ n * (Li (ι (α ^ p ^ i)) - ι (y i)) := by
    have hinv : (p : R) ^ n * algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ = 1 := by
      rw [← map_natCast (algebraMap ℚ_[p] R) p, ← map_pow, ← map_mul, mul_inv_cancel₀, map_one]
      exact pow_ne_zero _ (mod_cast hp.out.ne_zero)
    rw [hy i, ← map_pow ι, ← pow_mul, ← pow_succ]
    linear_combination -(Li (ι (α ^ p ^ (i + 1)))) * hinv
  have hw (j : ℕ) : ∃ w : WittVector p k, Li (ι (α ^ p ^ (j + 1))) =
      (p : R) ^ ((j + 1) * n) * Li (ι α) + ι ((p : WittVector p k) ^ n * w) ∧
        constantCoeff w = -constantCoeff (y j) := by
    induction j with
    | zero =>
      refine ⟨-y 0, ?_, map_neg _ _⟩
      rw [hstep 0]
      simp only [pow_zero, pow_one, map_mul, map_pow, map_natCast, map_neg, zero_add, one_mul]
      ring
    | succ j ih =>
      obtain ⟨w, h1, -⟩ := ih
      refine ⟨(p : WittVector p k) ^ n * w - y (j + 1), ?_, ?_⟩
      · rw [hstep (j + 1), h1]
        simp only [map_mul, map_pow, map_natCast, map_sub]
        ring
      · rw [map_sub, map_mul, map_pow, map_natCast, CharP.cast_eq_zero, zero_pow (by omega),
          zero_mul, zero_sub]
  obtain ⟨j, rfl⟩ : ∃ j, r = j + 1 := ⟨r - 1, by omega⟩
  obtain ⟨w, h1, h2⟩ := hw j
  rw [hαr] at h1
  have hexp : (j + 1) * n ≠ 0 := by positivity
  have hu0 : constantCoeff (1 - (p : WittVector p k) ^ ((j + 1) * n)) = (1 : k) := by
    rw [map_sub, map_one, map_pow, map_natCast, CharP.cast_eq_zero, zero_pow hexp, sub_zero]
  have hu : IsUnit (1 - (p : WittVector p k) ^ ((j + 1) * n)) := by
    refine isUnit_of_isUnit_constantCoeff ?_
    rw [hu0]; exact isUnit_one
  set v := Ring.inverse (1 - (p : WittVector p k) ^ ((j + 1) * n)) with hv
  have hv1 : v * (1 - (p : WittVector p k) ^ ((j + 1) * n)) = 1 := Ring.inverse_mul_cancel _ hu
  have hv0 : constantCoeff v = (1 : k) := by
    have := congrArg constantCoeff hv1
    rwa [map_mul, hu0, mul_one, map_one] at this
  refine ⟨v * w, ?_, ?_⟩
  · have := congrArg ι hv1
    simp only [map_mul, map_sub, map_one, map_pow, map_natCast] at this h1 ⊢
    linear_combination (ι v) * h1 - Li (ι α) * this
  · have hs : (frobeniusEquiv k p).symm (constantCoeff α) = constantCoeff α ^ p ^ j := by
      rw [RingEquiv.symm_apply_eq, _root_.frobeniusEquiv_apply, frobenius_def, ← pow_mul,
          ← pow_succ,
        ← map_pow, hαr]
    have hs2 : (constantCoeff α ^ p ^ j) ^ p = constantCoeff α := by
      rw [← pow_mul, ← pow_succ, ← map_pow, hαr]
    rw [map_mul, hv0, one_mul, h2, hy' j, map_pow, hs2, hs]

end MathlibExt.PadicPolylog
