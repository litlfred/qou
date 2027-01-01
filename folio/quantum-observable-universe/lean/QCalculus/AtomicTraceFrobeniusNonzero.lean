import QCalculus.AtomicTraceFactorCyclotomic

/-!
# The atomic Markov trace does not vanish at `ζ_{2p}`, for any prime `p`

Bean `qou-uf8n`. `QCalculus.AtomicTraceFactorCyclotomic` proves that `Φ_{2p}` divides none
of the integer numerators of the factors of the atomic Markov trace. This file finishes
the argument:

1. **`P = NUM / G`, ring-first.** The file works over a commutative ring `R` and never
   divides. The Markov parameter `z`, the Hecke parameter `h` and the flavour split `δ`
   enter through the relations that define them with `q = u²`:
   `(q²+1)·z = q³`, `q·h = q² - 1`, `3q⁴·δ = (q-1)²(q⁴-1)`, and the `averaged_weighted`
   factor `w = z - h(1/2 - δ/4)` through `4w = 4z - 2h + hδ`. From these, each interface
   factor `t` satisfies `d(u)·t = n(u)` with `n` an integer polynomial and
   `d = c·u^i·(u⁴+1)^j` (`positive_cleared` … `averagedWeighted_cleared`). Multiplying
   out, the atomic trace `T` satisfies `atomicDen Z N u · T = aeval u (atomicNum Z N)`
   (`atomicDen_mul_atomicTrace`): this is `P = NUM / G` with the denominator cleared.
2. **No `Φ_{2p}` divides `NUM`.** `Φ_{2p}` is irreducible in `ℤ[X]`, hence prime (`ℤ[X]`
   is a UFD), so it divides the product `atomicNum Z N` only if it divides a factor;
   the factor lemmas exclude each one (`cyclotomic_two_mul_prime_not_dvd_atomicNum`).
3. **`Frob_p ≠ 0`.** Let `ζ` be a primitive `2p`-th root of unity in a domain of
   characteristic zero. If `F(ζ) = 0` for an integer polynomial `F`, the minimal
   polynomial of `ζ` over `ℤ` divides both `F` and `Φ_{2p}` (as `Φ_{2p}(ζ) = 0`); both
   are irreducible, so `Φ_{2p} ∣ F`. Hence `NUM(ζ) ≠ 0`, and since `atomicDen · T = NUM`,
   `T ≠ 0` (`atomicTrace_ne_zero_at_primitiveRoot`), for every `(Z, N)` and every prime
   `p`, with no bound on the mass. Separately the denominator does not vanish at `ζ`
   (`atomicDen_ne_zero_at_primitiveRoot`: `ζ ≠ 0`, and `ζ⁴ + 1 = 0` would give `ζ⁸ = 1`,
   so `2p ∣ 8`, so `p = 2` and `ζ⁴ = 1`), so the factors are finite there: no pole.

## Inputs this file takes as definitions, not as theorems

* The shape of the trace: `τ_p^Z · τ_n^N · (positive)^(Z-1) · (negative)^(N-1)`,
  times one `averaged_weighted` factor when `Z ≥ 1` and `N ≥ 1`. This is the production
  closed form (`computations/closed_form_tau_M.py`, `canonical_interface_kinds` under the
  canonical `bring_color_weighted` convention), copied here; it is not re-derived from a
  Lean Markov trace.
* The nucleon traces `τ_p`, `τ_n`, entered through `4u¹⁸(u⁴+1)²·τ_p = tauPNum(u)` and
  `4u¹⁸·τ_n = tauNNum(u)`. The numerators are the polynomials of
  `AtomicTraceFactorCyclotomic`, copied from the probe's output; the denominators are
  copied from the same output (`habiro-frobenius-all-primes-probe.witness.json`,
  `G_at_minus_one_proof`).

The interface factors, by contrast, are entered through the defining relations of `z`,
`h` and `δ`, and their cleared `NUM / G` form is proved here.
-/

namespace QCalculus.AtomicTraceFrobeniusNonzero

open Polynomial QCalculus.AtomicTraceFactorCyclotomic

