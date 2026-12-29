import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.IdentityFive

/-!
# The zeros of the relation: `F_eq_zero_iff`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `F_eq_zero_iff`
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

/-- The zeros of the relation. -/
theorem F_eq_zero_iff (i : Fin 3) {τ : ℂ} (h : 0 < τ.im) :
    F i (5 * τ) τ = 0 ↔ thT τ + 10 * thT (5 * τ) = 0 := by
  have hu := thT_ne (im_five h)
  have hv := thT_ne h
  constructor
  · intro h0
    by_contra hl
    have h1 := identity_one i h
    have h2 := identity_five i h
    rw [h0, mul_zero] at h1 h2
    have hp : thT (5 * τ) ^ 7 * thT τ ^ 2 ≠ 0 := mul_ne_zero (pow_ne_zero _ hu) (pow_ne_zero _ hv)
    refine mul_ne_zero (by norm_num) (pow_ne_zero 4 hu) (quA_quB (R := ℂ) (v := thT τ) ?_ ?_)
    · have h3 : thT (5 * τ) ^ 7 * thT τ ^ 2 * (thT τ + 10 * thT (5 * τ)) *
          quA (thT (5 * τ)) (thT τ) = 0 := by
        simp only [fac] at h1; simp only [quA]; linear_combination h1 / 512
      exact (mul_eq_zero.1 h3).resolve_left (mul_ne_zero hp hl)
    · have h3 : thT (5 * τ) ^ 7 * thT τ ^ 2 * (thT τ + 10 * thT (5 * τ)) *
          quB (thT (5 * τ)) (thT τ) = 0 := by linear_combination h2 / 512
      exact (mul_eq_zero.1 h3).resolve_left (mul_ne_zero hp hl)
  · intro hl
    have h1 := identity_one i h
    have h2 := identity_five i h
    rw [hl, mul_zero, mul_zero, mul_zero] at h2
    simp only [fac] at h1
    rw [hl, mul_zero, mul_zero, mul_zero] at h1
    by_contra h0
    have e1 := (mul_eq_zero.1 h1).resolve_right h0
    have h3 := identity_three h
    rw [e1] at h3
    have hv' : thT τ = -10 * thT (5 * τ) := by linear_combination hl
    simp only [quA] at h3
    rw [hv'] at h3
    have h4 : thT (5 * τ) ^ 6 = 0 := by linear_combination -h3 / 725 ^ 3
    exact hu (pow_eq_zero_iff (by norm_num) |>.1 h4)

end

end MathlibExt.BringSchottkyZeros
