import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# No cyclotomic `Φ_{2p}` divides a factor of the atomic Markov trace

Bean `qou-uf8n` (from `qou-lwyo`). `computations/probes/habiro_frobenius_all_primes_probe.py`
shows that the atomic Markov trace, written in `u` with `q = u²`, is `P = NUM / G` where
`G` is a monomial and `NUM` is a product of powers of six fixed integer polynomials
(the proton and neutron traces `τ_p`, `τ_n` and the four interface kinds). The value
`Frob_p = P(ζ_{2p}) / denom(ζ_{2p})` vanishes at a prime `p` only if `Φ_{2p}` divides
`NUM`, and because `Φ_{2p}` is irreducible over `ℚ` with `Φ_{2p}(0) ≠ 0`, only if it
divides one of the six.

This file proves, for five of the six numerators and **every prime `p`**, that
`Φ_{2p}` does not divide it. (The sixth, the `negative` kind, has a constant
numerator, so there is nothing to prove.) The polynomials are copied from the
probe's own output; this file does not re-derive them from the trace.

## The proof

1. **Degree.** `Φ_{2p} ∣ F` with `F ≠ 0` forces `φ(2p) ≤ deg F`, and `φ(2p) = p - 1`
   for odd `p` (`2` for `p = 2`). So only primes `p ≤ deg F + 1` can divide.
2. **Finitely many certificates.** For each remaining prime, a prime `ℓ ≡ 1 (mod 2p)`
   and a primitive `2p`-th root of unity `r` in `ZMod ℓ` with `F(r) ≠ 0` in `ZMod ℓ`.
   If `Φ_{2p} ∣ F` over `ℤ`, reducing mod `ℓ` gives `F(r) = Φ_{2p}(r) · g(r) = 0`.

## What this does not prove

It does not prove `Frob_p ≠ 0` for the trace itself: the factorisation `P = NUM / G`
and the statement that `NUM` is a product of these factors are established by the
probe (exact sympy), not in Lean.
-/

namespace QCalculus.AtomicTraceFactorCyclotomic

set_option maxRecDepth 4000

open Polynomial

/-! Primes `ℓ` used by the certificates. -/
instance fact_prime_5 : Fact (Nat.Prime 5) := ⟨by norm_num⟩
instance fact_prime_7 : Fact (Nat.Prime 7) := ⟨by norm_num⟩
instance fact_prime_11 : Fact (Nat.Prime 11) := ⟨by norm_num⟩
instance fact_prime_23 : Fact (Nat.Prime 23) := ⟨by norm_num⟩
instance fact_prime_29 : Fact (Nat.Prime 29) := ⟨by norm_num⟩
instance fact_prime_47 : Fact (Nat.Prime 47) := ⟨by norm_num⟩
instance fact_prime_53 : Fact (Nat.Prime 53) := ⟨by norm_num⟩
instance fact_prime_59 : Fact (Nat.Prime 59) := ⟨by norm_num⟩
instance fact_prime_83 : Fact (Nat.Prime 83) := ⟨by norm_num⟩
instance fact_prime_103 : Fact (Nat.Prime 103) := ⟨by norm_num⟩
instance fact_prime_149 : Fact (Nat.Prime 149) := ⟨by norm_num⟩
instance fact_prime_173 : Fact (Nat.Prime 173) := ⟨by norm_num⟩
instance fact_prime_191 : Fact (Nat.Prime 191) := ⟨by norm_num⟩
instance fact_prime_311 : Fact (Nat.Prime 311) := ⟨by norm_num⟩

/-- Reduction mod `ℓ`: a primitive `n`-th root `r` in `ZMod ℓ` with `F(r) ≠ 0`
rules out `Φ_n ∣ F` over `ℤ`. -/
theorem not_dvd_of_primitiveRoot {F : ℤ[X]} {n ℓ : ℕ} [Fact ℓ.Prime] (r : ZMod ℓ)
    (hn : 0 < n) (hr : IsPrimitiveRoot r n)
    (hF : (F.map (Int.castRingHom (ZMod ℓ))).eval r ≠ 0) :
    ¬ cyclotomic n ℤ ∣ F := by
  rintro ⟨g, rfl⟩
  apply hF
  rw [Polynomial.map_mul, map_cyclotomic, eval_mul,
    (IsPrimitiveRoot.isRoot_cyclotomic hn hr).eq_zero, zero_mul]

