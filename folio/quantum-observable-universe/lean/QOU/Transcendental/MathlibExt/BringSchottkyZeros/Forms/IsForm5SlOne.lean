import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.IsForm5SlAddFive

/-!
# Forms for `Γ₀(5)`: `IsForm5.sl_one`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsForm5.sl_one`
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

theorem IsForm5.sl_one (hG : IsForm5 k G) {τ : ℂ} (h : 0 < τ.im) :
    sl k G (-1 / τ + 1) = τ ^ k * sl k G (τ + 4) := by
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have h4 : τ + 4 ≠ 0 := by simpa using lin_ne h one_ne_zero 4
  have h1 : τ - 1 ≠ 0 := by simpa [sub_eq_add_neg] using lin_ne h one_ne_zero (-1)
  have hw : 0 < (-1 / (τ + 4)).im := im_neg_inv (by simpa using h)
  have hz : 0 < (-1 / (-1 / τ + 1)).im := im_neg_inv (by simpa using im_neg_inv h)
  have e1 := hG.low _ hw
  have e2 := hG.add_one _ hz
  have e : 5 * (-1 / (τ + 4)) + 1 = (τ - 1) / (τ + 4) := by field_simp; ring
  have ez : -1 / τ + 1 = (τ - 1) / τ := by field_simp; ring
  rw [e] at e1
  rw [show -1 / (-1 / τ + 1) + 1 = -1 / (τ + 4) / ((τ - 1) / (τ + 4)) by
    rw [ez]; field_simp; ring, e1] at e2
  rw [sl, sl, ← e2, ez, div_pow, div_pow]
  field_simp

end

end MathlibExt.BringSchottkyZeros
