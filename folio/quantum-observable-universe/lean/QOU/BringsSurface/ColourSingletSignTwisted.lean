/-
# The colour `S₃` fixes nothing on `H¹(Σ₄)`, but sign-twisted classes survive

Companion to `ColourSingletNullHomology` (PR #13467, merged; see also `TwistedColourFixedClasses`, which twists by the weak swap rather than the sign character, bean `qou-x4qm`), thread S3 of the Standard
Model gap register. That file proves: a class of `H¹(Σ₄; R)` fixed by the colour `S₃`
(permutations of the coordinates `{2,3,4}`) is zero.

**What this file adds.** "Colour singlet" must be read as *trivial character*. A class `x` with
`σ x = sgn(σ) x` for the colour `S₃` is a different condition, and it has non-zero solutions:
`h1Rep σ x = sgnR σ • x` for `σ = (2 3), (3 4)` holds for a class `x ≠ 0`
(`signTwisted_colour_exists`). Geometrically, an oriented curve that an odd colour permutation
sends to itself with reversed orientation is not covered by the null-homology reduction.
So the premise of `EvenLadderEssentialCurves` rests on two conditional items, not one: the slot
assignment `5̄ = 3̄ ⊕ 2`, and orientation-preserving colour invariance of each lepton component.

Tier: representation theory, no measured value, no change to any statement of #13467.
-/
import QOU.BringsSurface.ColourSingletNullHomology

namespace QOU.BringsSurface.ColourSingletSignTwisted

open Equiv Equiv.Perm QOU.BringsSurface.BringH1Standard

variable {R : Type*} [CommRing R]

/-- The test vector `f₀ − f₁` (that is `e₀ − e₁` in `R⁵`). -/
def w01 : Fin 4 → R := ![1, -1, 0, 0]

/-- The vector with first row `w01` and second row `0`. -/
def v01 : Fin 2 × Fin 4 → R := fun p => if p.1 = 0 then w01 p.2 else 0

theorem v01_ne_zero [Nontrivial R] : (v01 : Fin 2 × Fin 4 → R) ≠ 0 := by
  intro h
  have := congrFun h (0, 0)
  simp [v01, w01] at this

/-- Product unfolding used to read off the action of `tgt σ` coordinatewise. -/
private theorem mul_unfold (x y : R) : Mul.mul x y = x * y := rfl

/-! ## `v01` under the target action `tgt σ = sgn σ • (1 ⊗ std σ)`

`tgt σ` is an `R`-linear endomorphism of `Fin 2 × Fin 4 → R`; the two statements below are
read one coordinate at a time through `tgt_apply`, as in `ColourSingletNullHomology`. -/

/-- `(2 3)` acts on `v01` by its sign. -/
theorem tgt_swap23_v01 :
    tgt (swap 2 3) (v01 : Fin 2 × Fin 4 → R) = sgnR (R := R) (swap 2 3) • v01 := by
  funext p
  obtain ⟨a, k⟩ := p
  simp only [tgt_apply, Pi.smul_apply, smul_eq_mul, sgnR, stdR, projR, inclR, permR,
    HMul.hMul, dotProduct, Fin.sum_univ_five, Fin.sum_univ_four]
  simp only [mul_unfold]
  fin_cases a <;> fin_cases k <;> simp [v01, w01, swap_apply_def]

/-- `(3 4)` acts on `v01` by its sign. -/
theorem tgt_swap34_v01 :
    tgt (swap 3 4) (v01 : Fin 2 × Fin 4 → R) = sgnR (R := R) (swap 3 4) • v01 := by
  funext p
  obtain ⟨a, k⟩ := p
  simp only [tgt_apply, Pi.smul_apply, smul_eq_mul, sgnR, stdR, projR, inclR, permR,
    HMul.hMul, dotProduct, Fin.sum_univ_five, Fin.sum_univ_four]
  simp only [mul_unfold]
  fin_cases a <;> fin_cases k <;> simp [v01, w01, swap_apply_def]

section Lift

variable {inv30 : R} (h30 : (30 : R) * inv30 = 1)
include h30

/-- **Sign-twisted colour classes exist.** There is a non-zero `x ∈ H¹(Σ₄; R)` (any non-trivial
ring with `30` a unit) with `σ x = sgn(σ) x` for the two generators `(2 3)`, `(3 4)` of the colour
`S₃`. Contrast `ColourSingletNullHomology.colour_fixed_zero`: with the trivial character the
only such class is `0`. -/
theorem signTwisted_colour_exists [Nontrivial R] :
    ∃ x : H1 R, x ≠ 0 ∧ h1Rep (R := R) (swap 2 3) x = sgnR (R := R) (swap 2 3) • x ∧
      h1Rep (R := R) (swap 3 4) x = sgnR (R := R) (swap 3 4) • x := by
  refine ⟨(h1Equiv inv30 h30).symm v01, ?_, ?_, ?_⟩
  · intro h
    exact v01_ne_zero (by simpa using congrArg (h1Equiv inv30 h30) h)
  · apply (h1Equiv inv30 h30).injective
    rw [h1Equiv_equivariant, map_smul, LinearEquiv.apply_symm_apply,
      tgt_swap23_v01]
  · apply (h1Equiv inv30 h30).injective
    rw [h1Equiv_equivariant, map_smul, LinearEquiv.apply_symm_apply,
      tgt_swap34_v01]

end Lift

end QOU.BringsSurface.ColourSingletSignTwisted
