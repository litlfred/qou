import QOU.StandardModel.Particles.Composites
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The state of a meson

`def:categorical-meson`, `prop:meson-pair-state`. A meson is a quark strand and an antiquark strand
in the colour singlet. `V` has basis `u, d` (index `0, 1`), and `V*` is written as `V`, so a quark
or an antiquark of charge weight `+1` is `u` and one of weight `-1` is `d` (`letter`). The state of
a meson (`state`) is the product of the colour singlet of a rank-three module and the pair of
letters of its two strands.

* `state_pion_eq_kaon`: `π⁺` and `K⁺` have the same state. They differ in the recorded generation.
* `hopf_triplet`, `hopf_singlet`: the word `σ²` is the scalar `q²` on the isospin triplet and `q⁻²`
  on the singlet, so it does not tell `π⁺` from `K⁺` (`hopf_charged`).
* `hopf_neutral`: on the pair `du`, the letters of `K⁰`, the word `σ²` is not a scalar unless
  `q² = 1` (`neutral_not_eigen`). It mixes in the pair `ud`.
* `neutral_overlap`: `du` has a part along the singlet. `kaonZero_not_own` records that the two
  strands of `K⁰` have different generations.

That these states are the mesons of physics is a reading, not a theorem.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Particles.MesonPairState

open QOU.StandardModel.Particles

variable {R : Type*} [CommRing R]

/-- Isospin states of two strands. -/
abbrev V2 (R : Type*) := Fin 2 → Fin 2 → R

/-- The basis state with letters `i, j`. -/
def pair (i j : Fin 2) : V2 R := fun a b => if a = i ∧ b = j then 1 else 0

/-- The singlet `q·ud - du`. -/
def cup (q : R) : V2 R := q • pair 0 1 - pair 1 0

/-- The crossing: `uu ↦ q uu`, `ud ↦ du`, `du ↦ ud + (q - q⁻¹) du`, `dd ↦ q dd`. -/
def cross (q qi : R) (f : V2 R) : V2 R :=
  ![![q * f 0 0, f 1 0], ![f 0 1 + (q - qi) * f 1 0, q * f 1 1]]

/-- The mass word `σ²` of a meson. -/
def hopf (q qi : R) (f : V2 R) : V2 R := cross q qi (cross q qi f)

/-- The charge weight of a strand: the weight of a quark, and minus the weight for an antiquark. -/
def chargeWeight (x : Quark) : ℤ := if x.matter then x.weight else -x.weight

/-- The letter of a strand in `V`: `u` for charge weight `+1`, `d` for `-1`. -/
def letter (x : Quark) : Fin 2 := if chargeWeight x = 1 then 0 else 1

/-- The isospin state of a meson. -/
def weakState (m : Meson) : V2 R := pair (letter m.quark) (letter m.antiquark)

/-- The colour singlet of a rank-three module and its dual. -/
def colourCup : Fin 3 → Fin 3 → R := fun a b => if a = b then 1 else 0

/-- The state of a meson: the colour singlet times its isospin state. -/
def state (m : Meson) : Fin 3 → Fin 3 → V2 R := fun a b => (colourCup a b : R) • weakState m

/-- `K⁰`: a down quark and an anti-strange quark. -/
def kaonZero : Meson := ⟨true, downQuark, strangeQuark.anti, rfl, rfl⟩

/-- The two strands are a strand and its own antistrand. -/
def Own (m : Meson) : Prop := m.antiquark = m.quark.anti

theorem letters :
    (letter pionPlus.quark = 0 ∧ letter pionPlus.antiquark = 0) ∧
      (letter kaonPlus.quark = 0 ∧ letter kaonPlus.antiquark = 0) ∧
      (letter kaonZero.quark = 1 ∧ letter kaonZero.antiquark = 0) ∧
      (letter pionMinus.quark = 1 ∧ letter pionMinus.antiquark = 1) := by decide

/-- `π⁺` and `K⁺` have the same state, and the antiquarks differ in their generation only. -/
theorem state_pion_eq_kaon :
    (state pionPlus : Fin 3 → Fin 3 → V2 R) = state kaonPlus ∧
      pionPlus.quark = kaonPlus.quark ∧
      pionPlus.antiquark.weight = kaonPlus.antiquark.weight ∧
      pionPlus.antiquark.matter = kaonPlus.antiquark.matter ∧
      pionPlus.antiquark.generation ≠ kaonPlus.antiquark.generation := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, _⟩ := letters
  funext a b
  simp only [state, weakState, h1, h2, h3, h4]

theorem cross_smul (q qi c : R) (f : V2 R) : cross q qi (c • f) = c • cross q qi f := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross] <;> ring

/-- On the triplet, the kernel of `q - σ`, the word `σ²` is `q²`. -/
theorem hopf_triplet (q qi : R) (f : V2 R) (h : cross q qi f = q • f) :
    hopf q qi f = q ^ 2 • f := by
  rw [hopf, h, cross_smul, h, smul_smul, pow_two]

