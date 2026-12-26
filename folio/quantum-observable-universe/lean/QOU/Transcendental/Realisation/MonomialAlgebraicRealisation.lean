import QOU.Core.MonomialAlgebraicCut
import QOU.Transcendental.Realisation.ConjectureCutRealisation
import QOU.Transcendental.Realisation.ConjectureCutRealisation.CutsConvergeIff

/-!
# QOU.Transcendental.Realisation.MonomialAlgebraicRealisation — the cut form means "algebraic"

Bean `qou-tnz2`. For located cuts with nonzero real points,
`MonomialAlgebraicCut f c ↔ IsAlgebraic ℚ (∏ⱼ xⱼ ^ fⱼ)` (`monomialAlgebraicCut_iff`).

Archimedean step: T2 exists_unique_real

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.MonomialAlgebraicRealisation

open QOU.Core.LawvereCut QOU.Core.ConjectureCutForms QOU.Core.MonomialAlgebraicCut
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation

variable {n : ℕ}

theorem zpow_eq_div (f : Fin n → ℤ) (x : Fin n → ℝ) (hx : ∀ j, x j ≠ 0) :
    ∏ j, x j ^ f j = (∏ j, x j ^ pos f j) / ∏ j, x j ^ neg f j := by
  rw [eq_div_iff (Finset.prod_ne_zero_iff.mpr fun j _ => pow_ne_zero _ (hx j)),
    ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun j _ => ?_
  have : f j = (pos f j : ℤ) - (neg f j : ℤ) := by
    simp only [pos, neg]; omega
  rw [this, zpow_sub₀ (hx j), zpow_natCast, zpow_natCast, div_mul_cancel₀ _ (pow_ne_zero _ (hx j))]

theorem evalR_homog (f : Fin n → ℤ) (P : Polynomial ℚ) (x : Fin n → ℝ) (hx : ∀ j, x j ≠ 0) :
    evalR (homog f P) x =
      (∏ j, x j ^ neg f j) ^ P.natDegree * Polynomial.aeval (∏ j, x j ^ f j) P := by
  set A := ∏ j, x j ^ pos f j
  set B := ∏ j, x j ^ neg f j
  have hB : B ≠ 0 := Finset.prod_ne_zero_iff.mpr fun j _ => pow_ne_zero _ (hx j)
  rw [zpow_eq_div f x hx, Polynomial.aeval_eq_sum_range, Finset.mul_sum]
  simp only [evalR, homog, MvPolynomial.eval_map, MvPolynomial.eval₂_sum, MvPolynomial.eval₂_mul,
    MvPolynomial.eval₂_C, MvPolynomial.eval₂_prod, MvPolynomial.eval₂_pow, MvPolynomial.eval₂_X]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ P.natDegree := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  have h1 : ∏ j, x j ^ (i * pos f j + (P.natDegree - i) * neg f j) =
      A ^ i * B ^ (P.natDegree - i) := by
    simp only [A, B, ← Finset.prod_pow, ← Finset.prod_mul_distrib, pow_add, pow_mul']
  have h2 : B ^ P.natDegree = B ^ (P.natDegree - i) * B ^ i := by
    rw [← pow_add, Nat.sub_add_cancel hi']
  rw [h1, Algebra.smul_def, div_pow, h2]
  rw [show (∏ j, x j ^ pos f j) = A from rfl, show (∏ j, x j ^ neg f j) = B from rfl]
  field_simp

/-- **The cut form is algebraicity of the real monomial.** -/
theorem monomialAlgebraicCut_iff (f : Fin n → ℤ) (c : Fin n → Cut ℚ) (hc : ∀ j, (c j).Located)
    (hx : ∀ j, realiseTuple c hc j ≠ 0) :
    MonomialAlgebraicCut f c ↔ IsAlgebraic ℚ (∏ j, realiseTuple c hc j ^ f j) := by
  have hB : (∏ j, realiseTuple c hc j ^ neg f j) ^ (0 + 1) ≠ 0 := by
    simpa using Finset.prod_ne_zero_iff.mpr fun j _ => pow_ne_zero _ (hx j)
  unfold MonomialAlgebraicCut IsAlgebraic
  simp only [polyApart_iff _ c hc, not_not, evalR_homog f _ _ hx]
  constructor
  · rintro ⟨P, hP, h0⟩
    refine ⟨P, hP, ?_⟩
    rcases mul_eq_zero.mp h0 with h | h
    · exact absurd (pow_eq_zero_iff'.mp h).1
        (Finset.prod_ne_zero_iff.mpr fun j _ => pow_ne_zero _ (hx j))
    · exact h
  · rintro ⟨P, hP, h0⟩
    exact ⟨P, hP, by rw [h0, mul_zero]⟩

end QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
