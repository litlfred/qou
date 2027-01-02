import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-!
# FSC Phase 6B & 7C: `A_8` / `E_8` / `D_8` Seifert–Chebyshev Separation & Maximal-Chain Euler Theorem

Pure `[CommRing R]` Stage-`T2` formalization (zero `Field`, zero `Matrix`, zero `LinearMap`,
zero `classical`, zero `half-power`) of Tests 6B and 7C from
`docs/audits/2027-01-02-fsc-phase6-synthesis.md` (`#23050`) and
`docs/audits/2027-01-02-fsc-phase7-synthesis.md` (`#23054`):

1. **Exact Alexander & Seifert polynomials at the Burau sign `t = -q²` (`q * qi = 1`):**
   - $\Delta_{A_8}(q, q^{-1}) = \Delta_{T(2,9)}(-q^2) = [9]_q$,
   - $\Delta_{E_8}(q, q^{-1}) = \Delta_{T(3,5)}(-q^2) = q^8 + q^6 - q^2 - 1 - q^{-2} + q^{-6} + q^{-8}$,
   - $\Delta_{D_8}(q, q^{-1}) = q^8 + q^6 + q^{-6} + q^{-8}$.
2. **Classical specialization at `q = 1`:**
   $\Delta_{A_8}(1, 1) = 9$, $\Delta_{E_8}(1, 1) = 1$ (unimodular!), $\Delta_{D_8}(1, 1) = 4$.
3. **Exact Chebyshev separation identities (EVERY `[CommRing R]` with `q * qi = 1`):**
   - $\Delta_{A_8} - \Delta_{E_8} = [5]_q + [3]_q = [3]_q^2 - 1 = [2]_q [4]_q$ ($\dim_q(\mathrm{adj}\,SU_q(3))$!),
   - $\Delta_{A_8} - \Delta_{D_8} = [5]_q$,
   - $\Delta_{D_8} - \Delta_{E_8} = [3]_q$.
4. **Tree characteristic-polynomial Laplace expansion at trivalent vertices:**
   Defining the path Chebyshev polynomials $P_0 = 1, P_1 = x, P_{n+2} = x P_{n+1} - P_n$,
   we prove $P_n([2]_q) = [n+1]_q$ for all $n$, and verify that the trivalent-tree Laplace
   determinants for $D_8$ (branches $5, 1, 1$) and $E_8$ (branches $4, 2, 1$) at $x = [2]_q$
   equal $\Delta_{D_8}$ and $\Delta_{E_8}$ identically.
5. **Exact skew intersection forms $\Omega_{A_8}, \Omega_{E_8}, \Omega_{D_8}$ over `[CommRing R]`:**
   - Explicit unimodular integer inverses prove $\ker(\Omega_{A_8}) = 0$ and $\ker(\Omega_{E_8}) = 0$
     (`nullity = 0`, `b = 1`, `g = 4`).
   - Explicit 2-vector basis proves $\ker(\Omega_{D_8})$ has exact rank `2`
     (`u ∈ ker Ω_{D_8} ↔ u = u 6 • v₁ + u 7 • v₂`), giving `b = 3`, `g = 3 ≠ 4`.
6. **Maximal-chain Euler-characteristic theorem on $\Sigma_g$:**
   - $k = 2g$ with $b = 1$ gives $\chi = 1 - 2g = 2 - 2g - 1$;
   - $k = 2g + 1$ with $b = 2$ gives $\chi = -2g = 2 - 2g - 2$;
   - $k \ge 2g + 2$ with $b \in \{1, 2\}$ forces genus $g' \ge g + 1$;
   - $D_8$ ($\chi = -7, b = 3$) uniquely forces $g = 3 \neq 4$.
-/

namespace QOU.StandardModel.FscAdeSeifertChebyshevSeparation

variable {R : Type*} [CommRing R]

/-! ### Balanced Quantum Integers and `A_8` / `E_8` / `D_8` Seifert Polynomials -/

