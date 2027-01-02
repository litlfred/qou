import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.IsInvConst

/-!
# Invariant functions are polynomials in `j`: `norm_par`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `norm_par`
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

/-- The local parameter `exp (π i τ / n)`. -/
def par (n : ℕ) (τ : ℂ) : ℂ := cexp (π * I * τ / n)

theorem norm_par (n : ℕ) (τ : ℂ) : ‖par n τ‖ = Real.exp (-(π * τ.im / n)) := by
  rw [par, Complex.norm_exp]
  congr 1
  rw [show (π * I * τ / n : ℂ) = ((π / n : ℝ) : ℂ) * (I * τ) by push_cast; ring, re_ofReal_mul]
  simp; ring

end

end MathlibExt.SingularModuli
