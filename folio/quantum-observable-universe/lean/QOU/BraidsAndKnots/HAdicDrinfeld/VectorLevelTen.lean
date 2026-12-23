import QOU.BraidsAndKnots.HAdicDrinfeld.VectorSpan
import QOU.BraidsAndKnots.RationalAssociator.KZLevelTen

/-!
# The conjugacy for `so(N)` and `sp(N)` modulo `c^5`, without a hypothesis on associators

Bean `qou-kzjb`. `exists_conjugate` for the explicit rational associator of level ten: for every element
`c` with `c^5 = 0` of a commutative `ℚ`-algebra, Drinfeld's crossings on `(k^N)^{⊗(p+2)}` are conjugate
to Jimbo's `R`-matrices.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KohnoBCD.BMWTensor
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow)

universe u

attribute [local instance 10] ratEnd

/-- The series `exp(x/2)` has a nonzero linear term. -/
lemma expHalfTrunc_linear {M : ℕ} (hM : 2 ≤ M) :
    (eval (Polynomial.X : Polynomial ℚ) 0 (expHalfTrunc M)).coeff 1 ≠ 0 := by
  have h (n : ℕ) : (eval (Polynomial.X : Polynomial ℚ) 0
      (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹ • FreeAlgebra.ι ℚ 0 ^ n)).coeff 1 =
        if 1 = n then (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹) else 0 := by
    have h0 : eval (Polynomial.X : Polynomial ℚ) 0 (FreeAlgebra.ι ℚ 0) = Polynomial.X := by
      simp [eval]
    rw [map_smul, map_pow, h0, Polynomial.coeff_smul, Polynomial.coeff_X_pow, smul_eq_mul, mul_ite,
      mul_one, mul_zero]
  rw [expHalfTrunc, map_sum, Polynomial.finset_sum_coeff, Finset.sum_congr rfl fun n _ => h n,
    Finset.sum_ite_eq, if_pos (Finset.mem_range.mpr (by omega))]
  norm_num

/-- **Conjugacy modulo `c^5`**, for the explicit associator `phi9Poly`. -/
theorem exists_conjugate_ten {N : ℕ} {t : VecType} (ht : t.Valid N) (hN : N ≠ 0) {k : Type u}
    [CommRing k] [Algebra ℚ k] {c : k} (hc : c ^ 5 = 0) :
    ∃ (s : kˣ) (a' : k), (s : k) = eval (c * algebraMap ℚ k (1 / 2)) 0 (expHalfTrunc 10) ∧
      (∃ y, a' - 1 = c * y) ∧ ∀ p, ∃ U : (Module.End k (TPow k (Fin N → k) (p + 2)))ˣ,
      ∀ i : Fin (p + 1),
        vCross t N c (expHalfTrunc 10) phi9Poly p (flipIdx p i) * U = U * jCross t s N p i ∧
        (a' • vCap t N c phi9Poly p (flipIdx p i)) * U = U * jCap t s N p i := by
  have hE : FreeAlgebra.algebraMapInv (expHalfTrunc 10) = 1 :=
    algebraMapInv_expHalfTrunc (by omega)
  obtain ⟨a', h⟩ := exists_conjugate ht hN hE assocU4_ten
    (expHalfTrunc_linear (by omega)) hc (by omega) (pow_eq_zero_of_le (by omega) hc)
  exact ⟨_, a', rfl, h⟩

end QOU.BraidsAndKnots.HAdicDrinfeld
