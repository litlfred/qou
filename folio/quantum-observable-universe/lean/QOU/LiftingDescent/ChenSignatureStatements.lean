/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.LiftingDescent.ChenMultiplicativeIntegralBridge

/-!
# Shuffle group-like functions and the Chen product: the full statement

`chen_signature_group_like` states every item of the page of the same name.
-/

set_option autoImplicit false

namespace QOU.Torsion.ChenMultiplicativeIntegralBridge

/-- There are `(|u|+|v|)` choose `|u|` shuffles of `u` and `v`, counted with multiplicity. -/
theorem length_shuffles {α : Type*} (u v : List α) :
    (shuffles u v).length = (u.length + v.length).choose u.length := by
  have hw : ∀ w : List α, wordProd (fun _ => (1 : ℤ)) w = 1 := fun w => by
    induction w with
    | nil => rfl
    | cons a w ih => simp [wordProd, ih]
  have hw' : wordProd (fun _ : α => (1 : ℤ)) = fun _ => 1 := funext hw
  have h := shuffleEval_wordProd (fun _ : α => (1 : ℤ)) u v
  simp only [shuffleEval, hw', List.map_const', List.sum_replicate, nsmul_eq_mul, mul_one] at h
  exact_mod_cast h

/-- **The Chen product and the shuffles.** (0) The number of shuffles. (1) Deconcatenation and
shuffle are compatible. (2) The word monomials. (3) The Chen product of shuffle group-like functions
is shuffle group-like. (4) Over a `ℚ`-algebra the signature `P_x(w)/|w|!` of a segment is shuffle
group-like, and so is the signature of every piecewise linear path. -/
theorem chen_signature_group_like {α R : Type*} [CommRing R] :
    (∀ u v : List α, (shuffles u v).length = (u.length + v.length).choose u.length) ∧
    (∀ (F G : List α → R) (u v : List α), shuffleEval (chenSigMul F G) u v =
      ∑ i ∈ Finset.range (u.length + 1), ∑ j ∈ Finset.range (v.length + 1),
        shuffleEval F (u.take i) (v.take j) * shuffleEval G (u.drop i) (v.drop j)) ∧
    (∀ (x : α → R) (u v : List α), shuffleEval (wordProd x) u v =
      ((u.length + v.length).choose u.length : R) * wordProd x u * wordProd x v) ∧
    (∀ S T : List α → R, IsShuffleGroupLike S → IsShuffleGroupLike T →
      IsShuffleGroupLike (chenSigMul S T)) ∧
    ∀ [Algebra ℚ R],
      (∀ (x : α → R) (w : List α), segmentSig x w * (w.length.factorial : R) = wordProd x w) ∧
      (∀ x : α → R, IsShuffleGroupLike (segmentSig x)) ∧
      ∀ xs : List (α → R), IsShuffleGroupLike (piecewiseLinearSig xs) :=
  ⟨length_shuffles, shuffleEval_chenSigMul, shuffleEval_wordProd, fun _ _ h₂ h₁ => h₂.chenSigMul h₁,
    fun x w => by rw [segmentSig, mul_assoc, Ring.inverse_mul_cancel _ (isUnit_factorial_cast _), mul_one],
    isShuffleGroupLike_segmentSig, isShuffleGroupLike_piecewiseLinear⟩

end QOU.Torsion.ChenMultiplicativeIntegralBridge
