import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.BigOperators

/-!
# Block braid relations for the rank-two colour junction, ring-first

This module proves, sorry-free and at strangler stage T2 (commutative rings and algebras only, no
matrices, modules or tensor products), the block-level algebraic core of the conjecture
`RankTwoColourIsDeligneFactor` (`DeligneFactor.lean`). It replaces the matrix-based
`BlockBraidCore` (retired to fsh-guts, owner card 2026-12-19 "Push everything to T2").

## Setting

`HeckeThree x E` is a pair of generators of `H₃(x)` inside an `R`-algebra `E`: the quadratic
relation `g² = (x² - 1) g + x²` and the braid relation. Inside it we write down explicit elements:
Specht vectors `v₁, v₂` and dual elements `f₁, f₂` for the `(2,1)` irrep (`f_c v_a = δ y`), the
trivial element `z` and the sign element `s`. All identities are proved by normal-form rewriting
in `E`.

`HeckePair q p E` holds commuting flavour (`q`) and colour (`p`) copies. A crossing is
`Σ t_{αβ} E_α(g_i) E_β(h_i)` with the rescaled idempotents `E₊ = g + 1`, `E₋ = x² - g`. Acting on
products of the explicit elements, it acts by explicit coefficient kernels (`kern`, `gker`).

## Results

* `gker_braids_iff`: on the `(2,1)` irrep, `u E₊ + w E₋` braids iff
  `(u - w)(u + w x²)(u x² + w) = 0` (three Hecke lines).
* `kern_rankOne_core`: over a domain at generic `q, p`, the three `2 × 2` block conditions, the
  `(2,1) ⊗ (2,1)` kernel braid relation and `t₊₊ ≠ 0` force `t₊₊ t₋₋ = t₊₋ t₋₊` (27 cases,
  certificates by exact elimination, checked by `ring`).
* `kblock_iff_product`: the four block relations hold iff `t₊₊ · t` is a product of Hecke lines
  (nine product lines).
* `kbraids_of_braid` and `HeckePair.product_of_braid`: the braid relation **in the algebra**
  gives the kernel relations on each block, provided the products `y_V y_W`, `z_V y_W`,
  `y_V z_W`, `y_V s_W` are torsion-free; hence the crossing is on a product line.

## What is not proved here

The instantiation to `End(V^{⊗3} ⊗ W^{⊗3})` (that the Hecke generators there satisfy the
hypotheses, and the torsion-freeness of the four products) is a stage-T3 step and is not done
here. The commutant step is in `GaugeCommutantTensor` (separate branch).
-/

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

/-- The (unnormalised) trivial element `Σ_w T_w`: both generators act by `x²`. -/
def z : E := 1 + H.g 0 + H.g 1 + H.g 0 * H.g 1 + H.g 1 * H.g 0 + H.g 0 * (H.g 1 * H.g 0)

/-- The (rescaled) sign element: both generators act by `-1`. -/
def s : E := x ^ 6 • (1 : E) + (-(x ^ 4)) • H.g 0 + (-(x ^ 4)) • H.g 1 + x ^ 2 • (H.g 0 * H.g 1) +
  x ^ 2 • (H.g 1 * H.g 0) + (-1 : R) • (H.g 0 * (H.g 1 * H.g 0))

theorem g0_z : H.g 0 * H.z = x ^ 2 • H.z := by unfold z; hnf H
theorem g1_z : H.g 1 * H.z = x ^ 2 • H.z := by unfold z; hnf H
theorem g0_s : H.g 0 * H.s = -H.s := by unfold s; hnf H
theorem g1_s : H.g 1 * H.s = -H.s := by unfold s; hnf H

theorem g_z (i : Fin 2) : H.g i * H.z = x ^ 2 • H.z := by
  fin_cases i
  exacts [H.g0_z, H.g1_z]

theorem g_s (i : Fin 2) : H.g i * H.s = -H.s := by
  fin_cases i
  exacts [H.g0_s, H.g1_s]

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

theorem HeckeThree.idem_z {x : R} (H : HeckeThree x E) (α i : Fin 2) :
    idem x (H.g i) α * H.z = (if α = 0 then x ^ 2 + 1 else 0) • H.z := by
  fin_cases α <;> simp [idem, add_mul, sub_mul, smul_mul_assoc, H.g_z] <;> module

theorem HeckeThree.idem_s {x : R} (H : HeckeThree x E) (α i : Fin 2) :
    idem x (H.g i) α * H.s = (if α = 0 then 0 else x ^ 2 + 1) • H.s := by
  fin_cases α <;> simp [idem, add_mul, sub_mul, smul_mul_assoc, H.g_s] <;> module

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

/-! ### Kernel-level block braid relations (any commutative ring, then a domain) -/

section Blocks

/-- Braid relation for a pair of kernels. -/
def KBraids {ι : Type*} [Fintype ι] (S : Fin 2 → ι → ι → R) : Prop :=
  kcomp (kcomp (S 0) (S 1)) (S 0) = kcomp (kcomp (S 1) (S 0)) (S 1)

/-- A crossing on the `(2,1)` part of `H₃(x)`: weight `u` on the symmetric and `w` on the
antisymmetric idempotent, as a kernel on the Specht pair. -/
def gker (x u w : R) (i : Fin 2) : Fin 2 → Fin 2 → R := fun c a => u * eps x 0 i c a + w * eps x 1 i c a

/-- The Hecke-line polynomial. -/
def heckeLine (x u w : R) : Prop := (u - w) * (u + w * x ^ 2) * (u * x ^ 2 + w) = 0

/-- **`2 × 2` blocks.** `gker x u w` braids iff `(u - w)(u + w x²)(u x² + w) = 0`. -/
theorem gker_braids_iff (x u w : R) : KBraids (gker x u w) ↔ heckeLine x u w := by
  unfold heckeLine KBraids
  constructor
  · intro h
    have e00 := congrFun (congrFun h 0) 0
    have e01 := congrFun (congrFun h 0) 1
    simp only [kcomp, gker, eps, Fin.sum_univ_two, Fin.isValue] at e00 e01
    linear_combination e00 - x * e01
  · intro h
    funext j k
    fin_cases j <;> fin_cases k <;> simp only [kcomp, gker, eps, Fin.sum_univ_two, Fin.isValue,
      Fin.zero_eta, Fin.mk_one]
    · linear_combination (x ^ 2 + 1) * h
    · linear_combination x * h
    · linear_combination (-x) * h
    · linear_combination (-(x ^ 2 + 1)) * h

/-- The weight function `(t₊₊, t₊₋, t₋₊, t₋₋) = (a, b, c, d)`. -/
def tw (a b c d : R) : Fin 2 → Fin 2 → R
  | 0, 0 => a | 0, 1 => b | 1, 0 => c | 1, 1 => d

/-- Kronecker product of kernels. -/
def kron (κ μ : Fin 2 → Fin 2 → R) : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R :=
  fun cd ab => κ cd.1 ab.1 * μ cd.2 ab.2

