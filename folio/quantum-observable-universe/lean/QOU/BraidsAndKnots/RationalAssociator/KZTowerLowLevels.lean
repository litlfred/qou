import QOU.BraidsAndKnots.RationalAssociator.KZLevelTen
import QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget

/-!
# The KZ associator tower below level eleven

`KZAssociatorExists K` asks, for every truncation level `N ≥ 2`, for a group-like `K`-associator
modulo degree `N` for the exponential `e^{X/2}` (cited result: Drinfeld 1991 §5, Drinfeld 1990
§2). The levels `N ≤ 10` are proved in `KZLevelTen.lean` from one explicit rational associator
(`kzAssociatorExists_le_ten`), over every commutative `ℚ`-algebra. Hence the class is equivalent to
its levels `N ≥ 11` (`kzAssociatorExists_of_eleven_le`). The class itself holds over every commutative
`ℚ`-algebra (`kzAssociatorExists_of_algebra`, `AllLevelsTower.lean`), through the KZ associator over
`ℂ`; the levels here need no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct

/-- **The KZ hypothesis at the levels `N ≤ 10`**, over every commutative `ℚ`-algebra `K`. -/
theorem kzAssociatorExists_le_ten (K : Type*) [CommRing K] [Algebra ℚ K]
    (N : ℕ) (hN : N ≤ 10) :
    ∃ Ψ : K ⊗[ℚ] FreeAlgebra ℚ (Fin 2), AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ :=
  ⟨(1 : K) ⊗ₜ phi9Poly, assocK_of_assocU4 (assoc_GL_le_ten hN).1,
    GLK_of_GL (assoc_GL_le_ten hN).2⟩

namespace KZTowerTarget

variable (K : Type*) [CommRing K] [Algebra ℚ K]

/-- `KZAssociatorExists K` reduces to the levels `N ≥ 11`. -/
theorem kzAssociatorExists_of_eleven_le
    (h11 : ∀ N : ℕ, 11 ≤ N →
      ∃ Ψ : K ⊗[ℚ] FreeAlgebra ℚ (Fin 2), AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ) :
    KZAssociatorExists K :=
  ⟨fun N _ => if h : N ≤ 10 then kzAssociatorExists_le_ten K N h else h11 N (by omega)⟩

/-- `KZAssociatorExists K` reduces to the levels `N ≥ 7`, a weaker form of
`kzAssociatorExists_of_eleven_le`. -/
theorem kzAssociatorExists_of_seven_le
    (h7 : ∀ N : ℕ, 7 ≤ N →
      ∃ Ψ : K ⊗[ℚ] FreeAlgebra ℚ (Fin 2), AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ) :
    KZAssociatorExists K :=
  kzAssociatorExists_of_eleven_le K fun N hN => h7 N (by omega)

end KZTowerTarget

end QOU.BraidsAndKnots.RationalAssociator
