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
