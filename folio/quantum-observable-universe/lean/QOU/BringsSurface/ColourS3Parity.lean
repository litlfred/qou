/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.BringsSurface.ColourSingletNullHomology

/-!
# The colour `S₃` must contain odd permutations: the twisted `S₃` fixes a plane of `H¹(Σ₄)`

`ColourSingletNullHomology.colour_fixed_zero` proves that a class of `H¹(Σ₄; R)` fixed by a
point-stabiliser `S₃ = ⟨(2 3), (3 4)⟩` (it permutes three Bring coordinates and fixes two) is
zero. `S₅` has a second conjugacy class of subgroups isomorphic to `S₃`: the *twisted* `S₃`
inside `A₅`, e.g. `⟨(0 1 2), (0 1)(3 4)⟩`, which pairs each odd permutation of three coordinates
with the swap of the other two. On `H¹ ≅ 2·(W ⊗ sgn)` it has a two-dimensional fixed space
(the `S₃ twisted` row of `BringHarmonicTypes.fixedDim_table` has `dim [2,1,1,1]^H = 1`).

This file exhibits the fixed classes (`twisted_colour_fixed_exists`): the vector
`(2, 2, 2, -3, -3)` of `W`, placed in either copy. So the null-homology reduction of
`ColourSingletNullHomology` holds for a colour `S₃` exactly in the class that contains
transpositions: the colour slot premise becomes the statement that colour permutations act on
Bring's five coordinates through a point stabiliser (odd colour permutations are odd in `S₅`),
not through `A₅`.

Why: on `W ⊗ sgn` the twisted `S₃` acts by even permutations only, so the sign drops out and a
fixed vector is a sum-zero vector constant on the orbits `{0, 1, 2}` and `{3, 4}`; these form a
line in each copy. For the point stabiliser the odd elements act with the sign, and the
anti-invariant vectors of `S₃` on three points vanish.
-/

namespace QOU.BringsSurface.ColourS3Parity

open Equiv Equiv.Perm QOU.BringsSurface.BringH1Standard
open QOU.BringsSurface.ColourSingletNullHomology

variable {R : Type*} [CommRing R]

/-- The 3-cycle `(0 1 2)` of the twisted `S₃`. -/
def c3 : Perm (Fin 5) := swap 0 1 * swap 1 2

/-- The even involution `(0 1)(3 4)` of the twisted `S₃`. -/
def t2 : Perm (Fin 5) := swap 0 1 * swap 3 4

/-- The model vector: `(2, 2, 2, -3, -3) ∈ W` in the basis `fⱼ = eⱼ - e₄`, in copy `a`. -/
def twistedVec (a : Fin 2) : Fin 2 × Fin 4 → R :=
  fun p => if p.1 = a then ![2, 2, 2, -3] p.2 else 0

private theorem mul_unfold' (x y : R) : Mul.mul x y = x * y := rfl

/-- `(0 1 2)` fixes the model vector. -/
theorem tgt_c3_twistedVec (a : Fin 2) : tgt c3 (twistedVec (R := R) a) = twistedVec a := by
  funext p
  obtain ⟨b, k⟩ := p
  simp only [tgt_apply, sgnR, stdR, projR, inclR, permR, HMul.hMul, dotProduct,
    Fin.sum_univ_five, Fin.sum_univ_four, twistedVec]
  simp only [mul_unfold']
  by_cases hb : b = a <;> fin_cases k <;> simp [hb, c3, swap_apply_def, Perm.mul_apply]

/-- `(0 1)(3 4)` fixes the model vector. -/
theorem tgt_t2_twistedVec (a : Fin 2) : tgt t2 (twistedVec (R := R) a) = twistedVec a := by
  funext p
  obtain ⟨b, k⟩ := p
  simp only [tgt_apply, sgnR, stdR, projR, inclR, permR, HMul.hMul, dotProduct,
    Fin.sum_univ_five, Fin.sum_univ_four, twistedVec]
  simp only [mul_unfold']
  by_cases hb : b = a <;> fin_cases k <;> simp [hb, t2, swap_apply_def, Perm.mul_apply] <;> norm_num

section Lift

variable {inv30 : R} (h30 : (30 : R) * inv30 = 1)
include h30

/-- **The twisted `S₃` fixes non-zero classes.** Over a ring with `30` invertible and `1 ≠ 0`,
for each copy `a` there is a class of `H¹(Σ₄; R)` fixed by `(0 1 2)` and `(0 1)(3 4)` whose model
vector is `(2, 2, 2, -3, -3)` in copy `a`; it is non-zero. -/
theorem twisted_colour_fixed_exists [Nontrivial R] (a : Fin 2) :
    ∃ x : H1 R, h1Rep (R := R) c3 x = x ∧ h1Rep (R := R) t2 x = x ∧ x ≠ 0 ∧
      h1Equiv inv30 h30 x = twistedVec a := by
  set e := h1Equiv inv30 h30
  refine ⟨e.symm (twistedVec a), ?_, ?_, ?_, e.apply_symm_apply _⟩
  · apply e.injective
    rw [h1Equiv_equivariant, e.apply_symm_apply, tgt_c3_twistedVec]
  · apply e.injective
    rw [h1Equiv_equivariant, e.apply_symm_apply, tgt_t2_twistedVec]
  · intro hx
    have h0 : twistedVec (R := R) a = 0 := by
      rw [← e.apply_symm_apply (twistedVec a), hx, map_zero]
    have := congrFun h0 (a, 0)
    have h2 : (2 : R) = 0 := by simpa [twistedVec] using this
    have : (1 : R) = 0 := by linear_combination (15 * inv30) * h2 - h30
    exact one_ne_zero this

end Lift

end QOU.BringsSurface.ColourS3Parity
