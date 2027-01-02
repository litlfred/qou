import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.IsForm5SlOne

/-!
# Forms for `Γ₀(5)`: `IsForm5.sl_four`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsForm5.sl_four`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.BringSchottkyZeros MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {G : ℂ → ℂ}

theorem IsForm5.sl_four (hG : IsForm5 k G) (hk : Even k) {τ : ℂ} (h : 0 < τ.im) :
    sl k G (-1 / τ + 4) = τ ^ k * sl k G (τ + 1) := by
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have h1 := hG.sl_one (im_neg_inv h)
  rw [show -1 / (-1 / τ) = τ by field_simp] at h1
  rw [h1, ← mul_assoc, ← mul_pow, show τ * (-1 / τ) = -1 by field_simp, hk.neg_one_pow, one_mul]

end

end MathlibExt.BringSchottkyZeros
