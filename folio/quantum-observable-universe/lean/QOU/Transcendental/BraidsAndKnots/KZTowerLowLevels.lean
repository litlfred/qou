import QOU.BraidsAndKnots.RationalAssociator.KZLevelFive
import QOU.Transcendental.BraidsAndKnots.KZTowerTarget

/-!
# The KZ associator tower below level six

`KZAssociatorExists K` asks, for every truncation level `N ≥ 2`, for a group-like `K`-associator
modulo degree `N` for the exponential `e^{X/2}` (cited result: Drinfeld 1991 §5, Drinfeld 1990
§2). The levels `N ≤ 5` are proved in `KZLevelFive` from explicit rational associators. Hence the
class is equivalent to its levels `N ≥ 6`.
-/

namespace QOU.Transcendental.KZTowerTarget

open QOU.BraidsAndKnots.RationalAssociator TensorProduct

/-- `KZAssociatorExists K` reduces to the levels `N ≥ 6`. -/
theorem kzAssociatorExists_of_six_le (K : Type*) [Field K] [Algebra ℚ K]
    (h6 : ∀ N : ℕ, 6 ≤ N →
      ∃ Ψ : K ⊗[ℚ] FreeAlgebra ℚ (Fin 2), AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ) :
    KZAssociatorExists K :=
  ⟨fun N hN => if h : N ≤ 5 then kzAssociatorExists_le_five K N hN h else h6 N (by omega)⟩

end QOU.Transcendental.KZTowerTarget