theorem kcomp_kron (κ μ κ' μ' : Fin 2 → Fin 2 → R) :
    kcomp (kron κ μ) (kron κ' μ') = kron (kcomp κ κ') (kcomp μ μ') := by
  funext cd ab
  simp only [kcomp, kron, Fintype.sum_prod_type, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

theorem kbraids_kron (X Y : Fin 2 → Fin 2 → Fin 2 → R) (hX : KBraids X) (hY : KBraids Y) :
    KBraids (fun i => kron (X i) (Y i)) := by
  unfold KBraids at *
  simp only [kcomp_kron, hX, hY]

/-- A rank-one weight makes the `(2,1) ⊗ (2,1)` kernel a Kronecker product. -/
theorem kern_rankOne (q p xp xm yp ym : R) (i : Fin 2) :
    kern q p (tw (xp * yp) (xp * ym) (xm * yp) (xm * ym)) i = kron (gker q xp xm i) (gker p yp ym i) := by
  funext cd ab
  simp only [kern, kron, gker, tw, Fin.sum_univ_two, Fin.isValue]
  ring

/-- **Converse (product lines braid).** -/
theorem kbraids_of_product (q p xp xm yp ym : R) (hx : heckeLine q xp xm) (hy : heckeLine p yp ym) :
    KBraids (gker p ((q ^ 2 + 1) * (xp * yp)) ((q ^ 2 + 1) * (xp * ym))) ∧
      KBraids (gker q ((p ^ 2 + 1) * (xp * yp)) ((p ^ 2 + 1) * (xm * yp))) ∧
      KBraids (gker q ((p ^ 2 + 1) * (xp * ym)) ((p ^ 2 + 1) * (xm * ym))) ∧
      KBraids (fun i => kern q p (tw (xp * yp) (xp * ym) (xm * yp) (xm * ym)) i) := by
  unfold heckeLine at hx hy
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine (gker_braids_iff _ _ _).2 ?_
    unfold heckeLine
    linear_combination (q ^ 2 + 1) ^ 3 * xp ^ 3 * hy
  · refine (gker_braids_iff _ _ _).2 ?_
    unfold heckeLine
    linear_combination (p ^ 2 + 1) ^ 3 * yp ^ 3 * hx
  · refine (gker_braids_iff _ _ _).2 ?_
    unfold heckeLine
    linear_combination (p ^ 2 + 1) ^ 3 * ym ^ 3 * hx
  · simp only [kern_rankOne]
    exact kbraids_kron _ _ ((gker_braids_iff _ _ _).2 hx) ((gker_braids_iff _ _ _).2 hy)

end Blocks

section Domain

variable {K : Type*} [CommRing K] [IsDomain K]

private theorem mul3_eq_zero {x y z : K} (h : x * y * z = 0) : x = 0 ∨ y = 0 ∨ z = 0 := by
  rcases mul_eq_zero.1 h with h | h
  · rcases mul_eq_zero.1 h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

set_option maxHeartbeats 20000000 in
/-- **The `(2,1) ⊗ (2,1)` kernel forces rank one.** Over a domain, at generic parameters, if the
three `2 × 2` Hecke-line conditions and the braid relation on the `(2,1) ⊗ (2,1)` kernel hold and
`t₊₊ ≠ 0`, then `t₊₊ t₋₋ = t₊₋ t₋₊`. Proof: 27 cases (one Hecke line per `2 × 2` block); in the
product cases the identity follows from the linear relations; in the others an explicit
polynomial combination of the `(0,1)`, `(0,3)`, `(1,2)` entries of the braid defect equals
`t₊₊³` times a product of the excluded factors. Certificates generated by exact elimination
(sympy), checked by `ring`. -/
theorem kern_rankOne_core {q p a b c d : K} (hq : q ≠ 0) (hp : p ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hp2 : p ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (hp3 : p ^ 4 + p ^ 2 + 1 ≠ 0)
    (ha : a ≠ 0) (hA' : (a - b) * (a + b * p ^ 2) * (a * p ^ 2 + b) = 0)
    (hB' : (a - c) * (a + c * q ^ 2) * (a * q ^ 2 + c) = 0)
    (hC' : (b - d) * (b + d * q ^ 2) * (b * q ^ 2 + d) = 0)
    (hD : KBraids (fun i => kern q p (tw a b c d) i)) : a * d = b * c := by
  have e01 := congrFun (congrFun hD (0, 0)) (0, 1)
  have e03 := congrFun (congrFun hD (0, 0)) (1, 1)
  have e12 := congrFun (congrFun hD (0, 1)) (1, 0)
  simp only [kcomp, kern, tw, eps, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.isValue]
    at e01 e03 e12
  obtain hA | hA | hA := mul3_eq_zero hA' <;> obtain hB | hB | hB := mul3_eq_zero hB' <;>
    obtain hC | hC | hC := mul3_eq_zero hC'
  -- case (0, 0, 0): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (-a) * hC + (b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (0, 0, 1): no braided solution
  · exfalso
    have h : a ^ 3 * (p^1 * (p^4+p^2+1)^1 * (q^2+1)^3) = 0 := by
      linear_combination (q^3) * e03 - (a^2*p^5*q^6 + a^2*p^5*q^2 - a^2*p^3*q^4 + a^2*p*q^6 + a^2*p*q^2 - 2*a*b*p^5*q^6 - a*b*p^5*q^4 - 2*a*b*p^5*q^2 - a*b*p^5 + 2*a*b*p^3*q^4 + a*b*p^3*q^2 - 2*a*b*p*q^6 - a*b*p*q^4 - 2*a*b*p*q^2 - a*b*p - 2*a*c*p^5*q^6 - 2*a*c*p^5*q^2 + 2*a*c*p^3*q^4 - 2*a*c*p*q^6 - 2*a*c*p*q^2 + a*d*p^5*q^6 + a*d*p^5*q^2 - a*d*p^3*q^4 + a*d*p*q^6 + a*d*p*q^2 - 2*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - 3*b^2*p^3*q^2 - b^2*p^3 + 2*b*c*p^5*q^6 - 2*b*c*p^3*q^4 - b*c*p^3*q^2 + 2*b*c*p*q^6 + 2*b*d*p^3*q^6 + b*d*p^3*q^4 + b*d*p^3*q^2 - 2*c^2*p^5*q^4 - c^2*p^3*q^4 - 2*c^2*p*q^4 + 2*c*d*p^5*q^4 + c*d*p^3*q^4 + 2*c*d*p*q^4 + d^2*p^3*q^4) * hC - (a^2*p^3*q^6 - a*b*p^5*q^8 - 2*a*b*p^5*q^6 - 3*a*b*p^5*q^4 - 2*a*b*p^5*q^2 + a*b*p^3*q^6 + a*b*p^3*q^4 - a*b*p*q^8 - 2*a*b*p*q^6 - 3*a*b*p*q^4 - 2*a*b*p*q^2 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 2*a*c*p^3*q^4 + b^2*p^5*q^8 + 2*b^2*p^5*q^6 + b^2*p^5*q^4 - b^2*p^3*q^6 - 2*b^2*p^3*q^4 - b^2*p^3*q^2 + b^2*p*q^8 + 2*b^2*p*q^6 + b^2*p*q^4 + b*c*p^5*q^8 - b*c*p^5*q^4 - b*c*p^3*q^6 - b*c*p^3*q^4 + b*c*p*q^8 - b*c*p*q^4 + c^2*p^3*q^6) * hB - (-a^2*p^5*q^6 - 3*a^2*p^5*q^4 - 3*a^2*p^5*q^2 - a^2*p^5 - a^2*p^3*q^6 - 3*a^2*p^3*q^4 - 3*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^6 - 3*a^2*p*q^4 - 3*a^2*p*q^2 - a^2*p + a*b*p^5*q^8 + 2*a*b*p^5*q^6 - 2*a*b*p^5*q^2 - a*b*p^5 - a*b*p^3*q^6 - 3*a*b*p^3*q^4 - 3*a*b*p^3*q^2 - a*b*p^3 + a*b*p*q^8 + 2*a*b*p*q^6 - 2*a*b*p*q^2 - a*b*p - b^2*p^3*q^6 - 3*b^2*p^3*q^4 - 3*b^2*p^3*q^2 - b^2*p^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 0, 2): no braided solution
  · exfalso
    have h : a ^ 3 * (p^1 * (p^4+p^2+1)^1 * q^3 * (q^2+1)^3) = 0 := by
      linear_combination (1) * e03 - (a^2*p^5*q^5 + a^2*p^5*q - a^2*p^3*q^3 + a^2*p*q^5 + a^2*p*q - a*b*p^5*q^7 - 2*a*b*p^5*q^5 - a*b*p^5*q^3 - 2*a*b*p^5*q + a*b*p^3*q^5 + 2*a*b*p^3*q^3 - a*b*p*q^7 - 2*a*b*p*q^5 - a*b*p*q^3 - 2*a*b*p*q - 2*a*c*p^5*q^5 - 2*a*c*p^5*q + 2*a*c*p^3*q^3 - 2*a*c*p*q^5 - 2*a*c*p*q + a*d*p^5*q^5 + a*d*p^5*q - a*d*p^3*q^3 + a*d*p*q^5 + a*d*p*q - b^2*p^3*q^7 - 3*b^2*p^3*q^5 - 3*b^2*p^3*q^3 - 2*b^2*p^3*q + 2*b*c*p^5*q - b*c*p^3*q^5 - 2*b*c*p^3*q^3 + 2*b*c*p*q + b*d*p^3*q^5 + b*d*p^3*q^3 + 2*b*d*p^3*q - 2*c^2*p^5*q^3 - c^2*p^3*q^3 - 2*c^2*p*q^3 + 2*c*d*p^5*q^3 + c*d*p^3*q^3 + 2*c*d*p*q^3 + d^2*p^3*q^3) * hC - (a^2*p^3*q^3 - 2*a*b*p^5*q^7 - 3*a*b*p^5*q^5 - 2*a*b*p^5*q^3 - a*b*p^5*q + a*b*p^3*q^5 + a*b*p^3*q^3 - 2*a*b*p*q^7 - 3*a*b*p*q^5 - 2*a*b*p*q^3 - a*b*p*q + 2*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + 2*a*c*p^3*q + b^2*p^5*q^5 + 2*b^2*p^5*q^3 + b^2*p^5*q - b^2*p^3*q^7 - 2*b^2*p^3*q^5 - b^2*p^3*q^3 + b^2*p*q^5 + 2*b^2*p*q^3 + b^2*p*q - b*c*p^5*q^5 + b*c*p^5*q - b*c*p^3*q^5 - b*c*p^3*q^3 - b*c*p*q^5 + b*c*p*q + c^2*p^3*q^3) * hB - (-a^2*p^5*q^9 - 3*a^2*p^5*q^7 - 3*a^2*p^5*q^5 - a^2*p^5*q^3 - a^2*p^3*q^9 - 3*a^2*p^3*q^7 - 3*a^2*p^3*q^5 - a^2*p^3*q^3 - a^2*p*q^9 - 3*a^2*p*q^7 - 3*a^2*p*q^5 - a^2*p*q^3 - a*b*p^5*q^9 - 2*a*b*p^5*q^7 + 2*a*b*p^5*q^3 + a*b*p^5*q - a*b*p^3*q^9 - 3*a*b*p^3*q^7 - 3*a*b*p^3*q^5 - a*b*p^3*q^3 - a*b*p*q^9 - 2*a*b*p*q^7 + 2*a*b*p*q^3 + a*b*p*q - b^2*p^3*q^9 - 3*b^2*p^3*q^7 - 3*b^2*p^3*q^5 - b^2*p^3*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 1, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((-1) * p^1 * (p^4+p^2+1)^1 * (q^2+1)^3) = 0 := by
      linear_combination (q^3) * e03 - (-a^2*p^5*q^8 - a^2*p^5*q^4 + a^2*p^3*q^6 - a^2*p*q^8 - a^2*p*q^4 + a*b*p^5*q^8 + a*b*p^5*q^4 - a*b*p^3*q^6 + a*b*p*q^8 + a*b*p*q^4 + 2*a*c*p^5*q^8 + 2*a*c*p^5*q^4 - 2*a*c*p^3*q^6 + 2*a*c*p*q^8 + 2*a*c*p*q^4 - a*d*p^5*q^8 - a*d*p^5*q^4 + a*d*p^3*q^6 - a*d*p*q^8 - a*d*p*q^4 - b^2*p^3*q^6 - 2*b*c*p^5*q^8 - 2*b*c*p^5*q^6 - 2*b*c*p^5*q^4 + b*c*p^3*q^6 - 2*b*c*p*q^8 - 2*b*c*p*q^6 - 2*b*c*p*q^4 - 2*b*d*p^3*q^8 - 2*b*d*p^3*q^6 - 2*b*d*p^3*q^4 + 2*c^2*p^5*q^6 + c^2*p^3*q^6 + 2*c^2*p*q^6 - 2*c*d*p^5*q^6 - c*d*p^3*q^6 - 2*c*d*p*q^6 - d^2*p^3*q^6) * hC - (2*a^2*p^3*q^6 + 3*a^2*p^3*q^4 + 3*a^2*p^3*q^2 + a^2*p^3 + a*b*p^5*q^4 + 2*a*b*p^5*q^2 + a*b*p^5 + a*b*p*q^4 + 2*a*b*p*q^2 + a*b*p - 2*a*c*p^3*q^6 - a*c*p^3*q^4 - a*c*p^3*q^2 + b^2*p^5*q^6 + 2*b^2*p^5*q^4 + b^2*p^5*q^2 + b^2*p*q^6 + 2*b^2*p*q^4 + b^2*p*q^2 - b*c*p^5*q^6 - 2*b*c*p^5*q^4 - b*c*p^5*q^2 - b*c*p*q^6 - 2*b*c*p*q^4 - b*c*p*q^2 - c^2*p^3*q^4) * hB - (a^2*p^5*q^6 + 3*a^2*p^5*q^4 + 3*a^2*p^5*q^2 + a^2*p^5 + a^2*p*q^6 + 3*a^2*p*q^4 + 3*a^2*p*q^2 + a^2*p + a*b*p^5*q^8 + 3*a*b*p^5*q^6 + 3*a*b*p^5*q^4 + a*b*p^5*q^2 + a*b*p*q^8 + 3*a*b*p*q^6 + 3*a*b*p*q^4 + a*b*p*q^2) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 1, 1): product line
  · have h : (q^2) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (0, 1, 2): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*q^2) * hC + (-b) * hB + (a*q^4 - a) * hA + (-a^2*q^2 - a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * ((-1) * p^1 * (p^2+1)^2 * q^2 * (q^2+1)^3 * (q^2-1)^1) = 0 := by
        linear_combination (q^3) * e12 - (-a^2*p^5*q^6 + a^2*p^3*q^8 + a^2*p^3*q^4 - a^2*p*q^6 + a*b*p^5*q^8 + 2*a*b*p^5*q^6 - a*b*p^3*q^10 - 2*a*b*p^3*q^8 - a*b*p^3*q^6 - 2*a*b*p^3*q^4 + a*b*p*q^8 + 2*a*b*p*q^6 + 2*a*c*p^5*q^6 - 2*a*c*p^3*q^8 - 2*a*c*p^3*q^4 + 2*a*c*p*q^6 - a*d*p^5*q^6 + a*d*p^3*q^8 + a*d*p^3*q^4 - a*d*p*q^6 + b^2*p^3*q^10 + 3*b^2*p^3*q^8 + 3*b^2*p^3*q^6 + b^2*p^3*q^4 - b*c*p^5*q^8 - 2*b*c*p^5*q^6 + 2*b*c*p^3*q^4 - b*c*p*q^8 - 2*b*c*p*q^6 - b*d*p^3*q^8 - 2*b*d*p^3*q^6 - b*d*p^3*q^4 - c^2*p^5*q^6 - 2*c^2*p^3*q^6 - c^2*p*q^6 + c*d*p^5*q^6 + 2*c*d*p^3*q^6 + c*d*p*q^6) * hC - (-a^2*p^3*q^6 - 3*a^2*p^3*q^4 - 3*a^2*p^3*q^2 - a^2*p^3 - 2*a*b*p^5*q^6 - 3*a*b*p^5*q^4 - a*b*p^5*q^2 + 2*a*b*p^3*q^8 + 2*a*b*p^3*q^6 + a*b*p^3*q^4 + 2*a*b*p^3*q^2 + a*b*p^3 - 2*a*b*p*q^6 - 3*a*b*p*q^4 - a*b*p*q^2 + a*c*p^3*q^6 + 2*a*c*p^3*q^4 + a*c*p^3*q^2 + b^2*p^5*q^8 + 2*b^2*p^5*q^6 + b^2*p^5*q^4 - b^2*p^3*q^6 - 2*b^2*p^3*q^4 - b^2*p^3*q^2 + b^2*p*q^8 + 2*b^2*p*q^6 + b^2*p*q^4 + b*c*p^5*q^6 + b*c*p^5*q^4 + b*c*p^3*q^6 - b*c*p^3*q^2 + b*c*p*q^6 + b*c*p*q^4) * hB - (a^2*p^5*q^10 + 2*a^2*p^5*q^8 - 2*a^2*p^5*q^4 - a^2*p^5*q^2 + 2*a^2*p^3*q^10 + 4*a^2*p^3*q^8 + a^2*p^3*q^6 - a^2*p^3*q^4 + a^2*p^3*q^2 + a^2*p^3 + a^2*p*q^10 + 2*a^2*p*q^8 - 2*a^2*p*q^4 - a^2*p*q^2 + a*b*p^5*q^10 + 3*a*b*p^5*q^8 + 3*a*b*p^5*q^6 + a*b*p^5*q^4 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 - 2*a*b*p^3*q^4 - a*b*p^3*q^2 + a*b*p*q^10 + 3*a*b*p*q^8 + 3*a*b*p*q^6 + a*b*p*q^4 + b^2*p^3*q^12 + 3*b^2*p^3*q^10 + 3*b^2*p^3*q^8 + b^2*p^3*q^6) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (0, 2, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((-1) * p^1 * (p^4+p^2+1)^1 * q^3 * (q^2+1)^3) = 0 := by
      linear_combination (1) * e03 - (-a^2*p^5*q^5 - a^2*p^5*q + a^2*p^3*q^3 - a^2*p*q^5 - a^2*p*q + a*b*p^5*q^5 + a*b*p^5*q - a*b*p^3*q^3 + a*b*p*q^5 + a*b*p*q + 2*a*c*p^5*q^5 + 2*a*c*p^5*q - 2*a*c*p^3*q^3 + 2*a*c*p*q^5 + 2*a*c*p*q - a*d*p^5*q^5 - a*d*p^5*q + a*d*p^3*q^3 - a*d*p*q^5 - a*d*p*q - b^2*p^3*q^3 - 2*b*c*p^5*q^5 - 2*b*c*p^5*q^3 - 2*b*c*p^5*q + b*c*p^3*q^3 - 2*b*c*p*q^5 - 2*b*c*p*q^3 - 2*b*c*p*q - 2*b*d*p^3*q^5 - 2*b*d*p^3*q^3 - 2*b*d*p^3*q + 2*c^2*p^5*q^3 + c^2*p^3*q^3 + 2*c^2*p*q^3 - 2*c*d*p^5*q^3 - c*d*p^3*q^3 - 2*c*d*p*q^3 - d^2*p^3*q^3) * hC - (a^2*p^3*q^7 + 3*a^2*p^3*q^5 + 3*a^2*p^3*q^3 + 2*a^2*p^3*q + a*b*p^5*q^7 + 2*a*b*p^5*q^5 + a*b*p^5*q^3 + a*b*p*q^7 + 2*a*b*p*q^5 + a*b*p*q^3 - a*c*p^3*q^5 - a*c*p^3*q^3 - 2*a*c*p^3*q + b^2*p^5*q^5 + 2*b^2*p^5*q^3 + b^2*p^5*q + b^2*p*q^5 + 2*b^2*p*q^3 + b^2*p*q - b*c*p^5*q^5 - 2*b*c*p^5*q^3 - b*c*p^5*q - b*c*p*q^5 - 2*b*c*p*q^3 - b*c*p*q - c^2*p^3*q^3) * hB - (a^2*p^5*q^9 + 3*a^2*p^5*q^7 + 3*a^2*p^5*q^5 + a^2*p^5*q^3 + a^2*p*q^9 + 3*a^2*p*q^7 + 3*a^2*p*q^5 + a^2*p*q^3 + a*b*p^5*q^7 + 3*a*b*p^5*q^5 + 3*a*b*p^5*q^3 + a*b*p^5*q + a*b*p*q^7 + 3*a*b*p*q^5 + 3*a*b*p*q^3 + a*b*p*q) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 2, 1): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a) * hC + (-b*q^2) * hB + (-a*q^4 + a) * hA + (a^2*q^2 + a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * (p^1 * (p^2+1)^2 * q^2 * (q^2+1)^3 * (q^2-1)^1) = 0 := by
        linear_combination (q^3) * e12 - (-a^2*p^5*q^4 + a^2*p^3*q^6 + a^2*p^3*q^2 - a^2*p*q^4 + 2*a*b*p^5*q^4 + a*b*p^5*q^2 - 2*a*b*p^3*q^6 - a*b*p^3*q^4 - 2*a*b*p^3*q^2 - a*b*p^3 + 2*a*b*p*q^4 + a*b*p*q^2 + 2*a*c*p^5*q^4 - 2*a*c*p^3*q^6 - 2*a*c*p^3*q^2 + 2*a*c*p*q^4 - a*d*p^5*q^4 + a*d*p^3*q^6 + a*d*p^3*q^2 - a*d*p*q^4 + b^2*p^3*q^6 + 3*b^2*p^3*q^4 + 3*b^2*p^3*q^2 + b^2*p^3 - 2*b*c*p^5*q^4 - b*c*p^5*q^2 + 2*b*c*p^3*q^6 - 2*b*c*p*q^4 - b*c*p*q^2 - b*d*p^3*q^6 - 2*b*d*p^3*q^4 - b*d*p^3*q^2 - c^2*p^5*q^4 - 2*c^2*p^3*q^4 - c^2*p*q^4 + c*d*p^5*q^4 + 2*c*d*p^3*q^4 + c*d*p*q^4) * hC - (-a^2*p^3*q^10 - 3*a^2*p^3*q^8 - 3*a^2*p^3*q^6 - a^2*p^3*q^4 - a*b*p^5*q^8 - 3*a*b*p^5*q^6 - 2*a*b*p^5*q^4 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 + a*b*p^3*q^6 + 2*a*b*p^3*q^4 + 2*a*b*p^3*q^2 - a*b*p*q^8 - 3*a*b*p*q^6 - 2*a*b*p*q^4 + a*c*p^3*q^8 + 2*a*c*p^3*q^6 + a*c*p^3*q^4 + b^2*p^5*q^6 + 2*b^2*p^5*q^4 + b^2*p^5*q^2 - b^2*p^3*q^8 - 2*b^2*p^3*q^6 - b^2*p^3*q^4 + b^2*p*q^6 + 2*b^2*p*q^4 + b^2*p*q^2 + b*c*p^5*q^6 + b*c*p^5*q^4 - b*c*p^3*q^8 + b*c*p^3*q^4 + b*c*p*q^6 + b*c*p*q^4) * hB - (-a^2*p^5*q^10 - 2*a^2*p^5*q^8 + 2*a^2*p^5*q^4 + a^2*p^5*q^2 + a^2*p^3*q^12 + a^2*p^3*q^10 - a^2*p^3*q^8 + a^2*p^3*q^6 + 4*a^2*p^3*q^4 + 2*a^2*p^3*q^2 - a^2*p*q^10 - 2*a^2*p*q^8 + 2*a^2*p*q^4 + a^2*p*q^2 + a*b*p^5*q^8 + 3*a*b*p^5*q^6 + 3*a*b*p^5*q^4 + a*b*p^5*q^2 - a*b*p^3*q^10 - 2*a*b*p^3*q^8 + 2*a*b*p^3*q^4 + a*b*p^3*q^2 + a*b*p*q^8 + 3*a*b*p*q^6 + 3*a*b*p*q^4 + a*b*p*q^2 + b^2*p^3*q^6 + 3*b^2*p^3*q^4 + 3*b^2*p^3*q^2 + b^2*p^3) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (0, 2, 2): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (1, 0, 0): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (-a) * hC + (b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (1, 0, 1): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (p^3*q^5 + p^3*q^3) * e12 + (-p^3*q^4) * e01 - (-a^2*p^8*q^8 - 2*a^2*p^8*q^6 - 2*a^2*p^8*q^4 - a^2*p^8*q^2 - a^2*p^4*q^8 - 2*a^2*p^4*q^6 - 2*a^2*p^4*q^4 - a^2*p^4*q^2 + a*b*p^8*q^8 + 2*a*b*p^8*q^6 + 2*a*b*p^8*q^4 + a*b*p^8*q^2 - 2*a*b*p^6*q^8 - 5*a*b*p^6*q^6 - 6*a*b*p^6*q^4 - 4*a*b*p^6*q^2 - a*b*p^6 + a*b*p^4*q^8 + 2*a*b*p^4*q^6 + 2*a*b*p^4*q^4 + a*b*p^4*q^2 + a*c*p^8*q^8 + 2*a*c*p^8*q^6 + 2*a*c*p^8*q^4 + a*c*p^8*q^2 + a*c*p^4*q^8 + 2*a*c*p^4*q^6 + 2*a*c*p^4*q^4 + a*c*p^4*q^2 + a*d*p^6*q^8 + 2*a*d*p^6*q^6 + 2*a*d*p^6*q^4 + a*d*p^6*q^2 + 2*b^2*p^6*q^8 + 5*b^2*p^6*q^6 + 6*b^2*p^6*q^4 + 4*b^2*p^6*q^2 + b^2*p^6 - b*c*p^8*q^8 - 2*b*c*p^8*q^6 - 2*b*c*p^8*q^4 - b*c*p^8*q^2 - b*c*p^4*q^8 - 2*b*c*p^4*q^6 - 2*b*c*p^4*q^4 - b*c*p^4*q^2 - b*d*p^6*q^8 - 2*b*d*p^6*q^6 - 2*b*d*p^6*q^4 - b*d*p^6*q^2) * hC - (a^2*p^6*q^10 + 2*a^2*p^6*q^8 + 2*a^2*p^6*q^6 + a^2*p^6*q^4 + a*b*p^8*q^10 + 3*a*b*p^8*q^8 + 4*a*b*p^8*q^6 + 3*a*b*p^8*q^4 + a*b*p^8*q^2 - a*b*p^6*q^10 - 2*a*b*p^6*q^8 - 2*a*b*p^6*q^6 - a*b*p^6*q^4 + a*b*p^4*q^10 + 3*a*b*p^4*q^8 + 4*a*b*p^4*q^6 + 3*a*b*p^4*q^4 + a*b*p^4*q^2 - a*c*p^6*q^10 - 2*a*c*p^6*q^8 - 2*a*c*p^6*q^6 - a*c*p^6*q^4 - b^2*p^8*q^10 - 3*b^2*p^8*q^8 - 4*b^2*p^8*q^6 - 3*b^2*p^8*q^4 - b^2*p^8*q^2 - b^2*p^4*q^10 - 3*b^2*p^4*q^8 - 4*b^2*p^4*q^6 - 3*b^2*p^4*q^4 - b^2*p^4*q^2 + b*c*p^6*q^10 + 2*b*c*p^6*q^8 + 2*b*c*p^6*q^6 + b*c*p^6*q^4) * hB - (-a^2*p^6*q^10 - 3*a^2*p^6*q^8 - 3*a^2*p^6*q^6 - a^2*p^6*q^4 - a^2*p^2*q^10 - 4*a^2*p^2*q^8 - 7*a^2*p^2*q^6 - 7*a^2*p^2*q^4 - 4*a^2*p^2*q^2 - a^2*p^2 - a^2*q^10 - 4*a^2*q^8 - 7*a^2*q^6 - 7*a^2*q^4 - 4*a^2*q^2 - a^2 + a*b*p^6*q^10 + 3*a*b*p^6*q^8 + 3*a*b*p^6*q^6 + a*b*p^6*q^4 + a*b*p^4*q^8 + 4*a*b*p^4*q^6 + 6*a*b*p^4*q^4 + 4*a*b*p^4*q^2 + a*b*p^4 + a*b*p^2*q^10 + 4*a*b*p^2*q^8 + 7*a*b*p^2*q^6 + 7*a*b*p^2*q^4 + 4*a*b*p^2*q^2 + a*b*p^2 - b^2*p^4*q^8 - 4*b^2*p^4*q^6 - 6*b^2*p^4*q^4 - 4*b^2*p^4*q^2 - b^2*p^4) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 0, 2): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (p^3*q^2 + p^3) * e12 + (-p^3*q) * e01 - (-a^2*p^8*q^7 - 2*a^2*p^8*q^5 - 2*a^2*p^8*q^3 - a^2*p^8*q - a^2*p^4*q^7 - 2*a^2*p^4*q^5 - 2*a^2*p^4*q^3 - a^2*p^4*q + a*b*p^8*q^7 + 2*a*b*p^8*q^5 + 2*a*b*p^8*q^3 + a*b*p^8*q - a*b*p^6*q^9 - 4*a*b*p^6*q^7 - 6*a*b*p^6*q^5 - 5*a*b*p^6*q^3 - 2*a*b*p^6*q + a*b*p^4*q^7 + 2*a*b*p^4*q^5 + 2*a*b*p^4*q^3 + a*b*p^4*q + a*c*p^8*q^7 + 2*a*c*p^8*q^5 + 2*a*c*p^8*q^3 + a*c*p^8*q + a*c*p^4*q^7 + 2*a*c*p^4*q^5 + 2*a*c*p^4*q^3 + a*c*p^4*q + a*d*p^6*q^7 + 2*a*d*p^6*q^5 + 2*a*d*p^6*q^3 + a*d*p^6*q + b^2*p^6*q^9 + 4*b^2*p^6*q^7 + 6*b^2*p^6*q^5 + 5*b^2*p^6*q^3 + 2*b^2*p^6*q - b*c*p^8*q^7 - 2*b*c*p^8*q^5 - 2*b*c*p^8*q^3 - b*c*p^8*q - b*c*p^4*q^7 - 2*b*c*p^4*q^5 - 2*b*c*p^4*q^3 - b*c*p^4*q - b*d*p^6*q^7 - 2*b*d*p^6*q^5 - 2*b*d*p^6*q^3 - b*d*p^6*q) * hC - (a^2*p^6*q^7 + 2*a^2*p^6*q^5 + 2*a^2*p^6*q^3 + a^2*p^6*q + a*b*p^8*q^9 + 3*a*b*p^8*q^7 + 4*a*b*p^8*q^5 + 3*a*b*p^8*q^3 + a*b*p^8*q - a*b*p^6*q^7 - 2*a*b*p^6*q^5 - 2*a*b*p^6*q^3 - a*b*p^6*q + a*b*p^4*q^9 + 3*a*b*p^4*q^7 + 4*a*b*p^4*q^5 + 3*a*b*p^4*q^3 + a*b*p^4*q - a*c*p^6*q^7 - 2*a*c*p^6*q^5 - 2*a*c*p^6*q^3 - a*c*p^6*q - b^2*p^8*q^9 - 3*b^2*p^8*q^7 - 4*b^2*p^8*q^5 - 3*b^2*p^8*q^3 - b^2*p^8*q - b^2*p^4*q^9 - 3*b^2*p^4*q^7 - 4*b^2*p^4*q^5 - 3*b^2*p^4*q^3 - b^2*p^4*q + b*c*p^6*q^7 + 2*b*c*p^6*q^5 + 2*b*c*p^6*q^3 + b*c*p^6*q) * hB - (-a^2*p^6*q^7 - 3*a^2*p^6*q^5 - 3*a^2*p^6*q^3 - a^2*p^6*q - a^2*p^2*q^11 - 4*a^2*p^2*q^9 - 7*a^2*p^2*q^7 - 7*a^2*p^2*q^5 - 4*a^2*p^2*q^3 - a^2*p^2*q - a^2*q^11 - 4*a^2*q^9 - 7*a^2*q^7 - 7*a^2*q^5 - 4*a^2*q^3 - a^2*q + a*b*p^6*q^7 + 3*a*b*p^6*q^5 + 3*a*b*p^6*q^3 + a*b*p^6*q + a*b*p^4*q^11 + 4*a*b*p^4*q^9 + 6*a*b*p^4*q^7 + 4*a*b*p^4*q^5 + a*b*p^4*q^3 + a*b*p^2*q^11 + 4*a*b*p^2*q^9 + 7*a*b*p^2*q^7 + 7*a*b*p^2*q^5 + 4*a*b*p^2*q^3 + a*b*p^2*q - b^2*p^4*q^11 - 4*b^2*p^4*q^9 - 6*b^2*p^4*q^7 - 4*b^2*p^4*q^5 - b^2*p^4*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 1, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-p*q^5) * e12 + (-p*q^2) * e01 - (a^2*p^6*q^6 + a^2*p^6*q^4 + a^2*p^6*q^2 + a^2*p^4*q^10 + a^2*p^4*q^8 + 2*a^2*p^4*q^6 + a^2*p^4*q^4 + a^2*p^4*q^2 + a^2*p^2*q^6 + a^2*p^2*q^4 + a^2*p^2*q^2 - a*b*p^6*q^6 - a*b*p^6*q^4 - a*b*p^6*q^2 - a*b*p^4*q^10 + a*b*p^4*q^4 - a*b*p^2*q^6 - a*b*p^2*q^4 - a*b*p^2*q^2 + a*c*p^6*q^8 - a*c*p^6*q^2 - 2*a*c*p^4*q^10 - 2*a*c*p^4*q^8 - 4*a*c*p^4*q^6 - 2*a*c*p^4*q^4 - 2*a*c*p^4*q^2 + a*c*p^2*q^8 - a*c*p^2*q^2 - a*d*p^6*q^8 - a*d*p^6*q^6 - a*d*p^6*q^4 + a*d*p^4*q^10 - a*d*p^4*q^4 - a*d*p^2*q^8 - a*d*p^2*q^6 - a*d*p^2*q^4 - b^2*p^4*q^8 - 2*b^2*p^4*q^6 - 2*b^2*p^4*q^4 - b^2*p^4*q^2 + b*c*p^6*q^6 + b*c*p^6*q^4 + b*c*p^6*q^2 + 2*b*c*p^4*q^10 + 4*b*c*p^4*q^8 + 6*b*c*p^4*q^6 + 4*b*c*p^4*q^4 + 2*b*c*p^4*q^2 + b*c*p^2*q^6 + b*c*p^2*q^4 + b*c*p^2*q^2 - b*d*p^4*q^10 - 2*b*d*p^4*q^8 - 2*b*d*p^4*q^6 - b*d*p^4*q^4 - c^2*p^6*q^8 - c^2*p^6*q^6 - c^2*p^6*q^4 - 2*c^2*p^4*q^8 - 2*c^2*p^4*q^6 - 2*c^2*p^4*q^4 - c^2*p^2*q^8 - c^2*p^2*q^6 - c^2*p^2*q^4 + c*d*p^6*q^8 + c*d*p^6*q^6 + c*d*p^6*q^4 + 2*c*d*p^4*q^8 + 2*c*d*p^4*q^6 + 2*c*d*p^4*q^4 + c*d*p^2*q^8 + c*d*p^2*q^6 + c*d*p^2*q^4) * hC - (a^2*p^4*q^8 + 2*a^2*p^4*q^6 + 2*a^2*p^4*q^4 + a^2*p^4*q^2 + a*b*p^4*q^6 + 2*a*b*p^4*q^4 + 2*a*b*p^4*q^2 + a*b*p^4 - a*c*p^4*q^8 - 2*a*c*p^4*q^6 - 2*a*c*p^4*q^4 - a*c*p^4*q^2 - b^2*p^4*q^8 - 3*b^2*p^4*q^6 - 4*b^2*p^4*q^4 - 3*b^2*p^4*q^2 - b^2*p^4 + b*c*p^4*q^8 + 2*b*c*p^4*q^6 + 2*b*c*p^4*q^4 + b*c*p^4*q^2) * hB - (-a^2*p^4*q^8 - 3*a^2*p^4*q^6 - 3*a^2*p^4*q^4 - a^2*p^4*q^2 - a^2*p^2*q^10 - 4*a^2*p^2*q^8 - 7*a^2*p^2*q^6 - 7*a^2*p^2*q^4 - 4*a^2*p^2*q^2 - a^2*p^2 - a^2*q^10 - 4*a^2*q^8 - 7*a^2*q^6 - 7*a^2*q^4 - 4*a^2*q^2 - a^2 + a*b*p^4*q^8 + 3*a*b*p^4*q^6 + 3*a*b*p^4*q^4 + a*b*p^4*q^2 + a*b*p^2*q^10 + 3*a*b*p^2*q^8 + 4*a*b*p^2*q^6 + 4*a*b*p^2*q^4 + 3*a*b*p^2*q^2 + a*b*p^2 + b^2*p^2*q^8 + 3*b^2*p^2*q^6 + 3*b^2*p^2*q^4 + b^2*p^2*q^2) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 1, 1): product line
  · have h : (q^2) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (1, 1, 2): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (p^2*q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*p^2*q^2) * hC + (-b*p^2) * hB + (-a*q^4 + a) * hA + (a^2*q^2 + a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (p^3*q^2) * e01 + (p^3*q^5) * e12 - (a^2*p^8*q^6 + a^2*p^8*q^4 + a^2*p^8*q^2 + a^2*p^6*q^10 + a^2*p^6*q^8 + 2*a^2*p^6*q^6 + a^2*p^6*q^4 + a^2*p^6*q^2 + a^2*p^4*q^6 + a^2*p^4*q^4 + a^2*p^4*q^2 + a*b*p^8*q^10 + 2*a*b*p^8*q^8 + a*b*p^8*q^6 - a*b*p^8*q^2 - a*b*p^6*q^12 - 2*a*b*p^6*q^10 + a*b*p^6*q^6 + 2*a*b*p^6*q^4 + a*b*p^4*q^10 + 2*a*b*p^4*q^8 + a*b*p^4*q^6 - a*b*p^4*q^2 + a*c*p^8*q^8 - a*c*p^8*q^2 - 2*a*c*p^6*q^10 - 2*a*c*p^6*q^8 - 4*a*c*p^6*q^6 - 2*a*c*p^6*q^4 - 2*a*c*p^6*q^2 + a*c*p^4*q^8 - a*c*p^4*q^2 - a*d*p^8*q^8 - a*d*p^8*q^6 - a*d*p^8*q^4 + a*d*p^6*q^10 - a*d*p^6*q^4 - a*d*p^4*q^8 - a*d*p^4*q^6 - a*d*p^4*q^4 + b^2*p^6*q^12 + 3*b^2*p^6*q^10 + 3*b^2*p^6*q^8 + b^2*p^6*q^6 - b^2*p^6*q^4 - b^2*p^6*q^2 - b*c*p^8*q^10 - 2*b*c*p^8*q^8 - b*c*p^8*q^6 + b*c*p^8*q^2 + 2*b*c*p^6*q^6 + 2*b*c*p^6*q^4 + 2*b*c*p^6*q^2 - b*c*p^4*q^10 - 2*b*c*p^4*q^8 - b*c*p^4*q^6 + b*c*p^4*q^2 - b*d*p^6*q^10 - 2*b*d*p^6*q^8 - 2*b*d*p^6*q^6 - b*d*p^6*q^4 - c^2*p^8*q^8 - c^2*p^8*q^6 - c^2*p^8*q^4 - 2*c^2*p^6*q^8 - 2*c^2*p^6*q^6 - 2*c^2*p^6*q^4 - c^2*p^4*q^8 - c^2*p^4*q^6 - c^2*p^4*q^4 + c*d*p^8*q^8 + c*d*p^8*q^6 + c*d*p^8*q^4 + 2*c*d*p^6*q^8 + 2*c*d*p^6*q^6 + 2*c*d*p^6*q^4 + c*d*p^4*q^8 + c*d*p^4*q^6 + c*d*p^4*q^4) * hC - (-a^2*p^6*q^8 - 2*a^2*p^6*q^6 - 2*a^2*p^6*q^4 - a^2*p^6*q^2 - a*b*p^8*q^8 - 2*a*b*p^8*q^6 - 2*a*b*p^8*q^4 - a*b*p^8*q^2 + 2*a*b*p^6*q^10 + 4*a*b*p^6*q^8 + 3*a*b*p^6*q^6 - 2*a*b*p^6*q^2 - a*b*p^6 - a*b*p^4*q^8 - 2*a*b*p^4*q^6 - 2*a*b*p^4*q^4 - a*b*p^4*q^2 + a*c*p^6*q^8 + 2*a*c*p^6*q^6 + 2*a*c*p^6*q^4 + a*c*p^6*q^2 + b^2*p^8*q^10 + 2*b^2*p^8*q^8 + b^2*p^8*q^6 - b^2*p^8*q^4 - 2*b^2*p^8*q^2 - b^2*p^8 - b^2*p^6*q^8 - 3*b^2*p^6*q^6 - 4*b^2*p^6*q^4 - 3*b^2*p^6*q^2 - b^2*p^6 + b^2*p^4*q^10 + 2*b^2*p^4*q^8 + b^2*p^4*q^6 - b^2*p^4*q^4 - 2*b^2*p^4*q^2 - b^2*p^4 + b*c*p^8*q^8 + 2*b*c*p^8*q^6 + 2*b*c*p^8*q^4 + b*c*p^8*q^2 + b*c*p^6*q^8 + 2*b*c*p^6*q^6 + 2*b*c*p^6*q^4 + b*c*p^6*q^2 + b*c*p^4*q^8 + 2*b*c*p^4*q^6 + 2*b*c*p^4*q^4 + b*c*p^4*q^2) * hB - (a^2*p^6*q^8 + 3*a^2*p^6*q^6 + 3*a^2*p^6*q^4 + a^2*p^6*q^2 - a^2*p^2*q^14 - 2*a^2*p^2*q^12 + 3*a^2*p^2*q^8 + 3*a^2*p^2*q^6 - 2*a^2*p^2*q^2 - a^2*p^2 - a^2*q^14 - 2*a^2*q^12 + 3*a^2*q^8 + 3*a^2*q^6 - 2*a^2*q^2 - a^2 - a*b*p^6*q^12 - 3*a*b*p^6*q^10 - 4*a*b*p^6*q^8 - 3*a*b*p^6*q^6 + 2*a*b*p^6*q^2 + a*b*p^6 + a*b*p^4*q^14 + 2*a*b*p^4*q^12 - 2*a*b*p^4*q^8 + 3*a*b*p^4*q^4 + 3*a*b*p^4*q^2 + a*b*p^4 + a*b*p^2*q^14 + 2*a*b*p^2*q^12 - 3*a*b*p^2*q^8 - 3*a*b*p^2*q^6 + 2*a*b*p^2*q^2 + a*b*p^2 - b^2*p^4*q^14 - 3*b^2*p^4*q^12 - 3*b^2*p^4*q^10 - b^2*p^4*q^8) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (1, 2, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-p) * e12 + (-p*q^3) * e01 - (a^2*p^6*q^9 + a^2*p^6*q^7 + a^2*p^6*q^5 + a^2*p^4*q^9 + a^2*p^4*q^7 + 2*a^2*p^4*q^5 + a^2*p^4*q^3 + a^2*p^4*q + a^2*p^2*q^9 + a^2*p^2*q^7 + a^2*p^2*q^5 - a*b*p^6*q^9 - a*b*p^6*q^7 - a*b*p^6*q^5 + a*b*p^4*q^7 - a*b*p^4*q - a*b*p^2*q^9 - a*b*p^2*q^7 - a*b*p^2*q^5 - a*c*p^6*q^9 + a*c*p^6*q^3 - 2*a*c*p^4*q^9 - 2*a*c*p^4*q^7 - 4*a*c*p^4*q^5 - 2*a*c*p^4*q^3 - 2*a*c*p^4*q - a*c*p^2*q^9 + a*c*p^2*q^3 - a*d*p^6*q^7 - a*d*p^6*q^5 - a*d*p^6*q^3 - a*d*p^4*q^7 + a*d*p^4*q - a*d*p^2*q^7 - a*d*p^2*q^5 - a*d*p^2*q^3 - b^2*p^4*q^9 - 2*b^2*p^4*q^7 - 2*b^2*p^4*q^5 - b^2*p^4*q^3 + b*c*p^6*q^9 + b*c*p^6*q^7 + b*c*p^6*q^5 + 2*b*c*p^4*q^9 + 4*b*c*p^4*q^7 + 6*b*c*p^4*q^5 + 4*b*c*p^4*q^3 + 2*b*c*p^4*q + b*c*p^2*q^9 + b*c*p^2*q^7 + b*c*p^2*q^5 - b*d*p^4*q^7 - 2*b*d*p^4*q^5 - 2*b*d*p^4*q^3 - b*d*p^4*q - c^2*p^6*q^7 - c^2*p^6*q^5 - c^2*p^6*q^3 - 2*c^2*p^4*q^7 - 2*c^2*p^4*q^5 - 2*c^2*p^4*q^3 - c^2*p^2*q^7 - c^2*p^2*q^5 - c^2*p^2*q^3 + c*d*p^6*q^7 + c*d*p^6*q^5 + c*d*p^6*q^3 + 2*c*d*p^4*q^7 + 2*c*d*p^4*q^5 + 2*c*d*p^4*q^3 + c*d*p^2*q^7 + c*d*p^2*q^5 + c*d*p^2*q^3) * hC - (a^2*p^4*q^7 + 2*a^2*p^4*q^5 + 2*a^2*p^4*q^3 + a^2*p^4*q + a*b*p^4*q^9 + 2*a*b*p^4*q^7 + 2*a*b*p^4*q^5 + a*b*p^4*q^3 - a*c*p^4*q^7 - 2*a*c*p^4*q^5 - 2*a*c*p^4*q^3 - a*c*p^4*q - b^2*p^4*q^9 - 3*b^2*p^4*q^7 - 4*b^2*p^4*q^5 - 3*b^2*p^4*q^3 - b^2*p^4*q + b*c*p^4*q^7 + 2*b*c*p^4*q^5 + 2*b*c*p^4*q^3 + b*c*p^4*q) * hB - (-a^2*p^4*q^9 - 3*a^2*p^4*q^7 - 3*a^2*p^4*q^5 - a^2*p^4*q^3 - a^2*p^2*q^11 - 4*a^2*p^2*q^9 - 7*a^2*p^2*q^7 - 7*a^2*p^2*q^5 - 4*a^2*p^2*q^3 - a^2*p^2*q - a^2*q^11 - 4*a^2*q^9 - 7*a^2*q^7 - 7*a^2*q^5 - 4*a^2*q^3 - a^2*q + a*b*p^4*q^9 + 3*a*b*p^4*q^7 + 3*a*b*p^4*q^5 + a*b*p^4*q^3 + a*b*p^2*q^11 + 3*a*b*p^2*q^9 + 4*a*b*p^2*q^7 + 4*a*b*p^2*q^5 + 3*a*b*p^2*q^3 + a*b*p^2*q + b^2*p^2*q^9 + 3*b^2*p^2*q^7 + 3*b^2*p^2*q^5 + b^2*p^2*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 2, 1): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (p^2*q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*p^2) * hC + (-b*p^2*q^2) * hB + (a*q^4 - a) * hA + (-a^2*q^2 - a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (p^3*q^6) * e01 + (p^3*q^3) * e12 - (a^2*p^8*q^10 + a^2*p^8*q^8 + a^2*p^8*q^6 + a^2*p^6*q^10 + a^2*p^6*q^8 + 2*a^2*p^6*q^6 + a^2*p^6*q^4 + a^2*p^6*q^2 + a^2*p^4*q^10 + a^2*p^4*q^8 + a^2*p^4*q^6 - a*b*p^8*q^10 + a*b*p^8*q^6 + 2*a*b*p^8*q^4 + a*b*p^8*q^2 + 2*a*b*p^6*q^8 + a*b*p^6*q^6 - 2*a*b*p^6*q^2 - a*b*p^6 - a*b*p^4*q^10 + a*b*p^4*q^6 + 2*a*b*p^4*q^4 + a*b*p^4*q^2 - a*c*p^8*q^10 + a*c*p^8*q^4 - 2*a*c*p^6*q^10 - 2*a*c*p^6*q^8 - 4*a*c*p^6*q^6 - 2*a*c*p^6*q^4 - 2*a*c*p^6*q^2 - a*c*p^4*q^10 + a*c*p^4*q^4 - a*d*p^8*q^8 - a*d*p^8*q^6 - a*d*p^8*q^4 - a*d*p^6*q^8 + a*d*p^6*q^2 - a*d*p^4*q^8 - a*d*p^4*q^6 - a*d*p^4*q^4 - b^2*p^6*q^10 - b^2*p^6*q^8 + b^2*p^6*q^6 + 3*b^2*p^6*q^4 + 3*b^2*p^6*q^2 + b^2*p^6 + b*c*p^8*q^10 - b*c*p^8*q^6 - 2*b*c*p^8*q^4 - b*c*p^8*q^2 + 2*b*c*p^6*q^10 + 2*b*c*p^6*q^8 + 2*b*c*p^6*q^6 + b*c*p^4*q^10 - b*c*p^4*q^6 - 2*b*c*p^4*q^4 - b*c*p^4*q^2 - b*d*p^6*q^8 - 2*b*d*p^6*q^6 - 2*b*d*p^6*q^4 - b*d*p^6*q^2 - c^2*p^8*q^8 - c^2*p^8*q^6 - c^2*p^8*q^4 - 2*c^2*p^6*q^8 - 2*c^2*p^6*q^6 - 2*c^2*p^6*q^4 - c^2*p^4*q^8 - c^2*p^4*q^6 - c^2*p^4*q^4 + c*d*p^8*q^8 + c*d*p^8*q^6 + c*d*p^8*q^4 + 2*c*d*p^6*q^8 + 2*c*d*p^6*q^6 + 2*c*d*p^6*q^4 + c*d*p^4*q^8 + c*d*p^4*q^6 + c*d*p^4*q^4) * hC - (-a^2*p^6*q^10 - 2*a^2*p^6*q^8 - 2*a^2*p^6*q^6 - a^2*p^6*q^4 - a*b*p^8*q^10 - 2*a*b*p^8*q^8 - 2*a*b*p^8*q^6 - a*b*p^8*q^4 - a*b*p^6*q^12 - 2*a*b*p^6*q^10 + 3*a*b*p^6*q^6 + 4*a*b*p^6*q^4 + 2*a*b*p^6*q^2 - a*b*p^4*q^10 - 2*a*b*p^4*q^8 - 2*a*b*p^4*q^6 - a*b*p^4*q^4 + a*c*p^6*q^10 + 2*a*c*p^6*q^8 + 2*a*c*p^6*q^6 + a*c*p^6*q^4 - b^2*p^8*q^12 - 2*b^2*p^8*q^10 - b^2*p^8*q^8 + b^2*p^8*q^6 + 2*b^2*p^8*q^4 + b^2*p^8*q^2 - b^2*p^6*q^12 - 3*b^2*p^6*q^10 - 4*b^2*p^6*q^8 - 3*b^2*p^6*q^6 - b^2*p^6*q^4 - b^2*p^4*q^12 - 2*b^2*p^4*q^10 - b^2*p^4*q^8 + b^2*p^4*q^6 + 2*b^2*p^4*q^4 + b^2*p^4*q^2 + b*c*p^8*q^10 + 2*b*c*p^8*q^8 + 2*b*c*p^8*q^6 + b*c*p^8*q^4 + b*c*p^6*q^10 + 2*b*c*p^6*q^8 + 2*b*c*p^6*q^6 + b*c*p^6*q^4 + b*c*p^4*q^10 + 2*b*c*p^4*q^8 + 2*b*c*p^4*q^6 + b*c*p^4*q^4) * hB - (a^2*p^6*q^12 + 3*a^2*p^6*q^10 + 3*a^2*p^6*q^8 + a^2*p^6*q^6 - a^2*p^2*q^14 - 2*a^2*p^2*q^12 + 3*a^2*p^2*q^8 + 3*a^2*p^2*q^6 - 2*a^2*p^2*q^2 - a^2*p^2 - a^2*q^14 - 2*a^2*q^12 + 3*a^2*q^8 + 3*a^2*q^6 - 2*a^2*q^2 - a^2 + a*b*p^6*q^14 + 2*a*b*p^6*q^12 - 3*a*b*p^6*q^8 - 4*a*b*p^6*q^6 - 3*a*b*p^6*q^4 - a*b*p^6*q^2 + a*b*p^4*q^14 + 3*a*b*p^4*q^12 + 3*a*b*p^4*q^10 - 2*a*b*p^4*q^6 + 2*a*b*p^4*q^2 + a*b*p^4 + a*b*p^2*q^14 + 2*a*b*p^2*q^12 - 3*a*b*p^2*q^8 - 3*a*b*p^2*q^6 + 2*a*b*p^2*q^2 + a*b*p^2 - b^2*p^4*q^6 - 3*b^2*p^4*q^4 - 3*b^2*p^4*q^2 - b^2*p^4) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (1, 2, 2): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (2, 0, 0): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (-a) * hC + (b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (2, 0, 1): no braided solution
  · exfalso
    have h : a ^ 3 * (p^5 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-q^5) * e12 + (-q^2) * e01 - (-a^2*p^5*q^4 - a^2*p^5*q^2 - a^2*p^5 - a^2*p^3*q^8 - a^2*p^3*q^6 - 2*a^2*p^3*q^4 - a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^4 - a^2*p*q^2 - a^2*p - a*b*p^5*q^6 - a*b*p^5*q^4 - a*b*p^5*q^2 + 2*a*b*p^3*q^8 + a*b*p^3*q^6 - 2*a*b*p^3*q^2 - a*b*p^3 - a*b*p*q^6 - a*b*p*q^4 - a*b*p*q^2 - a*c*p^5*q^6 + a*c*p^5 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 4*a*c*p^3*q^4 + 2*a*c*p^3*q^2 + 2*a*c*p^3 - a*c*p*q^6 + a*c*p + a*d*p^5*q^6 + a*d*p^5*q^4 + a*d*p^5*q^2 - a*d*p^3*q^8 + a*d*p^3*q^2 + a*d*p*q^6 + a*d*p*q^4 + a*d*p*q^2 - b^2*p^3*q^8 - 2*b^2*p^3*q^6 - 2*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^6 + b*c*p^5*q^4 + b*c*p^5*q^2 - 2*b*c*p^3*q^8 - 2*b*c*p^3*q^6 - 2*b*c*p^3*q^4 + b*c*p*q^6 + b*c*p*q^4 + b*c*p*q^2 + b*d*p^3*q^8 + 2*b*d*p^3*q^6 + 2*b*d*p^3*q^4 + b*d*p^3*q^2 + c^2*p^5*q^6 + c^2*p^5*q^4 + c^2*p^5*q^2 + 2*c^2*p^3*q^6 + 2*c^2*p^3*q^4 + 2*c^2*p^3*q^2 + c^2*p*q^6 + c^2*p*q^4 + c^2*p*q^2 - c*d*p^5*q^6 - c*d*p^5*q^4 - c*d*p^5*q^2 - 2*c*d*p^3*q^6 - 2*c*d*p^3*q^4 - 2*c*d*p^3*q^2 - c*d*p*q^6 - c*d*p*q^4 - c*d*p*q^2) * hC - (a^2*p^3*q^8 + 2*a^2*p^3*q^6 + 2*a^2*p^3*q^4 + a^2*p^3*q^2 + a*b*p^5*q^6 + 2*a*b*p^5*q^4 + 2*a*b*p^5*q^2 + a*b*p^5 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 + 4*a*b*p^3*q^6 + 5*a*b*p^3*q^4 + 4*a*b*p^3*q^2 + 2*a*b*p^3 + a*b*p*q^6 + 2*a*b*p*q^4 + 2*a*b*p*q^2 + a*b*p + a*c*p^3*q^10 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + a*c*p^3*q^4 - b^2*p^3*q^10 - 3*b^2*p^3*q^8 - 4*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^8 + 2*b*c*p^5*q^6 + 2*b*c*p^5*q^4 + b*c*p^5*q^2 - b*c*p^3*q^10 + 2*b*c*p^3*q^6 + 3*b*c*p^3*q^4 + 2*b*c*p^3*q^2 + b*c*p*q^8 + 2*b*c*p*q^6 + 2*b*c*p*q^4 + b*c*p*q^2) * hB - (-a^2*p^5*q^10 - 4*a^2*p^5*q^8 - 7*a^2*p^5*q^6 - 7*a^2*p^5*q^4 - 4*a^2*p^5*q^2 - a^2*p^5 - a^2*p^3*q^10 - 4*a^2*p^3*q^8 - 7*a^2*p^3*q^6 - 7*a^2*p^3*q^4 - 4*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^8 - 3*a^2*p*q^6 - 3*a^2*p*q^4 - a^2*p*q^2 + a*b*p^3*q^10 + 3*a*b*p^3*q^8 + 4*a*b*p^3*q^6 + 4*a*b*p^3*q^4 + 3*a*b*p^3*q^2 + a*b*p^3 + a*b*p*q^8 + 3*a*b*p*q^6 + 3*a*b*p*q^4 + a*b*p*q^2 + b^2*p^3*q^8 + 3*b^2*p^3*q^6 + 3*b^2*p^3*q^4 + b^2*p^3*q^2) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 0, 2): no braided solution
  · exfalso
    have h : a ^ 3 * (p^5 * (p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-1) * e12 + (-q^3) * e01 - (-a^2*p^5*q^9 - a^2*p^5*q^7 - a^2*p^5*q^5 - a^2*p^3*q^9 - a^2*p^3*q^7 - 2*a^2*p^3*q^5 - a^2*p^3*q^3 - a^2*p^3*q - a^2*p*q^9 - a^2*p*q^7 - a^2*p*q^5 - a*b*p^5*q^7 - a*b*p^5*q^5 - a*b*p^5*q^3 - a*b*p^3*q^9 - 2*a*b*p^3*q^7 + a*b*p^3*q^3 + 2*a*b*p^3*q - a*b*p*q^7 - a*b*p*q^5 - a*b*p*q^3 + a*c*p^5*q^9 - a*c*p^5*q^3 + 2*a*c*p^3*q^9 + 2*a*c*p^3*q^7 + 4*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + 2*a*c*p^3*q + a*c*p*q^9 - a*c*p*q^3 + a*d*p^5*q^7 + a*d*p^5*q^5 + a*d*p^5*q^3 + a*d*p^3*q^7 - a*d*p^3*q + a*d*p*q^7 + a*d*p*q^5 + a*d*p*q^3 - b^2*p^3*q^7 - 2*b^2*p^3*q^5 - 2*b^2*p^3*q^3 - b^2*p^3*q + b*c*p^5*q^7 + b*c*p^5*q^5 + b*c*p^5*q^3 - 2*b*c*p^3*q^5 - 2*b*c*p^3*q^3 - 2*b*c*p^3*q + b*c*p*q^7 + b*c*p*q^5 + b*c*p*q^3 + b*d*p^3*q^7 + 2*b*d*p^3*q^5 + 2*b*d*p^3*q^3 + b*d*p^3*q + c^2*p^5*q^7 + c^2*p^5*q^5 + c^2*p^5*q^3 + 2*c^2*p^3*q^7 + 2*c^2*p^3*q^5 + 2*c^2*p^3*q^3 + c^2*p*q^7 + c^2*p*q^5 + c^2*p*q^3 - c*d*p^5*q^7 - c*d*p^5*q^5 - c*d*p^5*q^3 - 2*c*d*p^3*q^7 - 2*c*d*p^3*q^5 - 2*c*d*p^3*q^3 - c*d*p*q^7 - c*d*p*q^5 - c*d*p*q^3) * hC - (a^2*p^3*q^9 + 2*a^2*p^3*q^7 + 2*a^2*p^3*q^5 + a^2*p^3*q^3 + a*b*p^5*q^11 + 2*a*b*p^5*q^9 + 2*a*b*p^5*q^7 + a*b*p^5*q^5 + 2*a*b*p^3*q^11 + 4*a*b*p^3*q^9 + 5*a*b*p^3*q^7 + 4*a*b*p^3*q^5 + 2*a*b*p^3*q^3 + a*b*p^3*q + a*b*p*q^11 + 2*a*b*p*q^9 + 2*a*b*p*q^7 + a*b*p*q^5 + a*c*p^3*q^7 + 2*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + a*c*p^3*q - b^2*p^3*q^9 - 3*b^2*p^3*q^7 - 4*b^2*p^3*q^5 - 3*b^2*p^3*q^3 - b^2*p^3*q + b*c*p^5*q^9 + 2*b*c*p^5*q^7 + 2*b*c*p^5*q^5 + b*c*p^5*q^3 + 2*b*c*p^3*q^9 + 3*b*c*p^3*q^7 + 2*b*c*p^3*q^5 - b*c*p^3*q + b*c*p*q^9 + 2*b*c*p*q^7 + 2*b*c*p*q^5 + b*c*p*q^3) * hB - (-a^2*p^5*q^11 - 4*a^2*p^5*q^9 - 7*a^2*p^5*q^7 - 7*a^2*p^5*q^5 - 4*a^2*p^5*q^3 - a^2*p^5*q - a^2*p^3*q^11 - 4*a^2*p^3*q^9 - 7*a^2*p^3*q^7 - 7*a^2*p^3*q^5 - 4*a^2*p^3*q^3 - a^2*p^3*q - a^2*p*q^9 - 3*a^2*p*q^7 - 3*a^2*p*q^5 - a^2*p*q^3 + a*b*p^3*q^11 + 3*a*b*p^3*q^9 + 4*a*b*p^3*q^7 + 4*a*b*p^3*q^5 + 3*a*b*p^3*q^3 + a*b*p^3*q + a*b*p*q^9 + 3*a*b*p*q^7 + 3*a*b*p*q^5 + a*b*p*q^3 + b^2*p^3*q^9 + 3*b^2*p^3*q^7 + 3*b^2*p^3*q^5 + b^2*p^3*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 1, 0): no braided solution
  · exfalso
    have h : a ^ 3 * (p^3 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (q^5 + q^3) * e12 + (-q^4) * e01 - (a^2*p^5*q^10 + 2*a^2*p^5*q^8 + 2*a^2*p^5*q^6 + a^2*p^5*q^4 + a^2*p*q^10 + 2*a^2*p*q^8 + 2*a^2*p*q^6 + a^2*p*q^4 - a*b*p^5*q^10 - 2*a*b*p^5*q^8 - 2*a*b*p^5*q^6 - a*b*p^5*q^4 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 + 2*a*b*p^3*q^6 + a*b*p^3*q^4 - a*b*p*q^10 - 2*a*b*p*q^8 - 2*a*b*p*q^6 - a*b*p*q^4 - a*c*p^5*q^10 - 2*a*c*p^5*q^8 - 2*a*c*p^5*q^6 - a*c*p^5*q^4 - a*c*p*q^10 - 2*a*c*p*q^8 - 2*a*c*p*q^6 - a*c*p*q^4 - a*d*p^3*q^10 - 2*a*d*p^3*q^8 - 2*a*d*p^3*q^6 - a*d*p^3*q^4 - b^2*p^3*q^10 - 2*b^2*p^3*q^8 - 2*b^2*p^3*q^6 - b^2*p^3*q^4 + b*c*p^5*q^10 + 2*b*c*p^5*q^8 + 2*b*c*p^5*q^6 + b*c*p^5*q^4 + b*c*p*q^10 + 2*b*c*p*q^8 + 2*b*c*p*q^6 + b*c*p*q^4 + b*d*p^3*q^10 + 2*b*d*p^3*q^8 + 2*b*d*p^3*q^6 + b*d*p^3*q^4) * hC - (-2*a^2*p^3*q^8 - 5*a^2*p^3*q^6 - 6*a^2*p^3*q^4 - 4*a^2*p^3*q^2 - a^2*p^3 + 2*a*b*p^3*q^8 + 5*a*b*p^3*q^6 + 6*a*b*p^3*q^4 + 4*a*b*p^3*q^2 + a*b*p^3 + a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 2*a*c*p^3*q^4 + a*c*p^3*q^2 - b*c*p^3*q^8 - 2*b*c*p^3*q^6 - 2*b*c*p^3*q^4 - b*c*p^3*q^2) * hB - (-a^2*p^3*q^10 - 4*a^2*p^3*q^8 - 7*a^2*p^3*q^6 - 7*a^2*p^3*q^4 - 4*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^10 - 3*a^2*p*q^8 - 3*a^2*p*q^6 - a^2*p*q^4 - a*b*p^3*q^10 - 3*a*b*p^3*q^8 - 3*a*b*p^3*q^6 - a*b*p^3*q^4 + a*b*p*q^10 + 3*a*b*p*q^8 + 3*a*b*p*q^6 + a*b*p*q^4 + b^2*p^3*q^10 + 3*b^2*p^3*q^8 + 3*b^2*p^3*q^6 + b^2*p^3*q^4) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 1, 1): product line
  · have h : (q^2) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (2, 1, 2): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*q^2) * hC + (-b) * hB + (-a*q^4 + a) * hA + (a^2*p^2*q^2 + a^2*p^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * (p^3 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (q^6) * e01 + (q^3) * e12 - (a^2*p^5*q^12 + a^2*p^5*q^10 + a^2*p^5*q^8 + a^2*p^3*q^12 + a^2*p^3*q^10 + 2*a^2*p^3*q^8 + a^2*p^3*q^6 + a^2*p^3*q^4 + a^2*p*q^12 + a^2*p*q^10 + a^2*p*q^8 + a*b*p^5*q^10 + a*b*p^5*q^8 + a*b*p^5*q^6 + a*b*p^3*q^12 + 2*a*b*p^3*q^10 - a*b*p^3*q^6 - 2*a*b*p^3*q^4 + a*b*p*q^10 + a*b*p*q^8 + a*b*p*q^6 - a*c*p^5*q^12 + a*c*p^5*q^6 - 2*a*c*p^3*q^12 - 2*a*c*p^3*q^10 - 4*a*c*p^3*q^8 - 2*a*c*p^3*q^6 - 2*a*c*p^3*q^4 - a*c*p*q^12 + a*c*p*q^6 - a*d*p^5*q^10 - a*d*p^5*q^8 - a*d*p^5*q^6 - a*d*p^3*q^10 + a*d*p^3*q^4 - a*d*p*q^10 - a*d*p*q^8 - a*d*p*q^6 + b^2*p^3*q^10 + 2*b^2*p^3*q^8 + 2*b^2*p^3*q^6 + b^2*p^3*q^4 - b*c*p^5*q^10 - b*c*p^5*q^8 - b*c*p^5*q^6 + 2*b*c*p^3*q^8 + 2*b*c*p^3*q^6 + 2*b*c*p^3*q^4 - b*c*p*q^10 - b*c*p*q^8 - b*c*p*q^6 - b*d*p^3*q^10 - 2*b*d*p^3*q^8 - 2*b*d*p^3*q^6 - b*d*p^3*q^4 - c^2*p^5*q^10 - c^2*p^5*q^8 - c^2*p^5*q^6 - 2*c^2*p^3*q^10 - 2*c^2*p^3*q^8 - 2*c^2*p^3*q^6 - c^2*p*q^10 - c^2*p*q^8 - c^2*p*q^6 + c*d*p^5*q^10 + c*d*p^5*q^8 + c*d*p^5*q^6 + 2*c*d*p^3*q^10 + 2*c*d*p^3*q^8 + 2*c*d*p^3*q^6 + c*d*p*q^10 + c*d*p*q^8 + c*d*p*q^6) * hC - (a^2*p^3*q^10 + a^2*p^3*q^8 - a^2*p^3*q^6 - 3*a^2*p^3*q^4 - 3*a^2*p^3*q^2 - a^2*p^3 + a*b*p^5*q^12 + a*b*p^5*q^10 - a*b*p^5*q^8 - 3*a*b*p^5*q^6 - 3*a*b*p^5*q^4 - a*b*p^5*q^2 + 2*a*b*p^3*q^12 + 2*a*b*p^3*q^10 - a*b*p^3*q^6 + 2*a*b*p^3*q^2 + a*b*p^3 + a*b*p*q^12 + a*b*p*q^10 - a*b*p*q^8 - 3*a*b*p*q^6 - 3*a*b*p*q^4 - a*b*p*q^2 + a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 2*a*c*p^3*q^4 + a*c*p^3*q^2 - b^2*p^3*q^10 - 3*b^2*p^3*q^8 - 4*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^10 + 2*b*c*p^5*q^8 + 2*b*c*p^5*q^6 + b*c*p^5*q^4 + 2*b*c*p^3*q^10 + 3*b*c*p^3*q^8 + 2*b*c*p^3*q^6 - b*c*p^3*q^2 + b*c*p*q^10 + 2*b*c*p*q^8 + 2*b*c*p*q^6 + b*c*p*q^4) * hB - (-a^2*p^3*q^14 - 2*a^2*p^3*q^12 + 3*a^2*p^3*q^8 + 3*a^2*p^3*q^6 - 2*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^14 - 2*a^2*p*q^12 + 3*a^2*p*q^8 + 4*a^2*p*q^6 + 3*a^2*p*q^4 + a^2*p*q^2 - a*b*p^3*q^14 - 2*a*b*p^3*q^12 + 3*a*b*p^3*q^8 + 4*a*b*p^3*q^6 + 3*a*b*p^3*q^4 + a*b*p^3*q^2 - a*b*p*q^12 - 3*a*b*p*q^10 - 3*a*b*p*q^8 - a*b*p*q^6 - b^2*p^3*q^12 - 3*b^2*p^3*q^10 - 3*b^2*p^3*q^8 - b^2*p^3*q^6) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (2, 2, 0): no braided solution
  · exfalso
    have h : a ^ 3 * (p^3 * (p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (q^2 + 1) * e12 + (-q) * e01 - (a^2*p^5*q^7 + 2*a^2*p^5*q^5 + 2*a^2*p^5*q^3 + a^2*p^5*q + a^2*p*q^7 + 2*a^2*p*q^5 + 2*a^2*p*q^3 + a^2*p*q - a*b*p^5*q^7 - 2*a*b*p^5*q^5 - 2*a*b*p^5*q^3 - a*b*p^5*q + a*b*p^3*q^7 + 2*a*b*p^3*q^5 + 2*a*b*p^3*q^3 + a*b*p^3*q - a*b*p*q^7 - 2*a*b*p*q^5 - 2*a*b*p*q^3 - a*b*p*q - a*c*p^5*q^7 - 2*a*c*p^5*q^5 - 2*a*c*p^5*q^3 - a*c*p^5*q - a*c*p*q^7 - 2*a*c*p*q^5 - 2*a*c*p*q^3 - a*c*p*q - a*d*p^3*q^7 - 2*a*d*p^3*q^5 - 2*a*d*p^3*q^3 - a*d*p^3*q - b^2*p^3*q^7 - 2*b^2*p^3*q^5 - 2*b^2*p^3*q^3 - b^2*p^3*q + b*c*p^5*q^7 + 2*b*c*p^5*q^5 + 2*b*c*p^5*q^3 + b*c*p^5*q + b*c*p*q^7 + 2*b*c*p*q^5 + 2*b*c*p*q^3 + b*c*p*q + b*d*p^3*q^7 + 2*b*d*p^3*q^5 + 2*b*d*p^3*q^3 + b*d*p^3*q) * hC - (-a^2*p^3*q^9 - 4*a^2*p^3*q^7 - 6*a^2*p^3*q^5 - 5*a^2*p^3*q^3 - 2*a^2*p^3*q + a*b*p^3*q^9 + 4*a*b*p^3*q^7 + 6*a*b*p^3*q^5 + 5*a*b*p^3*q^3 + 2*a*b*p^3*q + a*c*p^3*q^7 + 2*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + a*c*p^3*q - b*c*p^3*q^7 - 2*b*c*p^3*q^5 - 2*b*c*p^3*q^3 - b*c*p^3*q) * hB - (-a^2*p^3*q^11 - 4*a^2*p^3*q^9 - 7*a^2*p^3*q^7 - 7*a^2*p^3*q^5 - 4*a^2*p^3*q^3 - a^2*p^3*q - a^2*p*q^7 - 3*a^2*p*q^5 - 3*a^2*p*q^3 - a^2*p*q - a*b*p^3*q^7 - 3*a*b*p^3*q^5 - 3*a*b*p^3*q^3 - a*b*p^3*q + a*b*p*q^7 + 3*a*b*p*q^5 + 3*a*b*p*q^3 + a*b*p*q + b^2*p^3*q^7 + 3*b^2*p^3*q^5 + 3*b^2*p^3*q^3 + b^2*p^3*q) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 2, 1): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a) * hC + (-b*q^2) * hB + (a*q^4 - a) * hA + (-a^2*p^2*q^2 - a^2*p^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * (p^3 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (q^2) * e01 + (q^5) * e12 - (a^2*p^5*q^4 + a^2*p^5*q^2 + a^2*p^5 + a^2*p^3*q^8 + a^2*p^3*q^6 + 2*a^2*p^3*q^4 + a^2*p^3*q^2 + a^2*p^3 + a^2*p*q^4 + a^2*p*q^2 + a^2*p + a*b*p^5*q^6 + a*b*p^5*q^4 + a*b*p^5*q^2 - 2*a*b*p^3*q^8 - a*b*p^3*q^6 + 2*a*b*p^3*q^2 + a*b*p^3 + a*b*p*q^6 + a*b*p*q^4 + a*b*p*q^2 + a*c*p^5*q^6 - a*c*p^5 - 2*a*c*p^3*q^8 - 2*a*c*p^3*q^6 - 4*a*c*p^3*q^4 - 2*a*c*p^3*q^2 - 2*a*c*p^3 + a*c*p*q^6 - a*c*p - a*d*p^5*q^6 - a*d*p^5*q^4 - a*d*p^5*q^2 + a*d*p^3*q^8 - a*d*p^3*q^2 - a*d*p*q^6 - a*d*p*q^4 - a*d*p*q^2 + b^2*p^3*q^8 + 2*b^2*p^3*q^6 + 2*b^2*p^3*q^4 + b^2*p^3*q^2 - b*c*p^5*q^6 - b*c*p^5*q^4 - b*c*p^5*q^2 + 2*b*c*p^3*q^8 + 2*b*c*p^3*q^6 + 2*b*c*p^3*q^4 - b*c*p*q^6 - b*c*p*q^4 - b*c*p*q^2 - b*d*p^3*q^8 - 2*b*d*p^3*q^6 - 2*b*d*p^3*q^4 - b*d*p^3*q^2 - c^2*p^5*q^6 - c^2*p^5*q^4 - c^2*p^5*q^2 - 2*c^2*p^3*q^6 - 2*c^2*p^3*q^4 - 2*c^2*p^3*q^2 - c^2*p*q^6 - c^2*p*q^4 - c^2*p*q^2 + c*d*p^5*q^6 + c*d*p^5*q^4 + c*d*p^5*q^2 + 2*c*d*p^3*q^6 + 2*c*d*p^3*q^4 + 2*c*d*p^3*q^2 + c*d*p*q^6 + c*d*p*q^4 + c*d*p*q^2) * hC - (-a^2*p^3*q^12 - 3*a^2*p^3*q^10 - 3*a^2*p^3*q^8 - a^2*p^3*q^6 + a^2*p^3*q^4 + a^2*p^3*q^2 - a*b*p^5*q^10 - 3*a*b*p^5*q^8 - 3*a*b*p^5*q^6 - a*b*p^5*q^4 + a*b*p^5*q^2 + a*b*p^5 + a*b*p^3*q^12 + 2*a*b*p^3*q^10 - a*b*p^3*q^6 + 2*a*b*p^3*q^2 + 2*a*b*p^3 - a*b*p*q^10 - 3*a*b*p*q^8 - 3*a*b*p*q^6 - a*b*p*q^4 + a*b*p*q^2 + a*b*p + a*c*p^3*q^10 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + a*c*p^3*q^4 - b^2*p^3*q^10 - 3*b^2*p^3*q^8 - 4*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^8 + 2*b*c*p^5*q^6 + 2*b*c*p^5*q^4 + b*c*p^5*q^2 - b*c*p^3*q^10 + 2*b*c*p^3*q^6 + 3*b*c*p^3*q^4 + 2*b*c*p^3*q^2 + b*c*p*q^8 + 2*b*c*p*q^6 + 2*b*c*p*q^4 + b*c*p*q^2) * hB - (-a^2*p^3*q^14 - 2*a^2*p^3*q^12 + 3*a^2*p^3*q^8 + 3*a^2*p^3*q^6 - 2*a^2*p^3*q^2 - a^2*p^3 + a^2*p*q^12 + 3*a^2*p*q^10 + 4*a^2*p*q^8 + 3*a^2*p*q^6 - 2*a^2*p*q^2 - a^2*p + a*b*p^3*q^12 + 3*a*b*p^3*q^10 + 4*a*b*p^3*q^8 + 3*a*b*p^3*q^6 - 2*a*b*p^3*q^2 - a*b*p^3 - a*b*p*q^8 - 3*a*b*p*q^6 - 3*a*b*p*q^4 - a*b*p*q^2 - b^2*p^3*q^8 - 3*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (2, 2, 2): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))

end Domain

/-! ### From the braid relation in the algebra to the kernels -/

section Bridge

/-- If two elements act on a family with a dual family and torsion-free common value, the braid
relation for the elements gives the braid relation for their kernels. -/
theorem kbraids_of_braid {ι : Type*} [Fintype ι] [DecidableEq ι] {vec φ : ι → E} {Y : E}
    (hφ : ∀ i j, φ i * vec j = if i = j then Y else 0) (hY : ∀ r : R, r • Y = 0 → r = 0)
    {A : Fin 2 → E} {κ : Fin 2 → ι → ι → R} (hA : ∀ i j, A i * vec j = ∑ k, κ i k j • vec k)
    (hb : A 0 * A 1 * A 0 = A 1 * A 0 * A 1) : KBraids κ := by
  funext c a
  have hL := act_mul (act_mul (hA 0) (hA 1)) (hA 0)
  have hR := act_mul (act_mul (hA 1) (hA 0)) (hA 1)
  have hz := act_sub hL hR a
  rw [hb, sub_self, zero_mul] at hz
  exact sub_eq_zero.mp (coeff_eq_zero hφ hY hz.symm c)

theorem idem_comm {x : R} {g X : E} (h : Commute g X) (β : Fin 2) : Commute (idem x g β) X := by
  fin_cases β
  · show Commute (g + 1) X
    exact h.add_left (Commute.one_left X)
  · show Commute (x ^ 2 • (1 : E) - g) X
    exact ((Commute.one_left X).smul_left _).sub_left h

namespace HeckePair

variable {q p : R} (P : HeckePair q p E)

theorem commWV (j : Fin 2) : Commute (P.W.g j) P.V.z := by
  have h := fun i => (P.comm i j).symm
  simp only [HeckeThree.z]
  apply_rules [Commute.add_right, Commute.mul_right, Commute.one_right]

theorem commVW (j : Fin 2) (X : E) (hX : X = P.W.z ∨ X = P.W.s) : Commute (P.V.g j) X := by
  have h := P.comm j
  rcases hX with rfl | rfl <;> simp only [HeckeThree.z, HeckeThree.s] <;>
    apply_rules [Commute.add_right, Commute.mul_right, Commute.one_right, Commute.smul_right]

/-- **`(2,1) ⊗ (2,1)`.** -/
theorem kbraids_21_21 (t : Fin 2 → Fin 2 → R) (hY : ∀ r : R, r • (P.V.y * P.W.y) = 0 → r = 0)
    (hb : P.cross t 0 * P.cross t 1 * P.cross t 0 = P.cross t 1 * P.cross t 0 * P.cross t 1) :
    KBraids (fun i => kern q p t i) :=
  kbraids_of_braid P.dual_vec hY (fun i ab => P.cross_vec t i ab) hb

theorem commffz (d : Fin 2) : Commute (P.W.ff d) P.V.z := by
  have h := fun i => P.commWV i
  fin_cases d <;> simp only [HeckeThree.ff, HeckeThree.f1, HeckeThree.f2, Fin.isValue] <;>
    apply_rules [Commute.add_left, Commute.smul_left, Commute.mul_left, Commute.one_left,
      Commute.neg_left]

theorem dual_z (d b : Fin 2) :
    P.W.ff d * (P.V.z * P.W.vv b) = if d = b then P.V.z * P.W.y else 0 := by
  rw [← mul_assoc, (P.commffz d).eq, mul_assoc, HeckeThree.ff_vv]
  split_ifs <;> simp

theorem dual_vv_w (c a : Fin 2) (X : E) :
    P.V.ff c * (P.V.vv a * X) = if c = a then P.V.y * X else 0 := by
  rw [← mul_assoc, HeckeThree.ff_vv]
  split_ifs <;> simp

/-- The crossing on `(3) ⊗ (2,1)`. -/
theorem cross_z_vv (t : Fin 2 → Fin 2 → R) (i b : Fin 2) :
    P.cross t i * (P.V.z * P.W.vv b) =
      ∑ d, gker p ((q ^ 2 + 1) * t 0 0) ((q ^ 2 + 1) * t 0 1) i d b • (P.V.z * P.W.vv d) := by
  have key : ∀ α β, idem q (P.V.g i) α * idem p (P.W.g i) β * (P.V.z * P.W.vv b) =
      ∑ d, ((if α = 0 then q ^ 2 + 1 else 0) * eps p β i d b) • (P.V.z * P.W.vv d) := by
    intro α β
    have : idem q (P.V.g i) α * idem p (P.W.g i) β * (P.V.z * P.W.vv b) =
        (idem q (P.V.g i) α * P.V.z) * (idem p (P.W.g i) β * P.W.vv b) := by
      simp only [mul_assoc]
      rw [← mul_assoc (idem p (P.W.g i) β), (idem_comm (P.commWV i) β).eq, mul_assoc]
    rw [this, P.V.idem_z, P.W.idem_vv, Finset.mul_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [smul_mul_assoc, mul_smul_comm, smul_smul]
  simp only [cross, Finset.sum_mul]
  simp only [smul_mul_assoc, key, Finset.smul_sum, smul_smul]
  simp [Fin.sum_univ_two, gker]
  module

/-- The crossing on `(2,1) ⊗ X` for `X` the trivial or sign element of the colour algebra. -/
theorem cross_vv_w (t : Fin 2 → Fin 2 → R) (i a : Fin 2) (X : E) (m : Fin 2 → R)
    (hc : ∀ j, Commute (P.V.g j) X) (hX : ∀ β, idem p (P.W.g i) β * X = m β • X) :
    P.cross t i * (P.V.vv a * X) =
      ∑ c, gker q (m 0 * t 0 0 + m 1 * t 0 1) (m 0 * t 1 0 + m 1 * t 1 1) i c a •
        (P.V.vv c * X) := by
  have key : ∀ α β, idem q (P.V.g i) α * idem p (P.W.g i) β * (P.V.vv a * X) =
      ∑ c, (eps q α i c a * m β) • (P.V.vv c * X) := by
    intro α β
    have hcomm : Commute (idem p (P.W.g i) β) (P.V.vv a) := P.comm_idem_v β i a
    have : idem q (P.V.g i) α * idem p (P.W.g i) β * (P.V.vv a * X) =
        (idem q (P.V.g i) α * P.V.vv a) * (idem p (P.W.g i) β * X) := by
      simp only [mul_assoc]
      rw [← mul_assoc (idem p (P.W.g i) β), hcomm.eq, mul_assoc]
    rw [this, P.V.idem_vv, hX, Finset.sum_mul]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [smul_mul_assoc, mul_smul_comm, smul_smul]
  simp only [cross, Finset.sum_mul]
  simp only [smul_mul_assoc, key, Finset.smul_sum, smul_smul]
  simp only [Fin.sum_univ_two, gker, Fin.isValue]
  module

/-- **`(3) ⊗ (2,1)`.** -/
theorem kbraids_3_21 (t : Fin 2 → Fin 2 → R) (hY : ∀ r : R, r • (P.V.z * P.W.y) = 0 → r = 0)
    (hb : P.cross t 0 * P.cross t 1 * P.cross t 0 = P.cross t 1 * P.cross t 0 * P.cross t 1) :
    KBraids (gker p ((q ^ 2 + 1) * t 0 0) ((q ^ 2 + 1) * t 0 1)) :=
  kbraids_of_braid (vec := fun b => P.V.z * P.W.vv b) P.dual_z hY
    (fun i b => P.cross_z_vv t i b) hb

/-- **`(2,1) ⊗ (3)` and `(2,1) ⊗ (1,1,1)`.** -/
theorem kbraids_21_w (t : Fin 2 → Fin 2 → R) (X : E) (m : Fin 2 → R)
    (hc : ∀ j, Commute (P.V.g j) X) (hX : ∀ i β, idem p (P.W.g i) β * X = m β • X)
    (hY : ∀ r : R, r • (P.V.y * X) = 0 → r = 0)
    (hb : P.cross t 0 * P.cross t 1 * P.cross t 0 = P.cross t 1 * P.cross t 0 * P.cross t 1) :
    KBraids (gker q (m 0 * t 0 0 + m 1 * t 0 1) (m 0 * t 1 0 + m 1 * t 1 1)) :=
  kbraids_of_braid (vec := fun a => P.V.vv a * X) (fun c a => P.dual_vv_w c a X) hY
    (fun i a => P.cross_vv_w t i a X m hc (hX i)) hb

end HeckePair

end Bridge

/-! ### Main theorems over a domain -/

section Main

variable {K F : Type*} [CommRing K] [IsDomain K] [Ring F] [Algebra K F]

/-- Over a domain, the kernel braid relation is unchanged by a nonzero scalar. -/
theorem kbraids_mul_iff {ι : Type*} [Fintype ι] {s : K} (hs : s ≠ 0) (S : Fin 2 → ι → ι → K) :
    KBraids (fun i c a => s * S i c a) ↔ KBraids S := by
  have hk : ∀ (u : K) (κ μ : ι → ι → K),
      kcomp (fun c a => u * κ c a) (fun c a => s * μ c a) = fun c a => u * s * kcomp κ μ c a := by
    intro u κ μ
    funext c a
    simp only [kcomp, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  have hk' : ∀ (κ μ : ι → ι → K),
      kcomp (fun c a => s * κ c a) (fun c a => s * μ c a) = fun c a => s * s * kcomp κ μ c a :=
    hk s
  unfold KBraids
  simp only [hk', hk]
  have h3 : s * s * s ≠ 0 := mul_ne_zero (mul_ne_zero hs hs) hs
  constructor
  · intro h
    funext c a
    exact mul_left_cancel₀ h3 (congrFun (congrFun h c) a)
  · intro h
    rw [h]

/-- **Main theorem (kernel level).** At generic `q, p`, for weights `(a, b, c, d)` with `a ≠ 0`,
the braid relation holds on the four blocks iff `a · t` is a product `x ⊗ y` with `x` on a Hecke
line at `q` and `y` on a Hecke line at `p`: nine product lines. -/
theorem kblock_iff_product {q p a b c d : K} (hq : q ≠ 0) (hp : p ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hp2 : p ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (hp3 : p ^ 4 + p ^ 2 + 1 ≠ 0)
    (ha : a ≠ 0) :
    (KBraids (gker p ((q ^ 2 + 1) * a) ((q ^ 2 + 1) * b)) ∧
        KBraids (gker q ((p ^ 2 + 1) * a) ((p ^ 2 + 1) * c)) ∧
        KBraids (gker q ((p ^ 2 + 1) * b) ((p ^ 2 + 1) * d)) ∧
        KBraids (fun i => kern q p (tw a b c d) i)) ↔
      ∃ xp xm yp ym : K, heckeLine q xp xm ∧ heckeLine p yp ym ∧
        a * a = xp * yp ∧ a * b = xp * ym ∧ a * c = xm * yp ∧ a * d = xm * ym := by
  constructor
  · rintro ⟨hA, hB, hC, hD⟩
    have hA1 := (gker_braids_iff _ _ _).1 hA
    have hB1 := (gker_braids_iff _ _ _).1 hB
    have hC1 := (gker_braids_iff _ _ _).1 hC
    unfold heckeLine at hA1 hB1 hC1
    have hA' : (a - b) * (a + b * p ^ 2) * (a * p ^ 2 + b) = 0 := by
      have h : (q ^ 2 + 1) ^ 3 * ((a - b) * (a + b * p ^ 2) * (a * p ^ 2 + b)) = 0 := by
        linear_combination hA1
      exact (mul_eq_zero.1 h).resolve_left (pow_ne_zero _ hq2)
    have hB' : (a - c) * (a + c * q ^ 2) * (a * q ^ 2 + c) = 0 := by
      have h : (p ^ 2 + 1) ^ 3 * ((a - c) * (a + c * q ^ 2) * (a * q ^ 2 + c)) = 0 := by
        linear_combination hB1
      exact (mul_eq_zero.1 h).resolve_left (pow_ne_zero _ hp2)
    have hC' : (b - d) * (b + d * q ^ 2) * (b * q ^ 2 + d) = 0 := by
      have h : (p ^ 2 + 1) ^ 3 * ((b - d) * (b + d * q ^ 2) * (b * q ^ 2 + d)) = 0 := by
        linear_combination hC1
      exact (mul_eq_zero.1 h).resolve_left (pow_ne_zero _ hp2)
    have hr := kern_rankOne_core hq hp hq2 hp2 hq3 hp3 ha hA' hB' hC' hD
    refine ⟨a, c, a, b, ?_, ?_, by ring, by ring, by ring, ?_⟩
    · unfold heckeLine; exact hB'
    · unfold heckeLine; exact hA'
    · linear_combination hr
  · rintro ⟨xp, xm, yp, ym, hx, hy, h1, h2, h3, h4⟩
    obtain ⟨hA, hB, hC, hD⟩ := kbraids_of_product q p xp xm yp ym hx hy
    rw [← h1, ← h2] at hA
    rw [← h1, ← h3] at hB
    rw [← h2, ← h4] at hC
    rw [← h1, ← h2, ← h3, ← h4] at hD
    have e2' : ∀ (x u : K) (m n m' n' : K), m' = a * m → n' = a * n →
        gker x (u * m') (u * n') = fun i c a' => a * gker x (u * m) (u * n) i c a' := by
      intro x u m n m' n' hm hn; subst hm hn; funext i c a'; simp only [gker]; ring
    have eD : (fun i => kern q p (tw (a * a) (a * b) (a * c) (a * d)) i) =
        fun i cd ab => a * kern q p (tw a b c d) i cd ab := by
      funext i cd ab; simp only [kern, tw, Fin.sum_univ_two, Fin.isValue]; ring
    rw [e2' p _ a b _ _ rfl rfl, kbraids_mul_iff ha] at hA
    rw [e2' q _ a c _ _ rfl rfl, kbraids_mul_iff ha] at hB
    rw [e2' q _ b d _ _ rfl rfl, kbraids_mul_iff ha] at hC
    rw [eD, kbraids_mul_iff ha] at hD
    exact ⟨hA, hB, hC, hD⟩

/-- Scalars of the colour algebra on its trivial and sign elements. -/
def mz (x : K) : Fin 2 → K
  | 0 => x ^ 2 + 1 | 1 => 0

def ms (x : K) : Fin 2 → K
  | 0 => 0 | 1 => x ^ 2 + 1

/-- **Main theorem (algebra level).** Let `P` hold commuting flavour (`q`) and colour (`p`) Hecke
algebras `H₃` in one `K`-algebra, at generic parameters, and let the four products
`y_V y_W`, `z_V y_W`, `y_V z_W`, `y_V s_W` of Specht, trivial and sign elements be torsion-free.
If the crossing with weights `(a, b, c, d)`, `a ≠ 0`, satisfies the braid relation, then `a · t`
is a product `x ⊗ y` on a Hecke line at `q` times a Hecke line at `p`. -/
theorem HeckePair.product_of_braid {q p a b c d : K} (P : HeckePair q p F) (hq : q ≠ 0)
    (hp : p ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) (hp2 : p ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (hp3 : p ^ 4 + p ^ 2 + 1 ≠ 0) (ha : a ≠ 0)
    (hY1 : ∀ r : K, r • (P.V.y * P.W.y) = 0 → r = 0)
    (hY2 : ∀ r : K, r • (P.V.z * P.W.y) = 0 → r = 0)
    (hY3 : ∀ r : K, r • (P.V.y * P.W.z) = 0 → r = 0)
    (hY4 : ∀ r : K, r • (P.V.y * P.W.s) = 0 → r = 0)
    (hb : P.cross (tw a b c d) 0 * P.cross (tw a b c d) 1 * P.cross (tw a b c d) 0 =
      P.cross (tw a b c d) 1 * P.cross (tw a b c d) 0 * P.cross (tw a b c d) 1) :
    ∃ xp xm yp ym : K, heckeLine q xp xm ∧ heckeLine p yp ym ∧
      a * a = xp * yp ∧ a * b = xp * ym ∧ a * c = xm * yp ∧ a * d = xm * ym := by
  have h1 := P.kbraids_21_21 _ hY1 hb
  have h2 := P.kbraids_3_21 _ hY2 hb
  have h3 := P.kbraids_21_w _ P.W.z (mz p) (fun j => P.commVW j _ (Or.inl rfl))
    (fun i β => by rw [P.W.idem_z]; fin_cases β <;> rfl) hY3 hb
  have h4 := P.kbraids_21_w _ P.W.s (ms p) (fun j => P.commVW j _ (Or.inr rfl))
    (fun i β => by rw [P.W.idem_s]; fin_cases β <;> rfl) hY4 hb
  simp only [tw, mz, ms, zero_mul, add_zero, zero_add] at h2 h3 h4
  exact (kblock_iff_product hq hp hq2 hp2 hq3 hp3 ha).1 ⟨h2, h3, h4, h1⟩

end Main

end QOU.StandardModel.RankTwoColourJunction.BlockAlgebra
