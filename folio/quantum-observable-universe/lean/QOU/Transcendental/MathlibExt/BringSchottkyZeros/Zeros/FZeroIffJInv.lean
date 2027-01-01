import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.JInvRel

/-!
# The zeros of the relation: `F_zero_iff_jInv`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `F_zero_iff_jInv`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.IntegralMobius
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The zeros of the relation are the points with the two values of `j`. -/
theorem F_zero_iff_jInv (i : Fin 3) {τ : ℂ} (h : 0 < τ.im) : F i (5 * τ) τ = 0 ↔
    jInv τ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ) = -25 / 2 := by
  have hu := thT_ne (im_five h)
  have hv := thT_ne h
  obtain ⟨a, b⟩ := jInv_rel h
  rw [F_eq_zero_iff i h]
  simp only [quA, quB] at a b
  generalize thT τ = v at *
  generalize thT (5 * τ) = u at *
  constructor
  · intro hl
    have e : v = -10 * u := by linear_combination hl
    subst e
    have hu6 := pow_ne_zero 6 hu
    constructor
    · refine mul_right_cancel₀ hu6 ?_
      linear_combination -a / 10 ^ 5
    · refine mul_right_cancel₀ hu6 ?_
      linear_combination -b / 10
  · rintro ⟨ha, hb⟩
    rw [ha] at a
    rw [hb] at b
    by_contra hl
    obtain ⟨t, rfl⟩ : ∃ t, u = t / 125 * v := ⟨125 * u / v, by field_simp⟩
    have hv6 := pow_ne_zero 6 hv
    have ht : 2 * t + 25 ≠ 0 := fun e => hl (by linear_combination 2 / 50 * v * e)
    have h1 : 16 * t ^ 5 + 280 * t ^ 4 + 1540 * t ^ 3 + 1550 * t ^ 2 + 5825 * t + 160 = 0 := by
      refine (mul_eq_zero.1 (mul_right_cancel₀ hv6 (?_ : (2 * t + 25) * _ * v ^ 6 = 0 * v ^ 6))
        ).resolve_left ht
      linear_combination -4000 * a
    have h2 : t ^ 5 + 750 * t ^ 4 + 187500 * t ^ 3 + 17968750 * t ^ 2 + 390625000 * t +
        2441406250 = 0 := by
      refine (mul_eq_zero.1 (mul_right_cancel₀ hv6 (?_ : (2 * t + 25) * _ * v ^ 6 = 0 * v ^ 6))
        ).resolve_left ht
      linear_combination -2 * 3125 ^ 3 * b
    exact (by norm_num : (4860115109319190125838067604725713215911699409090 : ℂ) ≠ 0)
      (no_common_root h1 h2)

end

end MathlibExt.BringSchottkyZeros
