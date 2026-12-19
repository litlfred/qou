import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.BigOperators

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

/-- The Specht pair as a family. -/
def vv : Fin 2 → E := ![H.v1, H.v2]
/-- The dual pair as a family. -/
def ff : Fin 2 → E := ![H.f1, H.f2]
/-- The common value `f₁ v₁ = f₂ v₂`. -/
def y : E := H.f1 * H.v1

theorem ff_vv (c a : Fin 2) : H.ff c * H.vv a = if c = a then H.y else 0 := by
  fin_cases c <;> fin_cases a <;> simp [ff, vv, y, f1_v2, f2_v1, f2_v2]

end HeckeThree

/-! ### Rescaled idempotents and their action on the Specht pair -/

/-- `E 0 = g + 1` and `E 1 = x² - g`. -/
def idem (x : R) (g : E) : Fin 2 → E := ![g + 1, x ^ 2 • (1 : E) - g]

/-- Coefficient of `v_c` in `E_α(g_i) v_a` (the rescaled idempotents of the `(2,1)` block). -/
def eps (x : R) : Fin 2 → Fin 2 → Fin 2 → Fin 2 → R
  | 0, 0, 0, 0 => x ^ 2 + 1 | 0, 0, 0, 1 => x | 0, 0, 1, 0 => 0 | 0, 0, 1, 1 => 0
  | 0, 1, 0, 0 => 0 | 0, 1, 0, 1 => 0 | 0, 1, 1, 0 => x | 0, 1, 1, 1 => x ^ 2 + 1
  | 1, 0, 0, 0 => 0 | 1, 0, 0, 1 => -x | 1, 0, 1, 0 => 0 | 1, 0, 1, 1 => x ^ 2 + 1
  | 1, 1, 0, 0 => x ^ 2 + 1 | 1, 1, 0, 1 => 0 | 1, 1, 1, 0 => -x | 1, 1, 1, 1 => 0

theorem HeckeThree.idem_vv {x : R} (H : HeckeThree x E) (α i a : Fin 2) :
    idem x (H.g i) α * H.vv a = ∑ c, eps x α i c a • H.vv c := by
  fin_cases α <;> fin_cases i <;> fin_cases a <;>
    simp [idem, eps, HeckeThree.vv, Fin.sum_univ_two, add_mul, sub_mul, smul_mul_assoc,
      H.g0_v1, H.g1_v1, H.g0_v2, H.g1_v2] <;> module

/-! ### Coefficient kernels -/

section Kernel

variable {ι : Type*} [Fintype ι]

/-- Composition of coefficient kernels. -/
def kcomp (κ μ : ι → ι → R) : ι → ι → R := fun i j => ∑ k, κ i k * μ k j

/-- If `A` and `B` act on a family by the kernels `κ` and `μ`, then `A * B` acts by `kcomp κ μ`. -/
theorem act_mul {vec : ι → E} {A B : E} {κ μ : ι → ι → R}
    (hA : ∀ j, A * vec j = ∑ i, κ i j • vec i) (hB : ∀ j, B * vec j = ∑ i, μ i j • vec i)
    (j : ι) : A * B * vec j = ∑ i, kcomp κ μ i j • vec i := by
  rw [mul_assoc, hB, Finset.mul_sum]
  simp only [mul_smul_comm, hA, Finset.smul_sum, smul_smul, kcomp]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_smul]
  exact Finset.sum_congr rfl fun k _ => by rw [mul_comm]

theorem act_sub {vec : ι → E} {A B : E} {κ μ : ι → ι → R}
    (hA : ∀ j, A * vec j = ∑ i, κ i j • vec i) (hB : ∀ j, B * vec j = ∑ i, μ i j • vec i)
    (j : ι) : (A - B) * vec j = ∑ i, (κ i j - μ i j) • vec i := by
  rw [sub_mul, hA, hB, ← Finset.sum_sub_distrib]
  simp only [sub_smul]

/-- Coefficients against a family with a dual family and torsion-free common value vanish. -/
theorem coeff_eq_zero {vec φ : ι → E} {Y : E} [DecidableEq ι]
    (hφ : ∀ i j, φ i * vec j = if i = j then Y else 0)
    (hY : ∀ r : R, r • Y = 0 → r = 0) {c : ι → R} (h : ∑ j, c j • vec j = 0) (i : ι) :
    c i = 0 := by
  apply hY
  have := congrArg (φ i * ·) h
  simpa [Finset.mul_sum, mul_smul_comm, hφ] using this

end Kernel

end QOU.StandardModel.RankTwoColourJunction.BlockAlgebra
