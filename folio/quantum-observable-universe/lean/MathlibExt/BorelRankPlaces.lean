import MathlibExt.BorelRank
import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem

/-!
# Borel's rank formula on the infinite places of a number field

Borel's theorem (`borel1974`, §12.2) gives the rank of `K_{2n-1}(𝓞 F)` for `n ≥ 2` as
`r₂` for even `n` and `r₁ + r₂` for odd `n`. This file defines that number from the
infinite places of `F` themselves, `borelRankOfPlaces F n`, and proves what the formula
says about them. It does not prove Borel's theorem: nothing here mentions a `K`-group.

* Two consecutive values add up to the degree `[F : ℚ]`.
* The case `n = 1` is not covered by Borel's theorem. There the group is the unit group
  `(𝓞 F)ˣ`, and Dirichlet's unit theorem (Mathlib) gives its rank as `r₁ + r₂ - 1`, one
  less than the value of the formula at `n = 1`.
-/

namespace BorelRank

open NumberField NumberField.InfinitePlace

variable (F : Type*) [Field F] [NumberField F]

/-- The number `r₂` (even `n`) or `r₁ + r₂` (odd `n`), where `r₁` and `r₂` count the real
and the complex places of `F`. For `n ≥ 2` Borel's theorem, not proved here, identifies it
with the rank of `K_{2n-1}(𝓞 F)`. -/
noncomputable def borelRankOfPlaces (n : ℕ) : ℕ :=
  borelRankPredicted n (nrRealPlaces F) (nrComplexPlaces F)

variable {F}

theorem borelRankOfPlaces_of_even {n : ℕ} (hn : Even n) :
    borelRankOfPlaces F n = nrComplexPlaces F := by
  simp [borelRankOfPlaces, borelRankPredicted, Nat.even_iff.mp hn]

/-- For odd `n` the formula counts all infinite places. -/
theorem borelRankOfPlaces_of_odd {n : ℕ} (hn : Odd n) :
    borelRankOfPlaces F n = Fintype.card (InfinitePlace F) := by
  rw [card_eq_nrRealPlaces_add_nrComplexPlaces]
  simp [borelRankOfPlaces, borelRankPredicted, Nat.odd_iff.mp hn]

variable (F)

/-- Two consecutive values of the formula add up to the degree of the field. -/
theorem borelRankOfPlaces_add_succ (n : ℕ) :
    borelRankOfPlaces F n + borelRankOfPlaces F (n + 1) = Module.finrank ℚ F := by
  rw [← card_add_two_mul_card_eq_rank F]
  rcases Nat.even_or_odd n with hn | hn
  · rw [borelRankOfPlaces_of_even hn, borelRankOfPlaces_of_odd hn.add_one,
      card_eq_nrRealPlaces_add_nrComplexPlaces]
    omega
  · rw [borelRankOfPlaces_of_odd hn, borelRankOfPlaces_of_even hn.add_one,
      card_eq_nrRealPlaces_add_nrComplexPlaces]
    omega

-- Mathlib's own build setting; the `ℤ`-module structure below is not found without it.
set_option maxSynthPendingDepth 3 in
/-- **Dirichlet's unit theorem, compared with the formula at `n = 1`.** The unit group of
`𝓞 F` modulo torsion has rank one less than `borelRankOfPlaces F 1 = r₁ + r₂`. This is
Dirichlet's theorem, not a case of Borel's, which starts at `n = 2`. -/
theorem finrank_units_modTorsion_add_one :
    Module.finrank ℤ (Additive ((𝓞 F)ˣ ⧸ Units.torsion F)) + 1 = borelRankOfPlaces F 1 := by
  rw [Units.rank_modTorsion, Units.rank, borelRankOfPlaces_of_odd odd_one]
  exact Nat.succ_pred_eq_of_pos Fintype.card_pos

end BorelRank
