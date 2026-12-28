import QOU.MassTheory.Backing.HeckeMarkovTransitionEveryItem

/-!
# The stationary laws of one transition operator

Content block `prop:hecke-markov-transition`, the remark on the uniform measure. A measure is stationary
for the kernel of `K = p₊ + p₋ s` exactly if it is invariant under `s`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.HeckeMarkovTransition

open Finset Equiv

/-- Let `p + m = 1` with `m` a unit, and let `s` be an involution of a finite set. A function `π` is stationary for the
kernel of `p + m s` if and only if `π (s x) = π x` for all `x`. So the constant functions are stationary for every `s`. -/
theorem stationary_iff {R X : Type*} [CommRing R] [Fintype X] [DecidableEq X] {p m : R} (hp : p + m = 1)
    (hm : IsUnit m) (s : Perm X) (hs : s * s = 1) (π : X → R) :
    (∀ y, ∑ x, π x * kernel p m s x y = π y) ↔ ∀ x, π (s x) = π x := by
  have hss : ∀ x, s (s x) = x := fun x => by rw [← Perm.mul_apply, hs, Perm.one_apply]
  have h : ∀ y, ∑ x, π x * kernel p m s x y = p * π y + m * π (s y) := by
    intro y
    have e : ∀ x, (s x = y) ↔ (x = s y) := fun x =>
      ⟨fun h => by rw [← h, hss], fun h => by rw [h, hss]⟩
    simp only [kernel, mul_add, sum_add_distrib, mul_ite, mul_zero, e]
    simp [mul_comm]
  refine forall_congr' fun y => ?_
  rw [h]
  refine ⟨fun h1 => hm.mul_left_cancel ?_, fun h1 => ?_⟩
  · linear_combination h1 - π y * hp
  · rw [h1]; linear_combination π y * hp

end QOU.MassTheory.Backing.HeckeMarkovTransition