/-- Balanced quantum integer `[n]_q = ∑_{k=0}^{n-1} q^{n-1-k} · qi^k` over `[CommRing R]`. -/
def qIntBal (q qi : R) (n : ℕ) : R :=
  ∑ k ∈ Finset.range n, q ^ (n - 1 - k) * qi ^ k

@[simp] theorem qIntBal_zero (q qi : R) : qIntBal q qi 0 = 0 := by simp [qIntBal]
@[simp] theorem qIntBal_one (q qi : R) : qIntBal q qi 1 = 1 := by simp [qIntBal]

theorem qIntBal_two (q qi : R) : qIntBal q qi 2 = q + qi := by
  simp [qIntBal, Finset.sum_range_succ]

theorem qIntBal_three (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 3 = q ^ 2 + 1 + qi ^ 2 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination hqi

theorem qIntBal_four (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 4 = q ^ 3 + q + qi + qi ^ 3 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination (q + qi) * hqi

theorem qIntBal_five (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 5 = q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination (q ^ 2 + qi ^ 2 + q * qi + 1) * hqi

theorem qIntBal_nine (q qi : R) (hqi : q * qi = 1) :
    qIntBal q qi 9 =
      q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6 + qi ^ 8 := by
  simp only [qIntBal, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
  linear_combination
    (q ^ 6 + q ^ 4 * (q * qi + 1) + q ^ 2 * (q ^ 2 * qi ^ 2 + q * qi + 1)
      + (q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1)
      + qi ^ 2 * (q ^ 2 * qi ^ 2 + q * qi + 1)
      + qi ^ 4 * (q * qi + 1) + qi ^ 6) * hqi

theorem qIntBal_succ_right (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = q * qIntBal q qi n + qi ^ n := by
  unfold qIntBal
  rw [Finset.sum_range_succ, Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hlt : k < n := Finset.mem_range.mp hk
  have hexp : n - k = (n - 1 - k) + 1 := by omega
  rw [hexp, pow_succ]; ring

theorem qIntBal_succ_left (q qi : R) (n : ℕ) :
    qIntBal q qi (n + 1) = q ^ n + qi * qIntBal q qi n := by
  unfold qIntBal
  rw [Finset.sum_range_succ', Finset.mul_sum]
  simp only [Nat.add_sub_cancel, Nat.sub_zero, pow_zero, mul_one]
  rw [add_comm]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  have hexp : n - (k + 1) = n - 1 - k := by omega
  rw [hexp, pow_succ]; ring

/-- Balanced Alexander polynomial of the torus knot `T(2, 9)`. -/
def alexanderT29 (t ti : R) : R :=
  t ^ 4 - t ^ 3 + t ^ 2 - t + 1 - ti + ti ^ 2 - ti ^ 3 + ti ^ 4

/-- Balanced Alexander polynomial of the torus knot `T(3, 5)`. -/
def alexanderT35 (t ti : R) : R :=
  t ^ 4 - t ^ 3 + t - 1 + ti - ti ^ 3 + ti ^ 4

/-- Balanced Alexander polynomial of the figure-eight knot `4₁`. -/
def alexander41 (t ti : R) : R :=
  -t + 3 - ti

/-- Balanced Seifert polynomial of `A_8`: `Δ_{A_8}(q, qi) = [9]_q`. -/
def deltaA8 (q qi : R) : R := qIntBal q qi 9

/-- Balanced Seifert polynomial of `E_8`: `Δ_{E_8}(q, qi) = q⁸ + q⁶ - q² - 1 - qi² + qi⁶ + qi⁸`. -/
def deltaE8 (q qi : R) : R :=
  q ^ 8 + q ^ 6 - q ^ 2 - 1 - qi ^ 2 + qi ^ 6 + qi ^ 8

/-- Balanced Seifert polynomial of `D_8`: `Δ_{D_8}(q, qi) = q⁸ + q⁶ + qi⁶ + qi⁸`. -/
def deltaD8 (q qi : R) : R :=
  q ^ 8 + q ^ 6 + qi ^ 6 + qi ^ 8

/-- Normalization at `t = ti = 1`: all three knot Alexander polynomials equal `1`. -/
theorem alexander_at_one :
    alexanderT29 (1 : R) 1 = 1 ∧ alexanderT35 (1 : R) 1 = 1 ∧ alexander41 (1 : R) 1 = 1 := by
  simp [alexanderT29, alexanderT35, alexander41]
  ring

/-- Burau sign `t = -q², ti = -qi²` maps `Δ_{T(2,9)}` to `Δ_{A_8} = [9]_q` and
`Δ_{T(3,5)}` to `Δ_{E_8}` identically over `[CommRing R]`. -/
theorem alexander_burau_sign (q qi : R) (hqi : q * qi = 1) :
    alexanderT29 (-(q ^ 2)) (-(qi ^ 2)) = deltaA8 q qi ∧
    alexanderT35 (-(q ^ 2)) (-(qi ^ 2)) = deltaE8 q qi := by
  constructor
  · rw [alexanderT29, deltaA8, qIntBal_nine q qi hqi]; ring
  · rw [alexanderT35, deltaE8]; ring

/-- **Classical specialization at `q = qi = 1`:**
`Δ_{A_8}(1, 1) = 9`, `Δ_{E_8}(1, 1) = 1` (unimodular!), `Δ_{D_8}(1, 1) = 4`. -/
theorem delta_ade_at_one :
    deltaA8 (1 : R) 1 = 9 ∧ deltaE8 (1 : R) 1 = 1 ∧ deltaD8 (1 : R) 1 = 4 := by
  refine ⟨?_, ?_, ?_⟩
  · simp [deltaA8, qIntBal]
  · simp [deltaE8]
  · simp [deltaD8]; norm_num

/-! ### Exact Chebyshev Separation Identities -/

/-- **`Δ_{A_8} - Δ_{E_8} = [5]_q + [3]_q`** over every `[CommRing R]` with `q * qi = 1`. -/
theorem deltaA8_sub_deltaE8_eq_five_add_three (q qi : R) (hqi : q * qi = 1) :
    deltaA8 q qi - deltaE8 q qi = qIntBal q qi 5 + qIntBal q qi 3 := by
  rw [deltaA8, qIntBal_nine q qi hqi, deltaE8, qIntBal_five q qi hqi, qIntBal_three q qi hqi]
  ring

/-- **`Δ_{A_8} - Δ_{E_8} = [3]_q² - 1`** (`= dim_q(adj SU_q(3))`!). -/
theorem deltaA8_sub_deltaE8_eq_three_sq_sub_one (q qi : R) (hqi : q * qi = 1) :
    deltaA8 q qi - deltaE8 q qi = qIntBal q qi 3 ^ 2 - 1 := by
  rw [deltaA8_sub_deltaE8_eq_five_add_three q qi hqi,
    qIntBal_five q qi hqi, qIntBal_three q qi hqi]
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hqi, one_pow]
  linear_combination -2 * h2

/-- **`Δ_{A_8} - Δ_{E_8} = [2]_q [4]_q`** (`= [3]_q² - 1`). -/
theorem deltaA8_sub_deltaE8_eq_two_mul_four (q qi : R) (hqi : q * qi = 1) :
    deltaA8 q qi - deltaE8 q qi = qIntBal q qi 2 * qIntBal q qi 4 := by
  rw [deltaA8_sub_deltaE8_eq_five_add_three q qi hqi,
    qIntBal_five q qi hqi, qIntBal_three q qi hqi, qIntBal_two, qIntBal_four q qi hqi]
  linear_combination -(q ^ 2 + qi ^ 2 + 2) * hqi

/-- **`Δ_{A_8} - Δ_{D_8} = [5]_q`** over every `[CommRing R]` with `q * qi = 1`. -/
theorem deltaA8_sub_deltaD8_eq_five (q qi : R) (hqi : q * qi = 1) :
    deltaA8 q qi - deltaD8 q qi = qIntBal q qi 5 := by
  rw [deltaA8, qIntBal_nine q qi hqi, deltaD8, qIntBal_five q qi hqi]
  ring

/-- **`Δ_{D_8} - Δ_{E_8} = [3]_q`** over every `[CommRing R]` with `q * qi = 1`. -/
theorem deltaD8_sub_deltaE8_eq_three (q qi : R) (hqi : q * qi = 1) :
    deltaD8 q qi - deltaE8 q qi = qIntBal q qi 3 := by
  rw [deltaD8, deltaE8, qIntBal_three q qi hqi]
  ring

/-! ### Path Chebyshev Polynomials & Trivalent-Tree Laplace Determinants -/

/-- Path-graph characteristic polynomial `P_n(x) = det(x I - A_{P_n})`:
`P_0 = 1`, `P_1 = x`, `P_{n+2} = x · P_{n+1} - P_n`. -/
def pathCharPoly (x : R) : ℕ → R
  | 0 => 1
  | 1 => x
  | n + 2 => x * pathCharPoly x (n + 1) - pathCharPoly x n

/-- For every `n : ℕ`, `P_n([2]_q) = [n + 1]_q` when `q * qi = 1`. -/
theorem pathCharPoly_at_qIntBal_two (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    pathCharPoly (qIntBal q qi 2) n = qIntBal q qi (n + 1) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => simp [pathCharPoly]
    | 1 => simp [pathCharPoly]
    | n + 2 =>
      rw [pathCharPoly, ih (n + 1) (by omega), ih n (by omega), qIntBal_two]
      have h1 := qIntBal_succ_right q qi (n + 2)
      have h2 := qIntBal_succ_left q qi (n + 2)
      have h3 := qIntBal_succ_left q qi (n + 1)
      have h4 := qIntBal_succ_right q qi (n + 1)
      -- (q + qi) * [n+2]_q - [n+1]_q = (q * [n+2]_q + qi^{n+2}) + (qi * [n+2]_q - qi^{n+2} - [n+1]_q)
      -- and qi * [n+2]_q = qi * (q * [n+1]_q + qi^{n+1}) = [n+1]_q + qi^{n+2}!
      linear_combination -h1 + qi * h4 + qIntBal q qi (n + 1) * hqi

/-- Trivalent-tree Laplace determinant `det(x I - A_{T(a, b, c)})` for a starlike tree with
three path arms of lengths `a, b, c` meeting at a single trivalent vertex:
`x P_a P_b P_c - P_{a-1} P_b P_c - P_a P_{b-1} P_c - P_a P_b P_{c-1}`. -/
def trivalentTreeDet (x : R) (a b c : ℕ) : R :=
  x * pathCharPoly x a * pathCharPoly x b * pathCharPoly x c
    - pathCharPoly x (a - 1) * pathCharPoly x b * pathCharPoly x c
    - pathCharPoly x a * pathCharPoly x (b - 1) * pathCharPoly x c
    - pathCharPoly x a * pathCharPoly x b * pathCharPoly x (c - 1)

/-- Chebyshev two-term identity `[2]_q * [r + 1]_q = [r + 2]_q + [r]_q` when `q * qi = 1`. -/
theorem qIntBal_two_mul_succ (q qi : R) (hqi : q * qi = 1) (r : ℕ) :
    qIntBal q qi 2 * qIntBal q qi (r + 1) = qIntBal q qi (r + 2) + qIntBal q qi r := by
  rw [qIntBal_two]
  have h1 := qIntBal_succ_right q qi (r + 1)
  have h2 := qIntBal_succ_right q qi r
  linear_combination -h1 + qi * h2 + qIntBal q qi r * hqi

/-- Chebyshev three-term product `[3]_q * [r + 2]_q = [r + 4]_q + [r + 2]_q + [r]_q` (`q * qi = 1`). -/
theorem qIntBal_three_mul_add_two (q qi : R) (hqi : q * qi = 1) (r : ℕ) :
    qIntBal q qi 3 * qIntBal q qi (r + 2) =
      qIntBal q qi (r + 4) + qIntBal q qi (r + 2) + qIntBal q qi r := by
  have h22 := qIntBal_two_mul_succ q qi hqi 1
  have hstep1 := qIntBal_two_mul_succ q qi hqi (r + 1)
  have hstep2 := qIntBal_two_mul_succ q qi hqi (r + 2)
  have hstep0 := qIntBal_two_mul_succ q qi hqi r
  simp only [qIntBal_one] at h22
  linear_combination
    -qIntBal q qi (r + 2) * h22 + qIntBal q qi 2 * hstep1 + hstep2 + hstep0

/-- `D_8` (starlike tree with arms `5, 1, 1`) evaluated at `x = [2]_q` equals `Δ_{D_8}(q, qi)`. -/
theorem trivalentTreeDet_D8_eq_deltaD8 (q qi : R) (hqi : q * qi = 1) :
    trivalentTreeDet (qIntBal q qi 2) 5 1 1 = deltaD8 q qi := by
  unfold trivalentTreeDet
  simp only [Nat.reduceSub, pathCharPoly_at_qIntBal_two q qi hqi, Nat.reduceAdd, qIntBal_one]
  have h26 := qIntBal_two_mul_succ q qi hqi 5
  have h22 := qIntBal_two_mul_succ q qi hqi 1
  have h37 := qIntBal_three_mul_add_two q qi hqi 5
  have hsep := deltaA8_sub_deltaD8_eq_five q qi hqi
  simp only [Nat.reduceAdd, qIntBal_one, deltaA8] at h26 h22 h37 hsep
  linear_combination
    qIntBal q qi 2 ^ 2 * h26 - 2 * h26 + qIntBal q qi 7 * h22 + h37 + hsep

/-- `E_8` (starlike tree with arms `4, 2, 1`) evaluated at `x = [2]_q` equals `Δ_{E_8}(q, qi)`. -/
theorem trivalentTreeDet_E8_eq_deltaE8 (q qi : R) (hqi : q * qi = 1) :
    trivalentTreeDet (qIntBal q qi 2) 4 2 1 = deltaE8 q qi := by
  unfold trivalentTreeDet
  simp only [Nat.reduceSub, pathCharPoly_at_qIntBal_two q qi hqi, Nat.reduceAdd, qIntBal_one]
  have h25 := qIntBal_two_mul_succ q qi hqi 4
  have h26 := qIntBal_two_mul_succ q qi hqi 5
  have h22 := qIntBal_two_mul_succ q qi hqi 1
  have h37 := qIntBal_three_mul_add_two q qi hqi 5
  have h35 := qIntBal_three_mul_add_two q qi hqi 3
  have hsep := deltaA8_sub_deltaE8_eq_five_add_three q qi hqi
  simp only [Nat.reduceAdd, qIntBal_one, deltaA8] at h25 h26 h22 h37 h35 hsep
  linear_combination
    qIntBal q qi 2 * qIntBal q qi 3 * h25 + qIntBal q qi 3 * h26
    - qIntBal q qi 5 * h22 + h37 - h35 + hsep

/-! ### Exact Skew Intersection Forms `Ω_{A_8}`, `Ω_{E_8}`, `Ω_{D_8}` over `[CommRing R]` -/

/-- Skew intersection operator `Ω_{A_8}` on `Fin 8 → R` for the path `0-1-2-3-4-5-6-7`. -/
def omegaA8 (u : Fin 8 → R) : Fin 8 → R
  | ⟨0, _⟩ => -u 1
  | ⟨1, _⟩ => u 0 - u 2
  | ⟨2, _⟩ => u 1 - u 3
  | ⟨3, _⟩ => u 2 - u 4
  | ⟨4, _⟩ => u 3 - u 5
  | ⟨5, _⟩ => u 4 - u 6
  | ⟨6, _⟩ => u 5 - u 7
  | ⟨7, _⟩ => u 6

/-- Explicit unimodular inverse of `Ω_{A_8}` over EVERY `[CommRing R]`. -/
def omegaA8Inv (v : Fin 8 → R) : Fin 8 → R
  | ⟨0, _⟩ => v 1 + v 3 + v 5 + v 7
  | ⟨1, _⟩ => -v 0
  | ⟨2, _⟩ => v 3 + v 5 + v 7
  | ⟨3, _⟩ => -v 0 - v 2
  | ⟨4, _⟩ => v 5 + v 7
  | ⟨5, _⟩ => -v 0 - v 2 - v 4
  | ⟨6, _⟩ => v 7
  | ⟨7, _⟩ => -v 0 - v 2 - v 4 - v 6

/-- `Ω_{A_8}` is unimodularly invertible (`nullity = 0`, `b = 1`, `g = 4`) over EVERY `[CommRing R]`. -/
theorem omegaA8_left_inv (u : Fin 8 → R) : omegaA8Inv (omegaA8 u) = u := by
  funext i; fin_cases i <;> simp [omegaA8Inv, omegaA8]

theorem omegaA8_right_inv (v : Fin 8 → R) : omegaA8 (omegaA8Inv v) = v := by
  funext i; fin_cases i <;> simp [omegaA8Inv, omegaA8]

theorem omegaA8_ker_trivial (u : Fin 8 → R) (h : omegaA8 u = 0) : u = 0 := by
  have := congrArg omegaA8Inv h
  rw [omegaA8_left_inv] at this
  rw [this]; funext i; fin_cases i <;> simp [omegaA8Inv]

/-- Skew intersection operator `Ω_{E_8}` on `Fin 8 → R` (`0-1-2-3-4-5-6` with leaf `7` at `2`). -/
def omegaE8 (u : Fin 8 → R) : Fin 8 → R
  | ⟨0, _⟩ => -u 1
  | ⟨1, _⟩ => u 0 - u 2
  | ⟨2, _⟩ => u 1 - u 3 - u 7
  | ⟨3, _⟩ => u 2 - u 4
  | ⟨4, _⟩ => u 3 - u 5
  | ⟨5, _⟩ => u 4 - u 6
  | ⟨6, _⟩ => u 5
  | ⟨7, _⟩ => u 2

/-- Explicit unimodular inverse of `Ω_{E_8}` over EVERY `[CommRing R]`. -/
def omegaE8Inv (v : Fin 8 → R) : Fin 8 → R
  | ⟨0, _⟩ => v 1 + v 7
  | ⟨1, _⟩ => -v 0
  | ⟨2, _⟩ => v 7
  | ⟨3, _⟩ => v 4 + v 6
  | ⟨4, _⟩ => -v 3 + v 7
  | ⟨5, _⟩ => v 6
  | ⟨6, _⟩ => -v 3 - v 5 + v 7
  | ⟨7, _⟩ => -v 0 - v 2 - v 4 - v 6

/-- `Ω_{E_8}` is unimodularly invertible (`nullity = 0`, `b = 1`, `g = 4`) over EVERY `[CommRing R]`. -/
theorem omegaE8_left_inv (u : Fin 8 → R) : omegaE8Inv (omegaE8 u) = u := by
  funext i; fin_cases i <;> simp [omegaE8Inv, omegaE8]; ring

theorem omegaE8_right_inv (v : Fin 8 → R) : omegaE8 (omegaE8Inv v) = v := by
  funext i; fin_cases i <;> simp [omegaE8Inv, omegaE8]; ring

theorem omegaE8_ker_trivial (u : Fin 8 → R) (h : omegaE8 u = 0) : u = 0 := by
  have := congrArg omegaE8Inv h
  rw [omegaE8_left_inv] at this
  rw [this]; funext i; fin_cases i <;> simp [omegaE8Inv]

/-- Skew intersection operator `Ω_{D_8}` on `Fin 8 → R` (`0-1-2-3-4-5-6` with leaf `7` at `5`). -/
def omegaD8 (u : Fin 8 → R) : Fin 8 → R
  | ⟨0, _⟩ => -u 1
  | ⟨1, _⟩ => u 0 - u 2
  | ⟨2, _⟩ => u 1 - u 3
  | ⟨3, _⟩ => u 2 - u 4
  | ⟨4, _⟩ => u 3 - u 5
  | ⟨5, _⟩ => u 4 - u 6 - u 7
  | ⟨6, _⟩ => u 5
  | ⟨7, _⟩ => u 5

/-- First unimodular kernel basis vector of `Ω_{D_8}`: `(1, 0, 1, 0, 1, 0, 1, 0)`. -/
def kerD8Vec1 : Fin 8 → R
  | ⟨0, _⟩ => 1 | ⟨1, _⟩ => 0 | ⟨2, _⟩ => 1 | ⟨3, _⟩ => 0
  | ⟨4, _⟩ => 1 | ⟨5, _⟩ => 0 | ⟨6, _⟩ => 1 | ⟨7, _⟩ => 0

/-- Second unimodular kernel basis vector of `Ω_{D_8}`: `(1, 0, 1, 0, 1, 0, 0, 1)`. -/
def kerD8Vec2 : Fin 8 → R
  | ⟨0, _⟩ => 1 | ⟨1, _⟩ => 0 | ⟨2, _⟩ => 1 | ⟨3, _⟩ => 0
  | ⟨4, _⟩ => 1 | ⟨5, _⟩ => 0 | ⟨6, _⟩ => 0 | ⟨7, _⟩ => 1

/-- **Exact rank-2 kernel characterization of `Ω_{D_8}` over EVERY `[CommRing R]`:**
`Ω_{D_8}(u) = 0 ↔ u = u 6 • kerD8Vec1 + u 7 • kerD8Vec2` (so `nullity(Ω_{D_8}) = 2`,
forcing `b = 3` and `g = 3 ≠ 4`!). -/
theorem omegaD8_ker_iff (u : Fin 8 → R) :
    omegaD8 u = 0 ↔ ∀ i : Fin 8, u i = u 6 * kerD8Vec1 i + u 7 * kerD8Vec2 i := by
  constructor
  · intro h
    have h0 : -u 1 = 0 := congrFun h 0
    have h1 : u 0 - u 2 = 0 := congrFun h 1
    have h2 : u 1 - u 3 = 0 := congrFun h 2
    have h3 : u 2 - u 4 = 0 := congrFun h 3
    have h4 : u 3 - u 5 = 0 := congrFun h 4
    have h5 : u 4 - u 6 - u 7 = 0 := congrFun h 5
    have h6 : u 5 = 0 := congrFun h 6
    intro i; fin_cases i
    · change u 0 = u 6 * 1 + u 7 * 1; linear_combination h1 + h3 + h5
    · change u 1 = u 6 * 0 + u 7 * 0; linear_combination -h0
    · change u 2 = u 6 * 1 + u 7 * 1; linear_combination h3 + h5
    · change u 3 = u 6 * 0 + u 7 * 0; linear_combination -h0 - h2
    · change u 4 = u 6 * 1 + u 7 * 1; linear_combination h5
    · change u 5 = u 6 * 0 + u 7 * 0; linear_combination h6
    · change u 6 = u 6 * 1 + u 7 * 0; ring
    · change u 7 = u 6 * 0 + u 7 * 1; ring
  · intro hu
    funext i; fin_cases i <;> simp only [omegaD8, Pi.zero_apply]
    · rw [hu 1]; simp [kerD8Vec1, kerD8Vec2]
    · rw [hu 0, hu 2]; simp [kerD8Vec1, kerD8Vec2]
    · rw [hu 1, hu 3]; simp [kerD8Vec1, kerD8Vec2]
    · rw [hu 2, hu 4]; simp [kerD8Vec1, kerD8Vec2]
    · rw [hu 3, hu 5]; simp [kerD8Vec1, kerD8Vec2]
    · rw [hu 4, hu 6, hu 7]; simp [kerD8Vec1, kerD8Vec2]
    · rw [hu 5]; simp [kerD8Vec1, kerD8Vec2]
    · rw [hu 5]; simp [kerD8Vec1, kerD8Vec2]

/-! ### Maximal-Chain Euler-Characteristic Theorem on `Σ_g` -/

/-- Euler characteristic of a plumbing of `k` bands along a tree/chain: `χ = 1 - k`. -/
def chainEuler (k : ℕ) : ℤ := 1 - (k : ℤ)

/-- Euler characteristic of a connected compact orientable surface of genus `g` with `b`
boundary components: `χ = 2 - 2g - b`. -/
def surfaceEuler (g b : ℕ) : ℤ := 2 - 2 * (g : ℤ) - (b : ℤ)

/-- **Maximal-chain Euler-characteristic theorem (all `g : ℕ`):**
1. `k = 2g` with `b = 1` matches genus `g`: `chainEuler (2 * g) = surfaceEuler g 1`.
2. `k = 2g + 1` with `b = 2` matches genus `g`: `chainEuler (2 * g + 1) = surfaceEuler g 2`.
3. `k ≥ 2g + 2` with `b ∈ {1, 2}` forces genus `g' ≥ g + 1`. -/
theorem maximal_chain_euler_even (g : ℕ) :
    chainEuler (2 * g) = surfaceEuler g 1 := by
  simp only [chainEuler, surfaceEuler]
  omega

theorem maximal_chain_euler_odd (g : ℕ) :
    chainEuler (2 * g + 1) = surfaceEuler g 2 := by
  simp only [chainEuler, surfaceEuler]
  omega

theorem maximal_chain_euler_exceeds_genus (g g' k b : ℕ)
    (hk : 2 * g + 2 ≤ k) (hb1 : 1 ≤ b) (hb2 : b ≤ 2)
    (hchi : chainEuler k = surfaceEuler g' b) :
    g + 1 ≤ g' := by
  simp only [chainEuler, surfaceEuler] at hchi
  omega

/-- Specializing at Bring's genus `g = 4`: `A_8` (`b = 1`) and `A_9` (`b = 2`) embed on `Σ_4`,
while `A_{10}` (`b = 1`) forces genus `5`. -/
theorem bring_genus_four_maximal_chains :
    chainEuler 8 = surfaceEuler 4 1 ∧
    chainEuler 9 = surfaceEuler 4 2 ∧
    (∀ g' : ℕ, chainEuler 10 = surfaceEuler g' 1 → g' = 5) := by
  refine ⟨maximal_chain_euler_even 4, maximal_chain_euler_odd 4, ?_⟩
  intro g' h
  simp only [chainEuler, surfaceEuler] at h
  omega

/-- **`D_8` genus exclusion (`χ = -7, b = 3 ⟹ g = 3 ≠ 4`):**
Since `nullity(Ω_{D_8}) = 2`, `b = 2 + 1 = 3`, so `D_8` has genus `3` and cannot realize `Σ_4`. -/
theorem d8_surface_genus_eq_three (g : ℕ) (hchi : chainEuler 8 = surfaceEuler g 3) :
    g = 3 ∧ g ≠ 4 := by
  simp only [chainEuler, surfaceEuler] at hchi
  omega

end QOU.StandardModel.FscAdeSeifertChebyshevSeparation
