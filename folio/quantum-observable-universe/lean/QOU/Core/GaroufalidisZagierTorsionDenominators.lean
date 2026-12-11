/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.AllOrdersSaddleAndGenericKnotCuts
import MathlibExt.RingTheory.DividedPowers.ExpLog
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Garoufalidis–Zagier 1-Loop Reidemeister-Torsion Rescaling, the `24^k` Bernoulli Denominator Law, and the OEIS `A301732` / `A301733` Exponential Bridge for `ω_1..ω_9(4₁)`

Bean `qou-oeis`. Answers in machine-checked Lean 4 (`0 sorry`, standard axioms only, zero
`[Field]` / `field_simp` binders, zero `QOU/Transcendental/` or `Real.*` imports) why the
figure-eight knot `4₁` Kashaev saddle loop coefficients

    ω₁ = 11√3 π / 108,   ω₂ = 2 π² / 27,   ω₃ = 1081√3 π³ / 21870,   ω₄ = 98 π⁴ / 729, ...

carry opaque composite denominators `108, 27, 21870, 729, 688905, 295245, 26572050, 18600435,
49718962755`, and exhibits their exact canonical structure:

1. **§1 Natural 1-Loop Reidemeister-Torsion Unit `u = 2π / (3√3)` (`torsionUnitQuad`):**
   - Inside `QuadThree ℚ` (`a + b√3`, `s² = 3`, zero `Real.sqrt`), the dimensionless ratio
     `u / π = 2 / (3√3) = (2/9)√3` is `torsionUnitQuad := ⟨0, 2/9⟩`.
   - Factoring `ω_k(4₁) = z_k · u^k` strips every irrational `√3` and geometric `3^{-⌊3k/2⌋}`
     power identically (`omega41Quad_eq_z41_torsionUnit`, `k = 1..8`, extended to `k = 9`),
     yielding the pure rational cumulants `z41`:
     `11/24, 1/2, 1081/720, 49/8, 110011/3360, 51973/240, 32729683/19200, 69709147/4480,
     860118209659/5322240`.
   - At `k = 1`, `z₁ = 11/24` decomposes into the 1-loop Gaussian Wick Feynman diagrams
     `(-3/4 + 5/6) = 2/24` plus the discrete Kashaev product Euler–Maclaurin boundary/`B₂`
     correction `(3/2 - 3/8 - 3/4) = 9/24` (`z41_one_feynman_euler_maclaurin_split`).

2. **§2 The `24^k` Denominator Law, Von Staudt–Clausen Bernoulli Primes, and Even-Rung Integrality:**
   - Multiplying `z_k` by `24^k` clears **every** factor of `2` and `3` for all `k = 1..9`
     (`scaled24_z41_den_coprime_six`): the reduced denominators of `24^k z_k` are
     `[1, 1, 5, 1, 35, 5, 25, 35, 385]`, every one coprime to `6` and supported purely on
     von Staudt–Clausen Bernoulli primes `p ≥ 5` (`5, 7, 11`).
   - On every even rung `2m ∈ {2, 4, 6, 8}`, `(2m)! · z_{2m}` is an **exact positive integer**
     (`1, 147, 155919, 627382323`, `even_rung_factorial_integral`), and `k! · z_k` has denominator
     coprime to `3` for every `k ∈ {2, 4, 5, 6, 7, 8, 9}` (`factorial_z41_den_coprime_three`).

3. **§3 Exact OEIS `A301732` / `A301733` Exponential–Cumulant Bridge (`k = 0..9`):**
   - Passing from the logged saddle cumulants `z_k` to the unlogged formal exponential series
     `exp(∑_{k=1}^9 z_k (24 v)^k) = ∑_{k=0}^9 (A_k / B_k) · v^k / k!` via the exact Faà di Bruno /
     differential-equation cumulant recurrence `garoufalidisExpCoeff` (and cross-checked directly
     against the degree-4 formal jet exponential `truncExpSeries4` in `ℚ[v]/(v⁵)` through `k = 4`) produces in
     lowest terms:
     * **OEIS `A301732` (`oeisA301732`):**
       `1, 11, 697, 724351, 278392949, 244284791741, 1140363907117019, 212114205337147471,
       367362844229968131557, 44921192873529779078383921`
     * **OEIS `A301733` (`oeisA301733`):**
       `1, 1, 1, 5, 5, 7, 35, 5, 5, 275`
   - Includes the second-cumulant bridge `697 - 11² = 576 = 24² ↔ z₂ = 1/2`
     (`oeis_A301732_k2_cumulant_iff`).

