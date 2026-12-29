import MathlibExt.QuantumExterior.Flat
import MathlibExt.QuantumExterior.Action
import QOU.StandardModel.IsospinFromStrands
import Mathlib.RingTheory.Flat.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# The `q` of the nuclear bond comes from colour

States of several quarks are products in the quantum exterior algebra `QExt q m n`: the generator
`z_{ic}` is a quark in the state `i` (flavour, spin, place) with the colour `c`, and the relations are those
of the braiding of the colour strand at `q`. This file shows that an exchange of two flavours which acts on
products of sites as it acts at one site is the raising operator at the same `q`, not the ordinary one.

* `no_additive_exchange`: an exchange of two flavours that adds up over the quarks of a state exists only
  if `q ^ 2 = 1`, whatever scalar the crossing of the two flavours carries.
* `merge_fixes_exchange`: an exchange that does not change when two sites are brought together is the raising
  operator at `q`, with its weight `K`.
* `flavour_colour_commute`: the moves of the first index at `q` commute with those of colour.
* `additive_commutes_with_colour`: colour alone would also allow the exchange that adds up over two bodies.
* `raising_adds`: on a product of two bodies the flavour raising is `E ⊗ K + 1 ⊗ E`.
* `proton_neutron`: with two flavours and two spins there is a colour-neutral doublet of three quarks.
* `bond_from_colour`: the bundled statement. An operator on two nucleons that keeps the charge and
  commutes with the flavour raising is `α + β e`, with `e` the bond at the `q` of colour.
-/

set_option autoImplicit false

open Finset

universe u

namespace QOU.StandardModel.BondFromColour

open scoped TensorProduct
open MathlibExt.QuantumExterior QOU.StandardModel.IsospinFromStrands

variable {R : Type*} [CommRing R]

/-! ## No additive exchange -/

