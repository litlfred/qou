import MathlibExt.BiproductDuality
import QOU.StandardModel.StandardModelComplete

/-!
# The dual of a generation

Let `EW 0, …, EW k` and `EV 0, …, EV l` be the exterior levels of two strands, where levels that add to the degree are dual
to each other, and let `L` be a line. The state at the position `(i, j)` is `EW i ⊗ EV j ⊗ L^(i x + j y)`. The generation
`evenSum` is the sum of the states with `i + j` even, and `oddSum` is the sum of the others.

`generationPairing`: if `k + l` is odd and the charges add to zero, `k x + l y = 0`, the odd sum is a dual of the even sum.
This is the duality of axiom **S1** of `def:standard-model`, as a statement about objects, for all degrees `k` and `l` with
an odd sum.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Limits MathlibExt.ForceOfAStrand

namespace QOU.StandardModel

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- Copies of a dual are a dual of the copies. -/
@[reducible] noncomputable def copiesPairing (L L' : C) [ExactPairing L L'] : ∀ n, ExactPairing (copies L n) (copies L' n)
  | 0 => exactPairingUnit (C := C)
  | n + 1 =>
    letI := copiesPairing L L' n
    exactPairingCongrRight (X := L ⊗ copies L n) (Y' := copies L' n ⊗ L') (β_ L' (copies L' n))

/-- **Opposite powers of a line are dual.** -/
@[reducible] noncomputable def linePowerPairing (L L' : C) [ExactPairing L L'] :
    ∀ z : ℤ, ExactPairing (linePower L L' z) (linePower L L' (-z))
  | Int.ofNat 0 => exactPairingUnit (C := C)
  | Int.ofNat (n + 1) => copiesPairing L L' (n + 1)
  | Int.negSucc n =>
    letI : ExactPairing L' L := BraidedCategory.exactPairing_swap L L'
    copiesPairing L' L (n + 1)

section Generation

variable {k l : ℕ} (EW : Fin (k + 1) → C) (EV : Fin (l + 1) → C) (L L' : C) (x y : ℤ)

/-- The state at a position. -/
noncomputable def state (p : Fin (k + 1) × Fin (l + 1)) : C :=
  (EW p.1 ⊗ EV p.2) ⊗ linePower L L' (p.1.val * x + p.2.val * y)

/-- The opposite position. -/
def opposite (p : Fin (k + 1) × Fin (l + 1)) : Fin (k + 1) × Fin (l + 1) := (p.1.rev, p.2.rev)

variable {EW EV L L' x y} [∀ i, ExactPairing (EW i) (EW i.rev)] [∀ j, ExactPairing (EV j) (EV j.rev)] [ExactPairing L L']

/-- **Opposite positions hold dual states**, if the charges add to zero. -/
@[reducible] noncomputable def statePairing (h : k * x + l * y = 0) (p : Fin (k + 1) × Fin (l + 1)) :
    ExactPairing (state EW EV L L' x y p) (state EW EV L L' x y (opposite p)) :=
  letI := linePowerPairing L L' (p.1.val * x + p.2.val * y)
  have e : -((p.1.val : ℤ) * x + p.2.val * y) = ((opposite p).1.val : ℤ) * x + (opposite p).2.val * y := by
    have h1 : ((p.1.rev.val : ℕ) : ℤ) = k - p.1.val := by rw [Fin.val_rev]; omega
    have h2 : ((p.2.rev.val : ℕ) : ℤ) = l - p.2.val := by rw [Fin.val_rev]; omega
    change _ = ((p.1.rev.val : ℕ) : ℤ) * x + ((p.2.rev.val : ℕ) : ℤ) * y
    rw [h1, h2]; linear_combination -h
  letI : ExactPairing (state EW EV L L' x y p)
      (linePower L L' (-(p.1.val * x + p.2.val * y)) ⊗ (EV p.2.rev ⊗ EW p.1.rev)) :=
    inferInstanceAs (ExactPairing ((EW p.1 ⊗ EV p.2) ⊗ linePower L L' (p.1.val * x + p.2.val * y)) _)
  exactPairingCongrRight (Y' := linePower L L' (-(p.1.val * x + p.2.val * y)) ⊗ (EV p.2.rev ⊗ EW p.1.rev))
    (β_ _ _ ≪≫ whiskerRightIso (eqToIso (by rw [e])) _ ≪≫ whiskerLeftIso _ (β_ (EW p.1.rev) (EV p.2.rev)))

theorem opposite_even (hkl : Odd (k + l)) (p : Fin (k + 1) × Fin (l + 1)) :
    ¬ Even ((opposite p).1.val + (opposite p).2.val) ↔ Even (p.1.val + p.2.val) := by
  have h1 : (opposite p).1.val = k - p.1.val := by rw [opposite, Fin.val_rev]; omega
  have h2 : (opposite p).2.val = l - p.2.val := by rw [opposite, Fin.val_rev]; omega
  have := p.1.isLt
  have := p.2.isLt
  rw [h1, h2, Nat.even_iff, Nat.even_iff]
  have := Nat.odd_iff.1 hkl
  omega

/-- The even positions and the odd positions are opposite. -/
def oppositeEquiv (hkl : Odd (k + l)) : {p : Fin (k + 1) × Fin (l + 1) // Even (p.1.val + p.2.val)} ≃
    {p : Fin (k + 1) × Fin (l + 1) // ¬ Even (p.1.val + p.2.val)} where
  toFun p := ⟨opposite p.1, (opposite_even hkl p.1).2 p.2⟩
  invFun p := ⟨opposite p.1, (opposite_even hkl _).1 (by
    have : opposite (opposite p.1) = p.1 := Prod.ext (Fin.rev_rev _) (Fin.rev_rev _)
    rw [this]; exact p.2)⟩
  left_inv p := Subtype.ext (Prod.ext (Fin.rev_rev _) (Fin.rev_rev _))
  right_inv p := Subtype.ext (Prod.ext (Fin.rev_rev _) (Fin.rev_rev _))

variable [Preadditive C] [HasFiniteBiproducts C]

variable (EW EV L L' x y) in
/-- **The generation**: the sum of the states at even positions. -/
noncomputable def evenSum : C :=
  ⨁ fun p : {p : Fin (k + 1) × Fin (l + 1) // Even (p.1.val + p.2.val)} => state EW EV L L' x y p.1

variable (EW EV L L' x y) in
/-- The sum of the states at odd positions. -/
noncomputable def oddSum : C :=
  ⨁ fun p : {p : Fin (k + 1) × Fin (l + 1) // ¬ Even (p.1.val + p.2.val)} => state EW EV L L' x y p.1

/-- **The odd sum is a dual of the generation**, if `k + l` is odd and the charges add to zero. -/
@[reducible] noncomputable def generationPairing [MonoidalPreadditive C] (hkl : Odd (k + l)) (h : k * x + l * y = 0) :
    ExactPairing (evenSum EW EV L L' x y) (oddSum EW EV L L' x y) :=
  letI := fun p : {p : Fin (k + 1) × Fin (l + 1) // Even (p.1.val + p.2.val)} =>
    statePairing (EW := EW) (EV := EV) (L := L) (L' := L') h p.1
  letI : ExactPairing (evenSum EW EV L L' x y)
      (⨁ fun p : {p : Fin (k + 1) × Fin (l + 1) // Even (p.1.val + p.2.val)} => state EW EV L L' x y (opposite p.1)) :=
    MathlibExt.biproductExactPairing (fun p : {p : Fin (k + 1) × Fin (l + 1) // Even (p.1.val + p.2.val)} =>
    state EW EV L L' x y p.1) fun p => state EW EV L L' x y (opposite p.1)
  exactPairingCongrRight (Y' := ⨁ fun p : {p : Fin (k + 1) × Fin (l + 1) // Even (p.1.val + p.2.val)} =>
    state EW EV L L' x y (opposite p.1)) (biproduct.whiskerEquiv (oppositeEquiv hkl) fun _ => Iso.refl _).symm

end Generation

end QOU.StandardModel
