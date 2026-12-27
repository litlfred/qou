import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Algebra.Group.End
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The relations of the seminormal operators, on all orderings

`op a c p p'` sends the basis vector of a word `L : I → X` to
`a (L p) (L p') L + c (L p) (L p') (L ∘ (p p'))`. If, for the values at the places involved,
`a x y + a y x = δ`, `c x y · c y x = 1 + δ a x y - (a x y)²` and
`a x y · a y z + δ a x z = a x z (a x y + a y z)`, then these operators satisfy the quadratic,
braid and far commutation relations. No order on `X` and no notion of standard tableau is used:
a coefficient `c` that vanishes on the forbidden exchanges cuts out the standard words.
-/

namespace ArikiKoike

variable {R : Type*} [CommRing R] {I X : Type*} [DecidableEq I]

/-- `L` with the places `p`, `p'` exchanged. -/
def swp (L : I → X) (p p' : I) : I → X := L ∘ Equiv.swap p p'

@[simp] theorem swp_left (L : I → X) (p p' : I) : swp L p p' p = L p' := by simp [swp]
@[simp] theorem swp_right (L : I → X) (p p' : I) : swp L p p' p' = L p := by simp [swp]
theorem swp_other (L : I → X) {p p' j : I} (h : j ≠ p) (h' : j ≠ p') : swp L p p' j = L j := by
  simp [swp, Equiv.swap_apply_of_ne_of_ne h h']
@[simp] theorem swp_swp (L : I → X) (p p' : I) : swp (swp L p p') p p' = L := by
  funext j; simp [swp]

theorem swp_far (L : I → X) {p p' s s' : I} (h1 : p ≠ s) (h2 : p ≠ s') (h3 : p' ≠ s)
    (h4 : p' ≠ s') : swp (swp L p p') s s' = swp (swp L s s') p p' := by
  funext j
  by_cases e1 : j = p
  · subst e1; rw [swp_other _ h1 h2, swp_left, swp_left, swp_other _ h3 h4]
  by_cases e2 : j = p'
  · subst e2; rw [swp_other _ h3 h4, swp_right, swp_right, swp_other _ h1 h2]
  rw [swp_other _ e1 e2]
  by_cases e3 : j = s
  · subst e3; rw [swp_left, swp_left, swp_other _ h2.symm h4.symm]
  by_cases e4 : j = s'
  · subst e4; rw [swp_right, swp_right, swp_other _ h1.symm h3.symm]
  rw [swp_other _ e3 e4, swp_other _ e3 e4, swp_other _ e1 e2]

theorem swp_braid (L : I → X) {p s t : I} (h1 : p ≠ s) (h2 : s ≠ t) (h3 : p ≠ t) :
    swp (swp (swp L p s) s t) p s = swp (swp (swp L s t) p s) s t := by
  funext j
  by_cases e1 : j = p
  · subst e1
    simp [swp_other, h1, h3, h2.symm, h3.symm]
  by_cases e2 : j = s
  · subst e2
    simp [swp_other, h1, h3, h2.symm, h3.symm]
  by_cases e3 : j = t
  · subst e3
    simp [swp_other, h1, h3, h2.symm, h3.symm]
  simp [swp_other, e1, e2, e3]

/-- The operator of the exchange of the places `p`, `p'`. -/
noncomputable def op (a c : X → X → R) (p p' : I) : ((I → X) →₀ R) →ₗ[R] ((I → X) →₀ R) :=
  Finsupp.linearCombination R fun L =>
    a (L p) (L p') • Finsupp.single L 1 + c (L p) (L p') • Finsupp.single (swp L p p') 1

variable {a c : X → X → R}

theorem op_single (p p' : I) (L : I → X) :
    op a c p p' (Finsupp.single L 1)
      = a (L p) (L p') • Finsupp.single L 1 + c (L p) (L p') • Finsupp.single (swp L p p') 1 := by
  simp [op]

variable {δ : R}

theorem op_quad {p p' : I} (L : I → X)
    (h1 : a (L p) (L p') + a (L p') (L p) = δ)
    (h2 : c (L p) (L p') * c (L p') (L p) = 1 + δ * a (L p) (L p') - a (L p) (L p') ^ 2) :
    op a c p p' (op a c p p' (Finsupp.single L 1))
      = Finsupp.single L 1 + δ • op a c p p' (Finsupp.single L 1) := by
  simp only [op_single, map_add, map_smul, swp_left, swp_right, swp_swp]
  have h3 : a (L p') (L p) = δ - a (L p) (L p') := by rw [← h1]; ring
  rw [h3]
  linear_combination (norm := module) h2 • (Finsupp.single L (1 : R))

theorem op_far {p p' s s' : I} (L : I → X) (h1 : p ≠ s) (h2 : p ≠ s') (h3 : p' ≠ s)
    (h4 : p' ≠ s') :
    op a c p p' (op a c s s' (Finsupp.single L 1))
      = op a c s s' (op a c p p' (Finsupp.single L 1)) := by
  simp only [op_single, map_add, map_smul, swp_other _ h1 h2, swp_other _ h3 h4,
    swp_other _ h1.symm h3.symm, swp_other _ h2.symm h4.symm, swp_far L h1 h2 h3 h4]
  module

theorem op_braid {p s t : I} (L : I → X) (n1 : p ≠ s) (n2 : s ≠ t) (n3 : p ≠ t)
    (h1 : a (L p) (L s) + a (L s) (L p) = δ) (h2 : a (L s) (L t) + a (L t) (L s) = δ)
    (k1 : c (L p) (L s) * c (L s) (L p) = 1 + δ * a (L p) (L s) - a (L p) (L s) ^ 2)
    (k2 : c (L s) (L t) * c (L t) (L s) = 1 + δ * a (L s) (L t) - a (L s) (L t) ^ 2)
    (h : a (L p) (L s) * a (L s) (L t) + δ * a (L p) (L t)
      = a (L p) (L t) * (a (L p) (L s) + a (L s) (L t))) :
    op a c p s (op a c s t (op a c p s (Finsupp.single L 1)))
      = op a c s t (op a c p s (op a c s t (Finsupp.single L 1))) := by
  have e1 : a (L s) (L p) = δ - a (L p) (L s) := by rw [← h1]; ring
  have e2 : a (L t) (L s) = δ - a (L s) (L t) := by rw [← h2]; ring
  simp only [op_single, map_add, map_smul, smul_add, swp_left, swp_right, swp_swp,
    swp_other _ n3.symm n2.symm, swp_other _ n1 n3, swp_braid L n1 n2 n3, e1, e2]
  generalize a (L p) (L s) = x at *
  generalize a (L s) (L t) = y at *
  generalize a (L p) (L t) = z at *
  generalize c (L p) (L s) = c1 at *
  generalize c (L s) (L p) = c1' at *
  generalize c (L s) (L t) = c2 at *
  generalize c (L t) (L s) = c2' at *
  linear_combination (norm := module) (z * k1 - z * k2 + (x - y) * h) • (Finsupp.single L (1 : R))
    + (c1 * h) • (Finsupp.single (swp L p s) (1 : R))
    - (c2 * h) • (Finsupp.single (swp L s t) (1 : R))

/-- An operator that is diagonal on words. -/
noncomputable def dia (w : (I → X) → R) : ((I → X) →₀ R) →ₗ[R] ((I → X) →₀ R) :=
  Finsupp.linearCombination R fun L => w L • Finsupp.single L 1

omit [DecidableEq I] in
theorem dia_single (w : (I → X) → R) (L : I → X) :
    dia w (Finsupp.single L 1) = w L • Finsupp.single L 1 := by simp [dia]

/-- Conjugating the diagonal operator of the value at `p` gives that of the value at `p'`. -/
theorem op_dia_op {p p' : I} (ct : X → R) (L : I → X)
    (h1 : a (L p) (L p') + a (L p') (L p) = δ)
    (h2 : c (L p) (L p') * c (L p') (L p) = 1 + δ * a (L p) (L p') - a (L p) (L p') ^ 2)
    (h3 : a (L p) (L p') * (ct (L p') - ct (L p)) = δ * ct (L p')) :
    op a c p p' (dia (fun L => ct (L p)) (op a c p p' (Finsupp.single L 1)))
      = ct (L p') • Finsupp.single L 1 := by
  have e1 : a (L p') (L p) = δ - a (L p) (L p') := by rw [← h1]; ring
  simp only [op_single, dia_single, map_add, map_smul, smul_add, swp_left, swp_right, swp_swp, e1]
  generalize a (L p) (L p') = x at *
  linear_combination (norm := module) (ct (L p') * h2 - x * h3) • (Finsupp.single L (1 : R))
    - (c (L p) (L p') * h3) • (Finsupp.single (swp L p p') (1 : R))

end ArikiKoike
