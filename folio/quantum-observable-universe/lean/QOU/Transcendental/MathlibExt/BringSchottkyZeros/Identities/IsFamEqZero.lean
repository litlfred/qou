import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.ZeroOrZero

/-!
# Identities between forms: `IsFam.eq_zero`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.eq_zero`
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

/-- **The vanishing criterion for families.** -/
theorem IsFam.eq_zero (hG : IsFam k c d e G) (hc : c ^ 4 = 1) (hd : d ^ 4 = 1) (he : e ^ 4 = 1)
    (h : ∀ i, G i =O[comap Complex.im atTop] fun τ => par 4 τ ^ (4 * k + 1)) :
    ∀ i, ∀ τ : ℂ, 0 < τ.im → G i τ = 0 := by
  have h4 := hG.pow 4
  rw [hc, hd, he] at h4
  have h5 := h4.prod
  rw [show k * 4 * 3 = 2 * (6 * k) by ring] at h5
  have hO : (fun τ => ∏ i, G i τ ^ 4) =O[comap Complex.im atTop]
      fun τ => thD τ ^ (6 * k + 1) := by
    have h1 := IsBigO.finsetProd (s := Finset.univ) fun i _ => (h i).pow 4
    have h2 := par_isBigO_thD.pow (6 * k + 1)
    refine (h1.trans ?_).trans h2
    refine IsBigO.of_bound 1 ?_
    filter_upwards [eventually_im_pos] with τ hτ
    have hp := (norm_par_lt (n := 4) (by norm_num) hτ).le
    simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, norm_pow, one_mul, ← pow_mul]
    exact pow_le_pow_of_le_one (norm_nonneg _) hp (by omega)
  have h6 := h5.eq_zero hO
  have hdi := hG.diff
  have h7 : ∃ i, ∀ τ : ℂ, 0 < τ.im → G i τ = 0 := by
    have h8 : ∀ τ : ℂ, 0 < τ.im → (G 0 τ * G 1 τ) * G 2 τ = 0 := fun τ hτ => by
      have := h6 τ hτ
      simp only [Fin.prod_univ_three, ← mul_pow] at this
      exact pow_eq_zero_iff (by norm_num) |>.1 this
    rcases zero_or_zero (fun τ hτ => (hdi 0 τ hτ).mul (hdi 1 τ hτ)) (hdi 2) h8 with h9 | h9
    · rcases zero_or_zero (hdi 0) (hdi 1) h9 with h10 | h10
      exacts [⟨0, h10⟩, ⟨1, h10⟩]
    · exact ⟨2, h9⟩
  have hc0 : c ≠ 0 := fun h => by simp [h] at hc
  have he0 : e ≠ 0 := fun h => by simp [h] at he
  have s1 : ∀ i, (∀ τ : ℂ, 0 < τ.im → G i τ = 0) →
      ∀ τ : ℂ, 0 < τ.im → G (swap 1 2 i) τ = 0 := fun i hi τ hτ => by
    have := hG.add_one i τ hτ
    rw [hi _ (by simpa using hτ)] at this
    exact (mul_eq_zero.1 this.symm).resolve_left hc0
  have s2 : ∀ i, (∀ τ : ℂ, 0 < τ.im → G i τ = 0) →
      ∀ τ : ℂ, 0 < τ.im → G (swap 0 1 i) τ = 0 := fun i hi τ hτ => by
    have h2 : 5 * τ + 2 ≠ 0 := by simpa using lin_ne hτ (by norm_num : (5 : ℝ) ≠ 0) 2
    have h3 := hG.ell i τ hτ
    have him : 0 < ((-2 * τ - 1) / (5 * τ + 2)).im := by
      have e : (-2 * τ - 1) / (5 * τ + 2) =
          -(2 / 5 : ℝ) + ((1 / 25 : ℝ) : ℂ) * (-1 / (τ + 2 / 5)) := by
        rw [show τ + 2 / 5 = (5 * τ + 2) / 5 by ring,
          show -2 * τ - 1 = -(2 / 5) * (5 * τ + 2) - 1 / 5 by ring]
        generalize 5 * τ + 2 = x at h2
        push_cast; field_simp; ring
      have h0 : 0 < (-1 / (τ + 2 / 5)).im := im_neg_inv (by
        rw [show (2 / 5 : ℂ) = ((2 / 5 : ℝ) : ℂ) by push_cast; ring, add_im, ofReal_im]; linarith)
      rw [e, add_im, im_ofReal_mul, neg_im, ofReal_im]; linarith
    rw [hi _ him] at h3
    exact (mul_eq_zero.1 h3.symm).resolve_left (mul_ne_zero he0 (pow_ne_zero _ h2))
  obtain ⟨i, hi⟩ := h7
  fin_cases i
  · have a1 := s2 0 hi
    have a2 := s1 1 a1
    intro i; fin_cases i <;> assumption
  · have a0 := s2 1 hi
    have a2 := s1 1 hi
    intro i; fin_cases i <;> assumption
  · have a1 := s1 2 hi
    have a0 := s2 1 a1
    intro i; fin_cases i <;> assumption

end

end MathlibExt.BringSchottkyZeros