-- Ref: [garoufalidis2018] Garoufalidis, Quantum Topol. / arXiv:1201.3314 (OEIS A301732, A301733)
-- Ref: [dimofte-garoufalidis-2013] Dimofte & Garoufalidis, Geom. Topol. 17 (2013) 1253-1315, §§1.2–1.3, Defn. 1.2, Conj. 1.8
-- Ref: [garoufalidis-zagier2023] Garoufalidis & Zagier, Res. Math. Sci. 10 (2023)
-/

set_option autoImplicit false

namespace QOU.Core
namespace GaroufalidisZagierTorsionDenominators

open scoped BigOperators
open QOU.Core.AllOrdersSaddleAndGenericKnotCuts

/-! ## §0 Reduced-Fraction Characterization Helper (`rat_num_den_of_eq_div`) -/

/-- Whenever `q = (a : ℚ) / (b : ℚ)` with `0 < b` and `gcd(|a|, b) = 1`, `q`'s canonical reduced
numerator and denominator are `q.num = a` and `q.den = b`. -/
theorem rat_num_den_of_eq_div {q : ℚ} {a : ℤ} {b : ℕ}
    (hb : 0 < b) (hcop : Nat.Coprime a.natAbs b) (hq : q = (a : ℚ) / (b : ℚ)) :
    q.num = a ∧ q.den = b := by
  have hbq : (b : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (ne_of_gt hb)
  have hdq : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.den_nz
  have heq_rat : (q.num : ℚ) * (b : ℚ) = (a : ℚ) * (q.den : ℚ) := by
    have hnd : (q.num : ℚ) / (q.den : ℚ) = (a : ℚ) / (b : ℚ) := by
      rw [Rat.num_div_den, hq]
    exact (div_eq_div_iff hdq hbq).mp hnd
  have heq_int : q.num * (b : ℤ) = a * (q.den : ℤ) := by exact_mod_cast heq_rat
  have heq_abs : q.num.natAbs * b = a.natAbs * q.den := by
    have h := congr_arg Int.natAbs heq_int
    simpa [Int.natAbs_mul] using h
  have hdvd1 : b ∣ q.den :=
    hcop.symm.dvd_of_dvd_mul_left ⟨q.num.natAbs, by linarith⟩
  have hdvd2 : q.den ∣ b :=
    q.reduced.symm.dvd_of_dvd_mul_left ⟨a.natAbs, by linarith⟩
  have hden : q.den = b := Nat.dvd_antisymm hdvd2 hdvd1
  rw [hden] at heq_int
  have hbz : (b : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr (ne_of_gt hb)
  exact ⟨mul_right_cancel₀ hbz heq_int, hden⟩

/-! ## §1 1-Loop Reidemeister-Torsion Unit `u / π = 2 / (3√3)` and Rational Cumulants `z_1..z_9` -/

/-- Natural integer powers inside `QuadThree R` (`R[s]/(s² - 3)`), defined over any `[CommRing R]`
with zero `[Field]` or `Real.sqrt` dependencies. -/
def quadThreePow {R : Type*} [CommRing R] (x : QuadThree R) : ℕ → QuadThree R
  | 0 => ⟨1, 0⟩
  | k + 1 => QuadThree.mul (quadThreePow x k) x

/-- The 1-loop Reidemeister-torsion unit `u / π = 2 / (3√3) = (2/9)√3` in `QuadThree ℚ`. -/
def torsionUnitQuad : QuadThree ℚ := ⟨0, 2 / 9⟩

/-- Exact rational Kashaev / state-integral loop cumulants `z_k(4₁)` (`k = 1..9`) in the
1-loop Reidemeister-torsion unit `u = 2π / (3√3)`, satisfying `ω_k(4₁) = z_k · u^k`. -/
def z41 : ℕ → ℚ
  | 1 => 11 / 24
  | 2 => 1 / 2
  | 3 => 1081 / 720
  | 4 => 49 / 8
  | 5 => 110011 / 3360
  | 6 => 51973 / 240
  | 7 => 32729683 / 19200
  | 8 => 69709147 / 4480
  | 9 => 860118209659 / 5322240
  | _ => 0

/-- Extended `QuadThree ℚ` loop table `ω_k(4₁) / π^k` through `k = 9`, agreeing with
`AllOrdersSaddleAndGenericKnotCuts.omega41Quad` on `k = 1..8` and adding
`ω₉(4₁) / π⁹ = (860118209659 / 49718962755) √3`. -/
def omega41QuadNine : ℕ → QuadThree ℚ
  | 9 => ⟨0, 860118209659 / 49718962755⟩
  | k => omega41Quad k

/-- **Exact Torsion-Unit Factorization of `ω_1..ω_8(4₁)` (`omega41Quad_eq_z41_torsionUnit`):**
Every loop coefficient in `AllOrdersSaddleAndGenericKnotCuts.omega41Quad` (`k = 1..8`) is the
pure rational cumulant `z41 k` times `(u / π)^k = quadThreePow torsionUnitQuad k`. -/
theorem omega41Quad_eq_z41_torsionUnit :
    ∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8] : List ℕ),
      omega41Quad k = QuadThree.smul (z41 k) (quadThreePow torsionUnitQuad k) := by
  intro k hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    (ext <;> norm_num [omega41Quad, z41, torsionUnitQuad, quadThreePow,
      QuadThree.mul, QuadThree.smul])

