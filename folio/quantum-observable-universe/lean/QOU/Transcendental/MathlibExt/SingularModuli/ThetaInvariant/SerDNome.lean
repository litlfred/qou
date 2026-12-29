import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.ParOne

/-!
# The modular invariant in theta nullvalues: `serD_nome`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `serD_nome`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem serD_nome {τ : ℂ} (h : 0 < τ.im) :
    (th2 τ * th3 τ * th4 τ) ^ 8 = 256 * nome τ ^ 2 * serD (nome τ) := by
  have e : cexp (π * I * τ / 4) ^ 8 = nome τ ^ 2 := by
    rw [nome, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  rw [th2_eq h, th3_eq h, th4_eq h, serD, ← e]; ring

end

end MathlibExt.SingularModuli
