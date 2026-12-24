import Mathlib.NumberTheory.DirichletCharacter.GaussSum
import Mathlib.Analysis.Fourier.ZMod

/-!
# Gauss sums of primitive characters

The Gauss sum of a primitive Dirichlet character of any level against the standard additive
character is nonzero: otherwise the finite Fourier transform of the character would vanish.
-/

set_option autoImplicit false
open Finset

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

/-- The standard additive character is `1` only at `0`. -/
theorem std_ne_one {j : ZMod f} (hj : j ≠ 0) : ZMod.stdAddChar j ≠ (1 : ℂ) := fun h => hj
  (ZMod.injective_stdAddChar (by rw [h, AddChar.map_zero_eq_one]))

/-- The Gauss sum of a primitive character is nonzero. -/
theorem gaussSum_ne_zero : ψ.IsPrimitive → gaussSum ψ ZMod.stdAddChar ≠ 0 := fun hψ h => by
  have h1 : ZMod.dft (fun j => ψ j) = 0 := by
    ext k
    have h2 := gaussSum_mulShift_of_isPrimitive (e := ZMod.stdAddChar) hψ (-k)
    rw [h, mul_zero, gaussSum] at h2
    rw [ZMod.dft_apply, Pi.zero_apply, ← h2]
    refine sum_congr rfl fun j _ => ?_
    rw [AddChar.mulShift_apply, smul_eq_mul, mul_comm, neg_mul, mul_comm k j]
  have h3 := congrFun (ZMod.dft.map_eq_zero_iff.mp h1) 1
  simp at h3

end OddDistribution