/-- Ninth-loop torsion-unit factorization `ω₉(4₁) / π⁹ = z₉ · (u / π)⁹` across `k = 1..9`. -/
theorem omega41QuadNine_eq_z41_torsionUnit :
    ∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
      omega41QuadNine k = QuadThree.smul (z41 k) (quadThreePow torsionUnitQuad k) := by
  intro k hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    (ext <;> norm_num [omega41QuadNine, omega41Quad, z41, torsionUnitQuad, quadThreePow,
      QuadThree.mul, QuadThree.smul])

/-- **1-Loop `11/24` Feynman + Euler–Maclaurin Decomposition (`z41_one_feynman_euler_maclaurin_split`):**
`z₁ = 11/24` splits as `(-3/4 + 5/6) = 2/24` (Gaussian Wick 3-point and 4-point saddle diagrams
at `x_* = 5/6`) plus `(3/2 - 3/8 - 3/4) = 9/24` (discrete Kashaev product Euler–Maclaurin
endpoint and `B₂` terms). -/
theorem z41_one_feynman_euler_maclaurin_split :
    ((-3 / 4 : ℚ) + 5 / 6 = 2 / 24) ∧
    ((3 / 2 : ℚ) - 3 / 8 - 3 / 4 = 9 / 24) ∧
    (((-3 / 4 : ℚ) + 5 / 6) + (3 / 2 - 3 / 8 - 3 / 4) = z41 1) := by
  refine ⟨by norm_num, by norm_num, by norm_num [z41]⟩

/-! ## §2 The `24^k` Denominator Law (Bernoulli Primes `p ≥ 5`) & Even-Rung Factorial Integrality -/

/-- Reduced numerators of `24^k · z_k` for `k = 1..9`. -/
def scaled24NumExpected : ℕ → ℤ
  | 1 => 11
  | 2 => 288
  | 3 => 103776
  | 4 => 2032128
  | 5 => 9124752384
  | 6 => 206920728576
  | 7 => 195460619526144
  | 8 => 59947314507546624
  | 9 => 164371149577626845184
  | _ => 0

/-- Reduced denominators of `24^k · z_k` for `k = 1..9`: `[1, 1, 5, 1, 35, 5, 25, 35, 385]`. -/
def scaled24DenExpected : ℕ → ℕ
  | 1 => 1
  | 2 => 1
  | 3 => 5
  | 4 => 1
  | 5 => 35
  | 6 => 5
  | 7 => 25
  | 8 => 35
  | 9 => 385
  | _ => 1

private theorem scaled24_step (k : ℕ)
    (hb : 0 < scaled24DenExpected k)
    (hcop : Nat.Coprime (scaled24NumExpected k).natAbs (scaled24DenExpected k))
    (hval : (24 : ℚ) ^ k * z41 k = (scaled24NumExpected k : ℚ) / (scaled24DenExpected k : ℚ))
    (hc6 : Nat.Coprime (scaled24DenExpected k) 6) :
    ((24 : ℚ) ^ k * z41 k).den = scaled24DenExpected k ∧
      Nat.Coprime ((24 : ℚ) ^ k * z41 k).den 6 := by
  have hnd := rat_num_den_of_eq_div hb hcop hval
  exact ⟨hnd.2, hnd.2.symm ▸ hc6⟩

/-- **The `24^k` Torsion-Denominator Law (`scaled24_z41_den_coprime_six`):**
For every `k = 1..9`, `24^k · z_k` has exact reduced denominator `scaled24DenExpected k` and is
coprime to `6` (`0` factors of `2` or `3` — purely von Staudt–Clausen Bernoulli primes `5, 7, 11`). -/
theorem scaled24_z41_den_coprime_six :
    ∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
      ((24 : ℚ) ^ k * z41 k).den = scaled24DenExpected k ∧
        Nat.Coprime ((24 : ℚ) ^ k * z41 k).den 6 := by
  intro k hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact scaled24_step 1 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 2 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 3 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 4 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 5 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 6 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 7 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 8 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)
  · exact scaled24_step 9 (by decide) (by decide) (by norm_num [z41, scaled24NumExpected, scaled24DenExpected]) (by decide)

