import QOU.Nuclear.NeutralBondBudget
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases

/-!
# The port budget depends on which object is neutral (bean qou-6ldx)

A nucleon has three outgoing and three incoming ports. `NeutralBondBudget.card_occupied_le_three`: if every
bond is colour-neutral on its own, a nucleon has at most three occupied bonds. Here the bonds carry single
strands and only the nucleons are neutral.

* `six_bonds_with_neutral_nucleons`: on seven nucleons placed on a circle, with one strand from nucleon `x` to
  each of `x + 1, x + 2, x + 3`, every nucleon sends out three strands and receives three, every two nucleons
  share exactly one strand, and every nucleon has six occupied bonds. No bond is neutral.

So neutral nucleons with six ports allow a budget of six, and the budget of three needs neutral bonds.
-/

namespace QOU.Nuclear.PortBudgetReading

open QOU.Nuclear.BondPortNeutrality

/-- The number of strands from `x` to `y`: one when `y = x + 1, x + 2` or `x + 3` modulo seven. -/
def strands (x y : ZMod 7) : ℕ := if y - x = 1 ∨ y - x = 2 ∨ y - x = 3 then 1 else 0

/-- **Neutral nucleons allow six bonds.** -/
theorem six_bonds_with_neutral_nucleons :
    (∀ x, ∑ y, strands x y = 3 ∧ ∑ y, strands y x = 3) ∧
    (∀ x y, x ≠ y → strands x y + strands y x = 1 ∧ ¬ Neutral (strands x y) (strands y x)) ∧
    ∀ x, (Finset.univ.filter fun y => 0 < strands x y + strands y x).card = 6 := by
  refine ⟨by decide, ?_, by decide⟩
  unfold Neutral
  decide

end QOU.Nuclear.PortBudgetReading
