import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.IsForm5F

/-!
# The zeros of the relation: `identity_five`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `identity_five`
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

/-- The factorization with the invariants of the curve of `5τ`. -/
theorem identity_five (i : Fin 3) {τ : ℂ} (h : 0 < τ.im) : thE (5 * τ) * F i (5 * τ) τ =
    -512 * (thT (5 * τ) ^ 7 * thT τ ^ 2 * (quB (thT (5 * τ)) (thT τ) *
      (thT τ + 10 * thT (5 * τ)))) := by
  have hU := isFam_U.diff 0
  have hV := isFam_V.diff 0
  have hd : ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ (fun τ => thE (5 * τ) * F i (5 * τ) τ -
      -512 * (thT (5 * τ) ^ 7 * thT τ ^ 2 * (quB (thT (5 * τ)) (thT τ) *
        (thT τ + 10 * thT (5 * τ))))) τ := fun τ h => by
    have u := hU τ h
    have v := hV τ h
    have q : DifferentiableAt ℂ (fun τ => quB (thT (5 * τ)) (thT τ)) τ := by
      simp only [quB]
      exact ((v.pow 2).add ((u.mul v).const_mul 10)).add ((u.pow 2).const_mul 5)
    exact ((isFam_E5.diff 0 τ h).mul (isFam_F.diff i τ h)).sub (((((u.pow 7).mul (v.pow 2)).mul
      (q.mul (v.add (u.const_mul 10)))).const_mul _))
  refine sub_eq_zero.1 (((zero_or_zero (isFam_E.diff 0) hd fun τ h => ?_).resolve_left thE_ne) τ h)
  have h1 := identity_one i h
  have h2 := identity_two h
  simp only [fac] at h1
  simp only [quA] at h2
  linear_combination thE (5 * τ) * h1 + 512 * (thT (5 * τ) ^ 7 * thT τ ^ 2 *
    (thT τ + 10 * thT (5 * τ))) * h2

end

end MathlibExt.BringSchottkyZeros
