/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fintype.Sum
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Algebra.BigOperators.Group.List.Basic

set_option autoImplicit false

/-!
# Closed curves on the closed orientable surface `Σ_g`, combinatorially, and their algebraic
intersection form

## The model

`Σ_g` is the `4g`-gon with sides `a₁ b₁ a₁⁻¹ b₁⁻¹ ⋯ a_g b_g a_g⁻¹ b_g⁻¹` glued in pairs. The
`2g` glued sides are the **cut curves** `a_i`, `b_i` (`Cut g = Fin g ⊕ Fin g`, `inl i = a_i`,
`inr i = b_i`); cutting `Σ_g` along all of them leaves an open disk.

A closed curve transverse to the cut system is recorded by the cyclic sequence of its crossings
with the cut curves (`Crossing g`: which cut, and in which direction). Between consecutive
crossings the curve runs through the disk, so up to homotopy the crossing word determines the
curve. This is the combinatorial **curve word** (`CurveWord g = List (Crossing g)`).

To speak of **simple** curves one also needs where along each cut curve the crossings sit. A
`NormalCurve` is a curve word together with a height for each crossing (distinct heights). Each
crossing of the cut `x` at height `h` leaves the polygon through one copy of the side `x` and
re-enters through the other at the same height; the arcs inside the polygon are chords between
boundary points, and the curve is simple (`IsSimpleWith`) exactly when no two chords interleave
on the boundary circle.

## What is proved

* `homClass` (signed crossing counts, a vector in `ℤ^{2g}`) is additive under concatenation,
  invariant under cyclic rotation and under cancelling a crossing against its inverse.
* `omega` is the standard algebraic intersection form on `ℤ^{2g}` as a bilinear form; it is
  antisymmetric (`omega_antisymm`) and alternating (`omega_self`), with `a_i · b_j = δ_ij`,
  `a_i · a_j = b_i · b_j = 0` on the dual basis.
* `curveInt c d = omega (homClass c) (homClass d)` is additive in each curve word
  (`curveInt_append_left/right`), antisymmetric (`curveInt_antisymm`), zero on a single curve
  (`curveInt_self`), and invariant under rotation and cancellation of either argument.
* The Gram matrix `omegaMatrix` satisfies `Jᵀ = -J` and `J * J = -1`, so `det J = ±1`
  (`omegaMatrix_det`). This is the hypothesis `det (V - Vᵀ) = ±1` of
  `QOU.MathlibExt.Surface.seifert_genus_bound_algebraic`: a Seifert matrix `V` of a surface with
  symplectic basis has `V - Vᵀ = ±J`.
* A sanity check on the simplicity predicate: the word crossing `b₁` twice in the same
  direction (homology class twice a primitive class) is not simple for either height order
  (`not_simple_double_b`), and a single crossing is simple (`simple_single`).

## What is not here

That the crossing word computes the homology class (i.e. that `homClass` is the composite
`π₁ → H₁(Σ_g; ℤ)` in the cut-system basis), that `curveInt` equals the geometric signed
intersection count of two transverse curves, and that a simple curve has zero or primitive
class. Those are the topological half of L6.

## Sign convention

A crossing of `b_i` in the positive direction contributes `+1` to the `b_i` coordinate; a curve
parallel to `a_i` crosses `b_i` once and no other cut, so its class is the basis vector at
`inr i`. With `omega x y = ∑ᵢ (x (inr i) * y (inl i) - x (inl i) * y (inr i))` this gives
`a_i · b_i = omega (e (inr i)) (e (inl i)) = 1`.
-/

namespace QOU.MathlibExt.Surface

open Finset

/-- The cut curves of `Σ_g`: `inl i = a_i`, `inr i = b_i`. -/
abbrev Cut (g : ℕ) := Fin g ⊕ Fin g

/-- One crossing of a closed curve with a cut curve. `pos = true` is the positive direction. -/
structure Crossing (g : ℕ) where
  cut : Cut g
  pos : Bool
  deriving DecidableEq

namespace Crossing

variable {g : ℕ}

/-- The same crossing traversed backwards. -/
def inv (k : Crossing g) : Crossing g := ⟨k.cut, !k.pos⟩

@[simp] theorem inv_cut (k : Crossing g) : k.inv.cut = k.cut := rfl
@[simp] theorem inv_pos (k : Crossing g) : k.inv.pos = !k.pos := rfl
@[simp] theorem inv_inv (k : Crossing g) : k.inv.inv = k := by cases k; simp [inv]

