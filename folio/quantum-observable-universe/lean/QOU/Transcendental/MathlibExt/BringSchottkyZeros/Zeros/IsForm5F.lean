import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.ThENe

/-!
# The zeros of the relation: `isForm5_F`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isForm5_F`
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

/-- **The Schottky relation is a modular form.** Its three versions are the same form of weight 32
for `Γ₀(5)`. -/
theorem isForm5_F (i : Fin 3) : IsForm5 32 fun τ => F i (5 * τ) τ := by
  have h := isFam_F
  have F_eq : ∀ (i : Fin 3) {τ : ℂ}, 0 < τ.im → F i (5 * τ) τ = F 0 (5 * τ) τ := fun i τ h => by
    refine sub_eq_zero.1 (((zero_or_zero (isFam_E.diff 0) (fun τ h => (isFam_F.diff i τ h).sub
      (isFam_F.diff 0 τ h)) fun τ h => ?_).resolve_left thE_ne) τ h)
    show thE τ * (F i (5 * τ) τ - F 0 (5 * τ) τ) = 0
    rw [mul_sub, identity_one i h, identity_one 0 h, sub_self]
  have e : ∀ {τ : ℂ}, 0 < τ.im → ∀ j, F j (5 * τ) τ = F i (5 * τ) τ := fun h j => by
    rw [F_eq j h, F_eq i h]
  exact
    { diff := h.diff i
      add_one := fun τ hτ => by rw [h.add_one i τ hτ, one_mul, e hτ]
      low := fun τ hτ => by rw [h.low i τ hτ, one_mul, e hτ]
      ell := fun τ hτ => by rw [h.ell i τ hτ, one_mul, e hτ]
      bdd := h.bdd i
      bdd_zero := h.bdd_zero i }

end

end MathlibExt.BringSchottkyZeros
