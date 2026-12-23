import QOU.Transcendental.BraidsAndKnots.NilAssociatorKZ

/-!
# Drinfeld's theorem: a rational associator at every level

Beans `qou-3fdg`, `qou-tnz5`. The statement is about rational noncommutative polynomials only. The proof
takes the group-like `ℂ`-associators of the KZ connection (`KZAssociatorExists ℂ`) and descends to `ℚ`
(`rational_associator_of_kz`).

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §5
-/

namespace QOU.BraidsAndKnots.RationalAssociator

/-- **There is a rational associator at every level** (Drinfeld). For every `N ≥ 2` there is a rational
group-like `Φ` that satisfies the pentagon, the hexagon with `exp(x/2)` and the inversion modulo words of
length `N`. -/
theorem exists_rational_associator {N : ℕ} (hN : 2 ≤ N) :
    ∃ Φ : FreeAlgebra ℚ (Fin 2), AssocU4 N (expHalfTrunc N) Φ ∧
      QOU.BraidsAndKnots.RationalAssociator.GL N Φ :=
  KZTowerTarget.rational_associator_of_kz (K := ℂ) hN

end QOU.BraidsAndKnots.RationalAssociator
