/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/

import QOU.EightfoldWay.MesonLabelEmbeddings
import QOU.EightfoldWay.GellMannOkuboIdentity

/-!
# No convention-D trace of any pair of braid words gives `m_K² / m_π² = [3]_q [4]_q`

Status module for bean `qou-mk34`. Mathematics only: no measured number appears.

At `q = 1` the Hecke algebra `H_n(q)` becomes the group algebra of `S_n`, and every braid
word becomes its permutation `w`. The convention-D (Jones) trace keeps the blocks with at
most two rows, weighted by `[λ₁ − λ₂ + 1]_q`. At `q = 1` that weighted sum is the character
of `S_n` on `(ℂ²)^{⊗n}`, whose value at `w` is `2^{c(w)}`, with `c(w)` the number of
cycles (Schur–Weyl duality; Jones's `V_L(1) = (−2)^{c−1}` in Hecke form).

1. `jonesD_classical_S3`, `jonesD_classical_S4`: the weighted character sums equal
   `2^{c(w)}` on every class of `S₃` and `S₄` (explicit character tables).
2. `two_zpow_ne_twelve`: no integer power of `2` equals `±12`.
3. `trace_reading_ne_p34`: if a kaon reading `N` and a pion reading `D` take the values
   `±2^a` and `±2^b` at `q = 1` (any integer `a`, `b`, so Markov normalisations by powers of
   `[2]_q` or `z_D` are allowed), then `q^k N ≠ q⁵ [3]_q [4]_q · D` for every shift `k`.
   Applied to `N²`, `D²` it also excludes the square, and by symmetry the inverse.

4. The module route. The corpus puts `π` and `K` in one module, the octet `8`, so a
   function of the module alone gives ratio `1`. Under `8 → sl₂ × u(1)` the pion sits at
   `(I, Y) = (1, 0)` and the kaon at `(1/2, ±1)`; `branching_ratios_ne_twelve` lists the
   classical kaon/pion ratios of `dim`, `I(I+1)` and `I(I+1) − Y²/4` (`2/3`, `3/8`, `1/4`)
   and their inverses: none is `12` or `1/12`, nor squares to either.
5. `first_order_octet_realises_every_ratio`: the corpus first-order octet mass operator
   `m² = a + bY + c(I(I+1) − Y²/4)` realises **every** kaon/pion ratio `P` for some
   `(a, c)` with `b = 0`, so it selects none; `[3]_q [4]_q` is one point of a
   one-parameter family, fixed only by the spurion ratio `a/c` (equivalently `m_s/m̂`).

**Scope (b)** for items 1–3. The invariant is the `q = 1` value `±2^m` of every convention-D trace,
against `[3]_1 [4]_1 = 12`. This excludes the trace for **every** choice of K and π words,
not only the clasp words. It does not exclude a functional that is not a convention-D
trace, nor a module (channel) choice; those are recorded in the audit.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay
namespace MesonJonesTraceUnitRatio

open Polynomial
open MesonRatioSelectionStatus (p34 p34_eval_one)

/-- `S₃`, classes `e, (12), (123)` with `3, 2, 1` cycles: `4 χ_(3) + 2 χ_(2,1) = 2^c`. -/
theorem jonesD_classical_S3 :
    (4 * 1 + 2 * 2 : ℤ) = 2 ^ 3 ∧ (4 * 1 + 2 * 0 : ℤ) = 2 ^ 2 ∧
      (4 * 1 + 2 * (-1) : ℤ) = 2 ^ 1 := by
  norm_num

/-- `S₄`, classes `e, (12), (12)(34), (123), (1234)` with `4, 3, 2, 2, 1` cycles:
`5 χ_(4) + 3 χ_(3,1) + 1 χ_(2,2) = 2^c`. -/
theorem jonesD_classical_S4 :
    (5 * 1 + 3 * 3 + 1 * 2 : ℤ) = 2 ^ 4 ∧ (5 * 1 + 3 * 1 + 1 * 0 : ℤ) = 2 ^ 3 ∧
      (5 * 1 + 3 * (-1) + 1 * 2 : ℤ) = 2 ^ 2 ∧ (5 * 1 + 3 * 0 + 1 * (-1) : ℤ) = 2 ^ 2 ∧
      (5 * 1 + 3 * (-1) + 1 * 0 : ℤ) = 2 ^ 1 := by
  norm_num

/-- `2 ^ n ≠ 12 · 2 ^ m` in `ℕ`: the left side is not divisible by `3`. -/
theorem two_pow_ne_twelve_mul (n m : ℕ) : 2 ^ n ≠ 12 * 2 ^ m := by
  intro h
  have h3 : 3 ∣ 2 ^ n := ⟨4 * 2 ^ m, by rw [h]; ring⟩
  have := (Nat.prime_three.dvd_of_dvd_pow h3)
  omega

/-- No integer power of `2` is `12` or `−12` (in `ℚ`). -/
theorem two_zpow_ne_twelve (c : ℤ) : (2 : ℚ) ^ c ≠ 12 ∧ (2 : ℚ) ^ c ≠ -12 := by
  refine ⟨?_, ?_⟩
  · intro h
    rcases Int.eq_nat_or_neg c with ⟨n, rfl | rfl⟩
    · rw [zpow_natCast] at h
      have hq : (((2 ^ n : ℕ)) : ℚ) = ((12 * 2 ^ 0 : ℕ) : ℚ) := by push_cast; rw [h]
      exact two_pow_ne_twelve_mul n 0 (Nat.cast_injective hq)
    · rw [zpow_neg, zpow_natCast] at h
      have hpos : (0 : ℚ) < 2 ^ n := by positivity
      have h1 : (1 : ℚ) = 12 * 2 ^ n := by
        have e := mul_inv_cancel₀ hpos.ne'
        rw [h] at e
        linarith
      have hq : (((2 ^ 0 : ℕ)) : ℚ) = ((12 * 2 ^ n : ℕ) : ℚ) := by push_cast; exact h1
      exact two_pow_ne_twelve_mul 0 n (Nat.cast_injective hq)
  · intro h
    have : (0 : ℚ) < 2 ^ c := zpow_pos (by norm_num) c
    linarith

/-- **No convention-D trace reading gives `[3]_q [4]_q`.** If `N(1) = ε₁ 2^a` and
`D(1) = ε₂ 2^b` with signs `ε₁, ε₂ ∈ {±1}` and integers `a`, `b`, then
`q^k N ≠ q⁵ [3]_q [4]_q · D` for every `k`. -/
theorem trace_reading_ne_p34 (k : ℕ) (a b : ℤ) (ε₁ ε₂ : ℚ) (h₁ : ε₁ = 1 ∨ ε₁ = -1)
    (h₂ : ε₂ = 1 ∨ ε₂ = -1) (N D : ℚ[X]) (hN : N.eval 1 = ε₁ * 2 ^ a)
    (hD : D.eval 1 = ε₂ * 2 ^ b) :
    X ^ k * N ≠ p34 ℚ * D := by
  intro h
  have h1 := congrArg (eval 1) h
  rw [eval_mul, eval_mul, p34_eval_one, eval_pow, eval_X, one_pow, one_mul, hN, hD] at h1
  -- ε₁ 2^a = 12 ε₂ 2^b, so 2^(a-b) = ±12.
  have hb : (2 : ℚ) ^ b ≠ 0 := zpow_ne_zero b (by norm_num)
  have key : (2 : ℚ) ^ (a - b) = 12 * (ε₁ * ε₂) := by
    rw [zpow_sub₀ (by norm_num : (2 : ℚ) ≠ 0), div_eq_iff hb]
    rcases h₁ with rfl | rfl <;> rcases h₂ with rfl | rfl <;> linarith
  obtain ⟨hp, hm⟩ := two_zpow_ne_twelve (a - b)
  rcases h₁ with rfl | rfl <;> rcases h₂ with rfl | rfl
  · exact hp (by rw [key]; ring)
  · exact hm (by rw [key]; ring)
  · exact hm (by rw [key]; ring)
  · exact hp (by rw [key]; ring)

open QOU.Eightfold.GellMannOkuboIdentity in
/-- **The first-order octet operator selects no kaon/pion ratio.** For every `P` in a
field of characteristic zero there are `a, c` (with `b = 0`) such that the pion value is
nonzero and both kaon values are `P` times it. -/
theorem first_order_octet_realises_every_ratio {K : Type*} [Field K] [CharZero K] (P : K) :
    ∃ a c : K, pionMassSq a 0 c ≠ 0 ∧ kaonPlusMassSq a 0 c = P * pionMassSq a 0 c ∧
      kaonMinusMassSq a 0 c = P * pionMassSq a 0 c := by
  unfold pionMassSq kaonPlusMassSq kaonMinusMassSq massSqQuadrupled
  by_cases hP : P = 1
  · subst hP
    refine ⟨1, 0, by norm_num, by ring, by ring⟩
  · have h1 : (1 : K) - P ≠ 0 := sub_ne_zero.mpr (Ne.symm hP)
    refine ⟨(8 * P - 2) / (4 * (1 - P)), 1, ?_, ?_, ?_⟩
    · intro h
      have e := mul_inv_cancel₀ h1
      simp only [div_eq_mul_inv, mul_inv] at h
      have h6 : (6 : K) = 0 := by linear_combination (1 - P) * h - (8 * P - 2) * e
      norm_num at h6
    · simp only [div_eq_mul_inv, mul_inv]
      linear_combination (8 * P - 2) * mul_inv_cancel₀ h1
    · simp only [div_eq_mul_inv, mul_inv]
      linear_combination (8 * P - 2) * mul_inv_cancel₀ h1

/-- Classical kaon/pion ratios of the branching functionals `dim` (`2/3`), `I(I+1)`
(`3/8`) and `I(I+1) − Y²/4` (`1/4`), and their inverses: none is `12` or `1/12`, and no
square of one is. -/
theorem branching_ratios_ne_twelve :
    ∀ r ∈ ({2/3, 3/2, 3/8, 8/3, 1/4, 4} : Finset ℚ),
      r ≠ 12 ∧ r ≠ 1/12 ∧ r ^ 2 ≠ 12 ∧ r ^ 2 ≠ 1/12 := by
  intro r hr
  simp only [Finset.mem_insert, Finset.mem_singleton] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num

end MesonJonesTraceUnitRatio
end QOU.EightfoldWay
