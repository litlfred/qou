import QOU.BraidsAndKnots.RationalAssociator.AllLevels
import QOU.BraidsAndKnots.RationalAssociator.FurushoSingleLevel
import QOU.BraidsAndKnots.RationalAssociator.QuasiYBE

/-!
# The associator tower hypotheses, discharged

Beans `qou-rat8`, `qou-3fdg`. Several results of `RationalAssociator/` take as hypothesis a tower
of associators: `GroupLikeKAssociatorTower K E` (one group-like `K`-associator for `E N` modulo
each `N ≥ 2`) or the class `KZAssociatorExists K`. Bar-Natan's degree step (his Conjecture 1,
audit §17s) was the missing input for `E = expHalfTrunc`. Drinfeld's theorem
(`exists_rational_associator`, `AllLevels.lean`) now gives the tower, so for `expHalfTrunc` these
hypotheses hold over every commutative `ℚ`-algebra:

* `groupLikeKAssociatorTower_expHalfTrunc K`: the tower over any commutative `ℚ`-algebra `K`,
  by base change `Φ ↦ 1 ⊗ Φ` of the rational associators.
* `instance : KZAssociatorExists K` for every commutative `ℚ`-algebra `K` (the instance for `ℂ`
  in `NilAssociatorKZ.lean` is the archimedean input of `AllLevels.lean`).
* `rational_associator_compatible_expHalfTrunc`, `quasiYBE_compatible_expHalfTrunc`: one
  compatible sequence of rational associators, with the quasi-Yang–Baxter identity at each level.

The proof of `AllLevels.lean` goes through the KZ associator over `ℂ` (one archimedean step). An
algebraic proof of the degree step, degree by degree, which is what Bar-Natan's Conjecture 1
asks for, is not given; only its consequence for the tower is.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct KZTowerTarget Friedrichs

local notation "F2" => FreeAlgebra ℚ (Fin 2)

variable (K : Type*) [CommRing K] [Algebra ℚ K]

/-- **The tower for `exp(t/2)` over every commutative `ℚ`-algebra.** -/
theorem groupLikeKAssociatorTower_expHalfTrunc : GroupLikeKAssociatorTower K expHalfTrunc :=
  ⟨fun _ hN => (exists_rational_associator hN).elim fun Φ h =>
    ⟨(1 : K) ⊗ₜ Φ, assocK_of_assocU4 h.1, GLK_of_GL h.2⟩⟩

/-- **The KZ hypothesis holds over every commutative `ℚ`-algebra.** -/
instance kzAssociatorExists_of_algebra : KZAssociatorExists K :=
  kzAssociatorExists_iff_tower.2 (groupLikeKAssociatorTower_expHalfTrunc K)

/-- **One compatible sequence of rational associators for `exp(t/2)`**: `Φ N` is an associator in
`U4 N` for `expHalfTrunc N`, group-like modulo `FF2 N`, and `Φ (N + 1) − Φ N ∈ FF N`. -/
theorem rational_associator_compatible_expHalfTrunc :
    ∃ Φ : ℕ → F2, (∀ N, 2 ≤ N → AssocU4 N (expHalfTrunc N) (Φ N) ∧ RationalAssociator.GL N (Φ N)) ∧
      ∀ N, 1 ≤ N → Φ (N + 1) - Φ N ∈ FF N :=
  rational_associator_compatible_of_groupLikeTower expFamily_expHalfTrunc
    (groupLikeKAssociatorTower_expHalfTrunc ℚ)

/-- **Quasi-Yang–Baxter along a compatible rational sequence for `exp(t/2)`.** -/
theorem quasiYBE_compatible_expHalfTrunc :
    ∃ Φ : ℕ → F2,
      (∀ N, 2 ≤ N → AssocU4 N (expHalfTrunc N) (Φ N) ∧ RationalAssociator.GL N (Φ N) ∧
        eval (t N 0) 0 (expHalfTrunc N) * (eval (t N 1) (t N 0) (Φ N) *
            eval (t N 1) 0 (expHalfTrunc N) * eval (t N 3) (t N 1) (Φ N) *
            eval (t N 3) 0 (expHalfTrunc N) * eval (t N 0) (t N 3) (Φ N)) =
          eval (t N 3) (t N 0) (Φ N) * eval (t N 3) 0 (expHalfTrunc N) *
            eval (t N 1) (t N 3) (Φ N) * eval (t N 1) 0 (expHalfTrunc N) *
            eval (t N 0) (t N 1) (Φ N) * eval (t N 0) 0 (expHalfTrunc N)) ∧
      ∀ N, 1 ≤ N → Φ (N + 1) - Φ N ∈ FF N :=
  quasiYBE_compatible_of_groupLikeTower expFamily_expHalfTrunc
    (groupLikeKAssociatorTower_expHalfTrunc ℚ)

end QOU.BraidsAndKnots.RationalAssociator