variable {R : Type*} [CommRing R]

/-- The values at `u` (`q = u²`) of the quantities the atomic trace is built from, with
the relations that define them. No division: each quantity is pinned by a relation. -/
structure TraceData (u : R) where
  /-- proton trace `τ_p` -/
  tp : R
  /-- neutron trace `τ_n` -/
  tn : R
  /-- Markov parameter `z` -/
  z : R
  /-- Hecke parameter `h` -/
  h : R
  /-- flavour split `δ` -/
  δ : R
  /-- the `averaged_weighted` interface factor `z - h(1/2 - δ/4)` -/
  w : R
  tp_rel : 4 * u ^ 18 * (u ^ 4 + 1) ^ 2 * tp = aeval u tauPNum
  tn_rel : 4 * u ^ 18 * tn = aeval u tauNNum
  z_rel : ((u ^ 2) ^ 2 + 1) * z = (u ^ 2) ^ 3
  h_rel : u ^ 2 * h = (u ^ 2) ^ 2 - 1
  δ_rel : 3 * (u ^ 2) ^ 4 * δ = (u ^ 2 - 1) ^ 2 * ((u ^ 2) ^ 4 - 1)
  w_rel : 4 * w = 4 * z - 2 * h + h * δ

/-- Whether an atom with `Z` protons and `N` neutrons has a proton–neutron interface. -/
def mixed (Z N : ℕ) : Prop := 0 < Z ∧ 0 < N

instance (Z N : ℕ) : Decidable (mixed Z N) := by unfold mixed; infer_instance

variable {u : R}

/-- The atomic Markov trace in the production closed form: `τ_p^Z τ_n^N z^(Z-1)
(z - h)^(N-1)`, times `w` when the atom is mixed. -/
def atomicTrace (Z N : ℕ) (d : TraceData u) : R :=
  d.tp ^ Z * d.tn ^ N * d.z ^ (Z - 1) * (d.z - d.h) ^ (N - 1) *
    (if mixed Z N then d.w else 1)

/-- The constant numerator of the `negative` kind. -/
noncomputable def negativeNum : ℤ[X] := 1

/-- `NUM`: the integer numerator of the atomic trace. -/
noncomputable def atomicNum (Z N : ℕ) : ℤ[X] :=
  tauPNum ^ Z * tauNNum ^ N * positiveNum ^ (Z - 1) * negativeNum ^ (N - 1) *
    (if mixed Z N then averagedWeightedNum else 1)

/-- The denominator of the atomic trace, a product of `c · u^i · (u⁴+1)^j`. -/
def atomicDen (Z N : ℕ) (u : R) : R :=
  (4 * u ^ 18 * (u ^ 4 + 1) ^ 2) ^ Z * (4 * u ^ 18) ^ N * (u ^ 4 + 1) ^ (Z - 1) *
    (u ^ 2 * (u ^ 4 + 1)) ^ (N - 1) *
    (if mixed Z N then 12 * u ^ 10 * (u ^ 4 + 1) else 1)

/-- `positive` (`z`): `(u⁴+1)·z = u⁶`. -/
theorem positive_cleared (d : TraceData u) : (u ^ 4 + 1) * d.z = aeval u positiveNum := by
  simp only [positiveNum, map_pow, aeval_X]
  linear_combination d.z_rel

/-- `negative` (`z - h`): `u²(u⁴+1)·(z - h) = 1`. -/
theorem negative_cleared (d : TraceData u) :
    u ^ 2 * (u ^ 4 + 1) * (d.z - d.h) = aeval u negativeNum := by
  simp only [negativeNum, map_one]
  linear_combination u ^ 2 * d.z_rel - (u ^ 4 + 1) * d.h_rel