/-- `IsPrimitiveRoot.mk_of_lt` with the bounded quantifier first, so `decide` can check it. -/
theorem isPrimitiveRoot_of_bounded {M : Type*} [CommMonoid M] (ζ : M) {k : ℕ} (hk : 0 < k)
    (h1 : ζ ^ k = 1) (h : ∀ l < k, 0 < l → ζ ^ l ≠ 1) : IsPrimitiveRoot ζ k :=
  IsPrimitiveRoot.mk_of_lt ζ hk h1 (fun l h0 hl => h l hl h0)

/-- `φ(2p) ≤ d` forces `p ≤ d + 1`. -/
theorem prime_le_of_totient_two_mul_le {p d : ℕ} (hp : p.Prime)
    (h : Nat.totient (2 * p) ≤ d) : p ≤ d + 1 := by
  rcases hp.eq_two_or_odd' with rfl | hodd
  · have : Nat.totient (2 * 2) = 2 := by decide
    omega
  · have hcop : Nat.Coprime 2 p :=
      (Nat.coprime_primes Nat.prime_two hp).mpr (by rintro rfl; exact absurd hodd (by decide))
    rw [Nat.totient_mul hcop, Nat.totient_two, Nat.totient_prime hp, one_mul] at h
    omega

/-- `Φ_{2p} ∣ F`, `F ≠ 0` and `deg F ≤ d` force `p ≤ d + 1`. -/
theorem prime_le_of_cyclotomic_dvd {F : ℤ[X]} {p d : ℕ} (hp : p.Prime) (hF0 : F ≠ 0)
    (hd : F.natDegree ≤ d) (h : cyclotomic (2 * p) ℤ ∣ F) : p ≤ d + 1 := by
  apply prime_le_of_totient_two_mul_le hp
  have := natDegree_le_of_dvd h hF0
  rw [natDegree_cyclotomic] at this
  omega

/-- Numerator of the `tauP` factor, in `u` with `q = u²` (from the probe). -/
noncomputable def tauPNum : ℤ[X] := (X ^ 8 + 1) * (X ^ 36 - 3 * X ^ 32 + 7 * X ^ 28 - 8 * X ^ 24 + 10 * X ^ 20 - 9 * X ^ 16 + 10 * X ^ 12 - 6 * X ^ 8 + 3 * X ^ 4 - 1)

/-- Numerator of the `tauN` factor, in `u` with `q = u²` (from the probe). -/
noncomputable def tauNNum : ℤ[X] := (X ^ 8 + 1) * (X ^ 28 - 3 * X ^ 24 + 4 * X ^ 20 - 4 * X ^ 16 + 5 * X ^ 12 - 4 * X ^ 8 + 3 * X ^ 4 - 1)

/-- Numerator of the `averaged` factor, in `u` with `q = u²` (from the probe). -/
noncomputable def averagedNum : ℤ[X] := X ^ 8 + 1

/-- Numerator of the `aw` factor, in `u` with `q = u²` (from the probe). -/
noncomputable def averagedWeightedNum : ℤ[X] := X ^ 20 - 2 * X ^ 18 + 7 * X ^ 16 - 2 * X ^ 12 + 4 * X ^ 10 + 4 * X ^ 8 + X ^ 4 - 2 * X ^ 2 + 1

/-- Numerator of the `positive` factor, in `u` with `q = u²` (from the probe). -/
noncomputable def positiveNum : ℤ[X] := X ^ 6

/-- **No `Φ_{2p}` divides the `tauP` numerator, for any prime `p`.** -/
theorem cyclotomic_two_mul_prime_not_dvd_tauPNum (p : ℕ) (hp : p.Prime) :
    ¬ cyclotomic (2 * p) ℤ ∣ tauPNum := by
  intro h
  have hF0 : tauPNum ≠ 0 := by
    intro h0
    have := congrArg (eval 1) h0
    simp [tauPNum] at this
  have hd : tauPNum.natDegree ≤ 44 := by
    unfold tauPNum; compute_degree!
  have hle := prime_le_of_cyclotomic_dvd hp hF0 hd h
  revert h
  interval_cases p
  all_goals (try (norm_num at hp; done))
  · exact not_dvd_of_primitiveRoot (ℓ := 5) (2 : ZMod 5) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 7) (3 : ZMod 7) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 11) (2 : ZMod 11) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 29) (4 : ZMod 29) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 23) (5 : ZMod 23) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 53) (4 : ZMod 53) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 103) (22 : ZMod 103) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 191) (166 : ZMod 191) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 47) (5 : ZMod 47) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 59) (2 : ZMod 59) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 311) (142 : ZMod 311) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 149) (4 : ZMod 149) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 83) (2 : ZMod 83) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 173) (4 : ZMod 173) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauPNum]; decide)

