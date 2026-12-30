import BraidKnotOctonion.LaplaceDualEveryItem
import QOU.Core.MomentTransformUnique

/-!
# The Fourier transform of an endomorphism and of a sequence: every item in one theorem

`fourier_every_item` states `prop:categorical-fourier-transform-exists` for the Jackson integers of an
element `q` of a commutative ring and the Gaussian binomial coefficients.
-/

set_option autoImplicit false

namespace QOU.Core.LaplaceProductObstruction

open Finset PowerSeries

open MathlibExt.HasseSchmidtAndQDividedPowerRMatrix (qBinom)

variable {R : Type*} [CommRing R]

/-- **`prop:categorical-fourier-transform-exists`, every item.** Let the Jackson integers `[n]_q`, `n ≥ 1`,
be units of `R`, let `e n` be the inverse of `[n]_q!`, let `i² = -1`, and let `tr` be an `R`-linear trace on
an `R`-algebra `A`. Then `F[f](ξ) = tr (exp_q(i ξ X) f) = Σ iⁿ eₙ tr (Xⁿ f) ξⁿ = L[f](-i ξ)` for every
`f` in `A`. On sequences, `F[m](ξ) = L[m](-i ξ)` is a bijection onto `R⟦ξ⟧` and
`F[m ∗ m'] = F[m] F[m']`. The two transforms agree: `F[f]` is `F` of the moments `tr (Xⁿ f)`. -/
theorem fourier_every_item (q i : R) (hq : ∀ n, IsUnit (jackson q (n + 1))) (hi : i ^ 2 = -1) :
    ∃! e : ℕ → R, (∀ n, e n * ∏ k ∈ range n, jackson q (k + 1) = 1) ∧
      ∃ (L F : (ℕ → R) → R⟦X⟧) (star : (ℕ → R) → (ℕ → R) → ℕ → R),
        (∀ m n, coeff n (L m) = (-1) ^ n * e n * m n) ∧
        (∀ m, F m = rescale (-i) (L m)) ∧
        (∀ m m' n, star m m' n =
          ∑ p ∈ antidiagonal n, qBinom q n p.1 * (m p.1 * m' p.2)) ∧
        Function.Bijective F ∧ (∀ m m', F (star m m') = F m * F m') ∧
        ∀ {A : Type*} [Ring A] [Algebra R A] (tr : A → R), IsTrace tr → ∀ Y f : A,
          (∀ n, tr ((e n • (i • Y) ^ n) * f) = i ^ n * e n * tr (Y ^ n * f)) ∧
          PowerSeries.mk (fun n => tr ((e n • (i • Y) ^ n) * f)) =
            rescale (-i) (PowerSeries.mk fun n => tr ((e n • (-Y) ^ n) * f)) ∧
          PowerSeries.mk (fun n => tr ((e n • (i • Y) ^ n) * f)) = F fun n => tr (Y ^ n * f) := by
  obtain ⟨e, ⟨he, L, star, hL, hstar, hbij, hmul⟩, huniq⟩ := dual_laplace_every_item q hq
  have hF : ∀ (m : ℕ → R) n, coeff n (rescale (-i) (L m)) = i ^ n * e n * m n := fun m n => by
    rw [coeff_rescale, hL, ← mul_assoc, ← mul_assoc, ← mul_pow, neg_mul_neg, mul_one]
  have hr : Function.Bijective (rescale (-i) : R⟦X⟧ → R⟦X⟧) := by
    have hc : ∀ f : R⟦X⟧, rescale i (rescale (-i) f) = f ∧ rescale (-i) (rescale i f) = f := fun f => by
      have h1 : -i * i = 1 := by linear_combination -hi
      constructor <;> ext n <;>
        rw [coeff_rescale, coeff_rescale, ← mul_assoc, ← mul_pow]
      · rw [mul_comm i, h1, one_pow, one_mul]
      · rw [h1, one_pow, one_mul]
    exact Function.bijective_iff_has_inverse.2 ⟨rescale i, fun f => (hc f).1, fun f => (hc f).2⟩
  refine ⟨e, ⟨he, L, fun m => rescale (-i) (L m), star, hL, fun _ => rfl, hstar, hr.comp hbij,
    fun m m' => by simp only [hmul, map_mul], fun {A} _ _ tr ht Y f => ?_⟩, fun e' h => ?_⟩
  · have h1 : ∀ n, tr ((e n • (i • Y) ^ n) * f) = i ^ n * e n * tr (Y ^ n * f) := fun n => by
      rw [smul_pow, smul_smul, smul_mul_assoc, ht.smul, mul_comm (e n)]
    refine ⟨h1, ?_, ?_⟩
    · ext n
      rw [coeff_rescale, coeff_mk, coeff_mk, h1, ← neg_one_smul R Y, smul_pow, smul_smul, smul_mul_assoc,
        ht.smul, mul_comm (e n), ← mul_assoc, ← mul_assoc, ← mul_pow, neg_mul_neg, mul_one]
    · ext n
      rw [coeff_mk, h1, hF]
  · obtain ⟨h1, L', F', star', hL', -, hs', -, hm', -⟩ := h
    have hu := fun n => (IsUnit.prod_iff.2 fun k _ => hq k : IsUnit (∏ k ∈ range n, jackson q (k + 1)))
    exact funext fun n => (hu n).mul_right_cancel ((h1 n).trans (he n).symm)

end QOU.Core.LaplaceProductObstruction
