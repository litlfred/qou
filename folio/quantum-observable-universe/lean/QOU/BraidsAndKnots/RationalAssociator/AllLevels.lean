import QOU.BraidsAndKnots.RationalAssociator.FormalSeries
import QOU.BraidsAndKnots.RationalAssociator.GeneralStep
import QOU.Transcendental.BraidsAndKnots.NilAssociatorKZ

/-!
# Drinfeld's theorem: a rational associator exists

Beans `qou-3fdg`, `qou-tnz5`. The statements are about rational noncommutative polynomials and series
only. The proofs take the group-like `ℂ`-associators of the KZ connection (`KZAssociatorExists ℂ`) and
descend to `ℚ`.

* `exists_formal_rational_associator`: one group-like series in `ℚ⟪X, Y⟫` satisfies the inversion, the
  pentagon and the hexagon with `exp(x/2)`. This is Drinfeld's theorem. The second hexagon follows from the
  first and the inversion (`AssocU4.second_hexagon`).
* `exists_formal_extension`: every rational associator modulo words of length `d ≥ 3` extends to such a
  series.
* `exists_rational_associator`: the statement modulo words of one length `N`.
* `exists_lift_next_level`, `rationalTower` and the obstruction statements: the results of
  `ExpHalfTrunc.lean` and `GeneralStep.lean` for `exp(x/2)`, with no hypothesis.

A proof that stays inside algebra, degree by degree, is not given here.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §5
-/

namespace QOU.BraidsAndKnots.RationalAssociator

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- Group-like associators over `ℂ` at every level, from the KZ connection. -/
theorem complexTower : GroupLikeKAssociatorTower ℂ expHalfTrunc :=
  KZTowerTarget.KZAssociatorExists.tower

/-- **Every rational associator extends to a formal one.** If `Φ` is a group-like associator modulo words
of length `d ≥ 3`, there is one series that is an associator and agrees with `Φ` below length `d`. -/
theorem exists_formal_extension {d : ℕ} (hd : 3 ≤ d) {Φ : F2} (hA : AssocU4 d (expHalfTrunc d) Φ)
    (hG : QOU.BraidsAndKnots.RationalAssociator.GL d Φ) :
    ∃ φ, IsFormalAssociator φ ∧ Φ - seriesTrunc φ d ∈ FF d :=
  exists_formal_extension_of_tower complexTower hd hA hG

/-- **There is a rational associator** (Drinfeld): one series with rational coefficients that is group-like
and satisfies the inversion, the pentagon and the hexagon with `exp(x/2)`. -/
theorem exists_formal_rational_associator : ∃ φ, IsFormalAssociator φ :=
  (exists_formal_extension le_rfl (expHalfTrunc_three ▸ assocU4_three) (GL_three _)).imp fun _ h => h.1

/-- **There is a rational associator at every level.** For every `N ≥ 2` there is a rational group-like `Φ`
that satisfies the inversion, the pentagon and the hexagon with `exp(x/2)` modulo words of length `N`. The
associators at all levels can be taken from one series (`exists_formal_rational_associator`). -/
theorem exists_rational_associator {N : ℕ} (hN : 2 ≤ N) :
    ∃ Φ : F2, AssocU4 N (expHalfTrunc N) Φ ∧ QOU.BraidsAndKnots.RationalAssociator.GL N Φ :=
  exists_formal_rational_associator.elim fun φ h => ⟨seriesTrunc φ N, h N hN⟩

/-- **One degree up**: for `d ≥ 3` a rational associator modulo words of length `d` extends to one modulo
words of length `d + 1`. -/
theorem exists_lift_next_level {d : ℕ} (hd : 3 ≤ d) {Φ : F2} (hA : AssocU4 d (expHalfTrunc d) Φ)
    (hG : QOU.BraidsAndKnots.RationalAssociator.GL d Φ) :
    ∃ x ∈ FF d, AssocU4 (d + 1) (expHalfTrunc (d + 1)) (Φ + x) ∧
      QOU.BraidsAndKnots.RationalAssociator.GL (d + 1) (Φ + x) :=
  exists_lift_expHalfTrunc_of_tower complexTower hd hA hG

/-- The rational tower of `GeneralStep.lean` exists. -/
theorem rationalTower : RationalTower := fun N => by
  obtain ⟨Φ, hA, hG⟩ := exists_rational_associator (N := N + 2) (by omega)
  exact ⟨Φ, (expFamily_expHalfTrunc.assocU4_iff (by omega)).1 (hA.trunc (by omega)), FF2_anti (by omega) hG⟩

theorem obstructionVanishesAt_expHalfTrunc {d : ℕ} (hd : 3 ≤ d) :
    ObstructionVanishesAt (expHalfTrunc (d + 1)) d :=
  obstructionVanishesAt_expHalfTrunc_of_tower complexTower hd

theorem furushoGroupStep_expHalfTrunc {d : ℕ} (hd : 3 ≤ d) :
    FurushoGroupStep (expHalfTrunc (d + 1)) d :=
  furushoGroupStep_expHalfTrunc_of_tower complexTower hd

theorem pentagonLiftVanishes_expHalfTrunc {d : ℕ} (hd : 3 ≤ d) :
    PentagonLiftVanishes (expHalfTrunc (d + 1)) d :=
  pentagonLiftVanishes_expHalfTrunc_of_tower complexTower hd

end QOU.BraidsAndKnots.RationalAssociator
