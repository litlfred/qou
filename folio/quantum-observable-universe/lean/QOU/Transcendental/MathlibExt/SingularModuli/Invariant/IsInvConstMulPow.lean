import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.IsInvSub

/-!
# Invariant functions are polynomials in `j`: `IsInv.const_mul_pow`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsInv.const_mul_pow`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology ModularForm ModularGroup CongruenceSubgroup Polynomial
open scoped Real MatrixGroups Manifold

namespace MathlibExt.SingularModuli

noncomputable section

variable {f g : ℂ → ℂ}

theorem IsInv.const_mul_pow (hf : IsInv f) (c : ℂ) (n : ℕ) : IsInv fun τ => c * f τ ^ n :=
  ⟨fun τ h => ((hf.diff τ h).pow n).const_mul c, fun τ h => by rw [hf.add_one τ h],
    fun τ h => by rw [hf.inv τ h]⟩

end

end MathlibExt.SingularModuli
