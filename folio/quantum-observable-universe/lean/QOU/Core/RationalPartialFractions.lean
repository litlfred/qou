import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Int.GCD
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-!
# Partial fractions over `ℤ`: the rational core of strong approximation for `ℚ`

Strong approximation for `ℚ` says `𝔸_f = ℚ + ℤ̂`: a finite adele is a rational number plus an
integral adele. Its algebraic core is the partial-fraction decomposition of a rational number
into a sum of prime-power parts plus an integer, `ℚ/ℤ ≅ ⊕_p ℤ[1/p]/ℤ`. This is what turns the
Poisson summation for the theta function on `ℤ ⊂ ℝ` into Tate's adelic Poisson summation on
`𝔸/ℚ` (see `QOU.Transcendental.Zeta.AdelicContinuation`).

Fraction-free form (`partial_fractions`): for `d > 0` and `N : ℤ` there are an integer `n` and
finitely many triples `(p, k, c)` with `p` prime and `p^k ∣ d` such that

  `N = n · d + Σ c · (d / p^k)`,

which is `N/d = n + Σ c / p^k` with the denominators cleared. The proof is Bézout on the
coprime split `d = p^k · m`, by strong induction on `d`.

Algebraic, no fraction, no analysis.
-/

set_option autoImplicit false

namespace QOU.Core.RationalPartialFractions

/-- **Partial fractions over `ℤ`.** `N = n·d + Σ_(p,k,c) c·(d/p^k)` with `p` prime, `p^k ∣ d`. -/
theorem partial_fractions (d : ℕ) (hd : 0 < d) (N : ℤ) :
    ∃ (n : ℤ) (L : List (ℕ × ℕ × ℤ)),
      (∀ t ∈ L, t.1.Prime ∧ t.1 ^ t.2.1 ∣ d) ∧
      N = n * d + (L.map fun t => t.2.2 * ((d / t.1 ^ t.2.1 : ℕ) : ℤ)).sum := by
  induction d using Nat.strong_induction_on generalizing N with
  | _ d ih =>
    by_cases h1 : d = 1
    · subst h1
      exact ⟨N, [], by simp, by simp⟩
    obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd h1
    obtain ⟨k, m, hpm, hdk⟩ := Nat.exists_eq_pow_mul_and_not_dvd hd.ne' p hp.one_lt.ne'
    have hm0 : 0 < m := by
      rcases Nat.eq_zero_or_pos m with h | h
      · subst h; simp at hdk; omega
      · exact h
    have hk : 1 ≤ k := by
      rcases Nat.eq_zero_or_pos k with h | h
      · subst h; simp at hdk; subst hdk; exact absurd hpd hpm
      · exact h
    have hmd : m < d := by
      rw [hdk]
      have : 2 ≤ p ^ k := le_trans hp.two_le (Nat.le_self_pow (by omega) p)
      nlinarith
    -- Bézout: `1 = p^k x + m y`
    have hcop : Nat.Coprime (p ^ k) m :=
      Nat.Coprime.pow_left k ((Nat.Prime.coprime_iff_not_dvd hp).2 hpm)
    have hB : (1 : ℤ) = (p ^ k : ℕ) * Nat.gcdA (p ^ k) m + m * Nat.gcdB (p ^ k) m := by
      have := Nat.gcd_eq_gcd_ab (p ^ k) m
      rw [hcop.gcd_eq_one] at this
      exact_mod_cast this
    set x := Nat.gcdA (p ^ k) m
    set y := Nat.gcdB (p ^ k) m
    obtain ⟨n', L', hL', hN'⟩ := ih m hmd hm0 (N * x)
    refine ⟨n', (p, k, N * y) :: L', ?_, ?_⟩
    · intro t ht
      rcases List.mem_cons.1 ht with rfl | ht
      · exact ⟨hp, ⟨m, hdk⟩⟩
      · obtain ⟨hq, hqm⟩ := hL' t ht
        exact ⟨hq, hqm.trans ⟨p ^ k, by rw [hdk, mul_comm]⟩⟩
    · -- each `d / q^j = p^k · (m / q^j)` for `q^j ∣ m`
      have hsum : (L'.map fun t => t.2.2 * ((d / t.1 ^ t.2.1 : ℕ) : ℤ)).sum
          = (p ^ k : ℕ) * (L'.map fun t => t.2.2 * ((m / t.1 ^ t.2.1 : ℕ) : ℤ)).sum := by
        rw [← List.sum_map_mul_left]
        refine congrArg List.sum (List.map_congr_left fun t ht => ?_)
        have hqm := (hL' t ht).2
        rw [hdk, Nat.mul_div_assoc _ hqm]
        push_cast; ring
      have hdp : ((d / p ^ k : ℕ) : ℤ) = m := by
        rw [hdk, Nat.mul_div_cancel_left _ (pow_pos hp.pos k)]
      rw [List.map_cons, List.sum_cons, hsum, hdp]
      have hdz : (d : ℤ) = (p ^ k : ℕ) * m := by rw [hdk]; push_cast; ring
      rw [hdz]
      calc N = N * ((p ^ k : ℕ) * x + m * y) := by rw [← hB, mul_one]
        _ = (p ^ k : ℕ) * (N * x) + N * y * m := by ring
        _ = _ := by rw [hN']; ring

end QOU.Core.RationalPartialFractions
