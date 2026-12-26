import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FirstOrder

/-!
# The coefficient of `h` in the square of the formal monodromy

`coeff_one_sq_sum`: let `T(h)` be the formal monodromy of `σ_j`. The coefficient of `h` in `T(h)²` is `4πi Ω_{j,j+1} S_j²` (`coeff_one_sq`), here written with the
coefficients of `T(h)`.

Archimedean step: T3 `coeff_one_sq_sum`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid PowerSeries

variable {m : ℕ}

theorem coeff_one_sq_sum {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] (D : BraidedResidues m A) (j : Fin m) :
    coeff 0 (D.formalRep (σ j) : A⟦X⟧) * coeff 1 (D.formalRep (σ j) : A⟦X⟧) + coeff 1 (D.formalRep (σ j) : A⟦X⟧) * coeff 0 (D.formalRep (σ j) : A⟦X⟧) =
      (4 * (Real.pi * Complex.I)) • (D.Ω j.castSucc j.succ * (D.S j * D.S j)) := by
  have h := D.coeff_one_sq j
  rw [coeff_mul, Finset.Nat.antidiagonal_succ, Finset.sum_cons, Finset.Nat.antidiagonal_zero] at h
  simp only [Finset.map_singleton, Finset.sum_singleton, Function.Embedding.prodMap, Function.Embedding.coeFn_mk, Prod.map] at h
  exact h

end KZHolonomy
