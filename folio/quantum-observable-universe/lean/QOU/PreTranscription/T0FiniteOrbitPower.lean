import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Finset.Basic

/-!
# Stage `T0`: a group element preserving a finite set has a power fixing it pointwise

`exists_pow_fix_of_mapsTo`: if an element `g` of a group acting on a set `X` maps a finite
subset `S ⊆ X` into itself, then `g` permutes `S`, the permutation has finite order `N > 0`,
and `g ^ N` fixes every point of `S`.

This is the pure group-action step of the branch-stabiliser argument
(`QOU.MassTheory.BranchStabiliserFiniteOrder`, bean `qou-ei4q`): there `X` is the projective
line and `g` a Möbius map, but nothing about either is used here.

Stage `T0`: no ground ring, no linearity, no matrices, no `classical`, no `sorry`, no axioms.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0FiniteOrbitPower

variable {G X : Type*} [Group G] [MulAction G X]

/-- **Preserving a finite set gives a power fixing it pointwise.** If `g` maps a finite set
`S` into itself, some positive power of `g` fixes every point of `S`. -/
theorem exists_pow_fix_of_mapsTo (g : G) (S : Finset X) (hS : ∀ x ∈ S, g • x ∈ S) :
    ∃ N : ℕ, 0 < N ∧ ∀ x ∈ S, (g ^ N) • x = x := by
  let f : S → S := fun x => ⟨g • x.1, hS x.1 x.2⟩
  have hf : Function.Injective f := by
    intro x y hxy
    apply Subtype.ext
    simpa [f] using congrArg Subtype.val hxy
  let σ : Equiv.Perm S := Equiv.ofBijective f (Finite.injective_iff_bijective.mp hf)
  have hpow : ∀ n : ℕ, ∀ x : S, ((σ ^ n) x).1 = (g ^ n) • x.1 := by
    intro n
    induction n with
    | zero => intro x; simp
    | succ n ih =>
      intro x
      rw [pow_succ', Equiv.Perm.mul_apply, pow_succ', MulAction.mul_smul, ← ih]
      rfl
  refine ⟨orderOf σ, (isOfFinOrder_of_finite σ).orderOf_pos, fun x hx => ?_⟩
  have := hpow (orderOf σ) ⟨x, hx⟩
  rw [pow_orderOf_eq_one] at this
  simpa using this.symm

end QOU.PreTranscription.T0FiniteOrbitPower
