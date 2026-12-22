import QOU.BraidsAndKnots.RationalAssociator.KZLevelSix
import QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget

/-!
# The KZ associator tower below level seven

`KZAssociatorExists K` asks, for every truncation level `N ≥ 2`, for a group-like `K`-associator
modulo degree `N` for the exponential `e^{X/2}` (cited result: Drinfeld 1991 §5, Drinfeld 1990
§2). The levels `N ≤ 6` are proved in `KZLevelFive` and `KZLevelSix` from explicit rational
associators. Hence the class is equivalent to its levels `N ≥ 7`. `KZLevelTen.lean` proves the levels `N ≤ 10`
and so sharpens this to `N ≥ 11` (`kzAssociatorExists_of_eleven_le`).
-/

namespace QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget

open QOU.BraidsAndKnots.RationalAssociator TensorProduct

/-- `KZAssociatorExists K` reduces to the levels `N ≥ 7`. -/
theorem kzAssociatorExists_of_seven_le (K : Type*) [Field K] [Algebra ℚ K]
    (h7 : ∀ N : ℕ, 7 ≤ N →
      ∃ Ψ : K ⊗[ℚ] FreeAlgebra ℚ (Fin 2), AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ) :
    KZAssociatorExists K :=
  ⟨fun N hN => if h : N ≤ 6 then kzAssociatorExists_le_six K N hN h else h7 N (by omega)⟩

end QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget
