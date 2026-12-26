import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval

/-!
# The elements `1 - ζ` for a root of unity `ζ`

In an integral domain let `ζ` be a primitive `m`-th root of unity, `m ≥ 2`. The elements `1 - μ`, for the primitive
`m`-th roots `μ`, are all associated: each `μ` is a power of `ζ` and `ζ` is a power of `μ`. Their product is the value
at `1` of the cyclotomic polynomial, which is `p` when `m` is a power of a prime `p` and `1` otherwise. So a power of
`1 - ζ` is a unit, or a unit times a prime factor of `m`.

* `IsPrimitiveRoot.associated_one_sub`: the elements `1 - μ` are associated.
* `IsPrimitiveRoot.one_sub_pow_totient`: `(1 - ζ) ^ φ(m) = u c` with a unit `u` and `c` equal to `1` or to a prime
  factor of `m`.
-/

set_option autoImplicit false

open Polynomial

variable {R : Type*} [CommRing R] [IsDomain R]

theorem IsPrimitiveRoot.one_sub_dvd {ζ μ : R} {m : ℕ} (hm : m ≠ 0) (hζ : IsPrimitiveRoot ζ m) (hμ : μ ^ m = 1) :
    1 - ζ ∣ 1 - μ := by
  haveI : NeZero m := ⟨hm⟩
  obtain ⟨i, -, rfl⟩ := hζ.eq_pow_of_pow_eq_one hμ
  simpa using sub_dvd_pow_sub_pow 1 ζ i

/-- The elements `1 - μ`, for the primitive `m`-th roots of unity `μ`, are associated. -/
theorem IsPrimitiveRoot.associated_one_sub {ζ μ : R} {m : ℕ} (hm : m ≠ 0) (hζ : IsPrimitiveRoot ζ m)
    (hμ : IsPrimitiveRoot μ m) : Associated (1 - ζ) (1 - μ) :=
  associated_of_dvd_dvd (hζ.one_sub_dvd hm hμ.pow_eq_one) (hμ.one_sub_dvd hm hζ.pow_eq_one)

/-- **A power of `1 - ζ` is a unit, or a unit times a prime factor of the order of `ζ`.** -/
theorem IsPrimitiveRoot.one_sub_pow_totient {ζ : R} {m : ℕ} (hm : 2 ≤ m) (hζ : IsPrimitiveRoot ζ m) :
    ∃ (u : Rˣ) (c : ℕ), (c = 1 ∨ c ∈ m.primeFactors) ∧ (1 - ζ) ^ m.totient = u * c := by
  have hm0 : m ≠ 0 := by omega
  have hprod : eval 1 (cyclotomic m R) = ∏ μ ∈ primitiveRoots m R, (1 - μ) := by
    rw [cyclotomic_eq_prod_X_sub_primitiveRoots hζ, eval_prod]
    exact Finset.prod_congr rfl fun μ _ => by simp
  have hass : Associated (∏ _μ ∈ primitiveRoots m R, (1 - ζ)) (∏ μ ∈ primitiveRoots m R, (1 - μ)) :=
    Associated.prod _ _ _ fun μ hμ => hζ.associated_one_sub hm0 (isPrimitiveRoot_of_mem_primitiveRoots hμ)
  rw [Finset.prod_const, hζ.card_primitiveRoots, ← hprod] at hass
  obtain ⟨u, hu⟩ := hass.symm
  by_cases hp : ∃ p k : ℕ, p.Prime ∧ p ^ k = m
  · obtain ⟨p, k, hp, rfl⟩ := hp
    haveI := Fact.mk hp
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by rcases k with _ | k <;> simp_all⟩
    refine ⟨u, p, Or.inr ?_, ?_⟩
    · rw [Nat.primeFactors_prime_pow (Nat.succ_ne_zero j) hp]; simp
    · rw [← hu, eval_one_cyclotomic_prime_pow, mul_comm]
  · refine ⟨u, 1, Or.inl rfl, ?_⟩
    rw [← hu, eval_one_cyclotomic_not_prime_pow fun {p} hp' k h => hp ⟨p, k, hp', h⟩]
    simp
