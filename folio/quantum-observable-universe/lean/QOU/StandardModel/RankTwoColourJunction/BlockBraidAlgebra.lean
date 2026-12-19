import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

namespace QOU.StandardModel.RankTwoColourJunction.BlockAlgebra

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- Two generators of `H₃(x)` in an `R`-algebra, polynomial normalisation: eigenvalues `x²`, `-1`. -/
structure HeckeThree (x : R) (E : Type*) [Ring E] [Algebra R E] where
  g : Fin 2 → E
  quad : ∀ i, g i * g i = (x ^ 2 - 1) • g i + x ^ 2 • (1 : E)
  braid : g 1 * (g 0 * g 1) = g 0 * (g 1 * g 0)

namespace HeckeThree

variable {x : R} (H : HeckeThree x E)

theorem quad' (i : Fin 2) (X : E) : H.g i * (H.g i * X) = (x ^ 2 - 1) • (H.g i * X) + x ^ 2 • X := by
  rw [← mul_assoc, H.quad, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul]

theorem braid' (X : E) : H.g 1 * (H.g 0 * (H.g 1 * X)) = H.g 0 * (H.g 1 * (H.g 0 * X)) := by
  simp only [← mul_assoc]; rw [show H.g 1 * H.g 0 * H.g 1 = H.g 0 * H.g 1 * H.g 0 by
    simpa only [mul_assoc] using H.braid]

/-- Specht vectors of the `(2,1)` block in the left regular module. -/
def v1 : E := (-(x ^ 2)) • H.g 1 + (-(x ^ 2)) • (H.g 0 * H.g 1) + H.g 1 * H.g 0 +
  H.g 0 * (H.g 1 * H.g 0)
def v2 : E := (-(x ^ 3)) • (1 : E) + x • H.g 0 + (-(x ^ 3)) • H.g 1 + x • (H.g 1 * H.g 0)

/-- Normal form in `H₃`: right-associated reduced words in `g 0`, `g 1`. -/
macro "hnf" H:term : tactic => `(tactic|
  (simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, one_mul, mul_one, mul_assoc,
      ($H).quad', ($H).braid', ($H).quad, ($H).braid, smul_add, smul_smul, mul_neg, neg_mul,
      neg_smul, smul_neg, mul_sub, sub_mul, smul_sub]
   module))

theorem g0_v1 : H.g 0 * H.v1 = x ^ 2 • H.v1 := by unfold v1; hnf H
theorem g1_v1 : H.g 1 * H.v1 = -H.v1 + x • H.v2 := by unfold v1 v2; hnf H
theorem g0_v2 : H.g 0 * H.v2 = x • H.v1 - H.v2 := by unfold v1 v2; hnf H
theorem g1_v2 : H.g 1 * H.v2 = x ^ 2 • H.v2 := by unfold v2; hnf H

/-- Dual Specht vectors: `f₁ v₁ = f₂ v₂ = y`, `f₁ v₂ = f₂ v₁ = 0`. -/
def f1 : E := x ^ 3 • (1 : E) + (-x) • H.g 1
def f2 : E := (1 - x ^ 2) • (1 : E) + H.g 0 + H.g 1 + H.g 0 * H.g 1

theorem f1_v2 : H.f1 * H.v2 = 0 := by unfold f1 v2; hnf H
theorem f2_v1 : H.f2 * H.v1 = 0 := by unfold f2 v1; hnf H
theorem f2_v2 : H.f2 * H.v2 = H.f1 * H.v1 := by unfold f1 f2 v1 v2; hnf H

end HeckeThree

end QOU.StandardModel.RankTwoColourJunction.BlockAlgebra