/-- **Even-Rung Factorial Integrality (`even_rung_factorial_integral`):**
On all even rungs `2m ∈ {2, 4, 6, 8}`, `(2m)! · z_{2m}` is an exact integer (`den = 1`) with
values `1, 147, 155919, 627382323`. -/
theorem even_rung_factorial_integral :
    ((Nat.factorial 2 : ℚ) * z41 2 = 1 ∧ ((Nat.factorial 2 : ℚ) * z41 2).den = 1) ∧
    ((Nat.factorial 4 : ℚ) * z41 4 = 147 ∧ ((Nat.factorial 4 : ℚ) * z41 4).den = 1) ∧
    ((Nat.factorial 6 : ℚ) * z41 6 = 155919 ∧ ((Nat.factorial 6 : ℚ) * z41 6).den = 1) ∧
    ((Nat.factorial 8 : ℚ) * z41 8 = 627382323 ∧ ((Nat.factorial 8 : ℚ) * z41 8).den = 1) := by
  have h2 := rat_num_den_of_eq_div (q := (Nat.factorial 2 : ℚ) * z41 2) (a := 1) (b := 1)
    (by decide) (by decide) (by norm_num [Nat.factorial, z41])
  have h4 := rat_num_den_of_eq_div (q := (Nat.factorial 4 : ℚ) * z41 4) (a := 147) (b := 1)
    (by decide) (by decide) (by norm_num [Nat.factorial, z41])
  have h6 := rat_num_den_of_eq_div (q := (Nat.factorial 6 : ℚ) * z41 6) (a := 155919) (b := 1)
    (by decide) (by decide) (by norm_num [Nat.factorial, z41])
  have h8 := rat_num_den_of_eq_div (q := (Nat.factorial 8 : ℚ) * z41 8) (a := 627382323) (b := 1)
    (by decide) (by decide) (by norm_num [Nat.factorial, z41])
  exact ⟨⟨by norm_num [Nat.factorial, z41], h2.2⟩,
         ⟨by norm_num [Nat.factorial, z41], h4.2⟩,
         ⟨by norm_num [Nat.factorial, z41], h6.2⟩,
         ⟨by norm_num [Nat.factorial, z41], h8.2⟩⟩

/-- Reduced numerators of `k! · z_k` for `k = 1..9`. -/
def factZ41Num : ℕ → ℤ
  | 1 => 11
  | 2 => 1
  | 3 => 1081
  | 4 => 147
  | 5 => 110011
  | 6 => 155919
  | 7 => 687323343
  | 8 => 627382323
  | 9 => 2580354628977
  | _ => 0

/-- Reduced denominators of `k! · z_k` for `k = 1..9`: `[24, 1, 120, 1, 28, 1, 80, 1, 44]`. -/
def factZ41Den : ℕ → ℕ
  | 1 => 24
  | 2 => 1
  | 3 => 120
  | 4 => 1
  | 5 => 28
  | 6 => 1
  | 7 => 80
  | 8 => 1
  | 9 => 44
  | _ => 1

private theorem fact_step (k : ℕ)
    (hb : 0 < factZ41Den k)
    (hcop : Nat.Coprime (factZ41Num k).natAbs (factZ41Den k))
    (hval : (Nat.factorial k : ℚ) * z41 k = (factZ41Num k : ℚ) / (factZ41Den k : ℚ))
    (hc3 : Nat.Coprime (factZ41Den k) 3) :
    ((Nat.factorial k : ℚ) * z41 k).den = factZ41Den k ∧
      Nat.Coprime (((Nat.factorial k : ℚ) * z41 k).den) 3 := by
  have hnd := rat_num_den_of_eq_div hb hcop hval
  exact ⟨hnd.2, hnd.2.symm ▸ hc3⟩