/-- `averaged_weighted` (`w`): `12u¹⁰(u⁴+1)·w = n(u)`, up to the factor `4`. -/
theorem averagedWeighted_cleared_four (d : TraceData u) :
    4 * (12 * u ^ 10 * (u ^ 4 + 1) * d.w) = 4 * aeval u averagedWeightedNum := by
  simp only [averagedWeightedNum, map_add, map_sub, map_mul, map_pow, aeval_X, map_one,
    map_ofNat]
  linear_combination (12 * u ^ 10 * (u ^ 4 + 1)) * d.w_rel + 48 * u ^ 10 * d.z_rel
    - 24 * u ^ 8 * (u ^ 4 + 1) * d.h_rel + 12 * (u ^ 4 + 1) * d.δ * u ^ 8 * d.h_rel
    + 4 * (u ^ 4 + 1) * (u ^ 4 - 1) * d.δ_rel

/-- `averaged_weighted` (`w`): `12u¹⁰(u⁴+1)·w = n(u)`, in a domain of characteristic zero. -/
theorem averagedWeighted_cleared [IsDomain R] [CharZero R] (d : TraceData u) :
    12 * u ^ 10 * (u ^ 4 + 1) * d.w = aeval u averagedWeightedNum :=
  mul_left_cancel₀ (by norm_num : (4 : R) ≠ 0) (averagedWeighted_cleared_four d)

/-- **`P = NUM / G`**, denominator cleared: `atomicDen · T = NUM(u)`. -/
theorem atomicDen_mul_atomicTrace [IsDomain R] [CharZero R] (Z N : ℕ) (d : TraceData u) :
    atomicDen Z N u * atomicTrace Z N d = aeval u (atomicNum Z N) := by
  have key : atomicDen Z N u * atomicTrace Z N d =
      (4 * u ^ 18 * (u ^ 4 + 1) ^ 2 * d.tp) ^ Z * (4 * u ^ 18 * d.tn) ^ N *
        ((u ^ 4 + 1) * d.z) ^ (Z - 1) * (u ^ 2 * (u ^ 4 + 1) * (d.z - d.h)) ^ (N - 1) *
        (if mixed Z N then 12 * u ^ 10 * (u ^ 4 + 1) * d.w else 1) := by
    unfold atomicDen atomicTrace
    split_ifs <;> simp only [mul_pow] <;> ring
  rw [key, d.tp_rel, d.tn_rel, positive_cleared, negative_cleared, atomicNum]
  split_ifs
  · rw [averagedWeighted_cleared]; simp only [map_mul, map_pow]
  · simp only [map_mul, map_pow, map_one]

/-- `Φ_{2p}` is prime in `ℤ[X]`. -/
theorem cyclotomic_two_mul_prime_prime (p : ℕ) (hp : p.Prime) :
    Prime (cyclotomic (2 * p) ℤ) :=
  (cyclotomic.irreducible (by have := hp.pos; omega)).prime

/-- **No `Φ_{2p}` divides `NUM`**, for any `(Z, N)` and any prime `p`. -/
theorem cyclotomic_two_mul_prime_not_dvd_atomicNum (p : ℕ) (hp : p.Prime) (Z N : ℕ) :
    ¬ cyclotomic (2 * p) ℤ ∣ atomicNum Z N := by
  have hP := cyclotomic_two_mul_prime_prime p hp
  have h1 : ¬ cyclotomic (2 * p) ℤ ∣ 1 := hP.not_dvd_one
  have hneg : ¬ cyclotomic (2 * p) ℤ ∣ negativeNum := h1
  intro h
  rw [atomicNum] at h
  rcases hP.dvd_or_dvd h with h | h
  · rcases hP.dvd_or_dvd h with h | h
    · rcases hP.dvd_or_dvd h with h | h
      · rcases hP.dvd_or_dvd h with h | h
        · exact cyclotomic_two_mul_prime_not_dvd_tauPNum p hp (hP.dvd_of_dvd_pow h)
        · exact cyclotomic_two_mul_prime_not_dvd_tauNNum p hp (hP.dvd_of_dvd_pow h)
      · exact cyclotomic_two_mul_prime_not_dvd_positiveNum p hp (hP.dvd_of_dvd_pow h)
    · exact hneg (hP.dvd_of_dvd_pow h)
  · split_ifs at h
    · exact cyclotomic_two_mul_prime_not_dvd_averagedWeightedNum p hp h
    · exact h1 h

section AtRoot