/-- **No `Φ_{2p}` divides the `tauN` numerator, for any prime `p`.** -/
theorem cyclotomic_two_mul_prime_not_dvd_tauNNum (p : ℕ) (hp : p.Prime) :
    ¬ cyclotomic (2 * p) ℤ ∣ tauNNum := by
  intro h
  have hF0 : tauNNum ≠ 0 := by
    intro h0
    have := congrArg (eval 1) h0
    simp [tauNNum] at this
  have hd : tauNNum.natDegree ≤ 36 := by
    unfold tauNNum; compute_degree!
  have hle := prime_le_of_cyclotomic_dvd hp hF0 hd h
  revert h
  interval_cases p
  all_goals (try (norm_num at hp; done))
  · exact not_dvd_of_primitiveRoot (ℓ := 5) (2 : ZMod 5) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 7) (3 : ZMod 7) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 11) (8 : ZMod 11) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 29) (4 : ZMod 29) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 23) (5 : ZMod 23) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 53) (4 : ZMod 53) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 103) (22 : ZMod 103) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 191) (166 : ZMod 191) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 47) (5 : ZMod 47) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 59) (2 : ZMod 59) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 311) (142 : ZMod 311) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 149) (4 : ZMod 149) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [tauNNum]; decide)

/-- **No `Φ_{2p}` divides the `averaged` numerator, for any prime `p`.** -/
theorem cyclotomic_two_mul_prime_not_dvd_averagedNum (p : ℕ) (hp : p.Prime) :
    ¬ cyclotomic (2 * p) ℤ ∣ averagedNum := by
  intro h
  have hF0 : averagedNum ≠ 0 := by
    intro h0
    have := congrArg (eval 1) h0
    simp [averagedNum] at this
  have hd : averagedNum.natDegree ≤ 8 := by
    unfold averagedNum; compute_degree!
  have hle := prime_le_of_cyclotomic_dvd hp hF0 hd h
  revert h
  interval_cases p
  all_goals (try (norm_num at hp; done))
  · exact not_dvd_of_primitiveRoot (ℓ := 5) (2 : ZMod 5) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 7) (3 : ZMod 7) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 11) (2 : ZMod 11) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 29) (4 : ZMod 29) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedNum]; decide)

/-- **No `Φ_{2p}` divides the `aw` numerator, for any prime `p`.** -/
theorem cyclotomic_two_mul_prime_not_dvd_averagedWeightedNum (p : ℕ) (hp : p.Prime) :
    ¬ cyclotomic (2 * p) ℤ ∣ averagedWeightedNum := by
  intro h
  have hF0 : averagedWeightedNum ≠ 0 := by
    intro h0
    have := congrArg (eval 1) h0
    simp [averagedWeightedNum] at this
  have hd : averagedWeightedNum.natDegree ≤ 20 := by
    unfold averagedWeightedNum; compute_degree!
  have hle := prime_le_of_cyclotomic_dvd hp hF0 hd h
  revert h
  interval_cases p
  all_goals (try (norm_num at hp; done))
  · exact not_dvd_of_primitiveRoot (ℓ := 5) (2 : ZMod 5) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 7) (3 : ZMod 7) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 11) (2 : ZMod 11) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 29) (4 : ZMod 29) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 23) (5 : ZMod 23) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 53) (4 : ZMod 53) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 103) (22 : ZMod 103) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 191) (166 : ZMod 191) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [averagedWeightedNum]; decide)

/-- **No `Φ_{2p}` divides the `positive` numerator, for any prime `p`.** -/
theorem cyclotomic_two_mul_prime_not_dvd_positiveNum (p : ℕ) (hp : p.Prime) :
    ¬ cyclotomic (2 * p) ℤ ∣ positiveNum := by
  intro h
  have hF0 : positiveNum ≠ 0 := by
    intro h0
    have := congrArg (eval 1) h0
    simp [positiveNum] at this
  have hd : positiveNum.natDegree ≤ 6 := by
    unfold positiveNum; compute_degree!
  have hle := prime_le_of_cyclotomic_dvd hp hF0 hd h
  revert h
  interval_cases p
  all_goals (try (norm_num at hp; done))
  · exact not_dvd_of_primitiveRoot (ℓ := 5) (2 : ZMod 5) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [positiveNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 7) (3 : ZMod 7) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [positiveNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 11) (2 : ZMod 11) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [positiveNum]; decide)
  · exact not_dvd_of_primitiveRoot (ℓ := 29) (4 : ZMod 29) (by norm_num)
      (isPrimitiveRoot_of_bounded _ (by norm_num) (by decide) (by decide))
      (by simp [positiveNum]; decide)

end QCalculus.AtomicTraceFactorCyclotomic
