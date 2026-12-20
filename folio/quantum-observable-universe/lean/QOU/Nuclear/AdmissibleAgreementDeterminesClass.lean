import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic

/-!
# Agreement between admissible functionals forces the element's class

`qou-99qc`, Option E (*derive a different element `Δ` for an admissible
functional to act on*), formalize-first.

## Why this lemma is the narrowing

Option E is dangerous to attack numerically. A functional on `H₃(q)` is
surjective, so a free `Δ` reproduces **any** target and the search is a
six-parameter fit against one anchor. Two structural facts prune it:

* under convention D the admissible **traces** span a `2`-dimensional space
  (`qbeta_admissible_functional_hierarchy_probe`, 13/13), so an admissible
  evaluation of `Δ` sees it only through the pair `(χ_(3)(Δ), χ_(2,1)(Δ))` —
  six unknowns collapse to **two**;
* nothing selects a point of that `2`-dimensional space, so a prediction that
  depends on the choice depends on an unfixed convention.

Demanding that two independent admissible functionals return the **same** value
is therefore two equations in those two unknowns. This file proves such a
system has a unique solution: **the class of `Δ` is forced, not fitted**, which
is what would make Option E a derivation rather than a search.

## What this does NOT claim

Functional-independence is a **posited** requirement, not a theorem of the
framework. The honest objection: the augmentation and the Markov trace are
different measurements, and nothing compels a physical quantity to be invariant
under exchanging them, any more than the trace and determinant of an operator
must agree. What the lemma buys is that the requirement is *falsifiable and
cheap* — it names one class, and one then checks whether a legitimate
braid-word difference realises it, instead of searching.

Nothing here evaluates `Q_β`, fixes a convention, or proposes a `c_k`.
-/

namespace QOU.QBeta.AdmissibleAgreement

variable {K : Type*} [CommRing K]

/-- **Two independent functionals agreeing on a value pin the pair uniquely.** -/
theorem agreement_determines_class
    (a₁ b₁ a₂ b₂ T : K) (d : Kˣ) (hdet : (d : K) = a₁ * b₂ - a₂ * b₁) :
    ∃! p : K × K, a₁ * p.1 + b₁ * p.2 = T ∧ a₂ * p.1 + b₂ * p.2 = T := by
  refine ⟨(T * (b₂ - b₁) * (↑d⁻¹ : K), T * (a₁ - a₂) * (↑d⁻¹ : K)), ⟨?_, ?_⟩, ?_⟩
  · calc a₁ * (T * (b₂ - b₁) * (↑d⁻¹ : K)) + b₁ * (T * (a₁ - a₂) * (↑d⁻¹ : K))
        = T * ((a₁ * b₂ - a₂ * b₁) * (↑d⁻¹ : K)) := by ring
      _ = T * ((d : K) * (↑d⁻¹ : K)) := by rw [← hdet]
      _ = T := by rw [d.mul_inv, mul_one]
  · calc a₂ * (T * (b₂ - b₁) * (↑d⁻¹ : K)) + b₂ * (T * (a₁ - a₂) * (↑d⁻¹ : K))
        = T * ((a₁ * b₂ - a₂ * b₁) * (↑d⁻¹ : K)) := by ring
      _ = T * ((d : K) * (↑d⁻¹ : K)) := by rw [← hdet]
      _ = T := by rw [d.mul_inv, mul_one]
  · rintro ⟨x, y⟩ ⟨h₁, h₂⟩
    have hx : x * (d : K) = T * (b₂ - b₁) := by
      rw [hdet]; linear_combination b₂ * h₁ - b₁ * h₂
    have hy : y * (d : K) = T * (a₁ - a₂) := by
      rw [hdet]; linear_combination a₁ * h₂ - a₂ * h₁
    have hx' : x = T * (b₂ - b₁) * (↑d⁻¹ : K) := by
      calc x = x * ((d : K) * (↑d⁻¹ : K)) := by rw [d.mul_inv, mul_one]
        _ = (x * (d : K)) * (↑d⁻¹ : K) := by ring
        _ = T * (b₂ - b₁) * (↑d⁻¹ : K) := by rw [hx]
    have hy' : y = T * (a₁ - a₂) * (↑d⁻¹ : K) := by
      calc y = y * ((d : K) * (↑d⁻¹ : K)) := by rw [d.mul_inv, mul_one]
        _ = (y * (d : K)) * (↑d⁻¹ : K) := by ring
        _ = T * (a₁ - a₂) * (↑d⁻¹ : K) := by rw [hy]
    simp [hx', hy']

