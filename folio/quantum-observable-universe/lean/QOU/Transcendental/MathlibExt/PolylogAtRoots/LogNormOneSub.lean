import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import MathlibExt.OneSubPrimitiveRoot
import QOU.Transcendental.MathlibExt.PolylogAtRoots.UnitLogs

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The logarithm of `|1 - ζ|`

A power of `1 - ζ` is a unit of the cyclotomic field, or a unit times a prime factor of `N`. So `log |1 - ζ|` lies in
the rational span of the logarithms of a fundamental system of units and of the primes that divide `N`.

Archimedean step: T3 `log_norm_one_sub_mem`: the logarithm of the absolute value.
-/

set_option autoImplicit false

open NumberField

/-- The real part of the value: `log |1 - ζ|` in terms of units and primes. -/
theorem log_norm_one_sub_mem {N : ℕ} (hN : 1 ≤ N) (K : Type) [Field K] [NumberField K]
    [IsCyclotomicExtension {N} ℚ K] (φ : K →+* ℂ) {ζ : ℂ} (hζ : ζ ^ N = 1) (h1 : ζ ≠ 1) :
    Real.log ‖1 - ζ‖ ∈ Submodule.span ℚ
      (Set.range (Sum.elim (fun i : Fin (Units.rank K) => Real.log ‖φ (Units.fundSystem K i : 𝓞 K)‖)
        (fun p : N.primeFactors => Real.log (p : ℕ)))) := by
  haveI : NeZero N := ⟨by omega⟩
  have hprim := IsCyclotomicExtension.zeta_spec N ℚ K
  have hprim' := hprim.map_of_injective φ.injective
  obtain ⟨i, -, hi⟩ := hprim'.eq_pow_of_pow_eq_one hζ
  let η : 𝓞 K := ⟨IsCyclotomicExtension.zeta N ℚ K, hprim.isIntegral (by omega)⟩ ^ i
  have hη : φ (η : K) = ζ := by simp [η, ← hi]
  have hinj : Function.Injective fun x : 𝓞 K => φ (x : K) := φ.injective.comp RingOfIntegers.coe_injective
  have hηN : η ^ N = 1 := hinj (by simp [hη, hζ])
  have hη1 : η ≠ 1 := fun h => h1 (by rw [← hη, h]; simp)
  have hpr := IsPrimitiveRoot.orderOf η
  have hdvd : orderOf η ∣ N := orderOf_dvd_of_pow_eq_one hηN
  have hm0 : orderOf η ≠ 0 := fun h => by rw [h, zero_dvd_iff] at hdvd; omega
  have hm1 : orderOf η ≠ 1 := fun h => hη1 (orderOf_eq_one_iff.1 h)
  obtain ⟨u, c, hc, huc⟩ := hpr.one_sub_pow_totient (by omega)
  have hval : (1 - ζ) ^ (orderOf η).totient = φ (u : 𝓞 K) * c := by
    have := congrArg (fun x : 𝓞 K => φ (x : K)) huc
    simpa [hη] using this
  have hu0 : ‖φ (u : 𝓞 K)‖ ≠ 0 := by simp [RingOfIntegers.coe_eq_zero_iff]
  have hc0 : (c : ℝ) ≠ 0 := by
    rcases hc with rfl | hc
    · simp
    · exact_mod_cast (Nat.prime_of_mem_primeFactors hc).ne_zero
  have hlog : ((orderOf η).totient : ℚ) • Real.log ‖1 - ζ‖ = Real.log ‖φ (u : 𝓞 K)‖ + Real.log c := by
    rw [← Real.log_mul hu0 hc0, Nat.cast_smul_eq_nsmul, nsmul_eq_mul, ← Real.log_pow, ← norm_pow, hval, norm_mul,
      Complex.norm_natCast]
  have ht0 : ((orderOf η).totient : ℚ) ≠ 0 := by exact_mod_cast (Nat.totient_pos.2 (Nat.pos_of_ne_zero hm0)).ne'
  rw [← Submodule.smul_mem_iff _ ht0, hlog]
  refine Submodule.add_mem _ (Submodule.span_mono ?_ (mem_span_log_units φ u)) ?_
  · rintro _ ⟨j, rfl⟩; exact ⟨Sum.inl j, rfl⟩
  · rcases hc with rfl | hc
    · simp
    · exact Submodule.subset_span ⟨Sum.inr ⟨c, Nat.primeFactors_mono hdvd (by omega) hc⟩, rfl⟩
