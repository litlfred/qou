import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.IsForm5SlTwo

/-!
# Forms for `Γ₀(5)`: `IsForm5.sl_three`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsForm5.sl_three`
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

theorem IsForm5.sl_three (hG : IsForm5 k G) (hk : Even k) {τ : ℂ} (h : 0 < τ.im) :
    sl k G (-1 / τ + 3) = τ ^ k * sl k G (τ + 3) := by
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have h3 : τ + 3 ≠ 0 := by simpa using lin_ne h one_ne_zero 3
  have h1 : 3 * τ - 1 ≠ 0 := by simpa [sub_eq_add_neg] using lin_ne h three_ne_zero (-1)
  have h2 : 2 * τ + 1 ≠ 0 := by simpa using lin_ne h two_ne_zero 1
  have hz : 0 < (-1 / (-1 / τ + 3)).im := im_neg_inv (by simpa using im_neg_inv h)
  have hw : 0 < (-1 / (τ + 3)).im := im_neg_inv (by simpa using h)
  have ez : -1 / τ + 3 = (3 * τ - 1) / τ := by field_simp; ring
  have e1 := hG.ell _ hw
  have e2 := hG.low _ hz
  have e : 5 * (-1 / (τ + 3)) + 2 = (2 * τ + 1) / (τ + 3) := by field_simp; ring
  have e' : 5 * (-1 / (-1 / τ + 3)) + 1 = -(2 * τ + 1) / (3 * τ - 1) := by
    rw [ez]; field_simp; ring
  rw [e, show (-2 * (-1 / (τ + 3)) - 1) / ((2 * τ + 1) / (τ + 3)) = -(τ + 1) / (2 * τ + 1) by
    field_simp; ring] at e1
  have h4 : τ + 1 ≠ 0 := by simpa using lin_ne h one_ne_zero 1
  have ev : -(τ + 1) / (2 * τ + 1) = -1 / (-1 / (τ + 1) + 2) := by
    rw [show -1 / (τ + 1) + 2 = (2 * τ + 1) / (τ + 1) by field_simp; ring]; field_simp
  have hv : 0 < (-(τ + 1) / (2 * τ + 1)).im := by
    rw [ev]
    exact im_neg_inv (by simpa using im_neg_inv (τ := τ + 1) (by simpa using h))
  have ed : -1 / (-1 / τ + 3) / (-(2 * τ + 1) / (3 * τ - 1)) = -(τ + 1) / (2 * τ + 1) + 1 := by
    rw [ez, div_add_one h2, show -(τ + 1) + (2 * τ + 1) = τ by ring]; field_simp
  rw [e', ed, hG.add_one _ hv, e1, div_pow, div_pow, hk.neg_pow] at e2
  rw [sl, sl, ez, div_pow]
  rw [ez] at e2
  have h2' := pow_ne_zero k h2
  have h1' := pow_ne_zero k h1
  have h3' := pow_ne_zero k h3
  have h0' := pow_ne_zero k h0
  generalize G (-1 / ((3 * τ - 1) / τ)) = x at *
  generalize G (-1 / (τ + 3)) = y at *
  generalize (2 * τ + 1) ^ k = a at *
  generalize (3 * τ - 1) ^ k = b at *
  generalize (τ + 3) ^ k = c at *
  generalize τ ^ k = d at *
  field_simp at e2 ⊢
  linear_combination -e2

end

end MathlibExt.BringSchottkyZeros
