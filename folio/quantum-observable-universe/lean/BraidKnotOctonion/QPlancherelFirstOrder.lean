import BraidKnotOctonion.QPlancherelRowLaw

/-!
# First order asymptotics of the q-Plancherel measure

Let `0 < q < 1`. Under `M_{n,q}` the rescaled row `λ_i / n` converges in probability to
`(1 - q) q^i`, with rows numbered from `0`. This is Theorem 1 of Féray and Méliot.

It follows from the bound `(1 - q²) t² P(|λ_i - n (1 - q) q^i| ≥ t) ≤ 4 q n`
(`QOU.QPlancherelRowLaw.prob_row_le`) at `t = n ε`: the probability is at most
`4 q / ((1 - q²) ε² n)`.

The base is any archimedean ordered commutative ring in which the `{n}_q`, `n ≥ 1`, are units, so
the event `|λ_i / n - (1 - q) q^i| ≥ ε` is written `n ε ≤ |λ_i - n (1 - q) q^i|`. The real numbers
are one such ring. The archimedean property cannot be dropped: a bound `C / n` is eventually below
every positive `δ` only if no `δ` is infinitesimal.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 1.
-/

set_option autoImplicit false

namespace QOU.QPlancherelRowLaw

open Finset QOU.QPlancherelProcess QOU.QPlancherelLowerRows

/-- **First order asymptotics of the q-Plancherel measure.** For `0 < q < 1` and every row `i`, the
rescaled row `λ_i / n` converges in probability to `(1 - q) q^i`: for all `ε, δ > 0` and all large
`n`, the probability of `|λ_i / n - (1 - q) q^i| ≥ ε` is less than `δ`.

Cited result: arxiv-1001.2180v2#theorem:1 -/
theorem feray_meliot_theorem_1 {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A]
    [Archimedean A] {q : A} (h0 : 0 < q) (h1 : q < 1) (hq : ∀ n, 0 < n → IsUnit (qnum q n)) (i : ℕ)
    {ε δ : A} (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∑ μ : Level n with n * ε ≤ |(μ.1.rowLen i : A) - n * ((1 - q) * q ^ i)|,
        qPlancherel q μ.1 < δ := by
  have hq2 : 0 < 1 - q ^ 2 := by nlinarith
  have hc : 0 < (1 - q ^ 2) * ε ^ 2 := mul_pos hq2 (pow_pos hε 2)
  obtain ⟨N, hN⟩ := Archimedean.arch (4 * q) (mul_pos hc hδ)
  rw [nsmul_eq_mul] at hN
  refine ⟨N + 1, fun n hn => ?_⟩
  have hn0 : (0 : A) < n := Nat.cast_pos.mpr (by omega)
  have h := prob_row_le h0 h1 hq n i (mul_nonneg hn0.le hε.le)
  set P := ∑ μ : Level n with n * ε ≤ |(μ.1.rowLen i : A) - n * ((1 - q) * q ^ i)|,
    qPlancherel q μ.1
  have h2 : (n : A) * ((1 - q ^ 2) * ε ^ 2) * P ≤ 4 * q :=
    le_of_mul_le_mul_right (by linear_combination h) hn0
  have h3 : (N : A) < n := Nat.cast_lt.mpr (by omega)
  have h4 : 4 * q < (n : A) * ((1 - q ^ 2) * ε ^ 2) * δ :=
    hN.trans_lt (by linear_combination mul_lt_mul_of_pos_right h3 (mul_pos hc hδ))
  exact lt_of_mul_lt_mul_left (h2.trans_lt h4) (mul_pos hn0 hc).le

end QOU.QPlancherelRowLaw