/-- **Colour forbids an additive exchange of two flavours unless `q ^ 2 = 1`.** Let `x₁, x₂` be two
colours of an up quark and `y₁, y₂` of a down quark. Up quarks anticommute with the factor `q`, and a down
quark passes an up quark with the colour crossing times a scalar `l`. If `D` turns `y` into `x`, kills `x`
and adds up over products, then `q ^ 2 = 1`. -/
theorem no_additive_exchange {A : Type*} [Ring A] [Algebra R A] {q q' l : R} (hq : q * q' = 1)
    {x₁ x₂ y₁ y₂ : A} (hx : x₁ * x₂ = (-q) • (x₂ * x₁)) (hy : y₁ * y₁ = 0)
    (hxy : y₁ * x₁ = (-(l * q')) • (x₁ * y₁)) (hyx : y₂ * x₁ = (-l) • (x₁ * y₂))
    (f₁ : ∀ r : R, r • (x₁ * y₁) = 0 → r = 0) (f₂ : ∀ r : R, r • (x₂ * x₁) = 0 → r = 0)
    (D : A →ₗ[R] A) (hD : ∀ a b, D (a * b) = D a * b + a * D b) (h₁ : D x₁ = 0)
    (h₃ : D y₁ = x₁) (h₄ : D y₂ = x₂) : q ^ 2 = 1 := by
  have a1 := congrArg D hy
  rw [hD, h₃, map_zero, hxy] at a1
  have a2 := congrArg D hyx
  rw [hD, h₄, h₁, mul_zero, add_zero, map_smul, hD, h₁, h₄, zero_mul, zero_add, hx] at a2
  have e1 : 1 - l * q' = 0 := f₁ _ (by rw [← a1]; module)
  have e2 : 1 - l * q = 0 := f₂ _ (by
    have : (1 - l * q) • (x₂ * x₁) = x₂ * x₁ - (-l) • (-q) • (x₂ * x₁) := by module
    rw [this, ← a2, sub_self])
  linear_combination q ^ 2 * e1 + q * l * hq - e2

/-! ## The moves of flavour and of colour -/

variable {q : Rˣ} {m n : ℕ}

variable (q) in
/-- The move of a colour: the Chevalley operator of the second index. -/
noncomputable def colourOp (ν : Move n) : Module.End R (QExt q m n) :=
  (transpose q n m).toLinearMap ∘ₗ rowOp ν ∘ₗ (transpose q m n).toLinearMap

variable (q) in
/-- The weight of a colour move. -/
noncomputable def colourK (ν : Move n) : QExt q m n →ₐ[R] QExt q m n :=
  ((transpose q n m).toAlgHom.comp (rowK (ν.wt q))).comp (transpose q m n).toAlgHom

@[simp] theorem transpose_gen (i : Fin m) (c : Fin n) : transpose q m n (gen q i c) = gen q c i := by
  simp [transpose]

@[simp] theorem colourOp_gen (ν : Move n) (i : Fin m) (c : Fin n) :
    colourOp q ν (gen q i c) = if c = ν.s then gen q i ν.t else 0 := by
  simp [colourOp, apply_ite (transpose q n m)]

@[simp] theorem colourOp_one (ν : Move n) : colourOp q ν (1 : QExt q m n) = 0 := by simp [colourOp]

@[simp] theorem colourK_gen (ν : Move n) (i : Fin m) (c : Fin n) :
    colourK q ν (gen q i c) = ν.wt q c • gen q i c := by simp [colourK]

theorem colourOp_mul (ν : Move n) (a b : QExt q m n) :
    colourOp q ν (a * b) = a * colourOp q ν b + colourOp q ν a * colourK q ν b := by
  have e : ∀ a : QExt q m n, transpose q n m (transpose q m n a) = a := fun a =>
    (transpose q m n).symm_apply_apply a
  simp [colourOp, colourK, rowOp_mul, e]

theorem rowK_colourK (w : Fin m → R) (ν : Move n) (a : QExt q m n) :
    rowK w (colourK q ν a) = colourK q ν (rowK w a) := by
  suffices H : (rowK w).comp (colourK q ν) = (colourK q ν).comp (rowK (q := q) (m := n) w) from
    DFunLike.congr_fun H a
  exact algHom_ext fun i c => by simp [smul_comm (w i)]

theorem rowK_colourOp (w : Fin m → R) (ν : Move n) (a : QExt q m n) :
    rowK w (colourOp q ν a) = colourOp q ν (rowK w a) := by
  induction a using MathlibExt.QuantumExterior.induction with
  | hs r => simp [Algebra.algebraMap_eq_smul_one]
  | hg i c => simp only [colourOp_gen, rowK_gen, map_smul]; split_ifs <;> simp
  | hm a b ha hb => simp only [map_mul, colourOp_mul, map_add, ha, hb, rowK_colourK]
  | ha a b ha hb => simp only [map_add, ha, hb]

theorem colourK_rowOp (μ : Move m) (ν : Move n) (a : QExt q m n) :
    colourK q ν (rowOp μ a) = rowOp μ (colourK q ν a) := by
  induction a using MathlibExt.QuantumExterior.induction with
  | hs r => simp [Algebra.algebraMap_eq_smul_one]
  | hg i c => simp only [rowOp_gen, colourK_gen, map_smul]; split_ifs <;> simp
  | hm a b ha hb => simp only [map_mul, rowOp_mul, map_add, ha, hb, rowK_colourK]
  | ha a b ha hb => simp only [map_add, ha, hb]

/-- **Flavour moves at `q` commute with colour.** -/
theorem flavour_colour_commute (μ : Move m) (ν : Move n) (a : QExt q m n) :
    rowOp μ (colourOp q ν a) = colourOp q ν (rowOp μ a) := by
  induction a using MathlibExt.QuantumExterior.induction with
  | hs r => simp [Algebra.algebraMap_eq_smul_one]
  | hg i c => simp only [rowOp_gen, colourOp_gen]; split_ifs <;> simp [*]
  | hm a b ha hb =>
    simp only [colourOp_mul, rowOp_mul, map_add, ha, hb, rowK_colourOp, colourK_rowOp, rowK_colourK]
    abel
  | ha a b ha hb => simp only [map_add, ha, hb]

/-! ## Raising a body made of several states -/

/-- The weights of a list of moves, one after the other. -/
noncomputable def weightOf : List (Move m) → (QExt q m n →ₐ[R] QExt q m n)
  | [] => AlgHom.id R _
  | μ :: l => (rowK (μ.wt q)).comp (weightOf l)

/-- The raising operator of a list of moves: each move, weighted by the moves after it. -/
noncomputable def raiseOf : List (Move m) → Module.End R (QExt q m n)
  | [] => 0
  | μ :: l => raiseOf l + rowOp μ ∘ₗ (weightOf l).toLinearMap

theorem raiseOf_colour (l : List (Move m)) (ν : Move n) (a : QExt q m n) :
    weightOf l (colourOp q ν a) = colourOp q ν (weightOf l a) ∧
      raiseOf l (colourOp q ν a) = colourOp q ν (raiseOf l a) := by
  induction l with
  | nil => simp [weightOf, raiseOf]
  | cons μ l ih =>
    constructor
    · simp only [weightOf, AlgHom.comp_apply, ih.1, rowK_colourOp]
    · simp only [raiseOf, LinearMap.add_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, ih.1,
        ih.2, flavour_colour_commute, map_add]

theorem raiseOf_append (l₁ l₂ : List (Move m)) (a : QExt q m n) :
    weightOf (l₁ ++ l₂) a = weightOf l₁ (weightOf l₂ a) ∧
      raiseOf (l₁ ++ l₂) a = raiseOf l₂ a + raiseOf l₁ (weightOf l₂ a) := by
  induction l₁ with
  | nil => simp [weightOf, raiseOf]
  | cons μ l ih =>
    simp only [List.cons_append, weightOf, raiseOf, AlgHom.comp_apply, LinearMap.add_apply,
      LinearMap.comp_apply, AlgHom.toLinearMap_apply, ih.1, ih.2]
    exact ⟨trivial, by abel⟩

/-- A state does not contain the rows of a list of moves. -/
def Avoids (l : List (Move m)) (a : QExt q m n) : Prop :=
  ∀ μ ∈ l, rowOp μ a = 0 ∧ rowK (μ.wt q) a = a

theorem weightOf_avoids {l : List (Move m)} {a : QExt q m n} (h : Avoids l a) : weightOf l a = a := by
  induction l with
  | nil => rfl
  | cons μ l ih =>
    rw [weightOf, AlgHom.comp_apply, ih fun ν hν => h ν (List.mem_cons_of_mem _ hν),
      (h μ List.mem_cons_self).2]

theorem raiseOf_mul (l : List (Move m)) (a b : QExt q m n) :
    (Avoids l a → raiseOf l (a * b) = a * raiseOf l b) ∧
      (Avoids l b → raiseOf l (a * b) = raiseOf l a * b) := by
  induction l with
  | nil => simp [raiseOf]
  | cons μ l ih =>
    constructor
    · intro h
      have h' : Avoids l a := fun ν hν => h ν (List.mem_cons_of_mem _ hν)
      simp only [raiseOf, LinearMap.add_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul,
        rowOp_mul, ih.1 h', weightOf_avoids h', (h μ List.mem_cons_self).1, zero_mul, add_zero, mul_add]
    · intro h
      have h' : Avoids l b := fun ν hν => h ν (List.mem_cons_of_mem _ hν)
      simp only [raiseOf, LinearMap.add_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul,
        rowOp_mul, ih.2 h', weightOf_avoids h', (h μ List.mem_cons_self).1, (h μ List.mem_cons_self).2,
        mul_zero, zero_add, add_mul]

/-- **On two bodies the raising is `E ⊗ K + 1 ⊗ E`.** The body `a` sits outside the rows of `l₂` and the
body `b` outside those of `l₁`. -/
theorem raising_adds {l₁ l₂ : List (Move m)} {a b : QExt q m n} (ha : Avoids l₂ a)
    (hb : Avoids l₁ (weightOf l₂ b)) :
    raiseOf (l₁ ++ l₂) (a * b) = a * raiseOf l₂ b + raiseOf l₁ a * weightOf l₂ b := by
  rw [(raiseOf_append l₁ l₂ _).2, (raiseOf_mul l₂ a b).1 ha, map_mul, weightOf_avoids ha,
    (raiseOf_mul l₁ a _).2 hb]

/-- **Colour alone does not select the weight.** The exchange `E ⊗ 1 + 1 ⊗ E` that adds up over two bodies
also commutes with every colour move, at every `q`. -/
theorem additive_commutes_with_colour (l₁ l₂ : List (Move m)) :
    (∀ (ν : Move n) (a : QExt q m n), raiseOf l₁ (colourOp q ν a) + raiseOf l₂ (colourOp q ν a) =
      colourOp q ν (raiseOf l₁ a + raiseOf l₂ a)) ∧
    ∀ a b : QExt q m n, Avoids l₂ a → Avoids l₁ b →
      raiseOf l₁ (a * b) + raiseOf l₂ (a * b) = a * raiseOf l₂ b + raiseOf l₁ a * b := by
  refine ⟨fun ν a => ?_, fun a b ha hb => ?_⟩
  · rw [(raiseOf_colour l₁ ν a).2, (raiseOf_colour l₂ ν a).2, map_add]
  · rw [(raiseOf_mul l₂ a b).1 ha, (raiseOf_mul l₁ a b).2 hb, add_comm]

/-! ## Bodies in different rows -/

/-- Relabel the rows along an increasing map. -/
noncomputable def rowsIn {k : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) : QExt q k n →ₐ[R] QExt q m n :=
  lift ((isQExt_gen (q := q) (n := m) (m := n)).swap.comp hf).swap

@[simp] theorem rowsIn_gen {k : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) (i : Fin k) (c : Fin n) :
    rowsIn (q := q) hf (gen q i c) = gen q (f i) c := by simp [rowsIn]

/-- A move outside the rows of a state kills it. -/
theorem rowOp_rowsIn_zero {k : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) (μ : Move m)
    (hi : ∀ x, f x ≠ μ.i) (hj : ∀ x, f x ≠ μ.j) (a : QExt q k n) :
    rowOp μ (rowsIn hf a) = 0 ∧ rowK (μ.wt q) (rowsIn hf a) = rowsIn hf a := by
  have hs : ∀ x, f x ≠ μ.s := fun x => by
    rcases μ.ends with h | h <;> rw [h.1] <;> [exact hi x; exact hj x]
  induction a using MathlibExt.QuantumExterior.induction with
  | hs r => simp [Algebra.algebraMap_eq_smul_one]
  | hg i c => simp [hs, hi, hj, Move.wt, wt]
  | hm a b ha hb => simp [rowOp_mul, ha, hb]
  | ha a b ha hb => simp [ha, hb]

/-- A move inside the relabelled rows is the move before the relabelling. -/
theorem rowOp_rowsIn {k : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) (μ : Move m) (ν : Move k)
    (hi : f ν.i = μ.i) (hj : f ν.j = μ.j) (hs : f ν.s = μ.s) (ht : f ν.t = μ.t) (a : QExt q k n) :
    rowOp μ (rowsIn hf a) = rowsIn hf (rowOp ν a) ∧
      rowK (μ.wt q) (rowsIn hf a) = rowsIn hf (rowK (ν.wt q) a) := by
  induction a using MathlibExt.QuantumExterior.induction with
  | hs r => simp [Algebra.algebraMap_eq_smul_one]
  | hg i c =>
    refine ⟨?_, ?_⟩
    · simp only [rowsIn_gen, rowOp_gen, ← hs, hf.injective.eq_iff, ← ht]
      split_ifs <;> simp
    · simp only [rowsIn_gen, rowK_gen, map_smul, Move.wt, wt, ← hi, ← hj, hf.injective.eq_iff]
  | hm a b ha hb => simp [rowOp_mul, ha, hb]
  | ha a b ha hb => simp [ha, hb]

section Blocks

open scoped TensorProduct

variable (q n) in
/-- Relabel the columns along an increasing map. -/
noncomputable def colsIn {k : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) : QExt q n k →ₐ[R] QExt q n m :=
  lift ((isQExt_gen (q := q) (n := n) (m := m)).comp hf)

theorem colsIn_gen {k : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) (i : Fin n) (c : Fin k) :
    colsIn q n hf (gen q i c) = gen q i (f c) := by simp [colsIn]

variable (q n) in
/-- The product of a state in the first `m` columns and one in the next `k`. -/
noncomputable def colBlock (m k : ℕ) : QExt q n m ⊗[R] QExt q n k →ₗ[R] QExt q n (m + k) :=
  TensorProduct.lift ((LinearMap.mul R (QExt q n (m + k))).compl₁₂
    (colsIn q n (Fin.strictMono_castAdd k)).toLinearMap (colsIn q n (Fin.strictMono_natAdd m)).toLinearMap)

theorem colBlock_tmul (m k : ℕ) (a : QExt q n m) (b : QExt q n k) :
    colBlock q n m k (a ⊗ₜ b) = colsIn q n (Fin.strictMono_castAdd k) a *
      colsIn q n (Fin.strictMono_natAdd m) b := by simp [colBlock]

/-- **Nothing is lost when two bodies are put side by side.** -/
theorem colBlock_injective (m : ℕ) : ∀ k : ℕ, Function.Injective (colBlock q n m k)
  | 0 => by
    have c : colsIn q n (Fin.strictMono_castAdd (n := m) 0) = AlgHom.id R _ :=
      algHom_ext fun i c => by rw [colsIn_gen]; rfl
    have h : colBlock q n m 0 = (TensorProduct.rid R _).toLinearMap ∘ₗ
        LinearMap.lTensor _ (zeroEquiv q n).toLinearMap := by
      refine TensorProduct.ext' fun a b => ?_
      obtain ⟨r, rfl⟩ := (zeroEquiv q n).symm.surjective b
      rw [colBlock_tmul, c]
      simp [zeroEquiv, Algebra.ofId_apply, Algebra.algebraMap_eq_smul_one]
    rw [h]
    exact (TensorProduct.rid R _).injective.comp
      (LinearEquiv.lTensor (QExt q n m) (zeroEquiv q n).toLinearEquiv).injective
  | k + 1 => by
    have h : ∀ x, colBlock q n m (k + 1) (LinearEquiv.lTensor (QExt q n m)
        (mulEquiv (q := q) (n := n) (m := k)) x) = mulEquiv (q := q) (n := n) (m := m + k)
          (LinearMap.rTensor _ (colBlock q n m k) ((TensorProduct.assoc R _ _ _).symm x)) := by
      have c1 : (incl (q := q) (n := n) (m := m + k)).comp (colsIn q n (Fin.strictMono_castAdd k)) =
          colsIn q n (Fin.strictMono_castAdd (n := m) (k + 1)) :=
        algHom_ext fun i c => by rw [AlgHom.comp_apply, colsIn_gen, colsIn_gen, incl_gen]; rfl
      have c2 : (incl (q := q) (n := n) (m := m + k)).comp (colsIn q n (Fin.strictMono_natAdd m)) =
          (colsIn q n (Fin.strictMono_natAdd (m := k + 1) m)).comp (incl (m := k)) :=
        algHom_ext fun i c => by
          rw [AlgHom.comp_apply, AlgHom.comp_apply, colsIn_gen, incl_gen, incl_gen, colsIn_gen]; rfl
      have c3 : (last (q := q) (n := n) (m := m + k)) =
          (colsIn q n (Fin.strictMono_natAdd (m := k + 1) m)).comp (last (m := k)) :=
        algHom_ext fun i c => by rw [AlgHom.comp_apply, last_gen, last_gen, colsIn_gen]; rfl
      intro x
      induction x with
      | add x y hx hy => simp only [map_add, hx, hy]
      | tmul a y =>
        induction y with
        | add x y hx hy => simp only [TensorProduct.tmul_add, map_add, hx, hy]
        | tmul b y =>
          rw [LinearEquiv.lTensor_tmul, mulEquiv_tmul, colBlock_tmul, TensorProduct.assoc_symm_tmul,
            LinearMap.rTensor_tmul, mulEquiv_tmul, colBlock_tmul, map_mul, map_mul,
            ← AlgHom.comp_apply, ← AlgHom.comp_apply, ← AlgHom.comp_apply, ← AlgHom.comp_apply, c1, c2, c3,
            mul_assoc]
    have ih : Function.Injective (LinearMap.rTensor (QExt q n 1) (colBlock q n m k)) := by
      have := (free_col (R := R) (q := q) n).1
      exact Module.Flat.rTensor_preserves_injective_linearMap _ (colBlock_injective m k)
    intro x y e
    obtain ⟨x, rfl⟩ := (LinearEquiv.lTensor (QExt q n m) (mulEquiv (q := q) (n := n) (m := k))).surjective x
    obtain ⟨y, rfl⟩ := (LinearEquiv.lTensor (QExt q n m) (mulEquiv (q := q) (n := n) (m := k))).surjective y
    rw [h, h] at e
    rw [(TensorProduct.assoc R _ _ _).symm.injective (ih (mulEquiv.injective e))]

variable (q n) in
/-- The product of a body in the first `m` rows and one in the next `k`. -/
noncomputable def rowBlock (m k : ℕ) : QExt q m n ⊗[R] QExt q k n →ₗ[R] QExt q (m + k) n :=
  TensorProduct.lift ((LinearMap.mul R (QExt q (m + k) n)).compl₁₂
    (rowsIn (Fin.strictMono_castAdd k)).toLinearMap (rowsIn (Fin.strictMono_natAdd m)).toLinearMap)

theorem rowBlock_tmul (m k : ℕ) (a : QExt q m n) (b : QExt q k n) :
    rowBlock q n m k (a ⊗ₜ b) = rowsIn (Fin.strictMono_castAdd k) a * rowsIn (Fin.strictMono_natAdd m) b := by
  simp [rowBlock]

/-- **Two bodies in different rows are independent**: their products are the tensor product. -/
theorem rowBlock_injective (m k : ℕ) : Function.Injective (rowBlock q n m k) := by
  have c : ∀ {k m : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) (a : QExt q k n),
      transpose q m n (rowsIn hf a) = colsIn q n hf (transpose q k n a) := fun hf a =>
    DFunLike.congr_fun (algHom_ext (f := (transpose q _ n).toAlgHom.comp (rowsIn hf))
      (g := (colsIn q n hf).comp (transpose q _ n).toAlgHom) fun i c => by simp [colsIn_gen]) a
  have h : (transpose q (m + k) n).toLinearMap ∘ₗ rowBlock q n m k = colBlock q n m k ∘ₗ
      (TensorProduct.congr (transpose q m n).toLinearEquiv (transpose q k n).toLinearEquiv).toLinearMap :=
    TensorProduct.ext' fun a b => by simp [rowBlock_tmul, colBlock_tmul, c]
  have : Function.Injective ((transpose q (m + k) n).toLinearMap ∘ₗ rowBlock q n m k) := by
    rw [h]
    exact (colBlock_injective m k).comp (LinearEquiv.injective _)
  exact Function.Injective.of_comp this

end Blocks

/-! ## The nucleon doublet -/

variable (q) in
/-- Three quarks in the states `x, y, w`, joined into a state without colour. -/
noncomputable def singlet (x y w : Fin m) : QExt q m 3 :=
  (-(q : R) ^ 3) • (gen q x 0 * gen q y 1 * gen q w 2) + ((q : R) ^ 2) • (gen q x 0 * gen q y 2 * gen q w 1)
    + ((q : R) ^ 2) • (gen q x 1 * gen q y 0 * gen q w 2) + (-(q : R)) • (gen q x 1 * gen q y 2 * gen q w 0)
    + (-(q : R)) • (gen q x 2 * gen q y 0 * gen q w 1) + gen q x 2 * gen q y 1 * gen q w 0

/-- A flavour move acts on the three quarks one at a time. -/
theorem rowOp_singlet (μ : Move m) (x y w : Fin m) : rowOp μ (singlet q x y w) =
    (if w = μ.s then singlet q x y μ.t else 0) + (if y = μ.s then μ.wt q w • singlet q x μ.t w else 0)
      + (if x = μ.s then (μ.wt q y * μ.wt q w) • singlet q μ.t y w else 0) := by
  simp only [singlet, map_add, map_smul, rowOp_mul, rowOp_gen, rowK_gen]
  split_ifs <;> simp only [mul_zero, zero_mul, add_zero, zero_add, smul_zero, smul_add, add_mul,
    smul_mul_assoc, mul_smul_comm, smul_smul] <;> module

theorem rowK_singlet (v : Fin m → R) (x y w : Fin m) :
    rowK v (singlet q x y w) = (v x * v y * v w) • singlet q x y w := by
  simp only [singlet, map_add, map_smul, map_mul, rowK_gen, smul_mul_assoc, mul_smul_comm, smul_smul,
    smul_add]
  module

/-- **No colour**: every move of the colours kills the state, and the weights leave it alone. -/
theorem singlet_neutral (ν : Move 3) (x y w : Fin m) :
    colourOp q ν (singlet q x y w) = 0 ∧ colourK q ν (singlet q x y w) = singlet q x y w := by
  have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  obtain ⟨i, j, s, t, hij, h⟩ := ν
  have : (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 2) := by omega
  constructor <;> rcases this with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
    simp [singlet, colourOp_mul, Move.wt, wt, smul_smul] <;>
    generalize ((q⁻¹ : Rˣ) : R) = p at * <;> match_scalars <;> grind

/-- Rows `0, 1` are the up and the down quark with one spin, rows `2, 3` with the other. These are the
two moves from down to up. -/
def up₁ : Move 4 := ⟨0, 1, 1, 0, rfl, Or.inr ⟨rfl, rfl⟩⟩

@[inherit_doc up₁]
def up₂ : Move 4 := ⟨2, 3, 3, 2, rfl, Or.inr ⟨rfl, rfl⟩⟩

variable (q) in
/-- The proton: two up quarks and a down quark, without colour. -/
noncomputable def proton : QExt q 4 3 := singlet q 0 1 2 - (q : R) • singlet q 0 0 3

variable (q) in
/-- The neutron: an up quark and two down quarks, without colour. -/
noncomputable def neutron : QExt q 4 3 := singlet q 1 1 2 - ((q : R) ^ 2) • singlet q 0 1 3

/-- Two quarks of one spin exchange with the factor `q`. -/
theorem singlet_swap (w : Fin 4) : singlet q 1 0 w = (q : R) • singlet q 0 1 w := by
  have h := isQExt_gen (q := q) (n := 4) (m := 3)
  have l : (0 : Fin 4) < 1 := by decide
  have a : (0 : Fin 3) < 1 := by decide
  have b : (0 : Fin 3) < 2 := by decide
  have c : (1 : Fin 3) < 2 := by decide
  have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp only [singlet, h.comm l a, h.comm l b, h.comm l c, h.cross l a, h.cross l b, h.cross l c, add_mul,
    neg_mul, smul_mul_assoc]
  generalize ((q⁻¹ : Rˣ) : R) = p at *
  match_scalars <;> grind

/-- **The proton and the neutron are a doublet of the flavour raising at the `q` of colour.** -/
theorem proton_neutron :
    raiseOf [up₁, up₂] (proton q) = 0 ∧ raiseOf [up₁, up₂] (neutron q) = proton q ∧
      weightOf [up₁, up₂] (proton q) = (q : R) • proton q ∧
      weightOf [up₁, up₂] (neutron q) = ((q⁻¹ : Rˣ) : R) • neutron q := by
  have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [raiseOf, weightOf, proton, neutron, rowK_singlet, rowOp_singlet, up₁, up₂, Move.wt, wt,
      smul_smul, singlet_swap, smul_sub] <;>
    generalize ((q⁻¹ : Rˣ) : R) = p at * <;> match_scalars <;> grind

/-! ## The two nucleons are independent -/

section Coefficient

open scoped TensorProduct

/-- The coefficient of the generator of the row `x`, for one colour. -/
noncomputable def coef₁ (x : Fin m) : QExt q m 1 →ₗ[R] R :=
  (TrivSqZeroExt.sndHom R R) ∘ₗ (lift (z := fun i _ => if i = x then (DualNumber.eps : DualNumber R) else 0)
    (by
      have : ∀ a b : Fin m, (if a = x then (DualNumber.eps : DualNumber R) else 0) *
          (if b = x then (DualNumber.eps : DualNumber R) else 0) = 0 := fun a b => by
        split_ifs <;> simp
      constructor <;> intros <;> simp [this])).toLinearMap

theorem coef₁_gen (x a : Fin m) (c : Fin 1) : coef₁ (q := q) x (gen q a c) = if a = x then 1 else 0 := by
  simp only [coef₁, LinearMap.comp_apply, AlgHom.toLinearMap_apply, lift_gen]
  split_ifs <;> simp

/-- The coefficient of the state with the rows `x, y, w` at the colours `0, 1, 2`. -/
noncomputable def coef (x y w : Fin m) : QExt q m 3 →ₗ[R] R :=
  (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map
    ((TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map (coef₁ x) (coef₁ y) ∘ₗ
      (mulEquiv (q := q) (n := m) (m := 1)).symm.toLinearMap) (coef₁ w) ∘ₗ
    (mulEquiv (q := q) (n := m) (m := 2)).symm.toLinearMap

theorem coef_gen (x y w a b c : Fin m) : coef x y w (gen q a 0 * gen q b 1 * gen q c 2) =
    (if a = x then 1 else 0) * (if b = y then 1 else 0) * (if c = w then 1 else 0) := by
  have e₁ : gen q a 0 * gen q b 1 = mulEquiv (m := 1) (gen q a 0 ⊗ₜ gen q b 0) := by
    rw [mulEquiv_tmul, incl_gen, last_gen]; rfl
  have e₂ : gen q a 0 * gen q b 1 * gen q c 2 =
      mulEquiv (m := 2) ((gen q a 0 * gen q b 1) ⊗ₜ gen q c 0) := by
    rw [mulEquiv_tmul, map_mul, incl_gen, incl_gen, last_gen]; rfl
  rw [e₂]
  simp only [coef, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply,
    TensorProduct.map_tmul, e₁, coef₁_gen, TensorProduct.lid_tmul, smul_eq_mul]

theorem sort_eq (i : Fin m) {j p : Fin n} (h : p < j) :
    gen q i j * gen q i p = (-((q⁻¹ : Rˣ) : R)) • (gen q i p * gen q i j) := by
  rw [isQExt_gen.row i h, smul_smul, neg_mul_neg, q.inv_mul, one_smul]

theorem sort_gt {i l : Fin m} {j p : Fin n} (h : p < j) (h' : l < i) :
    gen q i j * gen q l p = -(gen q l p * gen q i j) := by rw [isQExt_gen.comm h' h, neg_neg]

theorem sort_lt {i l : Fin m} {j p : Fin n} (h : p < j) (h' : i < l) :
    gen q i j * gen q l p = -(gen q l p * gen q i j) +
      ((q : R) - ((q⁻¹ : Rˣ) : R)) • (gen q i p * gen q l j) := isQExt_gen.cross h' h

/-- The move from down to up at one site: row `0` is up and row `1` is down. -/
def up₀ : Move 2 := ⟨0, 1, 1, 0, rfl, Or.inr ⟨rfl, rfl⟩⟩

/-- **Bringing two sites together fixes the exchange.** Let `D` be linear, take down to up and kill up. Let
it act on products by `D (a b) = a D(b) + D(a) V(b)`, where `V` multiplies up by `v 0` and down by `v 1`. Then
`v 0 = q` and `v 1 = q⁻¹`, and `D` is the raising operator at the `q` of colour. -/
theorem merge_fixes_exchange (D : Module.End R (QExt q 2 3)) (v : Fin 2 → R)
    (hd : ∀ c, D (gen q 1 c) = gen q 0 c) (hu : ∀ c, D (gen q 0 c) = 0)
    (h : ∀ a b, D (a * b) = a * D b + D a * rowK v b) :
    v 0 = q ∧ v 1 = ((q⁻¹ : Rˣ) : R) ∧ D = rowOp up₀ := by
  have o : (0 : Fin 3) < 1 := by decide
  have r : (0 : Fin 2) < 1 := by decide
  have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h₀ : v 0 = q := by
    have a := congrArg D (sort_gt (q := q) o r)
    rw [map_neg, h, h, hu, hd, mul_zero, zero_mul, add_zero, zero_add, rowK_gen, mul_smul_comm,
      sort_eq 0 o] at a
    have b := congrArg (fun z => coef 0 0 0 (z * gen q 0 2)) a
    simp only [smul_mul_assoc, neg_mul, map_smul, map_neg, coef_gen, ite_true, smul_eq_mul, mul_one] at b
    linear_combination (-(q : R)) * b - v 0 * e
  have h₁ : v 1 = ((q⁻¹ : Rˣ) : R) := by
    have a := congrArg D (isQExt_gen.row (q := q) (z := gen q) (1 : Fin 2) o)
    rw [map_smul, h, h, hd, hd, rowK_gen, rowK_gen, mul_smul_comm, mul_smul_comm, sort_gt o r,
      sort_lt o r] at a
    have b := congrArg (fun z => coef 1 0 0 (z * gen q 0 2)) a
    simp only [smul_mul_assoc, neg_mul, add_mul, map_add, map_smul, map_neg, coef_gen, ite_true,
      smul_eq_mul, mul_one, zero_ne_one, one_ne_zero, ite_false, mul_zero, add_zero, zero_add,
      neg_zero] at b
    linear_combination (-((q⁻¹ : Rˣ) : R)) * b - v 1 * e
  have hv : v = up₀.wt q := by
    funext i
    fin_cases i
    · simpa [Move.wt, wt, up₀] using h₀
    · simpa [Move.wt, wt, up₀] using h₁
  refine ⟨h₀, h₁, LinearMap.ext fun a => ?_⟩
  induction a using MathlibExt.QuantumExterior.induction with
  | hs c =>
    have := h 1 1
    simp only [one_mul, map_one, mul_one] at this
    simp [Algebra.algebraMap_eq_smul_one, left_eq_add.1 this]
  | hg i c => fin_cases i <;> simp [hd, hu, up₀]
  | hm a b ha hb => rw [h, ha, hb, hv, rowOp_mul]
  | ha a b ha hb => rw [map_add, map_add, ha, hb]

/-- The raising operator at the `q` of colour has the properties asked for. -/
theorem merge_example : (∀ c, rowOp up₀ (gen q 1 c : QExt q 2 3) = gen q 0 c) ∧
    (∀ c, rowOp up₀ (gen q 0 c : QExt q 2 3) = 0) ∧
      ∀ a b : QExt q 2 3, rowOp up₀ (a * b) = a * rowOp up₀ b + rowOp up₀ a * rowK (up₀.wt q) b :=
  ⟨fun c => by simp [up₀], fun c => by simp [up₀], rowOp_mul up₀⟩

variable (q) in
/-- The state of one nucleon: `true` is the proton. -/
noncomputable def nucleon (b : Bool) : QExt q 4 3 := if b then proton q else neutron q

/-- The coefficient that sees one nucleon and not the other. -/
noncomputable def see (b : Bool) : QExt q 4 3 →ₗ[R] R := if b then coef 3 0 0 else coef 2 1 1

theorem see_nucleon (a b : Bool) : see a (nucleon q b) =
    if a = b then (if a then (q : R) * (q + ((q⁻¹ : Rˣ) : R)) else -((q : R) + ((q⁻¹ : Rˣ) : R))) else 0 := by
  have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have o₁ : (0 : Fin 3) < 1 := by decide
  have o₂ : (0 : Fin 3) < 2 := by decide
  have o₃ : (1 : Fin 3) < 2 := by decide
  have r₁ : (0 : Fin 4) < 1 := by decide
  have r₂ : (0 : Fin 4) < 2 := by decide
  have r₃ : (0 : Fin 4) < 3 := by decide
  have r₄ : (1 : Fin 4) < 2 := by decide
  have r₅ : (1 : Fin 4) < 3 := by decide
  have E : ∀ (x : QExt q 4 3) (i : Fin 4) {j p : Fin 3}, p < j → x * gen q i j * gen q i p =
      (-((q⁻¹ : Rˣ) : R)) • (x * gen q i p * gen q i j) := fun x i _ _ h => by
    rw [mul_assoc, sort_eq i h, mul_smul_comm, mul_assoc]
  have L : ∀ (x : QExt q 4 3) {i l : Fin 4} {j p : Fin 3}, p < j → i < l → x * gen q i j * gen q l p =
      -(x * gen q l p * gen q i j) + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (x * gen q i p * gen q l j) :=
    fun x _ _ _ _ h h' => by
      rw [mul_assoc, sort_lt h h', mul_add, mul_neg, mul_smul_comm, mul_assoc, mul_assoc]
  have G : ∀ (x : QExt q 4 3) {i l : Fin 4} {j p : Fin 3}, p < j → l < i → x * gen q i j * gen q l p =
      -(x * gen q l p * gen q i j) := fun x _ _ _ _ h h' => by
    rw [mul_assoc, sort_gt h h', mul_neg, mul_assoc]
  cases a <;> cases b <;>
    simp only [see, nucleon, proton, neutron, singlet, E, L, G, sort_eq, sort_lt, sort_gt, o₁, o₂, o₃, r₁, r₂, r₃,
      r₄, r₅, add_mul, neg_mul, smul_mul_assoc, map_add, map_sub, map_neg, map_smul, coef_gen, ite_true,
      Bool.false_eq_true, ite_false, reduceCtorEq, smul_eq_mul, smul_add, smul_neg] <;>
    generalize ((q⁻¹ : Rˣ) : R) = p at * <;> simp <;> grind

/-! ## Two nucleons -/

variable (q) in
/-- The state of two nucleons: the first in the rows `0..3`, the second in the rows `4..7`. -/
noncomputable def pair (s : Two) : QExt q 8 3 := rowBlock q 3 4 4 (nucleon q s.1 ⊗ₜ nucleon q s.2)

/-- **The four states of two nucleons are independent**, as soon as `q + q⁻¹` is cancellable. -/
theorem pair_independent (h2 : IsLeftRegular ((q : R) + ((q⁻¹ : Rˣ) : R))) :
    LinearIndependent R (pair q) := by
  rw [Fintype.linearIndependent_iff]
  intro c h s
  have h' : ∑ t : Two, c t • (nucleon q t.1 ⊗ₜ[R] nucleon q t.2) = 0 := by
    apply rowBlock_injective 4 4
    rw [map_zero, map_sum, ← h]
    exact sum_congr rfl fun t _ => map_smul _ _ _
  have h3 := congrArg ((TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map (see s.1) (see s.2)) h'
  have z : ∀ x : R, ((q : R) + ((q⁻¹ : Rˣ) : R)) * x = 0 → x = 0 := fun x hx => h2 (by simpa using hx)
  have u : ∀ x : R, (q : R) * x = 0 → x = 0 := fun x hx => (Units.mul_right_eq_zero q).1 hx
  obtain ⟨a, b⟩ := s
  cases a <;> cases b <;> simp [see_nucleon, Fintype.sum_prod_type] at h3
  · exact z _ (z _ (by linear_combination h3))
  · exact u _ (z _ (z _ (by linear_combination -h3)))
  · exact u _ (z _ (z _ (by linear_combination -h3)))
  · exact u _ (u _ (z _ (z _ (by linear_combination h3))))

end Coefficient

/-- The four moves from down to up of two nucleons. -/
def up (k : Fin 4) : Move 8 :=
  ⟨⟨2 * k, by omega⟩, ⟨2 * k + 1, by omega⟩, ⟨2 * k + 1, by omega⟩, ⟨2 * k, by omega⟩, rfl, Or.inr ⟨rfl, rfl⟩⟩

variable (q) in
/-- The raising of the total flavour of two nucleons. -/
noncomputable def raiseAll : Module.End R (QExt q 8 3) := raiseOf ([up 0, up 1] ++ [up 2, up 3])

/-- On a product of two nucleons the raising is `E ⊗ K + 1 ⊗ E`. -/
theorem raiseAll_product (a b : QExt q 4 3) : raiseAll q (rowBlock q 3 4 4 (a ⊗ₜ b)) =
    rowBlock q 3 4 4 (a ⊗ₜ raiseOf [up₁, up₂] b) +
      rowBlock q 3 4 4 (raiseOf [up₁, up₂] a ⊗ₜ weightOf [up₁, up₂] b) := by
  set f := rowsIn (q := q) (n := 3) (Fin.strictMono_castAdd (n := 4) 4)
  set g := rowsIn (q := q) (n := 3) (Fin.strictMono_natAdd (m := 4) 4)
  have F : ∀ a, raiseOf [up 0, up 1] (f a) = f (raiseOf [up₁, up₂] a) ∧ Avoids [up 2, up 3] (f a) := by
    intro a
    have h0 := fun a => rowOp_rowsIn (q := q) (n := 3) (Fin.strictMono_castAdd (n := 4) 4) (up 0) up₁ rfl rfl rfl rfl a
    have h1 := fun a => rowOp_rowsIn (q := q) (n := 3) (Fin.strictMono_castAdd (n := 4) 4) (up 1) up₂ rfl rfl rfl rfl a
    refine ⟨?_, ?_⟩
    · simp [raiseOf, weightOf, f, h0, h1]
    · simp only [Avoids, List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true]
      exact ⟨rowOp_rowsIn_zero _ _ (by decide) (by decide) a, rowOp_rowsIn_zero _ _ (by decide) (by decide) a⟩
  have G : ∀ a, raiseOf [up 2, up 3] (g a) = g (raiseOf [up₁, up₂] a) ∧
      weightOf [up 2, up 3] (g a) = g (weightOf [up₁, up₂] a) ∧ Avoids [up 0, up 1] (g a) := by
    intro a
    have h0 := fun a => rowOp_rowsIn (q := q) (n := 3) (Fin.strictMono_natAdd (m := 4) 4) (up 2) up₁ rfl rfl rfl rfl a
    have h1 := fun a => rowOp_rowsIn (q := q) (n := 3) (Fin.strictMono_natAdd (m := 4) 4) (up 3) up₂ rfl rfl rfl rfl a
    refine ⟨?_, ?_, ?_⟩
    · simp [raiseOf, weightOf, g, h0, h1]
    · simp [weightOf, g, h0, h1]
    · simp only [Avoids, List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true]
      exact ⟨rowOp_rowsIn_zero _ _ (by decide) (by decide) a, rowOp_rowsIn_zero _ _ (by decide) (by decide) a⟩
  simp only [rowBlock_tmul]
  rw [raiseAll, raising_adds (F a).2 (by rw [(G b).2.1]; exact (G _).2.2), (G b).1, (G b).2.1, (F a).1]

theorem raiseAll_pair (t : Two) : raiseAll q (pair q t) =
    ∑ s, raise (q : R) ((q⁻¹ : Rˣ) : R) s t • pair q s := by
  obtain ⟨p₀, n₀, p₁, n₁⟩ := proton_neutron (q := q)
  obtain ⟨a, b⟩ := t
  rw [pair, raiseAll_product]
  cases a <;> cases b <;>
    simp [nucleon, p₀, n₀, p₁, n₁, raise, Fintype.sum_prod_type, pair]
  exact add_comm _ _

/-- A colour move sees through the relabelling of the rows. -/
theorem colourOp_rowsIn {k : ℕ} {f : Fin k → Fin m} (hf : StrictMono f) (ν : Move n) (a : QExt q k n) :
    colourOp q ν (rowsIn hf a) = rowsIn hf (colourOp q ν a) ∧
      colourK q ν (rowsIn hf a) = rowsIn hf (colourK q ν a) := by
  induction a using MathlibExt.QuantumExterior.induction with
  | hs r => simp [Algebra.algebraMap_eq_smul_one]
  | hg i c => simp [apply_ite (rowsIn (q := q) hf)]
  | hm a b ha hb => simp [colourOp_mul, ha, hb]
  | ha a b ha hb => simp [ha, hb]

/-- Two nucleons carry no colour. -/
theorem pair_neutral (ν : Move 3) (s : Two) : colourOp q ν (pair q s) = 0 := by
  have h : ∀ b, colourOp q ν (nucleon q b) = 0 := fun b => by
    cases b <;> simp [nucleon, proton, neutron, singlet_neutral]
  have e : pair q s = _ := rowBlock_tmul 4 4 _ _
  rw [e, colourOp_mul, (colourOp_rowsIn _ ν _).1, (colourOp_rowsIn _ ν _).1, h, h, map_zero, map_zero,
    mul_zero, zero_mul, add_zero]

/-- **The `q` of the nuclear bond is the `q` of colour.** Let the states of quarks be the exterior states
of the colour strand at `q`.

1. An exchange of two flavours that adds up over the quarks needs `q ^ 2 = 1`.
2. An exchange with a product rule that is the same after two sites are brought together is the raising
   operator at `q`, with the weight `q` for up and `q⁻¹` for down.
3. The flavour moves at `q` commute with every colour move, and on two nucleons the raising is
   `E ⊗ K + 1 ⊗ E`.
4. The proton and the neutron are without colour, and they are a doublet of the raising.
5. Let `q + q⁻¹` be cancellable. The four states of two nucleons are independent. An operator `B` that takes
   them to combinations `k` of themselves with the same charge commutes on them with the raising exactly when
   `k` is a multiple of the identity plus a multiple of the bond at the same `q`. -/
theorem bond_from_colour :
    (∀ {A : Type u} [Ring A] [Algebra R A] {l : R} {x₁ x₂ y₁ y₂ : A}, x₁ * x₂ = (-(q : R)) • (x₂ * x₁) →
      y₁ * y₁ = 0 → y₁ * x₁ = (-(l * ((q⁻¹ : Rˣ) : R))) • (x₁ * y₁) → y₂ * x₁ = (-l) • (x₁ * y₂) →
      (∀ r : R, r • (x₁ * y₁) = 0 → r = 0) → (∀ r : R, r • (x₂ * x₁) = 0 → r = 0) →
      ∀ D : A →ₗ[R] A, (∀ a b, D (a * b) = D a * b + a * D b) → D x₁ = 0 → D y₁ = x₁ → D y₂ = x₂ →
        (q : R) ^ 2 = 1) ∧
    ((∀ (D : Module.End R (QExt q 2 3)) (v : Fin 2 → R), (∀ c, D (gen q 1 c) = gen q 0 c) →
        (∀ c, D (gen q 0 c) = 0) → (∀ a b, D (a * b) = a * D b + D a * rowK v b) →
          v 0 = q ∧ v 1 = ((q⁻¹ : Rˣ) : R) ∧ D = rowOp up₀) ∧
      (∀ c, rowOp up₀ (gen q 1 c : QExt q 2 3) = gen q 0 c) ∧
      (∀ c, rowOp up₀ (gen q 0 c : QExt q 2 3) = 0) ∧
      ∀ a b : QExt q 2 3, rowOp up₀ (a * b) = a * rowOp up₀ b + rowOp up₀ a * rowK (up₀.wt q) b) ∧
    ((∀ {m : ℕ} (μ : Move m) (ν : Move 3) (a : QExt q m 3), rowOp μ (colourOp q ν a) =
        colourOp q ν (rowOp μ a)) ∧
      ∀ a b : QExt q 4 3, raiseAll q (rowBlock q 3 4 4 (a ⊗ₜ b)) =
        rowBlock q 3 4 4 (a ⊗ₜ raiseOf [up₁, up₂] b) +
          rowBlock q 3 4 4 (raiseOf [up₁, up₂] a ⊗ₜ weightOf [up₁, up₂] b)) ∧
    ((∀ ν : Move 3, colourOp q ν (proton q) = 0 ∧ colourOp q ν (neutron q) = 0) ∧
      raiseOf [up₁, up₂] (proton q) = 0 ∧ raiseOf [up₁, up₂] (neutron q) = proton q ∧
        weightOf [up₁, up₂] (proton q) = (q : R) • proton q ∧
        weightOf [up₁, up₂] (neutron q) = ((q⁻¹ : Rˣ) : R) • neutron q) ∧
    (IsLeftRegular ((q : R) + ((q⁻¹ : Rˣ) : R)) → LinearIndependent R (pair q) ∧
      ∀ (B : Module.End R (QExt q 8 3)) (k : Two → Two → R), KeepsCharge k →
        (∀ t, B (pair q t) = ∑ s, k s t • pair q s) →
        ((∀ t, B (raiseAll q (pair q t)) = raiseAll q (B (pair q t))) ↔
          ∃ a b : R, ∀ s t, k s t = (if s = t then a else 0) +
            b * bond (q : R) ((q⁻¹ : Rˣ) : R) s t)) := by
  refine ⟨fun hx hy hxy hyx f₁ f₂ D hD h₁ h₃ h₄ =>
      no_additive_exchange q.mul_inv hx hy hxy hyx f₁ f₂ D hD h₁ h₃ h₄,
    ⟨merge_fixes_exchange, merge_example⟩,
    ⟨fun μ ν a => flavour_colour_commute μ ν a, raiseAll_product⟩,
    ⟨fun ν => by constructor <;> simp [proton, neutron, singlet_neutral], proton_neutron⟩,
    fun h2 => ⟨pair_independent h2, fun B k hk hB => ?_⟩⟩
  rw [← raising_leaves_two q.mul_inv h2 hk]
  have ind := pair_independent h2
  have c₁ : ∀ t, B (raiseAll q (pair q t)) =
      ∑ s, comp k (raise (q : R) ((q⁻¹ : Rˣ) : R)) s t • pair q s := fun t => by
    simp only [raiseAll_pair, map_sum, map_smul, hB, comp, sum_smul, smul_sum, smul_smul]
    rw [sum_comm]
    exact sum_congr rfl fun s _ => sum_congr rfl fun r _ => by rw [mul_comm]
  have c₂ : ∀ t, raiseAll q (B (pair q t)) =
      ∑ s, comp (raise (q : R) ((q⁻¹ : Rˣ) : R)) k s t • pair q s := fun t => by
    simp only [raiseAll_pair, map_sum, map_smul, hB, comp, sum_smul, smul_sum, smul_smul]
    rw [sum_comm]
    exact sum_congr rfl fun s _ => sum_congr rfl fun r _ => by rw [mul_comm]
  constructor
  · intro h
    funext s t
    have e : ∑ s, (comp k (raise (q : R) ((q⁻¹ : Rˣ) : R)) s t -
        comp (raise (q : R) ((q⁻¹ : Rˣ) : R)) k s t) • pair q s = 0 := by
      simp only [sub_smul, sum_sub_distrib, ← c₁, ← c₂, h, sub_self]
    exact sub_eq_zero.1 (Fintype.linearIndependent_iff.1 ind _ e s)
  · intro h t
    rw [c₁, c₂, h]

end QOU.StandardModel.BondFromColour
