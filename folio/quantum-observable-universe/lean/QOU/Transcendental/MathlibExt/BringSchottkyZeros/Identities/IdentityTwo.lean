import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.EvOct

/-!
# Identities between forms: `identity_two`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `identity_two`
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

/-- `E(τ) (v² + 10 u v + 5 u²) = E(5τ) (v² + 250 u v + 3125 u²)`. -/
theorem identity_two {τ : ℂ} (h : 0 < τ.im) : thE τ * quB (thT (5 * τ)) (thT τ) =
    thE (5 * τ) * quA (thT (5 * τ)) (thT τ) := by
  have hq : ∀ y z : ℂ, IsFam 6 (I ^ 2) ((-I) ^ 2) (I ^ 2) fun _ τ =>
      thT τ ^ 2 + y * (thT (5 * τ) * thT τ) + z * thT (5 * τ) ^ 2 := fun y z => by
    have h2 := isFam_U.mul isFam_V
    rw [← pow_two, ← pow_two] at h2
    exact ((isFam_V.pow 2).add (h2.smul y)).add ((isFam_U.pow 2).smul z)
  have h1 := (isFam_E.mul (hq 10 5)).sub (isFam_E5.mul (hq 250 3125))
  have e1 : (1 * I ^ 2) ^ 4 = 1 := by rw [one_mul, I_sq]; norm_num
  have h4 := h1.eq_zero e1 (by rw [neg_sq]; exact e1) e1
    (fun _ => evl_isBigO (f := oct3 (sth 0 0) (sth 0 1) (sth 1 0) * quB su sv -
      oct3 (sth5 0 0) (sth5 0 1) (sth5 1 0) * quA su sv) (by
        have := dvd_two
        rw [← convS.subtype_apply, map_sub, map_mul, map_mul, map_oct3, map_oct3, map_quA, map_quB]
        exact this) fun τ hτ => by
      show _ = ev' τ hτ _
      rw [map_sub, map_mul, map_mul, (ev_oct hτ).1, (ev_oct hτ).2, map_quA, map_quB, (ev_su hτ).1,
        (ev_su hτ).2]
      simp only [quA, quB]) 0 τ h
  simp only [quA, quB]
  exact sub_eq_zero.1 h4

end

end MathlibExt.BringSchottkyZeros
