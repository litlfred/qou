import MathlibExt.DedekindLocalData
import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
import Mathlib.RingTheory.UniqueFactorizationDomain.Multiplicity

/-!
# Approximation at one prime of a Dedekind domain

Let `R` be a Dedekind domain with fraction ring `K`, `p` a prime, and `e` exponents at finitely many
other primes.  Every `x ∈ K` is `p`-adically close to some `c ∈ K` (`c - x ∈ ϖ_p² O_p`) which lies
in `ϖ_v ^ e v · O_v` at every prime `v ≠ p` (`DedekindLocal.exists_approx`).  The proof is the
Chinese remainder theorem for the two coprime ideals `p ^ (r + 2)` and `I'`, where
`(s) · ∏ v ^ e v = p ^ m · I'` with `p ∤ I'` and `x = a / s`.
-/

open IsDedekindDomain

namespace DedekindLocal

variable {R : Type} [CommRing R] [IsDomain R] [IsDedekindDomain R]

local notation "K" => FractionRing R

theorem exists_of_mem_pow {v : HeightOneSpectrum R} {r : R} {n : ℕ} (h : r ∈ v.asIdeal ^ n) :
    ∃ o : O v, algebraMap R (O v) r = ϖ v ^ n * o := by
  have := Ideal.mem_map_of_mem (algebraMap R (O v)) h
  rw [Ideal.map_pow, Localization.AtPrime.map_eq_maximalIdeal, maximalIdeal_eq,
    Ideal.span_singleton_pow, Ideal.mem_span_singleton'] at this
  obtain ⟨o, ho⟩ := this
  exact ⟨o, by rw [← ho, mul_comm]⟩

omit [IsDomain R] [IsDedekindDomain R] in
theorem isUnit_of_not_mem {v : HeightOneSpectrum R} {r : R} (h : r ∉ v.asIdeal) :
    IsUnit (algebraMap R (O v) r) :=
  IsLocalization.map_units (O v) (⟨r, h⟩ : v.asIdeal.primeCompl)

omit [IsDedekindDomain R] in
theorem algebraMap_apply (v : HeightOneSpectrum R) (r : R) :
    algebraMap R K r = algebraMap (O v) K (algebraMap R (O v) r) :=
  IsScalarTower.algebraMap_apply R (O v) K r

omit [IsDedekindDomain R] in
theorem algebraMap_ne_zero (v : HeightOneSpectrum R) {r : R} (hr : r ≠ 0) :
    algebraMap R (O v) r ≠ 0 := fun h =>
  hr (IsLocalization.injective (O v) v.asIdeal.primeCompl_le_nonZeroDivisors (h.trans
    (map_zero _).symm))

/-- **Approximation at one prime.**  For a prime `p`, a finite set `T` of primes, `M : ℕ` and
`x ∈ K`, there is `c ∈ K` with `c - x ∈ ϖ_p² O_p`, `c ∈ O_v` for every prime `v ≠ p`, and
`c ∈ ϖ_v ^ M · O_v` for `v ∈ T`, `v ≠ p`. -/
theorem exists_approx (p : HeightOneSpectrum R) (T : Finset (HeightOneSpectrum R)) (M : ℕ)
    (x : K) :
    ∃ c : K, (∃ o : O p, c - x = algebraMap (O p) K (ϖ p ^ 2 * o)) ∧
      ∀ v ≠ p, (∃ o : O v, c = algebraMap (O v) K o) ∧
        (v ∈ T → ∃ o : O v, c = algebraMap (O v) K (ϖ v ^ M * o)) := by
  obtain ⟨⟨a, s⟩, hx⟩ := IsLocalization.surj (nonZeroDivisors R) x
  change x * algebraMap R K s = algebraMap R K a at hx
  have hs : (s : R) ≠ 0 := nonZeroDivisors.ne_zero s.2
  have hsK : algebraMap R K s ≠ 0 := IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors s.2
  obtain ⟨r, u, hu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible
    (algebraMap_ne_zero p hs) (irreducible_ϖ p)
  set 𝔞 : Ideal R := ∏ v ∈ T, v.asIdeal ^ M
  set I : Ideal R := Ideal.span {(s : R)} * 𝔞
  have hI : I ≠ 0 := by
    refine mul_ne_zero ?_ ?_
    · rw [Ne, Ideal.zero_eq_bot, Ideal.span_singleton_eq_bot]; exact hs
    · exact Finset.prod_ne_zero_iff.2 fun v _ => pow_ne_zero _ v.ne_bot
  have hpu : ¬IsUnit p.asIdeal := by rw [Ideal.isUnit_iff]; exact p.isPrime.ne_top
  obtain ⟨m, I', hndvd, hII'⟩ := WfDvdMonoid.max_power_factor' hI hpu
  have hcop : I' ⊔ p.asIdeal = ⊤ := by
    by_contra h
    have := p.isMaximal.eq_of_le h le_sup_right
    exact hndvd (Ideal.dvd_iff_le.2 (this ▸ le_sup_left))
  have h1 : (1 : R) ∈ I' ⊔ p.asIdeal ^ (r + 2) := by
    rw [Ideal.sup_pow_eq_top hcop]; exact Submodule.mem_top
  obtain ⟨y, hy, w, hw, hyw⟩ := Submodule.mem_sup.1 h1
  have Hp : ∃ o : O p, algebraMap R K y * x - x = algebraMap (O p) K (ϖ p ^ 2 * o) := by
    obtain ⟨ow, how⟩ := exists_of_mem_pow hw
    refine ⟨-(ow * algebraMap R (O p) a * ((u⁻¹ : (O p)ˣ) : O p)), ?_⟩
    apply mul_right_cancel₀ hsK
    have e1 : (algebraMap R K y * x - x) * algebraMap R K s =
        algebraMap (O p) K (-(algebraMap R (O p) w * algebraMap R (O p) a)) := by
      rw [show (algebraMap R K y * x - x) * algebraMap R K s =
          (algebraMap R K y - 1) * (x * algebraMap R K s) by ring, hx,
        show y = 1 - w from eq_sub_of_add_eq hyw, map_sub, map_one, sub_sub_cancel_left,
        map_neg, map_mul, algebraMap_apply p w, algebraMap_apply p a, neg_mul]
    rw [e1, algebraMap_apply p s, hu, how, ← map_mul]
    congr 1
    have hu1 : ((u⁻¹ : (O p)ˣ) : O p) * (u : O p) = 1 := Units.inv_mul u
    linear_combination (ϖ p ^ (r + 2) * ow * algebraMap R (O p) a) * hu1
  have Hv : ∀ v ≠ p, ∀ n, 𝔞 ≤ v.asIdeal ^ n →
      ∃ o : O v, algebraMap R K y * x = algebraMap (O v) K (ϖ v ^ n * o) := by
    intro v hv n hn
    have hpv : ¬p.asIdeal ^ m ≤ v.asIdeal := fun h =>
      hv (HeightOneSpectrum.ext (p.isMaximal.eq_of_le v.isPrime.ne_top
        (v.isPrime.le_of_pow_le h)).symm)
    obtain ⟨π, hπ, hπv⟩ := SetLike.not_le_iff_exists.1 hpv
    have hπy : π * y ∈ I := hII' ▸ Ideal.mul_mem_mul hπ hy
    obtain ⟨t, ht, hst⟩ := Ideal.mem_span_singleton_mul.1 hπy
    have htv : t ∈ v.asIdeal ^ n := hn ht
    obtain ⟨ot, hot⟩ := exists_of_mem_pow htv
    obtain ⟨πu, hπu⟩ := isUnit_of_not_mem hπv
    have hπ0 : π ≠ 0 := fun h => hπv (h ▸ v.asIdeal.zero_mem)
    have hπK : algebraMap R K π ≠ 0 :=
      IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors (mem_nonZeroDivisors_of_ne_zero hπ0)
    refine ⟨ot * algebraMap R (O v) a * ((πu⁻¹ : (O v)ˣ) : O v), ?_⟩
    have key : (algebraMap R K y * x) * (algebraMap R K s * algebraMap R K π) =
        algebraMap (O v) K (algebraMap R (O v) s * algebraMap R (O v) t *
          algebraMap R (O v) a) := by
      rw [show algebraMap R K y * x * (algebraMap R K s * algebraMap R K π) =
          algebraMap R K (π * y) * (x * algebraMap R K s) by rw [map_mul]; ring, hx, ← hst,
        ← map_mul, algebraMap_apply v]
      simp only [map_mul]
    have key2 : algebraMap (O v) K (ϖ v ^ n * (ot * algebraMap R (O v) a *
        ((πu⁻¹ : (O v)ˣ) : O v))) * (algebraMap R K s * algebraMap R K π) =
        algebraMap (O v) K (algebraMap R (O v) s * algebraMap R (O v) t *
          algebraMap R (O v) a) := by
      rw [algebraMap_apply v s, algebraMap_apply v π, ← map_mul, ← map_mul, ← hπu, hot]
      congr 1
      have hu1 : ((πu⁻¹ : (O v)ˣ) : O v) * (πu : O v) = 1 := Units.inv_mul πu
      linear_combination (ϖ v ^ n * ot * algebraMap R (O v) a * algebraMap R (O v) s) * hu1
    exact mul_right_cancel₀ (mul_ne_zero hsK hπK) (key.trans key2.symm)

  refine ⟨algebraMap R K y * x, Hp, fun v hv => ⟨?_, fun hvT => Hv v hv M
    (Ideal.le_of_dvd (Finset.dvd_prod_of_mem _ hvT))⟩⟩
  obtain ⟨o, ho⟩ := Hv v hv 0 (by rw [pow_zero, Ideal.one_eq_top]; exact le_top)
  exact ⟨o, by rw [ho, pow_zero, one_mul]⟩

end DedekindLocal
