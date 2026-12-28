import QCalculus.HabiroCyclotomicSeries

/-!
# Cyclotomic series in the Habiro ring, in one statement

`habiro_cyclotomic_series` states every item of the page of that name, over a commutative ring.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QCalculus.HabiroSeries

open Polynomial Finset

/-- **The Habiro ring.** (1) `q` is a unit. (2) A cyclotomic series is the finite sum of its first `N`
terms at level `N`, and longer finite sums agree with it there. (3) At a root `ζ` of the `N`-th
cyclotomic polynomial the evaluation is a ring homomorphism, and on a series it is the finite sum of
the first `N` terms, or of any larger number. (4) The values of the series of the trefoil and of the
figure eight, and of `q⁻¹`. -/
theorem habiro_cyclotomic_series {R : Type*} [CommRing R] :
    (IsUnit (q : Habiro R) ∧ (q : Habiro R) * qInv = 1) ∧
    (∀ a : ℕ → Habiro R,
      (∀ N : ℕ, ((series a : Habiro R) : ∀ N, R[X] ⧸ level R N) N =
        ∑ n ∈ range N, (a n : ∀ N, R[X] ⧸ level R N) N * Ideal.Quotient.mk (level R N) (qPoch R n)) ∧
      ∀ N M : ℕ, N ≤ M → ((series a : Habiro R) : ∀ N, R[X] ⧸ level R N) N =
        ((∑ n ∈ range M, a n * poch q n : Habiro R) : ∀ N, R[X] ⧸ level R N) N) ∧
    ∀ {S : Type*} [CommRing S] [Algebra R S] {N : ℕ} (hN : N ≠ 0) {ζ : S}
      (hζ : aeval ζ (cyclotomic N R) = 0),
      ((∀ p : R[X], evalRoot hN ζ hζ (ofPoly p) = aeval ζ p) ∧
        (∀ x y : Habiro R, ((x : Habiro R) : ∀ N, R[X] ⧸ level R N) N = (y : ∀ N, R[X] ⧸ level R N) N →
          evalRoot hN ζ hζ x = evalRoot hN ζ hζ y) ∧
        evalRoot hN ζ hζ (q : Habiro R) = ζ ∧
        ∀ (a : ℕ → Habiro R) (M : ℕ), N ≤ M →
          evalRoot hN ζ hζ (series a) = ∑ n ∈ range M, evalRoot hN ζ hζ (a n) * poch ζ n) ∧
      evalRoot hN ζ hζ (series fun _ => 1) = ∑ n ∈ range N, poch ζ n ∧
      evalRoot hN ζ hζ (qInv : Habiro R) = ζ ^ (N - 1) ∧
      evalRoot hN ζ hζ (series fun n => poch qInv n) =
        ∑ n ∈ range N, poch (ζ ^ (N - 1)) n * poch ζ n :=
  ⟨⟨isUnit_q, q_mul_qInv⟩, fun a => ⟨fun _ => rfl, fun _ _ h => series_apply_eq_trunc a h⟩,
    fun hN _ hζ => ⟨⟨evalRoot_ofPoly hN hζ, fun x y h => by rw [evalRoot_apply, evalRoot_apply, h],
      evalRoot_q hN hζ, fun a _ hM => evalRoot_series_eq_sum_of_le hN hζ a hM⟩,
      evalRoot_trefoil hN hζ, evalRoot_qInv_eq_pow_pred hN hζ, evalRoot_figureEight_pow_pred hN hζ⟩⟩

end QCalculus.HabiroSeries
