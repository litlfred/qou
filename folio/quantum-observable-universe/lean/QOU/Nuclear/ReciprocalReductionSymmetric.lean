import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Ring.Regular
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Eliminating interior nodes from a symmetric form leaves no gyrator term

Work item `qou-bpn1`. Mathematics behind `conj:kirchhoff-tellegen-port-reduction-hypothesis`.

Ports `P` and interior nodes `I` are finite index sets. An operator is given by its entries
`App, Api, Aip, Aii`. A solution `h` of the interior equations `Aip + Aii·h = 0` eliminates the
interior nodes, and the reduced operator on the ports is `App + Api·h` (the Kron reduction, or Schur
complement).

* `reduced_symm`: if the operator is symmetric, so is the reduced one. No inverse is needed, only a
  solution `h`.
* `gyrator_eq_zero`: if the reduced operator of a symmetric operator is `S + G` with `S` symmetric and
  `G` skew, and `2` is regular, then `G = 0`.
* `gyrator_forces_q_sq`: so a gyrator entry `q − u` with `q·u = 1` forces `q² = 1`.
* `exists_reduction`: every port operator is the reduction of some operator with given port–interior
  couplings. So "some microscopic operator reduces to the port operator" holds for any port operator
  and says nothing until the microscopic operator is specified.

Any commutative ring. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ReciprocalReductionSymmetric

open Finset

variable {R P I : Type*} [CommRing R] [Fintype I]

/-- The operator on the ports after the interior nodes are eliminated with the solution `h`. -/
def reduced (App : P → P → R) (Api : P → I → R) (h : I → P → R) (p p' : P) : R :=
  App p p' + ∑ i, Api p i * h i p'

/-- **Reduction keeps symmetry.** -/
theorem reduced_symm {App : P → P → R} {Api : P → I → R} {Aip : I → P → R} {Aii : I → I → R}
    {h : I → P → R} (hpp : ∀ p p', App p p' = App p' p) (hpi : ∀ p i, Api p i = Aip i p)
    (hii : ∀ i j, Aii i j = Aii j i) (hsol : ∀ i p, Aip i p + ∑ j, Aii i j * h j p = 0)
    (p p' : P) : reduced App Api h p p' = reduced App Api h p' p := by
  -- `∑ Api p i · h i p' = −∑∑ h j p · Aii i j · h i p'`, which is symmetric in `p, p'`
  have key : ∀ a b : P, ∑ i, Api a i * h i b = -∑ i, ∑ j, h j a * Aii i j * h i b := by
    intro a b
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun i _ => ?_
    have e : ∑ j, h j a * Aii i j * h i b = (∑ j, Aii i j * h j a) * h i b := by
      rw [sum_mul]; exact sum_congr rfl fun j _ => by ring
    rw [hpi, e]
    linear_combination h i b * hsol i a
  unfold reduced
  rw [hpp p p', key p p', key p' p, Finset.sum_comm]
  congr 2
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  rw [hii j i]; ring

/-- **No gyrator from a symmetric operator.** -/
theorem gyrator_eq_zero {App : P → P → R} {Api : P → I → R} {Aip : I → P → R} {Aii : I → I → R}
    {h : I → P → R} (h2 : IsRegular (2 : R)) (hpp : ∀ p p', App p p' = App p' p)
    (hpi : ∀ p i, Api p i = Aip i p) (hii : ∀ i j, Aii i j = Aii j i)
    (hsol : ∀ i p, Aip i p + ∑ j, Aii i j * h j p = 0) {S G : P → P → R}
    (hS : ∀ p p', S p p' = S p' p) (hG : ∀ p p', G p p' = -G p' p)
    (hred : ∀ p p', reduced App Api h p p' = S p p' + G p p') (p p' : P) : G p p' = 0 := by
  have e := reduced_symm hpp hpi hii hsol p p'
  rw [hred, hred] at e
  have h0 : (2 : R) * G p p' = 2 * 0 := by linear_combination e - hS p p' + hG p p'
  exact h2.left h0

/-- A gyrator entry `q − u` with `q·u = 1` that vanishes forces `q² = 1`. -/
theorem gyrator_forces_q_sq {q u : R} (hqu : q * u = 1) (h0 : q - u = 0) : q ^ 2 = 1 := by
  linear_combination q * h0 + hqu

/-- **Every port operator is a reduction.** Given couplings `Api`, `Aip`, take the identity on the
interior nodes. -/
theorem exists_reduction [DecidableEq I] (T : P → P → R) (Api : P → I → R) (Aip : I → P → R) :
    ∃ (App : P → P → R) (Aii : I → I → R) (h : I → P → R),
      (∀ i p, Aip i p + ∑ j, Aii i j * h j p = 0) ∧ ∀ p p', reduced App Api h p p' = T p p' := by
  refine ⟨fun p p' => T p p' + ∑ i, Api p i * Aip i p', fun i j => if i = j then 1 else 0,
    fun i p => -Aip i p, fun i p => ?_, fun p p' => ?_⟩
  · simp
  · simp [reduced]

end QOU.Nuclear.ReciprocalReductionSymmetric
