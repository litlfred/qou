import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.IdentityTwo

/-!
# Identities between forms: `identity_three`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `identity_three`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics Equiv BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {c d e : ℂ} {G : Fin 3 → ℂ → ℂ}

/-- `32 E(τ)³ u v = (v² + 250 u v + 3125 u²)³`. -/
theorem identity_three {τ : ℂ} (h : 0 < τ.im) :
    32 * thE τ ^ 3 * thT (5 * τ) * thT τ = quA (thT (5 * τ)) (thT τ) ^ 3 := by
  have h2 := isFam_U.mul isFam_V
  have hq : IsFam 6 (I * I) (-I * -I) (I * I) fun _ τ =>
      thT τ ^ 2 + 250 * (thT (5 * τ) * thT τ) + 3125 * thT (5 * τ) ^ 2 := by
    have h3 := isFam_U.pow 2
    have h4 := isFam_V.pow 2
    rw [pow_two, pow_two] at h3 h4
    exact (h4.add (h2.smul 250)).add (h3.smul 3125)
  have a : ∀ x : ℂ, x * x = -1 → (1 ^ 3 * (x * x)) = (x * x) ^ 3 := fun x hx => by
    rw [hx]; norm_num
  have h5 := (isFam_E.pow 3).mul h2
  rw [a I I_mul_I, a (-I) (by rw [neg_mul_neg, I_mul_I])] at h5
  have h1 := (h5.smul 32).sub (hq.pow 3)
  have e1 : ((I * I) ^ 3) ^ 4 = 1 := by rw [I_mul_I]; norm_num
  have h4 := h1.eq_zero e1 (by rw [neg_mul_neg]; exact e1) e1
    (fun _ => evl_isBigO (f := 32 * oct3 (sth 0 0) (sth 0 1) (sth 1 0) ^ 3 * su * sv -
      quA su sv ^ 3) (by
        have := dvd_three
        rw [← convS.subtype_apply, map_sub, map_mul, map_mul, map_mul, map_pow, map_pow, map_oct3,
          map_quA, map_ofNat]
        exact this) fun τ hτ => by
      show _ = ev' τ hτ _
      rw [map_sub, map_mul, map_mul, map_mul, map_pow, map_pow, (ev_oct hτ).1, map_quA,
        (ev_su hτ).1, (ev_su hτ).2, map_ofNat]
      simp only [quA]; ring) 0 τ h
  simp only [quA]
  linear_combination h4

end

end MathlibExt.BringSchottkyZeros
