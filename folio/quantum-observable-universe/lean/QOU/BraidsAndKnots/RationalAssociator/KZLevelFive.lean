import QOU.BraidsAndKnots.RationalAssociator.ExplicitLevelFive

/-!
# The KZ hypothesis at levels `2` to `5`

The cited result `KZAssociatorExists K` (Drinfeld 1991 §5; Drinfeld 1990 §2) asserts that for
every `N ≥ 2` there is a `K`-associator modulo `N` for the exponential `expHalfTrunc N`, that is
`exp(X/2)` truncated at degree `N`, which is group-like modulo `FF2K K N`. This file proves the
cases `N = 2, 3, 4, 5` over every commutative `ℚ`-algebra `K` (every field with an
`Algebra ℚ K` structure), with no analysis: each is the base change `1 ⊗ Φ` of an explicit
rational associator.

* `N = 2, 3, 4`: `Φ = 1 + [X, Y]/24` (`assocU4_three`, `assocU4_four`, `GL_three`, `GL_four`);
  level `2` is the truncation of level `3`.
* `N = 5`: `Φ = Φ₅ = 1 + [X, Y]/24 + (degree-`4` Lie terms)` (`assocU4_five`, `GL_five`).

`kzAssociatorExists_le_five` packages the four levels. The levels `N ≥ 6` are not proved here.
They are proved in every degree from Drinfeld's theorem (`kzAssociatorExists_of_algebra`,
`AllLevelsTower.lean`).

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- `1 + [X, Y]/24` is a rational associator modulo `2` for `expHalfTrunc 2`: the truncation of
the level-`3` associator. -/
theorem assocU4_two : AssocU4 2 (expHalfTrunc 2) (phiPoly (1 / 24)) := by
  have h3 : AssocU4 3 (expHalfTrunc 3) (phiPoly (1 / 24)) := by
    rw [expHalfTrunc_three]; exact assocU4_three
  exact (expFamily_expHalfTrunc.assocU4_iff (by norm_num : 2 ≤ 3)).1
    (h3.trunc (by norm_num : 2 ≤ 3))

/-- `1 + c·[X, Y]` is group-like modulo `FF2 2`. -/
theorem GL_two (c : ℚ) : GL 2 (phiPoly c) :=
  FF2_anti (by norm_num : 2 ≤ 3) (GL_three c)

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- **The KZ hypothesis at level `2`.** Over every commutative `ℚ`-algebra `K` there is a group-like
`K`-associator modulo `2` for `expHalfTrunc 2`: the base change of `1 + [X, Y]/24`. -/
theorem kzLevel_two :
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K 2 (expHalfTrunc 2) Ψ ∧ GLK K 2 Ψ :=
  ⟨(1 : K) ⊗ₜ phiPoly (1 / 24), assocK_of_assocU4 assocU4_two, GLK_of_GL (GL_two _)⟩

/-- **The KZ hypothesis at level `4`.** Over every commutative `ℚ`-algebra `K` there is a group-like
`K`-associator modulo `4` for `expHalfTrunc 4`: the base change of `1 + [X, Y]/24`. -/
theorem kzLevel_four :
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K 4 (expHalfTrunc 4) Ψ ∧ GLK K 4 Ψ :=
  ⟨(1 : K) ⊗ₜ phiPoly (1 / 24), assocK_of_assocU4 assocU4_four, GLK_of_GL (GL_four _)⟩

/-- **The KZ hypothesis at level `5`.** Over every commutative `ℚ`-algebra `K` there is a group-like
`K`-associator modulo `5` for `expHalfTrunc 5`: the base change of `Φ₅`. -/
theorem kzLevel_five :
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K 5 (expHalfTrunc 5) Ψ ∧ GLK K 5 Ψ :=
  ⟨(1 : K) ⊗ₜ phi5Poly, assocK_of_assocU4 assocU4_five, GLK_of_GL GL_five⟩

variable (K) in
/-- **The KZ hypothesis at levels `2` to `5`.** For every commutative `ℚ`-algebra `K` and every
`N` with `2 ≤ N ≤ 5` there is a `K`-associator modulo `N` for `expHalfTrunc N`, group-like
modulo `FF2K K N`. This is the statement of `KZAssociatorExists K` restricted to `N ≤ 5`. -/
theorem kzAssociatorExists_le_five : ∀ N : ℕ, 2 ≤ N → N ≤ 5 →
    ∃ Ψ : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Ψ ∧ GLK K N Ψ := by
  intro N h2 h5
  interval_cases N
  · exact kzLevel_two
  · exact kzLevel_three
  · exact kzLevel_four
  · exact kzLevel_five

end QOU.BraidsAndKnots.RationalAssociator
