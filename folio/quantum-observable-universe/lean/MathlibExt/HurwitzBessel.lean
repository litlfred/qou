/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.DividedPowerHurwitzRing
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring.RingNF

/-!
# The Bessel series in the divided-power (Hurwitz) ring (DP-8, bean `qou-5h99`)

Over **any commutative ring `R`**, with no denominators: the series
$$u_\nu(y) = \sum_{k \ge 0} (-1)^k \binom{\nu + 2k}{k}\, y^{[\nu + 2k]}
  \in R\langle\langle y\rangle\rangle$$
in the Hurwitz ring of `MathlibExt.DividedPowerHurwitzRing` (basis $y^{[n]} = y^n/n!$). Over a
$\mathbb{Q}$-algebra it is $y^\nu J(y^2)$ for the rescaled Bessel jet
$J(X) = \sum_k (-1)^k X^k/(k!\,(\nu+k)!)$, since
$y^{\nu+2k}/(k!(\nu+k)!) = \binom{\nu+2k}{k}\, y^{[\nu+2k]}$; that is, $u_\nu(y) = J_\nu(2y)$. The
product $1/(k!\,(\nu+k)!)$ of two inverse factorials becomes one binomial coefficient times one
divided power, so the series is integral.

Main results:
* `coeff_dpGamma_one_mul`: multiplication by $y = \gamma_1$ is $(y f)_n = n\, f_{n-1}$;
* `coeff_besselH_add_two_mul`, `coeff_besselH_of_not`: the coefficients;
* `besselH_ode`: the Bessel equation
  $y\,(y\,u'') + y\,u' + 4\,y\,(y\,u) - \nu^2 u = 0$ (the equation of $J_\nu(2y)$),
  proved coefficientwise from the integer recurrence
  $(n^2 - \nu^2)\,u_n + 4n(n-1)\,u_{n-2} = 0$.

The bridge to `QOU.Core.QBesselAndQJacobiPerturbationJets.classicalBesselSiegelJet` over `ℚ` is in
that Core module (MathlibExt imports no `QOU.*`).
-/

set_option autoImplicit false

namespace MathlibExt
namespace DividedPowerHurwitzRing
namespace HurwitzSeries

open scoped BigOperators

section Bessel

variable {R : Type*} [CommRing R]

/-- Multiplication by the first divided power $y = \gamma_1$: $(y f)_n = n\,f_{n-1}$. -/
theorem coeff_dpGamma_one_mul (f : HurwitzSeries R) (n : ℕ) :
    (dpGamma 1 * f).coeff n = (n : R) * f.coeff (n - 1) := by
  rw [coeff_mul]
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [coeff_dpGamma]
  · rw [Finset.sum_eq_single 1]
    · simp [coeff_dpGamma, Nat.choose_one_right]
    · intro i _ hi
      simp [coeff_dpGamma, hi]
    · intro h
      exact absurd (Finset.mem_range.mpr (by omega)) h

/-- The integer coefficient of $y^{[n]}$ in the Bessel series: $(-1)^k \binom{\nu+2k}{k}$ at
    $n = \nu + 2k$, and $0$ otherwise. -/
def besselCoeff (ν n : ℕ) : ℤ :=
  if ν ≤ n ∧ (n - ν) % 2 = 0 then (-1) ^ ((n - ν) / 2) * (Nat.choose n ((n - ν) / 2) : ℤ) else 0

theorem besselCoeff_add_two_mul (ν k : ℕ) :
    besselCoeff ν (ν + 2 * k) = (-1) ^ k * (Nat.choose (ν + 2 * k) k : ℤ) := by
  have h1 : ν + 2 * k - ν = 2 * k := by omega
  have h2 : 2 * k / 2 = k := by omega
  simp [besselCoeff, h1, h2]

theorem besselCoeff_of_not {ν n : ℕ} (h : ¬ ∃ k, n = ν + 2 * k) : besselCoeff ν n = 0 := by
  unfold besselCoeff
  rw [if_neg]
  rintro ⟨hle, hmod⟩
  exact h ⟨(n - ν) / 2, by omega⟩

/-- The binomial step behind the Bessel recurrence:
    $(j+1)(\nu+j+1)\binom{\nu+2j+2}{j+1} = (\nu+2j+2)(\nu+2j+1)\binom{\nu+2j}{j}$. -/
theorem choose_bessel_step (ν j : ℕ) :
    (j + 1) * (ν + j + 1) * Nat.choose (ν + 2 * j + 2) (j + 1) =
      (ν + 2 * j + 2) * (ν + 2 * j + 1) * Nat.choose (ν + 2 * j) j := by
  have hA := Nat.add_one_mul_choose_eq (ν + 2 * j + 1) j
  have hB := Nat.choose_mul_succ_eq (ν + 2 * j) j
  have hsub : ν + 2 * j + 1 - j = ν + j + 1 := by omega
  rw [hsub] at hB
  -- hA : (ν+2j+2) * C(ν+2j+1, j) = C(ν+2j+2, j+1) * (j+1)
  -- hB : C(ν+2j, j) * (ν+2j+1) = C(ν+2j+1, j) * (ν+j+1)
  calc (j + 1) * (ν + j + 1) * Nat.choose (ν + 2 * j + 2) (j + 1)
      = (ν + j + 1) * (Nat.choose (ν + 2 * j + 1 + 1) (j + 1) * (j + 1)) := by ring_nf
    _ = (ν + j + 1) * ((ν + 2 * j + 1 + 1) * Nat.choose (ν + 2 * j + 1) j) := by rw [hA]
    _ = (ν + 2 * j + 2) * (Nat.choose (ν + 2 * j + 1) j * (ν + j + 1)) := by ring
    _ = (ν + 2 * j + 2) * (Nat.choose (ν + 2 * j) j * (ν + 2 * j + 1)) := by rw [hB]
    _ = (ν + 2 * j + 2) * (ν + 2 * j + 1) * Nat.choose (ν + 2 * j) j := by ring

