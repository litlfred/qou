import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import QOU.Transcendental.MathlibExt.PolylogAtRoots.ArgOneSub
import QOU.Transcendental.MathlibExt.PolylogAtRoots.LogNormOneSub
import QOU.Transcendental.MathlibExt.PolylogAtRoots.WeightOneValue

/-!
# The bound of Deligne and Goncharov in weight one

The words of weight one are `(1, ζ)` with `ζ ^ N = 1` and `ζ ≠ 1`, and the value is `-log (1 - ζ)`. Its imaginary
part is a rational multiple of `π`. For the real part let `ζ` have order `m`. A power of `1 - ζ` is a unit of the `N`-th
cyclotomic field, or a unit times a prime factor of `m`. So `log |1 - ζ|` lies in the rational span of

* the logarithms of a fundamental system of units, `φ(N)/2 - 1` numbers by Dirichlet's unit theorem, and
* the numbers `log p` for the `ν(N)` primes `p` that divide `N`.

With `π i` this gives `φ(N)/2 + ν(N)`, which is `D(1, N)`. For `N = 2` the only value is `-log 2`, and for `N = 1`
there is none.

Archimedean step: T3 `deligneGoncharovBound_one`: the argument of `1 - ζ` is a rational multiple of `π`.
-/

set_option autoImplicit false

open Filter Topology NumberField

/-- **The bound of Deligne and Goncharov holds in weight one**, for every level `N`: the values of the convergent
words of weight one at the `N`-th roots of unity span a rational space of dimension at most `D(1, N)`.

Cited result: arxiv-0810.1064v1#proposition:1 (part; missing: the weights above one at a general level) -/
theorem deligneGoncharovBound_one (N : ℕ) : DeligneGoncharovBound 1 N := by
  intro hN
  have hval : ∀ v ∈ {v | ∃ l : List (ℕ × ℂ), IsPolylogWord N 1 l ∧ Tendsto (polylogSum l) atTop (𝓝 v)},
      ∃ ζ : ℂ, ζ ^ N = 1 ∧ ζ ≠ 1 ∧ v = -Complex.log (1 - ζ) := by
    rintro v ⟨l, hl, hv⟩
    obtain ⟨ζ, rfl, hζ, h1⟩ := hl.of_weight_one
    exact ⟨ζ, hζ, h1, eq_neg_log_of_tendsto_polylogSum
      ((pow_eq_one_iff_of_nonneg (norm_nonneg ζ) (by omega : N ≠ 0)).1 (by rw [← norm_pow, hζ, norm_one])) h1 hv⟩
  have key : ∀ {ι : Type} [Fintype ι] (b : ι → ℂ),
      (∀ ζ : ℂ, ζ ^ N = 1 → ζ ≠ 1 → Complex.log (1 - ζ) ∈ Submodule.span ℚ (Set.range b)) →
      Module.finrank ℚ (polylogSpan 1 N) ≤ Fintype.card ι := fun {ι} _ b hb => by
    haveI : FiniteDimensional ℚ (Submodule.span ℚ (Set.range b)) :=
      FiniteDimensional.span_of_finite ℚ (Set.finite_range b)
    refine (Submodule.finrank_mono (Submodule.span_le.2 fun v hv => ?_)).trans (finrank_range_le_card b)
    obtain ⟨ζ, hζ, h1, rfl⟩ := hval v hv
    exact Submodule.neg_mem _ (hb ζ hζ h1)
  rw [dgNumber_one]
  split_ifs with hN1 hN2
  · subst hN1
    exact_mod_cast key (ι := Empty) (fun _ => 0) fun ζ hζ h1 => absurd (by simpa using hζ) h1
  · subst hN2
    have h := key (ι := Unit) (fun _ => Complex.log 2) fun ζ hζ h1 => ?_
    · exact_mod_cast h
    have h2 : ζ = -1 := by
      rcases mul_eq_zero.1 (show (ζ - 1) * (ζ + 1) = 0 by linear_combination hζ) with h | h
      · exact absurd (sub_eq_zero.1 h) h1
      · exact eq_neg_of_add_eq_zero_left h
    refine Submodule.subset_span ⟨(), ?_⟩
    rw [h2]; norm_num
  · haveI : NeZero N := ⟨by omega⟩
    let K := CyclotomicField N ℚ
    haveI : IsCyclotomicExtension {N} ℚ K := inferInstanceAs (IsCyclotomicExtension {N} ℚ (CyclotomicField N ℚ))
    obtain ⟨φ⟩ : Nonempty (K →+* ℂ) := inferInstance
    have hrank : Units.rank K = N.totient / 2 - 1 := by
      rw [Units.rank, InfinitePlace.card_eq_nrRealPlaces_add_nrComplexPlaces,
        IsCyclotomicExtension.Rat.nrRealPlaces_eq_zero (n := N) K (by omega),
        IsCyclotomicExtension.Rat.nrComplexPlaces_eq_totient_div_two (n := N), zero_add]
    have htot : 1 ≤ N.totient / 2 := by
      have h1 := Nat.totient_even (n := N) (by omega)
      have h2 := Nat.totient_pos.2 (show 0 < N by omega)
      obtain ⟨k, hk⟩ := h1
      omega
    set b₀ : Fin (Units.rank K) ⊕ N.primeFactors → ℝ :=
      Sum.elim (fun i => Real.log ‖φ (Units.fundSystem K i : 𝓞 K)‖) (fun p => Real.log (p : ℕ)) with hb₀
    have h := key (ι := (Fin (Units.rank K) ⊕ N.primeFactors) ⊕ Unit)
      (Sum.elim (fun j => (b₀ j : ℂ)) fun _ => Real.pi * Complex.I) fun ζ hζ h1 => ?_
    · rw [Fintype.card_sum, Fintype.card_sum, Fintype.card_fin, Fintype.card_coe, Fintype.card_unit, hrank] at h
      exact_mod_cast h.trans (by omega)
    · obtain ⟨r, hr⟩ := arg_one_sub_mem hN hζ h1
      have hre := log_norm_one_sub_mem hN K φ hζ h1
      have hre' : (Real.log ‖1 - ζ‖ : ℂ) ∈ Submodule.span ℚ (Set.range fun j => (b₀ j : ℂ)) := by
        have := Submodule.mem_map_of_mem (f := (Complex.ofRealAm.restrictScalars ℚ).toLinearMap) hre
        rw [Submodule.map_span, ← Set.range_comp] at this
        exact this
      rw [show Complex.log (1 - ζ) = (Real.log ‖1 - ζ‖ : ℂ) + r • (Real.pi * Complex.I : ℂ) by
        rw [Complex.log, hr, Rat.smul_def]; push_cast; ring]
      refine Submodule.add_mem _ (Submodule.span_mono ?_ hre')
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨Sum.inr (), rfl⟩))
      rintro _ ⟨j, rfl⟩; exact ⟨Sum.inl j, rfl⟩