/-- For every `k ∈ {2, 4, 5, 6, 7, 8, 9}` (all `k ∈ [2..9]` with `k ≠ 3`), `k! · z_k` has
reduced denominator coprime to `3` (`1, 1, 28, 1, 80, 1, 44`). -/
theorem factorial_z41_den_coprime_three :
    ∀ k ∈ ([2, 4, 5, 6, 7, 8, 9] : List ℕ),
      ((Nat.factorial k : ℚ) * z41 k).den = factZ41Den k ∧
        Nat.Coprime (((Nat.factorial k : ℚ) * z41 k).den) 3 := by
  intro k hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact fact_step 2 (by decide) (by decide) (by norm_num [Nat.factorial, z41, factZ41Num, factZ41Den]) (by decide)
  · exact fact_step 4 (by decide) (by decide) (by norm_num [Nat.factorial, z41, factZ41Num, factZ41Den]) (by decide)
  · exact fact_step 5 (by decide) (by decide) (by norm_num [Nat.factorial, z41, factZ41Num, factZ41Den]) (by decide)
  · exact fact_step 6 (by decide) (by decide) (by norm_num [Nat.factorial, z41, factZ41Num, factZ41Den]) (by decide)
  · exact fact_step 7 (by decide) (by decide) (by norm_num [Nat.factorial, z41, factZ41Num, factZ41Den]) (by decide)
  · exact fact_step 8 (by decide) (by decide) (by norm_num [Nat.factorial, z41, factZ41Num, factZ41Den]) (by decide)
  · exact fact_step 9 (by decide) (by decide) (by norm_num [Nat.factorial, z41, factZ41Num, factZ41Den]) (by decide)

/-! ## §3 Exact OEIS `A301732` / `A301733` Exponential–Cumulant Bridge (`k = 0..9`) -/

/-- **OEIS `A301732`** numerators of `exp(∑_{k≥1} z_k (24 v)^k) = ∑_{n≥0} (A_n / B_n) v^n / n!`
for `n = 0..9` (Garoufalidis, `arXiv:1201.3314`). -/
def oeisA301732 : ℕ → ℤ
  | 0 => 1
  | 1 => 11
  | 2 => 697
  | 3 => 724351
  | 4 => 278392949
  | 5 => 244284791741
  | 6 => 1140363907117019
  | 7 => 212114205337147471
  | 8 => 367362844229968131557
  | 9 => 44921192873529779078383921
  | _ => 0

/-- **OEIS `A301733`** reduced denominators of `exp(∑_{k≥1} z_k (24 v)^k)` at `v^n / n!` (`n = 0..9`). -/
def oeisA301733 : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 5
  | 4 => 5
  | 5 => 7
  | 6 => 35
  | 7 => 5
  | 8 => 5
  | 9 => 275
  | _ => 1

/-- Scaled cumulant `c_k := 24^k · z_k` entering `C(v) = ∑_{k≥1} c_k v^k`. -/
def scaledCumulant (k : ℕ) : ℚ := (24 : ℚ) ^ k * z41 k

/-- Faà di Bruno / exponential-ODE recursion (`F'(v) = C'(v) F(v)` with `F(0) = 1`) computing
`a_n = n! · [v^n] exp(∑_{k≥1} scaledCumulant k · v^k)`:
`a_0 = 1`, `a_{n+1} = ∑_{j=0}^n C(n, j) · ((j+1)! · c_{j+1}) · a_{n-j}`. -/
def garoufalidisExpCoeff : ℕ → ℚ
  | 0 => 1
  | n + 1 =>
    ∑ j ∈ Finset.range (n + 1),
      (Nat.choose n j : ℚ) * ((Nat.factorial (j + 1) : ℚ) * scaledCumulant (j + 1)) *
        garoufalidisExpCoeff (n - j)

private theorem oeis_step (n : ℕ)
    (hb : 0 < oeisA301733 n)
    (hcop : Nat.Coprime (oeisA301732 n).natAbs (oeisA301733 n))
    (hval : garoufalidisExpCoeff n = (oeisA301732 n : ℚ) / (oeisA301733 n : ℚ)) :
    (garoufalidisExpCoeff n).num = oeisA301732 n ∧
      (garoufalidisExpCoeff n).den = oeisA301733 n ∧
      garoufalidisExpCoeff n = (oeisA301732 n : ℚ) / (oeisA301733 n : ℚ) := by
  have hnd := rat_num_den_of_eq_div hb hcop hval
  exact ⟨hnd.1, hnd.2, hval⟩

