import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.JInvMul

/-!
# The zeros of the relation: `identity_four`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `identity_four`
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

/-- `32 E(5τ)³ u v = (v² + 10 u v + 5 u²)³`. -/
theorem identity_four {τ : ℂ} (h : 0 < τ.im) :
    32 * thE (5 * τ) ^ 3 * thT (5 * τ) * thT τ = quB (thT (5 * τ)) (thT τ) ^ 3 := by
  have hd : ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ (fun τ => 32 * thE (5 * τ) ^ 3 * thT (5 * τ) *
      thT τ - quB (thT (5 * τ)) (thT τ) ^ 3) τ := fun τ h => by
    have u := isFam_U.diff 0 τ h
    have v := isFam_V.diff 0 τ h
    have q : DifferentiableAt ℂ (fun τ => quB (thT (5 * τ)) (thT τ)) τ := by
      simp only [quB]
      exact ((v.pow 2).add ((u.mul v).const_mul 10)).add ((u.pow 2).const_mul 5)
    exact (((((isFam_E5.diff 0 τ h).pow 3).const_mul 32).mul u).mul v).sub (q.pow 3)
  refine sub_eq_zero.1 (((zero_or_zero (fun τ h => (isFam_E.diff 0 τ h).pow 3) hd fun τ h =>
    ?_).resolve_left fun h => thE_ne fun τ hτ => pow_eq_zero_iff three_ne_zero |>.1 (h τ hτ)) τ h)
  show thE τ ^ 3 * (_ - quB _ _ ^ 3) = 0
  rw [mul_sub, ← mul_pow, identity_two h]
  linear_combination thE (5 * τ) ^ 3 * identity_three h

end

end MathlibExt.BringSchottkyZeros
