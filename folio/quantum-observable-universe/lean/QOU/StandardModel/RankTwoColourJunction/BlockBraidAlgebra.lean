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

/-! ### Two commuting Hecke algebras: flavour `V` at `q`, colour `W` at `p` -/

/-- Flavour and colour generators in one `R`-algebra, commuting with each other. -/
structure HeckePair (q p : R) (E : Type*) [Ring E] [Algebra R E] where
  V : HeckeThree q E
  W : HeckeThree p E
  comm : ∀ i j, Commute (V.g i) (W.g j)

namespace HeckePair

variable {q p : R} (P : HeckePair q p E)

theorem comm_v (j a : Fin 2) : Commute (P.W.g j) (P.V.vv a) := by
  have h := fun i => (P.comm i j).symm
  fin_cases a <;> simp only [HeckeThree.vv, HeckeThree.v1, HeckeThree.v2, Fin.isValue] <;>
    apply_rules [Commute.add_right, Commute.smul_right, Commute.mul_right, Commute.one_right]

theorem comm_idem_v (β i a : Fin 2) : Commute (idem p (P.W.g i) β) (P.V.vv a) := by
  fin_cases β <;> simp [idem, Commute.add_left, Commute.sub_left, Commute.smul_left,
    Commute.one_left, P.comm_v]

theorem comm_ff_v (d a : Fin 2) : Commute (P.W.ff d) (P.V.vv a) := by
  fin_cases d <;> simp only [HeckeThree.ff, HeckeThree.f1, HeckeThree.f2, Fin.isValue] <;>
    apply_rules [Commute.add_left, Commute.smul_left, Commute.mul_left, Commute.one_left,
      Commute.neg_left, P.comm_v]

/-- Product Specht family on `(2,1) ⊗ (2,1)`. -/
def vec (ab : Fin 2 × Fin 2) : E := P.V.vv ab.1 * P.W.vv ab.2
/-- Dual product family. -/
def dual (cd : Fin 2 × Fin 2) : E := P.V.ff cd.1 * P.W.ff cd.2

theorem dual_vec (cd ab : Fin 2 × Fin 2) :
    P.dual cd * P.vec ab = if cd = ab then P.V.y * P.W.y else 0 := by
  have : P.dual cd * P.vec ab = (P.V.ff cd.1 * P.V.vv ab.1) * (P.W.ff cd.2 * P.W.vv ab.2) := by
    simp only [dual, vec, mul_assoc]
    rw [← mul_assoc (P.W.ff cd.2), (P.comm_ff_v cd.2 ab.1).eq, mul_assoc]
  rw [this, HeckeThree.ff_vv, HeckeThree.ff_vv]
  obtain ⟨c, d⟩ := cd; obtain ⟨a, b⟩ := ab
  by_cases h1 : c = a <;> by_cases h2 : d = b <;> simp [h1, h2]

/-- The crossing `Σ t_{αβ} E_α(g_i) E_β(h_i)`. -/
def cross (t : Fin 2 → Fin 2 → R) (i : Fin 2) : E :=
  ∑ α, ∑ β, t α β • (idem q (P.V.g i) α * idem p (P.W.g i) β)

end HeckePair

/-- The kernel of `HeckePair.cross` on the product family. -/
def kern (q p : R) (t : Fin 2 → Fin 2 → R) (i : Fin 2) (cd ab : Fin 2 × Fin 2) : R :=
  ∑ α, ∑ β, t α β * eps q α i cd.1 ab.1 * eps p β i cd.2 ab.2

namespace HeckePair

variable {q p : R} (P : HeckePair q p E)

theorem cross_vec (t : Fin 2 → Fin 2 → R) (i : Fin 2) (ab : Fin 2 × Fin 2) :
    P.cross t i * P.vec ab = ∑ cd, kern q p t i cd ab • P.vec cd := by
  have key : ∀ α β, idem q (P.V.g i) α * idem p (P.W.g i) β * P.vec ab =
      ∑ cd, (eps q α i cd.1 ab.1 * eps p β i cd.2 ab.2) • P.vec cd := by
    intro α β
    have : idem q (P.V.g i) α * idem p (P.W.g i) β * P.vec ab =
        (idem q (P.V.g i) α * P.V.vv ab.1) * (idem p (P.W.g i) β * P.W.vv ab.2) := by
      simp only [vec, mul_assoc]
      rw [← mul_assoc (idem p (P.W.g i) β), (P.comm_idem_v β i ab.1).eq, mul_assoc]
    rw [this, P.V.idem_vv, P.W.idem_vv, Finset.sum_mul_sum, Fintype.sum_prod_type]
    simp only [vec, smul_mul_smul_comm]
  have rhs : ∀ cd : Fin 2 × Fin 2, kern q p t i cd ab • P.vec cd =
      ∑ α, ∑ β, (t α β * (eps q α i cd.1 ab.1 * eps p β i cd.2 ab.2)) • P.vec cd := by
    intro cd
    rw [kern, Finset.sum_smul]
    refine Finset.sum_congr rfl fun α _ => ?_
    rw [Finset.sum_smul]
    simp only [mul_assoc]
  simp only [cross, Finset.sum_mul, smul_mul_assoc, key, Finset.smul_sum, smul_smul, rhs]
  rw [Finset.sum_comm (s := (Finset.univ : Finset (Fin 2 × Fin 2)))]
  refine Finset.sum_congr rfl fun α _ => ?_
  rw [Finset.sum_comm (s := (Finset.univ : Finset (Fin 2 × Fin 2)))]

end HeckePair

end QOU.StandardModel.RankTwoColourJunction.BlockAlgebra