/-- **The Bessel recurrence** $(n^2 - \nu^2)\,u_n + 4n(n-1)\,u_{n-2} = 0$ for every $n$ (with
    truncated subtraction; for $n < 2$ the second term carries the factor $n(n-1) = 0$). -/
theorem besselCoeff_rec (ν n : ℕ) :
    ((n : ℤ) ^ 2 - (ν : ℤ) ^ 2) * besselCoeff ν n +
      4 * (n : ℤ) * ((n : ℤ) - 1) * besselCoeff ν (n - 2) = 0 := by
  by_cases hform : ∃ k, n = ν + 2 * k
  · obtain ⟨k, rfl⟩ := hform
    rcases k with _ | j
    · -- n = ν: the first term vanishes; the second vanishes since ν - 2 is not of the form
      by_cases hν : ν < 2
      · interval_cases ν <;> simp
      · rw [besselCoeff_of_not (ν := ν) (n := ν + 2 * 0 - 2) (by rintro ⟨k, hk⟩; omega)]
        simp
    · have hn2 : ν + 2 * (j + 1) - 2 = ν + 2 * j := by omega
      rw [hn2, besselCoeff_add_two_mul, besselCoeff_add_two_mul]
      have hstep := congrArg (Nat.cast (R := ℤ)) (choose_bessel_step ν j)
      push_cast at hstep
      have he : ν + 2 * (j + 1) = ν + 2 * j + 2 := by ring
      rw [he]
      rw [pow_succ]
      push_cast
      linear_combination (-4 * (-1 : ℤ) ^ j) * hstep
  · rw [besselCoeff_of_not hform]
    by_cases hn : 2 ≤ n
    · rw [besselCoeff_of_not (ν := ν) (n := n - 2) (by rintro ⟨k, hk⟩; exact hform ⟨k + 1, by omega⟩)]
      ring
    · interval_cases n <;> simp

/-- **The Bessel series in the Hurwitz ring**: $u_\nu = \sum_k (-1)^k \binom{\nu+2k}{k}\,y^{[\nu+2k]}$
    over any commutative ring. Over a $\mathbb{Q}$-algebra it is $J_\nu(2y)$. -/
def besselH (R : Type*) [CommRing R] (ν : ℕ) : HurwitzSeries R :=
  ⟨fun n => (besselCoeff ν n : R)⟩

theorem coeff_besselH_add_two_mul (ν k : ℕ) :
    (besselH R ν).coeff (ν + 2 * k) = (-1) ^ k * (Nat.choose (ν + 2 * k) k : R) := by
  show ((besselCoeff ν (ν + 2 * k) : ℤ) : R) = _
  rw [besselCoeff_add_two_mul]
  push_cast
  ring

theorem coeff_besselH_of_not {ν n : ℕ} (h : ¬ ∃ k, n = ν + 2 * k) :
    (besselH R ν).coeff n = 0 := by
  show ((besselCoeff ν n : ℤ) : R) = 0
  rw [besselCoeff_of_not h, Int.cast_zero]

/-- **Bessel's equation for $u_\nu(y) = J_\nu(2y)$, over any commutative ring and without
    denominators**: $y\,(y\,u'') + y\,u' + 4\,y\,(y\,u) - \nu^2\,u = 0$, with $y = \gamma_1$ and
    $'$ the divided-power derivative `dpDeriv`. -/
theorem besselH_ode (ν : ℕ) :
    dpGamma 1 * (dpGamma 1 * dpDeriv (dpDeriv (besselH R ν))) +
      dpGamma 1 * dpDeriv (besselH R ν) +
      C 4 * (dpGamma 1 * (dpGamma 1 * besselH R ν)) -
      C ((ν : R) ^ 2) * besselH R ν = 0 := by
  ext n
  simp only [coeff_sub, coeff_add, coeff_C_mul, coeff_dpGamma_one_mul, coeff_dpDeriv, coeff_zero]
  have hrec := congrArg (Int.cast (R := R)) (besselCoeff_rec ν n)
  push_cast at hrec
  show (n : R) * ((((n - 1 : ℕ) : ℕ) : R) * ((besselCoeff ν (n - 1 - 1 + 1 + 1) : ℤ) : R)) +
      (n : R) * ((besselCoeff ν (n - 1 + 1) : ℤ) : R) +
      4 * ((n : R) * (((n - 1 : ℕ) : R) * ((besselCoeff ν (n - 1 - 1) : ℤ) : R))) -
      (ν : R) ^ 2 * ((besselCoeff ν n : ℤ) : R) = 0
  rcases n with _ | _ | m
  · simp at hrec ⊢
    linear_combination hrec
  · simp at hrec ⊢
    linear_combination hrec
  · have h1 : m + 1 + 1 - 1 - 1 + 1 + 1 = m + 2 := by omega
    have h2 : m + 1 + 1 - 1 + 1 = m + 2 := by omega
    have h3 : m + 1 + 1 - 1 - 1 = m + 2 - 2 := by omega
    have h4 : m + 1 + 1 - 1 = m + 1 := by omega
    rw [h1, h2, h3, h4]
    push_cast at hrec ⊢
    linear_combination hrec

end Bessel

end HurwitzSeries
end DividedPowerHurwitzRing
end MathlibExt
