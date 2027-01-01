import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.IsForm5SlFour

/-!
# Forms for `Γ₀(5)`: `IsForm5.sl_two`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsForm5.sl_two`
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

theorem IsForm5.sl_two (hG : IsForm5 k G) {τ : ℂ} (h : 0 < τ.im) :
    sl k G (-1 / τ + 2) = τ ^ k * sl k G (τ + 2) := by
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have h2 : τ + 2 ≠ 0 := by simpa using lin_ne h one_ne_zero 2
  have h1 : 2 * τ - 1 ≠ 0 := by simpa [sub_eq_add_neg] using lin_ne h two_ne_zero (-1)
  have e1 := hG.ell (-1 / (τ + 2)) (im_neg_inv (by simpa using h))
  have e : 5 * (-1 / (τ + 2)) + 2 = (2 * τ - 1) / (τ + 2) := by field_simp; ring
  have ez : -1 / τ + 2 = (2 * τ - 1) / τ := by field_simp; ring
  rw [e, show (-2 * (-1 / (τ + 2)) - 1) / ((2 * τ - 1) / (τ + 2)) = -1 / (-1 / τ + 2) by
    rw [ez]; field_simp; ring] at e1
  rw [sl, sl, e1, ez, div_pow, div_pow]
  field_simp

end

end MathlibExt.BringSchottkyZeros
