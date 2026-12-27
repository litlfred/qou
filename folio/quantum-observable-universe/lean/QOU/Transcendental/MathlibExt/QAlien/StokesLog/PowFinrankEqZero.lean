import QOU.Transcendental.MathlibExt.QAlien.Functorial
import QOU.Transcendental.MathlibExt.QAlien.Tensor
import QOU.Transcendental.MathlibExt.QAlien.Meromorphic


/-!
# Stokes operators and their logarithms: `pow_finrank_eq_zero`

A step of `StokesLog`.

Archimedean step: T1 pow_finrank_eq_zero
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

/-- The rational multiples of an operator on a complex space. -/
noncomputable abbrev ratAlgebra (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] :
    Algebra ℚ (E →L[ℂ] E) := Algebra.compHom _ (algebraMap ℚ ℂ)

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

/-- The logarithm of a unipotent operator `u` on the space of `A`: the sum
`∑_j (-1)^j / (j + 1) (u - 1)^(j + 1)` over `j < dim A`. -/
noncomputable def logOp (A : QModule) (u : A.E →L[ℂ] A.E) : A.E →L[ℂ] A.E :=
  logU (Module.finrank ℂ A.E) u

end QModule

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem pow_finrank_eq_zero {X : A.E →L[ℂ] A.E} (hX : Up A.σ A.σ 1 X) :
    X ^ Module.finrank ℂ A.E = 0 := by
  obtain ⟨m, hm⟩ := hX.isNilpotent
  have hc : ∀ n : ℕ, ∀ x, (X ^ n) x = ((X : A.E →ₗ[ℂ] A.E) ^ n) x := fun n => by
    induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; rw [pow_succ, pow_succ]; exact ih (X x)
  ext x
  rw [hc]
  have h := Module.End.ker_pow_le_ker_pow_finrank (X : A.E →ₗ[ℂ] A.E) m
    (show x ∈ _ by rw [LinearMap.mem_ker, ← hc, hm]; rfl)
  exact h

end QModule

end MathlibExt.QAlien