/-- The contribution `±1` of the crossing to the coordinate of cut `x`. -/
def weight (k : Crossing g) (x : Cut g) : ℤ :=
  if k.cut = x then (if k.pos then 1 else -1) else 0

theorem weight_inv (k : Crossing g) (x : Cut g) : k.inv.weight x = -k.weight x := by
  rcases k with ⟨c, p⟩
  cases p <;> by_cases h : c = x <;> simp [weight, inv, h]

end Crossing

/-- A closed curve transverse to the cut system, as its cyclic word of crossings. -/
abbrev CurveWord (g : ℕ) := List (Crossing g)

variable {g : ℕ}

/-! ### The homology class: signed crossing counts -/

/-- The homology class of a curve word, in coordinates indexed by the cut curves. -/
def homClass (c : CurveWord g) : Cut g → ℤ := fun x => (c.map fun k => k.weight x).sum

@[simp] theorem homClass_nil : homClass ([] : CurveWord g) = 0 := by
  funext x; simp [homClass]

theorem homClass_cons (k : Crossing g) (c : CurveWord g) :
    homClass (k :: c) = (fun x => k.weight x) + homClass c := by
  funext x; simp [homClass]

theorem homClass_append (c d : CurveWord g) : homClass (c ++ d) = homClass c + homClass d := by
  funext x; simp [homClass]

theorem homClass_rotate (c : CurveWord g) (n : ℕ) : homClass (c.rotate n) = homClass c := by
  funext x
  simp only [homClass]
  exact ((List.rotate_perm c n).map _).sum_eq

/-- Cancelling a crossing against its inverse does not change the class. -/
theorem homClass_cancel (c₁ c₂ : CurveWord g) (k : Crossing g) :
    homClass (c₁ ++ k :: k.inv :: c₂) = homClass (c₁ ++ c₂) := by
  rw [homClass_append, homClass_append, homClass_cons, homClass_cons]
  funext x
  simp [Crossing.weight_inv]

/-! ### The algebraic intersection form on `ℤ^{2g}` -/

