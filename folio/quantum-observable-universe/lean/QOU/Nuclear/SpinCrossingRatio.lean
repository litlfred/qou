import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.Int.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The crossing ratio of spin (bean qou-6ldx)

A strand label crosses itself by a unit `a` on antisymmetric pairs and by `-t * a` on symmetric pairs; `t` is its crossing ratio
(`def:coherent-strands`). A pair of quarks has several labels, and its exchange acts by the product of their factors. The rule
studied is the one given for coherent isospin: a pair with a given symmetry as a whole picks up *one factor* in an exchange.

* `two_labels`: colour and isospin, antisymmetric as a whole: one factor exactly when the ratios are equal.
* `singlet_pair`: isospin and spin, symmetric as a whole, as for two quarks whose colours are antisymmetric: one factor exactly when the
  ratios multiply to one. So spin has the ratio of the inverse crossing.
* `three_labels`: colour, isospin and spin together, antisymmetric as a whole: one factor exactly when the three ratios are equal and
  their square is one.
* `two_of_three`: if only the pairs are asked that have antisymmetric colour or antisymmetric isospin, one factor means that colour and
  isospin have equal ratios and spin the inverse one.
-/

namespace QOU.Nuclear.SpinCrossingRatio

variable {R : Type*} [CommRing R]

/-- The factor on symmetric pairs. -/
def sym (t a : R) : R := -t * a

/-- **Colour and isospin, antisymmetric as a whole.** -/
theorem two_labels {tW tF aW aF : R} (hW : IsUnit aW) (hF : IsUnit aF) :
    aW * sym tF aF = sym tW aW * aF ↔ tW = tF := by
  constructor
  · intro h
    refine (hW.mul hF).mul_right_cancel ?_
    unfold sym at h; linear_combination h
  · rintro rfl; unfold sym; ring

/-- **Isospin and spin, symmetric as a whole.** -/
theorem singlet_pair {tF tS aF aS : R} (hF : IsUnit aF) (hS : IsUnit aS) :
    sym tF aF * sym tS aS = aF * aS ↔ tF * tS = 1 := by
  constructor
  · intro h
    refine (hF.mul hS).mul_right_cancel ?_
    unfold sym at h; linear_combination h
  · intro h; unfold sym; linear_combination (aF * aS) * h

/-- With equal ratios for colour and isospin, spin has the ratio of the inverse crossing, and not the same ratio unless its square is one. -/
theorem spin_is_inverse {t tS aF aS : R} (hF : IsUnit aF) (hS : IsUnit aS)
    (h : sym t aF * sym tS aS = aF * aS) : t * tS = 1 ∧ (tS = t → t ^ 2 = 1) := by
  have h1 := (singlet_pair hF hS).mp h
  exact ⟨h1, fun e => by rw [e] at h1; rw [pow_two, h1]⟩

/-- **Pairs with antisymmetric colour or antisymmetric isospin**, antisymmetric as a whole: one factor exactly when spin has the inverse
of the ratio of isospin and colour has the ratio of isospin. -/
theorem two_of_three {tW tF tS aW aF aS : R} (hW : IsUnit aW) (hF : IsUnit aF) (hS : IsUnit aS) :
    (aW * sym tF aF * sym tS aS = aW * aF * aS ∧ sym tW aW * aF * sym tS aS = aW * aF * aS) ↔
      tF * tS = 1 ∧ tW = tF := by
  have hu := (hW.mul hF).mul hS
  constructor
  · rintro ⟨h1, h2⟩
    have e1 : tF * tS = 1 := hu.mul_right_cancel (by unfold sym at h1; linear_combination h1)
    have e2 : tW * tS = 1 := hu.mul_right_cancel (by unfold sym at h2; linear_combination h2)
    exact ⟨e1, by linear_combination tF * e2 - tW * e1⟩
  · rintro ⟨h, rfl⟩
    unfold sym
    exact ⟨by linear_combination (aW * aF * aS) * h, by linear_combination (aW * aF * aS) * h⟩

/-- **Three labels, antisymmetric as a whole**: the four ways have one factor only if every ratio is the same and squares to one. -/
theorem three_labels {tW tF tS aW aF aS : R} (hW : IsUnit aW) (hF : IsUnit aF) (hS : IsUnit aS) :
    (aW * sym tF aF * sym tS aS = aW * aF * aS ∧ sym tW aW * aF * sym tS aS = aW * aF * aS ∧
      sym tW aW * sym tF aF * aS = aW * aF * aS) ↔ tW = tF ∧ tF = tS ∧ tS ^ 2 = 1 := by
  have hu := (hW.mul hF).mul hS
  constructor
  · rintro ⟨h1, h2, h3⟩
    have e1 : tF * tS = 1 := hu.mul_right_cancel (by unfold sym at h1; linear_combination h1)
    have e2 : tW * tS = 1 := hu.mul_right_cancel (by unfold sym at h2; linear_combination h2)
    have e3 : tW * tF = 1 := hu.mul_right_cancel (by unfold sym at h3; linear_combination h3)
    have a : tW = tF := by linear_combination tF * e2 - tW * e1
    have b : tF = tS := by linear_combination tS * e3 - tF * e2
    exact ⟨a, b, by rw [b] at e1; linear_combination e1⟩
  · rintro ⟨rfl, rfl, h⟩
    unfold sym
    exact ⟨by linear_combination (aW * aF * aS) * h, by linear_combination (aW * aF * aS) * h,
      by linear_combination (aW * aF * aS) * h⟩

end QOU.Nuclear.SpinCrossingRatio
