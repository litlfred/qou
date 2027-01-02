import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.IsInvConstMulPow

/-!
# Invariant functions are polynomials in `j`: `IsInv.smul`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsInv.smul`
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

theorem IsInv.smul (hf : IsInv f) (γ : SL(2, ℤ)) :
    ∀ τ : ℍ, f ((γ • τ : ℍ) : ℂ) = f (τ : ℂ) := by
  have hγ : γ ∈ Subgroup.closure ({S, T} : Set SL(2, ℤ)) := by
    rw [SpecialLinearGroup.SL2Z_generators]; trivial
  induction hγ using Subgroup.closure_induction with
  | mem x hx =>
    intro τ
    rcases hx with rfl | rfl
    · rw [UpperHalfPlane.modular_S_smul]
      rw [← hf.inv τ τ.2]
      congr 1
      simp only [UpperHalfPlane.coe_mk, neg_div, one_div, inv_neg]
    · rw [UpperHalfPlane.modular_T_smul]
      rw [← hf.add_one τ τ.2]
      congr 1
      simp [add_comm]
  | one => intro τ; rw [one_smul]
  | mul x y _ _ hx hy => intro τ; rw [mul_smul, hx, hy]
  | inv x _ hx => intro τ; rw [← hx (x⁻¹ • τ), smul_inv_smul]

end

end MathlibExt.SingularModuli
