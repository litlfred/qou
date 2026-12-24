import QOU.MathlibExt.Bombieri.Order

/-!
# Bombieri, step 2: Frobenius at a place

If every residue `y` at `v` satisfies `y ^ Q = y`, then for `x` integral at `v`, `x ^ Q - x`
vanishes at `v`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

theorem chartIdeal_zero' : chartIdeal (K := K) (0 : HeightOneSpectrum R →₀ ℤ) = 1 := by
  simp [chartIdeal]

/-- A denominator for `x` prime to `v`. -/
theorem exists_denom {E : HeightOneSpectrum R →₀ ℤ} (hE : 0 ≤ E) (v : HeightOneSpectrum R)
    (hEv : E v = 0) {x : K} (hx : x ∈ chartIdeal (K := K) E) :
    ∃ r a : R, r ∉ v.asIdeal ∧ algebraMap R K r * x = algebraMap R K a := by
  have hc : ¬ (chartIdeal (K := K) (-E) ≤ (v.asIdeal : FractionalIdeal R⁰ K)) := by
    intro h
    have := FractionalIdeal.count_mono K v (chartIdeal_ne_zero (-E)) h
    rw [count_chartIdeal, FractionalIdeal.count_self, Finsupp.neg_apply, neg_neg, hEv] at this
    omega
  obtain ⟨s, hs, hsv⟩ := Set.not_subset.1 hc
  have hs1 : s ∈ (1 : FractionalIdeal R⁰ K) := by
    rw [← chartIdeal_zero']
    exact chartIdeal_le_iff.2 (by simpa using hE) hs
  obtain ⟨r, rfl⟩ := (FractionalIdeal.mem_one_iff _).1 hs1
  have hsx : algebraMap R K r * x ∈ (1 : FractionalIdeal R⁰ K) := by
    rw [← chartIdeal_zero', show (0 : HeightOneSpectrum R →₀ ℤ) = -E + E by simp,
      chartIdeal_add]
    exact FractionalIdeal.mul_mem_mul hs hx
  obtain ⟨a, ha⟩ := (FractionalIdeal.mem_one_iff _).1 hsx
  refine ⟨r, a, fun hr => hsv ?_, ha.symm⟩
  exact (FractionalIdeal.mem_coeIdeal _).2 ⟨r, hr, rfl⟩

/-- **Frobenius vanishing.** -/
theorem frob_sub_mem {Q : ℕ} (hQ : 1 ≤ Q) (v : HeightOneSpectrum R)
    (hres : ∀ y : R ⧸ v.asIdeal, y ^ Q = y) {E : HeightOneSpectrum R →₀ ℤ} (hE : 0 ≤ E)
    (hEv : E v = 0) {x : K} (hx : x ∈ chartIdeal (K := K) E) :
    x ^ Q - x ∈ chartIdeal (K := K) (Q • E - Finsupp.single v 1) := by
  by_cases h0 : x ^ Q - x = 0
  · rw [h0]; exact Submodule.zero_mem (chartIdeal (K := K) (Q • E - Finsupp.single v 1) : Submodule R K)
  have hx0 : x ≠ 0 := by rintro rfl; apply h0; simp [zero_pow (by omega : Q ≠ 0)]
  obtain ⟨r, a, hr, ha⟩ := exists_denom hE v hEv hx
  have hr0 : algebraMap R K r ≠ 0 := by
    intro h; apply hr
    rw [(IsFractionRing.injective R K).eq_iff.1 (h.trans (map_zero _).symm)]
    exact v.asIdeal.zero_mem
  have key : algebraMap R K (r * a ^ Q - r ^ Q * a) = algebraMap R K r ^ (Q + 1) * (x ^ Q - x) := by
    rw [map_sub, map_mul, map_mul, map_pow, map_pow, ← ha]; ring
  have hn : r * a ^ Q - r ^ Q * a ∈ v.asIdeal := by
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, map_mul, map_mul, map_pow, map_pow, hres,
      hres, sub_self]
  have hn0 : r * a ^ Q - r ^ Q * a ≠ 0 := by
    intro h; rw [h, map_zero] at key
    exact h0 ((mul_eq_zero.1 key.symm).resolve_left (pow_ne_zero _ hr0))
  have h1 := one_le_ord_of_mem (K := K) v hn0 hn
  rw [key, ord_mul v (pow_ne_zero _ hr0) h0, ord_pow, ord_eq_zero_of_not_mem v hr,
    mul_zero, zero_add] at h1
  rw [mem_chartIdeal_iff_ord h0]
  intro w
  have hxw := (mem_chartIdeal_iff_ord hx0).1 hx w
  by_cases hw : w = v
  · subst hw
    simp [hEv, h1]
  · simp only [Finsupp.coe_sub, Finsupp.coe_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
      Finsupp.single_eq_of_ne' (Ne.symm hw), sub_zero]
    have hm := min_le_ord_add w (pow_ne_zero Q hx0) (neg_ne_zero.2 hx0) (by rwa [← sub_eq_add_neg])
    rw [ord_pow, ord_neg, ← sub_eq_add_neg] at hm
    have hEw := hE w
    simp only [Finsupp.coe_zero, Pi.zero_apply] at hEw
    have : (Q : ℤ) * -E w ≤ Q * ord K w x := mul_le_mul_of_nonneg_left hxw (by positivity)
    have hQ' : (1 : ℤ) ≤ Q := by exact_mod_cast hQ
    rcases min_choice (Q * ord K w x) (ord K w x) with h | h <;> rw [h] at hm <;> rw [nsmul_eq_mul] <;> nlinarith

end RiemannRoch
