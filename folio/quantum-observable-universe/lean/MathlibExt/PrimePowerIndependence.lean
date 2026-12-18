import Mathlib.NumberTheory.Padics.PadicVal.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Prime powers are multiplicatively independent in `ℚˣ`

The geometric (prime) side of the explicit formula, in its algebraic core. If a finite
product of integer powers of distinct primes equals `1` in `ℚ`, every exponent is zero:

  `∏_{p ∈ s} p^{a_p} = 1  ⟹  a_p = 0 for all p ∈ s`.

This is unique factorisation in `ℚˣ`, read off with the `q`-adic valuation: applying
`padicValRat q` to the product returns the exponent `a_q`. No real numbers are used.
`QOU.Transcendental.Zeta.SpectralLinearIndependence` exponentiates it into the
`ℚ`-linear independence of `{log p}`, the statement that is dual, across the explicit
formula, to the conjectured linear independence of the ordinates of the zeros of `ζ`.

Sorry-free, axiom-free; only `ℕ`, `ℤ`, `ℚ`.
-/

namespace MathlibExt.PrimePowerIndependence

/-- The `q`-adic valuation of an integer power of a prime `p`: it is `a` when `p = q` and `0`
otherwise. -/
theorem padicValRat_prime_zpow (q p : ℕ) [Fact q.Prime] (hp : p.Prime) (a : ℤ) :
    padicValRat q ((p : ℚ) ^ a) = if p = q then a else 0 := by
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have hv : padicValRat q (p : ℚ) = if p = q then 1 else 0 := by
    split_ifs with h
    · subst h; exact padicValRat.self hp.one_lt
    · haveI : Fact p.Prime := ⟨hp⟩
      rw [padicValRat.of_nat, padicValNat_primes (Ne.symm h)]; rfl
  rcases a with n | n
  · simp only [Int.ofNat_eq_coe, zpow_natCast]
    rw [padicValRat.pow hp0, hv]; split_ifs <;> simp
  · rw [zpow_negSucc, padicValRat.inv, padicValRat.pow hp0, hv]
    split_ifs <;> simp [Int.negSucc_eq]

/-- The `q`-adic valuation of a finite product of prime powers is the sum of the exponents of
the factors equal to `q`. -/
theorem padicValRat_prod {ι : Type*} [DecidableEq ι] (q : ℕ) [Fact q.Prime] (s : Finset ι) (f : ι → ℕ)
    (hf : ∀ i ∈ s, (f i).Prime) (a : ι → ℤ) :
    padicValRat q (∏ i ∈ s, (f i : ℚ) ^ a i) = ∑ i ∈ s, if f i = q then a i else 0 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hjs ih =>
    have hjP : (f j).Prime := hf j (Finset.mem_insert_self j s)
    have hsP : ∀ i ∈ s, (f i).Prime := fun i hi => hf i (Finset.mem_insert_of_mem hi)
    have hne : ∀ i ∈ s, (f i : ℚ) ^ a i ≠ 0 := fun i hi =>
      zpow_ne_zero _ (by exact_mod_cast (hsP i hi).ne_zero)
    rw [Finset.prod_insert hjs, Finset.sum_insert hjs,
      padicValRat.mul (zpow_ne_zero _ (by exact_mod_cast hjP.ne_zero))
        (Finset.prod_ne_zero_iff.mpr hne),
      padicValRat_prime_zpow q (f j) hjP, ih hsP]

/-- **Unique factorisation in `ℚˣ`.** If `∏_{i ∈ s} p_i^{a_i} = 1` for distinct primes `p_i`,
every exponent vanishes. -/
theorem exponents_eq_zero_of_prod_eq_one {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → ℕ)
    (hf : ∀ i ∈ s, (f i).Prime) (hinj : Set.InjOn f s) (a : ι → ℤ)
    (h : ∏ i ∈ s, (f i : ℚ) ^ a i = 1) : ∀ j ∈ s, a j = 0 := by
  intro j hj
  haveI : Fact (f j).Prime := ⟨hf j hj⟩
  have hv := padicValRat_prod (f j) s f hf a
  rw [h, padicValRat.one, Finset.sum_eq_single j (fun i hi hij => if_neg
      (fun hfe => hij (hinj hi hj hfe))) (fun hj' => absurd hj hj'), if_pos rfl] at hv
  exact hv.symm

/-- The same statement indexed by `Nat.Primes`. -/
theorem primes_exponents_eq_zero_of_prod_eq_one (s : Finset Nat.Primes) (a : Nat.Primes → ℤ)
    (h : ∏ p ∈ s, ((p : ℕ) : ℚ) ^ a p = 1) : ∀ p ∈ s, a p = 0 :=
  exponents_eq_zero_of_prod_eq_one s (fun p => (p : ℕ)) (fun p _ => p.2)
    (fun _ _ _ _ h => Subtype.ext h) a h

end MathlibExt.PrimePowerIndependence
