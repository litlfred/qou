import QOU.MathlibExt.RiemannRoch.ConstantField

/-!
# Riemann–Roch: the order on divisors and on fractional ideals

`E ↦ chartIdeal E` is an order embedding that turns `max` into `+` (sum of ideals): its
`v`-adic exponent is `-E v`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

theorem count_chartIdeal (E : HeightOneSpectrum R →₀ ℤ) (v : HeightOneSpectrum R) :
    FractionalIdeal.count K v (chartIdeal (K := K) E) = -E v := by
  have : chartIdeal (K := K) E =
      (-E).prod (fun v n => (v.asIdeal : FractionalIdeal R⁰ K) ^ n) := by
    unfold chartIdeal
    rw [Finsupp.prod_neg_index (fun v => by simp)]
  rw [this, FractionalIdeal.count_finsuppProd, Finsupp.neg_apply]

theorem divOf_chartIdeal (E : HeightOneSpectrum R →₀ ℤ) :
    divOf (chartIdeal (K := K) E) = E := by
  ext v; rw [divOf_apply, count_chartIdeal, neg_neg]

theorem chartIdeal_le_iff {E E' : HeightOneSpectrum R →₀ ℤ} :
    chartIdeal (K := K) E ≤ chartIdeal E' ↔ E ≤ E' := by
  constructor
  · intro h v
    have := FractionalIdeal.count_mono K v (chartIdeal_ne_zero E) h
    rw [count_chartIdeal, count_chartIdeal] at this
    omega
  · intro h
    have hE : E' = E + (E' - E) := by abel
    rw [hE, chartIdeal_add]
    calc chartIdeal (K := K) E = chartIdeal E * 1 := (mul_one _).symm
      _ ≤ chartIdeal E * chartIdeal (E' - E) := mul_le_mul_right ?_ _
    unfold chartIdeal Finsupp.prod
    refine Finset.prod_induction _ (fun I => 1 ≤ I) (fun a b ha hb => ?_) le_rfl fun v _ => ?_
    · calc (1 : FractionalIdeal R⁰ K) = 1 * 1 := (mul_one 1).symm
        _ ≤ a * b := mul_le_mul' ha hb
    · have hv : 0 ≤ (E' - E) v := by simp only [Finsupp.coe_sub, Pi.sub_apply]; linarith [h v]
      obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le hv
      simp only [hn, zpow_neg, zpow_natCast, ← inv_pow]
      refine one_le_pow_of_one_le' ?_ n
      have h1 : (v.asIdeal : FractionalIdeal R⁰ K) * (v.asIdeal : FractionalIdeal R⁰ K)⁻¹ = 1 :=
        mul_inv_cancel₀ (coeIdeal_ne_zero v)
      calc (1 : FractionalIdeal R⁰ K) = _ := h1.symm
        _ ≤ 1 * (v.asIdeal : FractionalIdeal R⁰ K)⁻¹ :=
          mul_le_mul_left FractionalIdeal.coeIdeal_le_one _
        _ = _ := one_mul _

theorem chartIdeal_sup (E E' : HeightOneSpectrum R →₀ ℤ) :
    chartIdeal (K := K) (E ⊔ E') = chartIdeal E ⊔ chartIdeal E' := by
  have hsup : chartIdeal (K := K) E ⊔ chartIdeal E' ≠ 0 :=
    fun h => chartIdeal_ne_zero (K := K) E (le_bot_iff.1 (le_trans le_sup_left (le_of_eq h)))
  refine le_antisymm ?_ (sup_le (chartIdeal_le_iff.2 le_sup_left)
    (chartIdeal_le_iff.2 le_sup_right))
  conv_rhs => rw [← chartIdeal_divOf hsup]
  refine chartIdeal_le_iff.2 fun v => ?_
  have h1 := FractionalIdeal.count_mono K v (chartIdeal_ne_zero E)
    (le_sup_left : chartIdeal (K := K) E ≤ _ ⊔ chartIdeal E')
  have h2 := FractionalIdeal.count_mono K v (chartIdeal_ne_zero E')
    (le_sup_right : chartIdeal (K := K) E' ≤ chartIdeal E ⊔ _)
  rw [count_chartIdeal] at h1 h2
  rw [divOf_apply, Finsupp.sup_apply]
  omega

theorem one_le_primeDeg (k : Type*) [Field k] [Algebra k R] (v : HeightOneSpectrum R)
    [FiniteDimensional k (R ⧸ v.asIdeal)] : 1 ≤ primeDeg k v := by
  haveI : Nontrivial (R ⧸ v.asIdeal) := Ideal.Quotient.nontrivial_iff.mpr v.isPrime.ne_top
  exact Module.finrank_pos

theorem mem_chartIdeal_iff {E : HeightOneSpectrum R →₀ ℤ} {x : K} (hx : x ≠ 0) :
    x ∈ chartIdeal (K := K) E ↔ divOf (FractionalIdeal.spanSingleton R⁰ x) ≤ E := by
  rw [← FractionalIdeal.spanSingleton_le_iff_mem, ← chartIdeal_le_iff (K := K),
    chartIdeal_divOf (by simpa [FractionalIdeal.spanSingleton_eq_zero_iff] using hx)]

end RiemannRoch