variable [IsDomain R] [CharZero R] {p : ℕ} {ζ : R}

/-- An integer polynomial not divisible by `Φ_{2p}` does not vanish at a primitive
`2p`-th root of unity: the minimal polynomial of `ζ` over `ℤ` would divide both it and
`Φ_{2p}`, and both are irreducible. -/
theorem aeval_ne_zero_of_not_dvd (hp : p.Prime) (hζ : IsPrimitiveRoot ζ (2 * p))
    {F : ℤ[X]} (hF : ¬ cyclotomic (2 * p) ℤ ∣ F) : aeval ζ F ≠ 0 := by
  have hpos : 0 < 2 * p := by have := hp.pos; omega
  have hint := hζ.isIntegral hpos
  have hΦ : aeval ζ (cyclotomic (2 * p) ℤ) = 0 := by
    have := (hζ.isRoot_cyclotomic hpos).eq_zero
    rw [← map_cyclotomic_int, eval_map] at this
    simpa [aeval_def, algebraMap_int_eq] using this
  have hm : minpoly ℤ ζ ∣ cyclotomic (2 * p) ℤ := minpoly.isIntegrallyClosed_dvd hint hΦ
  have hsym : cyclotomic (2 * p) ℤ ∣ minpoly ℤ ζ :=
    (minpoly.irreducible hint).dvd_symm (cyclotomic.irreducible hpos) hm
  intro h
  exact hF (hsym.trans (minpoly.isIntegrallyClosed_dvd hint h))

/-- **`Frob_p ≠ 0`.** The atomic Markov trace does not vanish at a primitive `2p`-th
root of unity, for every atom `(Z, N)` and every prime `p`. -/
theorem atomicTrace_ne_zero_at_primitiveRoot (hp : p.Prime)
    (hζ : IsPrimitiveRoot ζ (2 * p)) (Z N : ℕ) (d : TraceData ζ) :
    atomicTrace Z N d ≠ 0 := by
  intro h0
  apply aeval_ne_zero_of_not_dvd hp hζ (cyclotomic_two_mul_prime_not_dvd_atomicNum p hp Z N)
  rw [← atomicDen_mul_atomicTrace Z N d, h0, mul_zero]

omit [IsDomain R] in
/-- A primitive `2p`-th root of unity is not a root of `u⁴ + 1`. -/
theorem pow_four_add_one_ne_zero (hp : p.Prime) (hζ : IsPrimitiveRoot ζ (2 * p)) :
    ζ ^ 4 + 1 ≠ 0 := by
  intro h
  have h4 : ζ ^ 4 = -1 := eq_neg_of_add_eq_zero_left h
  have h8 : ζ ^ 8 = 1 := by
    rw [show (8 : ℕ) = 4 * 2 by norm_num, pow_mul, h4]; norm_num
  have hdvd : 2 * p ∣ 8 := hζ.dvd_of_pow_eq_one 8 h8
  have hp2 : p = 2 := by
    have : p ∣ 2 ^ 2 := by
      obtain ⟨k, hk⟩ := hdvd
      exact ⟨k, by linarith⟩
    exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).1 (hp.dvd_of_dvd_pow this)
  subst hp2
  have h1 : ζ ^ 4 = 1 := hζ.pow_eq_one
  rw [h1] at h4
  have : (2 : R) = 0 := by linear_combination h4
  exact two_ne_zero this

/-- No pole: the denominator does not vanish at a primitive `2p`-th root of unity. -/
theorem atomicDen_ne_zero_at_primitiveRoot (hp : p.Prime) (hζ : IsPrimitiveRoot ζ (2 * p))
    (Z N : ℕ) : atomicDen Z N ζ ≠ 0 := by
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by have := hp.pos; omega)
  have h4 := pow_four_add_one_ne_zero hp hζ
  have h12 : (12 : R) ≠ 0 := by norm_num
  have h4' : (4 : R) ≠ 0 := by norm_num
  rw [atomicDen]
  split_ifs <;> simp [hζ0, h4, h12, h4']

end AtRoot

end QCalculus.AtomicTraceFrobeniusNonzero
