import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.SerJZero

/-!
# The modular invariant in theta nullvalues: `jInv_eq`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `jInv_eq`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem jInv_eq {τ : ℂ} (h : 0 < τ.im) : jInv τ * par 1 τ ^ 2 = serJ (par 1 τ) := by
  have e : cexp (π * I * τ / 4) ^ 8 = nome τ ^ 2 := by
    rw [nome, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  have ho : ∀ x : ℂ, (1 + 2 * x) ^ 8 = 1 + 2 * oct x := fun x => by rw [oct]; ring
  have hW : th2 τ ^ 8 + th3 τ ^ 8 + th4 τ ^ 8 = 2 * serW (nome τ) := by
    rw [th3_eq h, th4_eq h, th2_eq h, ser3, ser3, ho, ho, mul_pow, mul_pow, e, serW]; ring
  have hD := serD_ne (norm_nome_lt h)
  have hn := nome_ne τ
  rw [par_one, jInv, hW, serD_nome h, serJ]
  field_simp; ring

end

end MathlibExt.SingularModuli