/-- On the singlet the word `σ²` is `q⁻²`. -/
theorem hopf_singlet (q qi : R) (hq : q * qi = 1) : hopf q qi (cup q) = qi ^ 2 • cup q := by
  have h : cross q qi (cup q) = -qi • cup q := by
    funext i j
    fin_cases i <;> fin_cases j <;> simp [cross, cup, pair]
    linear_combination -hq
  rw [hopf, h, cross_smul, h, smul_smul]
  congr 1
  ring

/-- The charged pairs and the neutral pair `ud + q·du` lie in the triplet. -/
theorem triplet_mem (q qi : R) (hq : q * qi = 1) :
    cross q qi (pair 0 0) = q • pair 0 0 ∧ cross q qi (pair 1 1) = q • pair 1 1 ∧
      cross q qi (pair 0 1 + q • pair 1 0) = q • (pair 0 1 + q • pair 1 0) := by
  refine ⟨?_, ?_, ?_⟩ <;> funext i j <;> fin_cases i <;> fin_cases j <;> simp [cross, pair]
  linear_combination -hq

/-- The mass word acts by the same scalar on `π⁺` and on `K⁺`. -/
theorem hopf_charged (q qi : R) (hq : q * qi = 1) :
    hopf q qi (weakState pionPlus) = q ^ 2 • weakState pionPlus ∧
      hopf q qi (weakState kaonPlus) = q ^ 2 • weakState kaonPlus := by
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, _⟩ := letters
  simp only [weakState, h1, h2, h3, h4]
  exact ⟨hopf_triplet q qi _ (triplet_mem q qi hq).1, hopf_triplet q qi _ (triplet_mem q qi hq).1⟩

/-- `σ²` on the state of `K⁰`. -/
theorem hopf_neutral (q qi : R) :
    hopf q qi (weakState kaonZero) =
      (q - qi) • pair 0 1 + (1 + (q - qi) ^ 2) • weakState kaonZero := by
  obtain ⟨_, _, ⟨h1, h2⟩, _⟩ := letters
  simp only [weakState, h1, h2]
  funext i j
  fin_cases i <;> fin_cases j <;> simp [hopf, cross, pair]
  ring

/-- If `σ²` is a scalar on the state of `K⁰`, then `q = q⁻¹`. -/
theorem neutral_not_eigen (q qi c : R)
    (h : hopf q qi (weakState kaonZero) = c • weakState kaonZero) : q = qi := by
  rw [hopf_neutral] at h
  obtain ⟨_, _, ⟨h1, h2⟩, _⟩ := letters
  have := congrFun (congrFun h 0) 1
  simp [weakState, h1, h2, pair] at this
  exact sub_eq_zero.1 this

/-- `q - σ` sends the state of `K⁰` to `-q⁻¹` times the singlet, so it has a part there. -/
theorem neutral_overlap (q qi : R) (hq : q * qi = 1) :
    q • weakState kaonZero - cross q qi (weakState kaonZero) = -qi • cup q := by
  obtain ⟨_, _, ⟨h1, h2⟩, _⟩ := letters
  simp only [weakState, h1, h2]
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross, cup, pair]
  linear_combination -hq

/-- The strands of `K⁰` are not a strand and its own antistrand. -/
theorem kaonZero_not_own : ¬ Own kaonZero := by unfold Own; decide

/-- **The state of a meson** (`prop:meson-pair-state`). -/
theorem meson_pair_state (q qi : R) (hq : q * qi = 1) :
    ((state pionPlus : Fin 3 → Fin 3 → V2 R) = state kaonPlus ∧
        (∀ a b, (state pionPlus a b : V2 R) = (colourCup a b : R) • pair 0 0) ∧
        pionPlus.antiquark.generation ≠ kaonPlus.antiquark.generation) ∧
      ((∀ f : V2 R, cross q qi f = q • f → hopf q qi f = q ^ 2 • f) ∧
        hopf q qi (cup q) = qi ^ 2 • cup q ∧
        cross q qi (weakState pionPlus) = q • weakState pionPlus) ∧
      ((weakState kaonZero : V2 R) = pair 1 0 ∧
        q • weakState kaonZero - cross q qi (weakState kaonZero) = -qi • cup q ∧
        hopf q qi (weakState kaonZero) =
          (q - qi) • pair 0 1 + (1 + (q - qi) ^ 2) • weakState kaonZero ∧
        ((∃ c : R, hopf q qi (weakState kaonZero) = c • weakState kaonZero) → q = qi) ∧
        kaonZero.quark.generation ≠ kaonZero.antiquark.generation ∧ ¬ Own kaonZero) := by
  obtain ⟨⟨h1, h2⟩, _, ⟨h3, h4⟩, _⟩ := letters
  refine ⟨⟨state_pion_eq_kaon.1, fun a b => by simp only [state, weakState, h1, h2],
      (state_pion_eq_kaon (R := R)).2.2.2.2⟩,
    ⟨hopf_triplet q qi, hopf_singlet q qi hq, ?_⟩,
    by simp only [weakState, h3, h4], neutral_overlap q qi hq, hopf_neutral q qi,
    fun ⟨c, h⟩ => neutral_not_eigen q qi c h,
    by decide, kaonZero_not_own⟩
  simp only [weakState, h1, h2]
  exact (triplet_mem q qi hq).1

end QOU.StandardModel.Particles.MesonPairState
