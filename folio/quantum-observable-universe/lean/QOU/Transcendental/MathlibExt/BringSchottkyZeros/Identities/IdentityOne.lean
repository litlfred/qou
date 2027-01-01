import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.IdentityThree

/-!
# Identities between forms: `identity_one`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `identity_one`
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

/-- **The factorization of the Schottky relation.** -/
theorem identity_one (i : Fin 3) {τ : ℂ} (h : 0 < τ.im) :
    thE τ * F i (5 * τ) τ = fac (thT (5 * τ)) (thT τ) := by
  have e4 : ∀ x : ℂ, x ^ 4 = 1 → x ^ 7 * x ^ 2 * (x ^ 2 * x) = 1 := fun x hx => by
    linear_combination (x ^ 8 + x ^ 4 + 1) * hx
  have e5 : (-I) ^ 4 = 1 := by rw [neg_pow, I_pow_four]; norm_num
  have h2 := isFam_U.mul isFam_V
  have hq : IsFam 6 (I ^ 2) ((-I) ^ 2) (I ^ 2) fun _ τ =>
      thT τ ^ 2 + 250 * (thT (5 * τ) * thT τ) + 3125 * thT (5 * τ) ^ 2 := by
    rw [← pow_two, ← pow_two] at h2
    exact ((isFam_V.pow 2).add (h2.smul 250)).add ((isFam_U.pow 2).smul 3125)
  have h5 := (((isFam_U.pow 7).mul (isFam_V.pow 2)).mul
    (hq.mul (isFam_V.add (isFam_U.smul 10)))).smul (-512)
  rw [e4 I I_pow_four, e4 (-I) e5] at h5
  have h1 := (isFam_E.mul isFam_F)
  rw [one_mul] at h1
  have h6 := h1.sub h5
  have h4 := h6.eq_zero (one_pow 4) (one_pow 4) (one_pow 4)
    (fun i => evl_isBigO (f := oct3 (sth 0 0) (sth 0 1) (sth 1 0) * rels i (sth5 0 0) (sth5 0 1)
      (sth5 1 0) (sth 0 0) (sth 0 1) (sth 1 0) - fac su sv) (by
        rw [← convS.subtype_apply, map_sub, map_mul, map_oct3, map_fac]
        fin_cases i
        · show X ^ 145 ∣ _ * convS.subtype (rel 1 1 _ _ _ _ _ _) - _
          rw [hom_rel, map_one]; exact dvd_rel_a
        · show X ^ 145 ∣ _ * convS.subtype (rel 1 1 _ _ _ _ _ _) - _
          rw [hom_rel, map_one]; exact dvd_rel_b
        · show X ^ 145 ∣ _ * convS.subtype (rel (-1) (-1) _ _ _ _ _ _) - _
          rw [hom_rel, map_neg, map_one]; exact dvd_rel_c) fun τ hτ => by
      obtain ⟨h1, h2, h3, h4, h5, h6⟩ := ev_sth hτ
      show _ = ev' τ hτ _
      rw [map_sub, map_mul, (ev_oct hτ).1, map_fac, (ev_su hτ).1, (ev_su hτ).2]
      have hF : ev' τ hτ (rels i (sth5 0 0) (sth5 0 1) (sth5 1 0) (sth 0 0) (sth 0 1) (sth 1 0)) =
          F i (5 * τ) τ := by
        fin_cases i
        · show ev' τ hτ (rel 1 1 _ _ _ _ _ _) = rel 1 1 _ _ _ _ _ _
          rw [hom_rel, map_one, h1, h2, h3, h4, h5, h6]
        · show ev' τ hτ (rel 1 1 _ _ _ _ _ _) = rel 1 1 _ _ _ _ _ _
          rw [hom_rel, map_one, h1, h2, h3, h4, h5, h6]
        · show ev' τ hτ (rel (-1) (-1) _ _ _ _ _ _) = rel (-1) (-1) _ _ _ _ _ _
          rw [hom_rel, map_neg, map_one, h1, h2, h3, h4, h5, h6]
      rw [hF]
      simp only [fac]) i τ h
  simp only [fac]
  exact sub_eq_zero.1 h4

end

end MathlibExt.BringSchottkyZeros