/-- **The augmentation-anchored form.** -/
theorem augmentation_agreement_forces
    (a₂ T x y : K) (b₂ : Kˣ) :
    ((1 : K) * x + 0 * y = T ∧ a₂ * x + (b₂ : K) * y = T)
      ↔ (x = T ∧ y = T * (1 - a₂) * (↑b₂⁻¹ : K)) := by
  constructor
  · rintro ⟨h₁, h₂⟩
    have hx : x = T := by simpa using h₁
    subst hx
    refine ⟨rfl, ?_⟩
    have hy : (b₂ : K) * y = x * (1 - a₂) := by linear_combination h₂
    calc y = ((↑b₂⁻¹ : K) * (b₂ : K)) * y := by rw [b₂.inv_mul, one_mul]
      _ = (↑b₂⁻¹ : K) * ((b₂ : K) * y) := by ring
      _ = x * (1 - a₂) * (↑b₂⁻¹ : K) := by rw [hy]; ring
  · rintro ⟨hx, hy⟩
    subst hx
    subst hy
    refine ⟨by ring, ?_⟩
    calc a₂ * x + (b₂ : K) * (x * (1 - a₂) * (↑b₂⁻¹ : K))
        = a₂ * x + x * (1 - a₂) * ((b₂ : K) * (↑b₂⁻¹ : K)) := by ring
      _ = a₂ * x + x * (1 - a₂) := by rw [b₂.mul_inv, mul_one]
      _ = x := by ring

/-- **THE SHARP FORM: the whole normalised admissible family agrees on `x` iff
`x` is a scalar modulo the radical.** -/
theorem normalised_agreement_iff_scalar (a b : K) :
    (∀ β : K, (1 - 2 * β) * a + β * b = a) ↔ b = 2 * a := by
  constructor
  · intro h
    linear_combination h 1
  · rintro rfl β
    ring

/-- The common value, when the scalar condition holds, is the trivial-block
coordinate — so the augmentation reads it off directly. -/
theorem normalised_common_value (a b β : K) (hb : b = 2 * a) :
    (1 - 2 * β) * a + β * b = a := by
  subst hb; ring

/-- **Degeneracy is exactly dependence, and it is not a technicality.** -/
theorem dependent_functionals_do_not_determine [Nontrivial K]
    (a₁ : Kˣ) (T c : K) :
    ¬ ∃! p : K × K, (a₁ : K) * p.1 + 0 * p.2 = T ∧
        (c * (a₁ : K)) * p.1 + (c * 0) * p.2 = c * T := by
  rintro ⟨p, -, huniq⟩
  have hsol : ∀ y : K, (a₁ : K) * (T * (↑a₁⁻¹ : K)) + 0 * y = T ∧
      (c * (a₁ : K)) * (T * (↑a₁⁻¹ : K)) + (c * 0) * y = c * T := by
    intro y
    constructor
    · calc (a₁ : K) * (T * (↑a₁⁻¹ : K)) + 0 * y
          = T * ((a₁ : K) * (↑a₁⁻¹ : K)) := by ring
        _ = T := by rw [a₁.mul_inv, mul_one]
    · calc (c * (a₁ : K)) * (T * (↑a₁⁻¹ : K)) + (c * 0) * y
          = c * T * ((a₁ : K) * (↑a₁⁻¹ : K)) := by ring
        _ = c * T := by rw [a₁.mul_inv, mul_one]
  have h0 : ((T * (↑a₁⁻¹ : K), (0 : K)) : K × K) = p := huniq _ (hsol 0)
  have h1 : ((T * (↑a₁⁻¹ : K), (1 : K)) : K × K) = p := huniq _ (hsol 1)
  have : ((T * (↑a₁⁻¹ : K), (0 : K)) : K × K) = (T * (↑a₁⁻¹ : K), 1) := h0.trans h1.symm
  simp at this

end QOU.QBeta.AdmissibleAgreement