/-- The standard symplectic form: `omega x y = ∑ᵢ (x bᵢ · y aᵢ - x aᵢ · y bᵢ)`. -/
def omega : LinearMap.BilinForm ℤ (Cut g → ℤ) :=
  LinearMap.mk₂ ℤ (fun x y => ∑ i : Fin g, (x (.inr i) * y (.inl i) - x (.inl i) * y (.inr i)))
    (fun x x' y => by simp only [Pi.add_apply, ← sum_add_distrib]; congr 1; ext i; ring)
    (fun c x y => by simp only [Pi.smul_apply, smul_eq_mul, mul_sum]; congr 1; ext i; ring)
    (fun x y y' => by simp only [Pi.add_apply, ← sum_add_distrib]; congr 1; ext i; ring)
    (fun c x y => by simp only [Pi.smul_apply, smul_eq_mul, mul_sum]; congr 1; ext i; ring)

theorem omega_apply (x y : Cut g → ℤ) :
    omega x y = ∑ i : Fin g, (x (.inr i) * y (.inl i) - x (.inl i) * y (.inr i)) := rfl

theorem omega_antisymm (x y : Cut g → ℤ) : omega x y = -omega y x := by
  simp only [omega_apply, ← sum_neg_distrib]; congr 1; ext i; ring

theorem omega_self (x : Cut g → ℤ) : omega x x = 0 := by
  simp only [omega_apply]; apply sum_eq_zero; intro i _; ring

/-- The basis vector at a cut curve. -/
def basisVec (x : Cut g) : Cut g → ℤ := Pi.single x 1

/-- `a_i · b_j = δ_ij`, where the class of a curve parallel to `a_i` is `basisVec (inr i)`
and that of a curve parallel to `b_j` is `basisVec (inl j)`. -/
theorem omega_basis_ab (i j : Fin g) :
    omega (basisVec (.inr i)) (basisVec (.inl j)) = if i = j then 1 else 0 := by
  simp only [omega_apply, basisVec]
  split_ifs with h
  · subst h; simp [Pi.single_apply]
  · simp [Pi.single_apply, Ne.symm h]

theorem omega_basis_aa (i j : Fin g) :
    omega (basisVec (.inr i)) (basisVec (.inr j)) = 0 := by
  simp [omega_apply, basisVec, Pi.single_apply]

theorem omega_basis_bb (i j : Fin g) :
    omega (basisVec (.inl i)) (basisVec (.inl j)) = 0 := by
  simp [omega_apply, basisVec, Pi.single_apply]

/-! ### The Gram matrix `J` -/

/-- The Gram matrix of `omega` in the basis `basisVec`. -/
def omegaMatrix : Matrix (Cut g) (Cut g) ℤ := fun x y => omega (basisVec x) (basisVec y)

theorem omegaMatrix_apply (x y : Cut g) :
    omegaMatrix x y =
      match x, y with
      | .inr i, .inl j => if i = j then 1 else 0
      | .inl i, .inr j => if i = j then -1 else 0
      | _, _ => 0 := by
  rcases x with i | i <;> rcases y with j | j <;>
    simp [omegaMatrix, omega_apply, basisVec, Pi.single_apply, eq_comm, apply_ite Neg.neg]

theorem omegaMatrix_transpose :
    Matrix.transpose (omegaMatrix : Matrix (Cut g) (Cut g) ℤ) = -omegaMatrix := by
  ext x y
  simp only [Matrix.transpose_apply, Matrix.neg_apply, omegaMatrix]
  exact omega_antisymm _ _

theorem omegaMatrix_mul_self :
    (omegaMatrix : Matrix (Cut g) (Cut g) ℤ) * omegaMatrix = -1 := by
  ext x y
  rw [Matrix.mul_apply, Fintype.sum_sum_type]
  rcases x with i | i <;> rcases y with j | j <;>
    simp [omegaMatrix_apply, Matrix.one_apply, eq_comm, apply_ite Neg.neg]

theorem omegaMatrix_det :
    (omegaMatrix : Matrix (Cut g) (Cut g) ℤ).det = 1 ∨
      (omegaMatrix : Matrix (Cut g) (Cut g) ℤ).det = -1 := by
  have h := congrArg Matrix.det (omegaMatrix_mul_self (g := g))
  rw [Matrix.det_mul, Matrix.det_neg, Matrix.det_one, mul_one, Fintype.card_sum,
    ← two_mul, pow_mul] at h
  norm_num at h
  exact Int.eq_one_or_neg_one_of_mul_eq_one h

/-! ### The algebraic intersection number of two curve words -/

/-- Algebraic intersection number of two closed curves, through their homology classes. -/
def curveInt (c d : CurveWord g) : ℤ := omega (homClass c) (homClass d)

theorem curveInt_append_left (c c' d : CurveWord g) :
    curveInt (c ++ c') d = curveInt c d + curveInt c' d := by
  simp [curveInt, homClass_append]

theorem curveInt_append_right (c d d' : CurveWord g) :
    curveInt c (d ++ d') = curveInt c d + curveInt c d' := by
  simp [curveInt, homClass_append]

theorem curveInt_antisymm (c d : CurveWord g) : curveInt c d = -curveInt d c :=
  omega_antisymm _ _

theorem curveInt_self (c : CurveWord g) : curveInt c c = 0 := omega_self _

theorem curveInt_rotate_left (c d : CurveWord g) (n : ℕ) :
    curveInt (c.rotate n) d = curveInt c d := by simp [curveInt, homClass_rotate]

theorem curveInt_rotate_right (c d : CurveWord g) (n : ℕ) :
    curveInt c (d.rotate n) = curveInt c d := by simp [curveInt, homClass_rotate]

theorem curveInt_cancel_left (c₁ c₂ d : CurveWord g) (k : Crossing g) :
    curveInt (c₁ ++ k :: k.inv :: c₂) d = curveInt (c₁ ++ c₂) d := by
  simp only [curveInt, homClass_cancel]

theorem curveInt_cancel_right (c d₁ d₂ : CurveWord g) (k : Crossing g) :
    curveInt c (d₁ ++ k :: k.inv :: d₂) = curveInt c (d₁ ++ d₂) := by
  simp only [curveInt, homClass_cancel]

/-- The curve parallel to `a_i` meets the curve parallel to `b_i` once, positively. -/
theorem curveInt_a_b (i : Fin g) :
    curveInt [⟨.inr i, true⟩] [⟨.inl i, true⟩] = 1 := by
  have ha : homClass [(⟨.inr i, true⟩ : Crossing g)] = basisVec (.inr i) := by
    funext x
    simp only [homClass, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
      Crossing.weight, basisVec, Pi.single_apply]
    split_ifs <;> simp_all
  have hb : homClass [(⟨.inl i, true⟩ : Crossing g)] = basisVec (.inl i) := by
    funext x
    simp only [homClass, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
      Crossing.weight, basisVec, Pi.single_apply]
    split_ifs <;> simp_all
  rw [curveInt, ha, hb, omega_basis_ab, if_pos rfl]

/-! ### Simple curves: chords in the `4g`-gon -/

/-- The two copies of the cut `x` on the boundary of the `4g`-gon
`a₁ b₁ a₁⁻¹ b₁⁻¹ ⋯`: the forward copy (`true`) and the backward copy (`false`). -/
def sideIndex : Cut g → Bool → ℕ
  | .inl i, true => 4 * i
  | .inr i, true => 4 * i + 1
  | .inl i, false => 4 * i + 2
  | .inr i, false => 4 * i + 3

/-- Position on the boundary circle of the point at height `h < L` on copy `fwd` of cut `x`.
The backward copy is traversed in the opposite direction, as the gluing `x … x⁻¹` requires. -/
def boundaryKey (L : ℕ) (x : Cut g) (fwd : Bool) (h : ℕ) : ℕ :=
  sideIndex x fwd * (L + 1) + if fwd then h else L - h

/-- Two chords `{p, q}` and `{r, s}` of a circle (positions on a line cut open at one point)
cross when exactly one of `r, s` lies strictly between `p` and `q`. -/
def chordsCross (p q r s : ℕ) : Bool :=
  (decide (min p q < r ∧ r < max p q)) != (decide (min p q < s ∧ s < max p q))

variable (w : CurveWord g) (ht : Fin w.length → Fin w.length)

/-- Crossing `k` leaves the polygon through the forward copy of its cut if it is positive. -/
def exitKey (k : Fin w.length) : ℕ :=
  boundaryKey w.length (w.get k).cut (w.get k).pos (ht k)

/-- … and re-enters through the other copy at the same height. -/
def entryKey (k : Fin w.length) : ℕ :=
  boundaryKey w.length (w.get k).cut (!(w.get k).pos) (ht k)

/-- The arc inside the polygon after crossing `k` runs from its entry point to the exit point
of the next crossing. -/
def chord (k : Fin w.length) : ℕ × ℕ := (entryKey w ht k, exitKey w ht (finRotate _ k))

/-- A curve word with crossing heights `ht` is simple when no two of its chords cross. -/
def IsSimpleWith : Prop :=
  ∀ k l : Fin w.length, k ≠ l →
    chordsCross (chord w ht k).1 (chord w ht k).2 (chord w ht l).1 (chord w ht l).2 = false

instance [DecidableEq (Cut g)] : Decidable (IsSimpleWith w ht) := by
  unfold IsSimpleWith; infer_instance

/-- A closed curve in normal position: a curve word with distinct crossing heights. -/
structure NormalCurve (g : ℕ) where
  word : CurveWord g
  height : Fin word.length → Fin word.length
  height_injective : Function.Injective height

/-- A simple closed curve on `Σ_g`, combinatorially. -/
def NormalCurve.IsSimple (c : NormalCurve g) : Prop := IsSimpleWith c.word c.height

/-- A single crossing has a single chord, so it is simple. -/
theorem simple_single (k : Crossing g) (ht : Fin 1 → Fin 1) :
    IsSimpleWith [k] ht := by
  intro a b hab
  have ha := a.isLt
  have hb := b.isLt
  simp only [List.length_singleton] at ha hb
  exact absurd (Fin.ext (by omega)) hab

/-- Crossing `b₁` twice in the same direction is never simple, whatever the heights: the two
chords interleave. Its class is twice the primitive class of `a₁`. -/
theorem not_simple_double_b :
    ∀ ht : Fin 2 → Fin 2, Function.Injective ht →
      ¬ IsSimpleWith ([⟨.inr 0, true⟩, ⟨.inr 0, true⟩] : CurveWord 1) ht := by
  unfold IsSimpleWith chord entryKey exitKey boundaryKey sideIndex chordsCross
  decide

end QOU.MathlibExt.Surface