/-- **Exact OEIS `A301732` / `A301733` Theorem (`oeis_A301732_A301733_bridge`):**
For every `n = 0..9`, the unlogged exponential coefficient `garoufalidisExpCoeff n` equals
`oeisA301732 n / oeisA301733 n` in **lowest terms** (`num = A301732(n)` and `den = A301733(n)`). -/
theorem oeis_A301732_A301733_bridge :
    ∀ n ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
      (garoufalidisExpCoeff n).num = oeisA301732 n ∧
        (garoufalidisExpCoeff n).den = oeisA301733 n ∧
        garoufalidisExpCoeff n = (oeisA301732 n : ℚ) / (oeisA301733 n : ℚ) := by
  have h0 : garoufalidisExpCoeff 0 = 1 := by simp [garoufalidisExpCoeff]
  have h1 : garoufalidisExpCoeff 1 = 11 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero, h0]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h2 : garoufalidisExpCoeff 2 = 697 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero, h0, h1]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h3 : garoufalidisExpCoeff 3 = 724351 / 5 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero, h0, h1, h2]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h4 : garoufalidisExpCoeff 4 = 278392949 / 5 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero, h0, h1, h2, h3]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h5 : garoufalidisExpCoeff 5 = 244284791741 / 7 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero,
      h0, h1, h2, h3, h4]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h6 : garoufalidisExpCoeff 6 = 1140363907117019 / 35 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero,
      h0, h1, h2, h3, h4, h5]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h7 : garoufalidisExpCoeff 7 = 212114205337147471 / 5 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero,
      h0, h1, h2, h3, h4, h5, h6]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h8 : garoufalidisExpCoeff 8 = 367362844229968131557 / 5 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero,
      h0, h1, h2, h3, h4, h5, h6, h7]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  have h9 : garoufalidisExpCoeff 9 = 44921192873529779078383921 / 275 := by
    simp only [garoufalidisExpCoeff, Finset.sum_range_succ, Finset.sum_range_zero,
      h0, h1, h2, h3, h4, h5, h6, h7, h8]
    norm_num [scaledCumulant, z41, Nat.factorial, Nat.choose]
  intro n hn
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact oeis_step 0 (by decide) (by decide) (by rw [h0]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 1 (by decide) (by decide) (by rw [h1]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 2 (by decide) (by decide) (by rw [h2]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 3 (by decide) (by decide) (by rw [h3]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 4 (by decide) (by decide) (by rw [h4]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 5 (by decide) (by decide) (by rw [h5]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 6 (by decide) (by decide) (by rw [h6]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 7 (by decide) (by decide) (by rw [h7]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 8 (by decide) (by decide) (by rw [h8]; norm_num [oeisA301732, oeisA301733])
  · exact oeis_step 9 (by decide) (by decide) (by rw [h9]; norm_num [oeisA301732, oeisA301733])

/-- Computable Cauchy convolution of formal series `ℕ → ℚ` (`[v^n] (f * g)`). -/
def seriesMul (f g : ℕ → ℚ) (n : ℕ) : ℚ :=
  ∑ i ∈ Finset.range (n + 1), f i * g (n - i)

/-- Computable `m`-th power of a formal series `ℕ → ℚ` under Cauchy convolution. -/
def seriesPow (f : ℕ → ℚ) : ℕ → (ℕ → ℚ)
  | 0 => fun n => if n = 0 then 1 else 0
  | m + 1 => seriesMul (seriesPow f m) f

/-- Direct Taylor-exponential coefficient `[v^n] ∑_{m=0}^4 C(v)^m / m!` where
`C(0) = 0` and `C(k) = 24^k · z_k` for `k ≥ 1`. -/
def cumulantSeries : ℕ → ℚ
  | 0 => 0
  | k => scaledCumulant k

def truncExpSeries4 (n : ℕ) : ℚ :=
  ∑ m ∈ Finset.range 5, (1 / (Nat.factorial m : ℚ)) * seriesPow cumulantSeries m n

/-- Denominator-free form of the truncated exponential: clearing `4! = 24`
leaves the integer weights `24, 24, 12, 4, 1 = 4!/m!` (bean qou-dk7p). -/
theorem twentyFour_mul_truncExpSeries4 (n : ℕ) :
    (24 : ℚ) * truncExpSeries4 n =
      24 * seriesPow cumulantSeries 0 n + 24 * seriesPow cumulantSeries 1 n +
        12 * seriesPow cumulantSeries 2 n + 4 * seriesPow cumulantSeries 3 n +
          seriesPow cumulantSeries 4 n := by
  simp only [truncExpSeries4, Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
  push_cast
  ring

/-- **Direct Cauchy-Series Exponential Cross-Check (`truncExpSeries4_eq_oeis`):**
`n! · [v^n] (∑_{m=0}^4 C(v)^m / m!) = oeisA301732 n / oeisA301733 n` for `n = 0..4`,
independently confirming `garoufalidisExpCoeff` without ODE recursion. -/
theorem truncExpSeries4_eq_oeis :
    ∀ n ∈ ([0, 1, 2, 3, 4] : List ℕ),
      (Nat.factorial n : ℚ) * truncExpSeries4 n =
        (oeisA301732 n : ℚ) / (oeisA301733 n : ℚ) := by
  intro n hn
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl <;>
    norm_num [truncExpSeries4, cumulantSeries, seriesPow, seriesMul, scaledCumulant, z41,
      oeisA301732, oeisA301733, Nat.factorial, Finset.sum_range_succ]

/-- **Second-Cumulant Identity `697 - 11² = 576 = 24² ↔ z₂ = 1/2` (`oeis_A301732_k2_cumulant_iff`):**
Explains `A301732(2) = 697` directly from `A301732(1) = 11` and `z₂ = 1/2`:
`a₂ = a₁² + 2! · 24² · z₂ = 121 + 576 = 697`. -/
theorem oeis_A301732_k2_cumulant_iff (z2 : ℚ) :
    ((697 : ℤ) - 11 ^ 2 = 576) ∧
    ((576 : ℤ) = 24 ^ 2) ∧
    ((11 : ℚ) ^ 2 + 2 * (24 : ℚ) ^ 2 * z2 = 697 ↔ z2 = 1 / 2) := by
  refine ⟨by decide, by decide, ?_⟩
  constructor <;> intro h <;> linarith

/-! ## §4 DP-5 (`qou-n730`): `[CommRing A]` Divided-Power Moment–Cumulant Bridge & `385`-Localisation -/

/-- Generic `[CommRing A]` moment sequence `M_0 = 1`, `M_{n+1} = Σ_{j=0}^n C(n, j) κ_{j+1} M_{n-j}`
for any divided-power cumulant sequence `κ : ℕ → A`. -/
def garoufalidisMomentSeq {A : Type*} [CommRing A] (κ : ℕ → A) : ℕ → A
  | 0 => 1
  | n + 1 =>
    ∑ j ∈ Finset.range (n + 1),
      have : n - j < n + 1 := by omega
      (Nat.choose n j : A) * κ (j + 1) * garoufalidisMomentSeq κ (n - j)

/-- **`[CommRing A]` Divided-Power ODE (`garoufalidisMomentSeq_moment_cumulant_ode`):**
Over **every** `[CommRing A]` with `hI : DividedPowers I` and `v ∈ I`, the moment series
`F_M = dpSeries hI (garoufalidisMomentSeq κ) v` and cumulant series `F_κ = dpSeries hI κ v`
satisfy `F_M' = F_κ' · F_M` (`DividedPowers.moment_cumulant_ode`). -/
theorem garoufalidisMomentSeq_moment_cumulant_ode {A : Type*} [CommRing A] {I : Ideal A}
    (hI : DividedPowers I) {v : A} (hv : v ∈ I) (κ : ℕ → A) :
    PowerSeries.derivative A (DividedPowers.dpSeries hI (garoufalidisMomentSeq κ) v) =
      PowerSeries.derivative A (DividedPowers.dpSeries hI κ v) *
        DividedPowers.dpSeries hI (garoufalidisMomentSeq κ) v := by
  refine DividedPowers.moment_cumulant_ode hI hv (garoufalidisMomentSeq κ) κ fun n => ?_
  rw [garoufalidisMomentSeq, DividedPowers.binConv,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun j i => (Nat.choose n j : A) * κ (j + 1) * garoufalidisMomentSeq κ i) n]

/-- Specialising `garoufalidisMomentSeq` over `ℚ` to `κ_k = k! · 24^k · z_k` (`k ≥ 1`, `κ_0 = 0`)
recovers `garoufalidisExpCoeff n` (`= A_n / B_n` of OEIS `A301732 / A301733`) at every `n : ℕ`. -/
theorem garoufalidisMomentSeq_eq_garoufalidisExpCoeff :
    ∀ n : ℕ,
      garoufalidisMomentSeq
        (fun k => if k = 0 then (0 : ℚ) else (Nat.factorial k : ℚ) * scaledCumulant k) n =
      garoufalidisExpCoeff n
  | 0 => by rw [garoufalidisMomentSeq, garoufalidisExpCoeff]
  | n + 1 => by
    rw [garoufalidisMomentSeq, garoufalidisExpCoeff]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hlt : n - j < n + 1 := by omega
    rw [if_neg (Nat.succ_ne_zero j), garoufalidisMomentSeq_eq_garoufalidisExpCoeff (n - j)]

/-- **Partly-Integral Localisation Bridge (`garoufalidis_den_dvd_1925`):**
Through `k = 9`, the reduced denominator of every scaled cumulant `24^k · z_k`
(`[1, 1, 5, 1, 35, 5, 25, 35, 385]`, by `scaled24_z41_den_coprime_six`) and of every unlogged
moment `garoufalidisExpCoeff n` (OEIS `A301733` = `[1, 1, 1, 5, 5, 7, 35, 5, 5, 275]`, by
`oeis_A301732_A301733_bridge`) divides `1925 = 5² · 7 · 11` (coprime to `6`), so
`garoufalidisMomentSeq` lives in any `[CommRing A]` inverting `5, 7, 11` (including
characteristics `2` and `3`). -/
theorem garoufalidis_den_dvd_1925 :
    (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ), (scaledCumulant k).den ∣ 1925) ∧
      (∀ n ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ), (garoufalidisExpCoeff n).den ∣ 1925) ∧
      Nat.Coprime 1925 6 := by
  have htab : (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ), scaled24DenExpected k ∣ 1925) ∧
      (∀ n ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ), oeisA301733 n ∣ 1925) ∧
      Nat.Coprime 1925 6 := by
    decide
  refine ⟨fun k hk => ?_, fun n hn => ?_, htab.2.2⟩
  · unfold scaledCumulant
    rw [(scaled24_z41_den_coprime_six k hk).1]
    exact htab.1 k hk
  · rw [(oeis_A301732_A301733_bridge n hn).2.1]
    exact htab.2.1 n hn

/-! ## Bundled statement of `thm:garoufalidis-zagier-torsion-denominators` -/

/-- **`thm:garoufalidis-zagier-torsion-denominators`, parts 1–3.**
1. `ω̂_k = z_k · û^k` in `ℚ[√3]` for `k = 1..9` (agreeing with `omega41Quad` on `k = 1..8`), every
   `z_k` is a positive rational, and `z₁ = 11/24 = 2/24 + 9/24`.
2. `24^k z_k` has reduced denominator `1, 1, 5, 1, 35, 5, 25, 35, 385`, coprime to `6`; and
   `(2m)! z_{2m} = 1, 147, 155919, 627382323`.
3. The exponential recurrence gives `A301732(n) / A301733(n)` in lowest terms for `n = 0..9`, and
   `A₂ = 697 ↔ z₂ = 1/2`. -/
theorem garoufalidis_zagier_torsion_denominators :
    -- Part 1
    (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
      omega41QuadNine k = QuadThree.smul (z41 k) (quadThreePow torsionUnitQuad k) ∧ 0 < z41 k) ∧
    (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8] : List ℕ),
      omega41Quad k = QuadThree.smul (z41 k) (quadThreePow torsionUnitQuad k)) ∧
    (((-3 / 4 : ℚ) + 5 / 6 = 2 / 24) ∧ ((3 / 2 : ℚ) - 3 / 8 - 3 / 4 = 9 / 24) ∧
      (((-3 / 4 : ℚ) + 5 / 6) + (3 / 2 - 3 / 8 - 3 / 4) = z41 1)) ∧
    -- Part 2
    (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
      ((24 : ℚ) ^ k * z41 k).den = scaled24DenExpected k ∧
        Nat.Coprime ((24 : ℚ) ^ k * z41 k).den 6) ∧
    (((Nat.factorial 2 : ℚ) * z41 2 = 1 ∧ ((Nat.factorial 2 : ℚ) * z41 2).den = 1) ∧
      ((Nat.factorial 4 : ℚ) * z41 4 = 147 ∧ ((Nat.factorial 4 : ℚ) * z41 4).den = 1) ∧
      ((Nat.factorial 6 : ℚ) * z41 6 = 155919 ∧ ((Nat.factorial 6 : ℚ) * z41 6).den = 1) ∧
      ((Nat.factorial 8 : ℚ) * z41 8 = 627382323 ∧ ((Nat.factorial 8 : ℚ) * z41 8).den = 1)) ∧
    -- Part 3
    (∀ n ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
      (garoufalidisExpCoeff n).num = oeisA301732 n ∧
        (garoufalidisExpCoeff n).den = oeisA301733 n ∧
        garoufalidisExpCoeff n = (oeisA301732 n : ℚ) / (oeisA301733 n : ℚ)) ∧
    (∀ z2 : ℚ, (11 : ℚ) ^ 2 + 2 * (24 : ℚ) ^ 2 * z2 = 697 ↔ z2 = 1 / 2) := by
  refine ⟨?_, omega41Quad_eq_z41_torsionUnit, z41_one_feynman_euler_maclaurin_split,
    scaled24_z41_den_coprime_six, even_rung_factorial_integral, oeis_A301732_A301733_bridge,
    fun z2 => (oeis_A301732_k2_cumulant_iff z2).2.2⟩
  intro k hk
  refine ⟨omega41QuadNine_eq_z41_torsionUnit k hk, ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num [z41]

end GaroufalidisZagierTorsionDenominators
end QOU.Core
