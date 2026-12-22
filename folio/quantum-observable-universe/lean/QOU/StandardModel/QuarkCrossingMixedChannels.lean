import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# The quark crossing's mixed channels coincide iff the colour and weak parameters agree

A quark strand is `W ⊠ V` (`LabelledMassTrace`); one crossing of two quarks acts by `R_W ⊗ R_V`.
Each Hecke-normalised factor has eigenvalues `w, −wi` (colour) and `u, −ui` (weak), with
`w * wi = 1`, `u * ui = 1`. The crossing's eigenvalues are the four products
`w u`, `−w ui`, `−wi u`, `wi ui`.

* `mixed_eq_iff_sq`: the two mixed eigenvalues agree iff `w² = u²` (any commutative ring).
* `mixed_eq_iff_eq`: for positive parameters in a strictly ordered commutative ring, iff `w = u`.
* `pure_pos_mixed_neg`: for positive parameters the pure eigenvalues `w u`, `wi ui` are positive and the
  mixed ones negative, so no pure–mixed merge happens; and `w u = wi ui` forces `(w u)² = 1`.

So among positive parameters the crossing has three distinct eigenvalues exactly when `w = u`
(braid-exponent ratio `s = 1`, `EmExponentFromBraidParameters`: `a = 3/4`). This is the open N30
remark "mixed channels coincide iff weak parameter = colour parameter", proved. Why the quark
crossing should satisfy the lower-degree (cubic) relation is NOT derived here.

-- Ref: [leitner2026] docs/audits/2026-12-19-em-exponent-from-braid-parameters.md
-/

namespace QOU.StandardModel.QuarkCrossingMixedChannels

section Ring
variable {R : Type*} [CommRing R]

/-- The two mixed eigenvalues agree iff `w² = u²`. -/
theorem mixed_eq_iff_sq (w wi u ui : R) (hw : w * wi = 1) (hu : u * ui = 1) :
    (-(w * ui) = -(wi * u)) ↔ w ^ 2 = u ^ 2 := by
  constructor
  · intro h
    linear_combination (-(w * u)) * h + (-(w ^ 2)) * hu + (u ^ 2) * hw
  · intro h
    linear_combination (-(wi * ui)) * h + (w * ui) * hw + (-(u * wi)) * hu

/-- The two pure eigenvalues agree only if `(w u)² = 1`, i.e. never for parameters above 1. -/
theorem pure_eq_sq (w wi u ui : R) (hw : w * wi = 1) (hu : u * ui = 1)
    (h : w * u = wi * ui) : (w * u) ^ 2 = 1 := by
  linear_combination (w * u) * h + (u * ui) * hw + hu
end Ring

section Ordered
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- For positive parameters the mixed eigenvalues agree iff `w = u`. -/
theorem mixed_eq_iff_eq (w wi u ui : K) (hw : w * wi = 1) (hu : u * ui = 1)
    (hw0 : 0 < w) (hu0 : 0 < u) : (-(w * ui) = -(wi * u)) ↔ w = u := by
  rw [mixed_eq_iff_sq w wi u ui hw hu]
  constructor
  · intro h
    have : (w - u) * (w + u) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h1 | h1
    · exact sub_eq_zero.mp h1
    · exact absurd h1 (by positivity)
  · intro h; rw [h]

/-- Pure eigenvalues are positive and mixed ones negative, so they never merge. -/
theorem pure_pos_mixed_neg (w wi u ui : K) (hw : w * wi = 1) (hu : u * ui = 1)
    (hw0 : 0 < w) (hu0 : 0 < u) :
    0 < w * u ∧ 0 < wi * ui ∧ -(w * ui) < 0 ∧ -(wi * u) < 0 := by
  have hwi : 0 < wi := pos_of_mul_pos_right (by rw [hw]; exact one_pos) hw0.le
  have hui : 0 < ui := pos_of_mul_pos_right (by rw [hu]; exact one_pos) hu0.le
  exact ⟨mul_pos hw0 hu0, mul_pos hwi hui, neg_lt_zero.mpr (mul_pos hw0 hui),
    neg_lt_zero.mpr (mul_pos hwi hu0)⟩

end Ordered

end QOU.StandardModel.QuarkCrossingMixedChannels

