import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Universal Two-Strand Koszul Dirac Bicomplex Torsion Vanishing

Formalizes Lead A3 of `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md`
(`docs/audits/scripts/fsc_lead_a_photon_jet_koszul.py` §3).

For any commutative ring `R` and any two finitely supported graded dimension sequences
`a : ℕ → R` (supported on `0, …, d`) and `b : ℕ → R` (supported on `0, …, e`), define:

* Euler characteristic: `χ(a) = ∑_{i=0}^d (-1)^i a_i`,
* Ray–Singer torsion exponent: `E(a) = ∑_{i=0}^d (-1)^i · i · a_i`,
* Product / convolution `(a ⋆ b)_k = ∑_{i+j=k} a_i b_j`.

## Main results

* `bicomplex_torsion_exp_eq` and `torsion_exp_conv_eq`: universal Leibniz product law
  `E(a ⋆ b) = E(a) · χ(b) + χ(a) · E(b)`.
* `two_strand_koszul_torsion_zero` and `torsion_exp_conv_eq_zero`: whenever `χ(a) = 0` and
  `χ(b) = 0`, the two-strand bicomplex torsion exponent vanishes identically (`E(a ⋆ b) = 0`).
* `koszul_euler_two_eq_zero` and `koszul_euler_three_eq_zero`: for the classical single-strand
  Koszul complexes `K_M(V)` (rank `2`, `M ≥ 1`) and `K_N(W)` (rank `3`, `N ≥ 1`), both Euler
  characteristics vanish identically, yielding `two_strand_koszul_two_three_torsion_zero` for
  every interior bidegree `(M, N) ≥ (1, 1)`.

## Base ring (§7c)

Generic `[CommRing R]` throughout; zero `sorry`, zero empirical values, zero `Matrix`.

-- Ref: [ray1971] Ray–Singer analytic torsion; `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md` §1.3
-/

namespace QOU.BraidsAndKnots.TwoStrandKoszulTorsionZero

open Finset

section UniversalRing

variable {R : Type*} [CommRing R]

/-- Alternating Euler characteristic `χ(a) = ∑_{i=0}^d (-1)^i a_i`. -/
def eulerChar (d : ℕ) (a : ℕ → R) : R :=
  ∑ i ∈ range (d + 1), (-1 : R) ^ i * a i

/-- Ray–Singer torsion exponent `E(a) = ∑_{i=0}^d (-1)^i · i · a_i`. -/
def torsionExp (d : ℕ) (a : ℕ → R) : R :=
  ∑ i ∈ range (d + 1), (-1 : R) ^ i * (i : R) * a i

/-- Total-degree graded convolution `(a ⋆ b)_k = ∑_{i ≤ d, j ≤ e, i + j = k} a_i b_j`. -/
def gradedConv (d e : ℕ) (a b : ℕ → R) (k : ℕ) : R :=
  ∑ i ∈ range (d + 1), ∑ j ∈ range (e + 1), if i + j = k then a i * b j else 0

/-- Direct bicomplex torsion exponent `∑_{i=0}^d ∑_{j=0}^e (-1)^{i+j} (i+j) a_i b_j`. -/
def bicomplexTorsionExp (d e : ℕ) (a b : ℕ → R) : R :=
  ∑ i ∈ range (d + 1), ∑ j ∈ range (e + 1),
    (-1 : R) ^ (i + j) * ((i + j : ℕ) : R) * (a i * b j)

/-- **Universal Leibniz product law for the bicomplex torsion exponent:**
`E(a ⊗ b) = E(a) · χ(b) + χ(a) · E(b)` over every commutative ring `R`. -/
theorem bicomplex_torsion_exp_eq (d e : ℕ) (a b : ℕ → R) :
    bicomplexTorsionExp d e a b =
      torsionExp d a * eulerChar e b + eulerChar d a * torsionExp e b := by
  unfold bicomplexTorsionExp torsionExp eulerChar
  rw [sum_mul, sum_mul, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun j _ => ?_
  rw [pow_add, Nat.cast_add]
  ring

/-- The torsion exponent of the total-degree convolution `a ⋆ b` equals `bicomplexTorsionExp`. -/
theorem torsion_exp_conv_eq_bicomplex (d e : ℕ) (a b : ℕ → R) :
    torsionExp (d + e) (gradedConv d e a b) = bicomplexTorsionExp d e a b := by
  unfold torsionExp gradedConv bicomplexTorsionExp
  calc ∑ k ∈ range (d + e + 1),
        (-1 : R) ^ k * (k : R) *
          (∑ i ∈ range (d + 1), ∑ j ∈ range (e + 1), if i + j = k then a i * b j else 0)
      = ∑ k ∈ range (d + e + 1),
          ∑ i ∈ range (d + 1), ∑ j ∈ range (e + 1),
            if i + j = k then (-1 : R) ^ k * (k : R) * (a i * b j) else 0 := by
          refine sum_congr rfl fun k _ => ?_
          rw [mul_sum]
          refine sum_congr rfl fun i _ => ?_
          rw [mul_sum]
          refine sum_congr rfl fun j _ => ?_
          split_ifs <;> ring
    _ = ∑ i ∈ range (d + 1), ∑ k ∈ range (d + e + 1), ∑ j ∈ range (e + 1),
          if i + j = k then (-1 : R) ^ k * (k : R) * (a i * b j) else 0 := sum_comm
    _ = ∑ i ∈ range (d + 1), ∑ j ∈ range (e + 1), ∑ k ∈ range (d + e + 1),
          if i + j = k then (-1 : R) ^ k * (k : R) * (a i * b j) else 0 := by
          refine sum_congr rfl fun i _ => sum_comm
    _ = ∑ i ∈ range (d + 1), ∑ j ∈ range (e + 1),
          (-1 : R) ^ (i + j) * ((i + j : ℕ) : R) * (a i * b j) := by
          refine sum_congr rfl fun i hi => sum_congr rfl fun j hj => ?_
          have hmem : i + j ∈ range (d + e + 1) := by
            rw [mem_range] at hi hj ⊢; omega
          simp [sum_ite_eq, hmem]

/-- **Universal product law in convolution form:**
`E(a ⋆ b) = E(a) · χ(b) + χ(a) · E(b)`. -/
theorem torsion_exp_conv_eq (d e : ℕ) (a b : ℕ → R) :
    torsionExp (d + e) (gradedConv d e a b) =
      torsionExp d a * eulerChar e b + eulerChar d a * torsionExp e b := by
  rw [torsion_exp_conv_eq_bicomplex, bicomplex_torsion_exp_eq]

/-- **Universal Two-Strand Koszul Torsion Vanishing Theorem.**
Whenever both strands have vanishing Euler characteristic (`χ(a) = 0` and `χ(b) = 0`),
the two-strand bicomplex torsion exponent is identically zero. -/
theorem two_strand_koszul_torsion_zero {d e : ℕ} {a b : ℕ → R}
    (ha : eulerChar d a = 0) (hb : eulerChar e b = 0) :
    bicomplexTorsionExp d e a b = 0 := by
  rw [bicomplex_torsion_exp_eq, ha, hb, mul_zero, zero_mul, add_zero]

/-- Convolution form of the universal vanishing theorem: `χ(a) = 0 ∧ χ(b) = 0 → E(a ⋆ b) = 0`. -/
theorem torsion_exp_conv_eq_zero {d e : ℕ} {a b : ℕ → R}
    (ha : eulerChar d a = 0) (hb : eulerChar e b = 0) :
    torsionExp (d + e) (gradedConv d e a b) = 0 := by
  rw [torsion_exp_conv_eq_bicomplex]
  exact two_strand_koszul_torsion_zero ha hb

end UniversalRing

section ClassicalKoszulSpecializations

variable {R : Type*} [CommRing R]

/-- Graded dimension of the degree-`j` piece `S^{N-j}(X) ⊗ Λ^j(X)` of the rank-`d` Koszul complex
`K_N(X)` (zero when `j > N`). -/
def koszulDim (d N j : ℕ) : R :=
  if j ≤ N then ((Nat.choose (N - j + d - 1) (d - 1) * Nat.choose d j : ℕ) : R) else 0

/-- Every interior rank-2 Koszul complex `K_M(V)` (`M ≥ 1`) has vanishing Euler characteristic. -/
theorem koszul_euler_two_eq_zero {M : ℕ} (hM : 1 ≤ M) :
    eulerChar 2 (koszulDim (R := R) 2 M) = 0 := by
  unfold eulerChar koszulDim
  simp only [sum_range_succ, range_zero, sum_empty, zero_add]
  rcases eq_or_lt_of_le hM with rfl | hM2
  · norm_num [Nat.choose]
  · have h1 : 1 ≤ M := by omega
    have h2 : 2 ≤ M := by omega
    simp only [Nat.zero_le, h1, h2, ite_true, Nat.sub_zero]
    have h0 : Nat.choose (M + 2 - 1) (2 - 1) * Nat.choose 2 0 +
        Nat.choose (M - 2 + 2 - 1) (2 - 1) * Nat.choose 2 2 =
        Nat.choose (M - 1 + 2 - 1) (2 - 1) * Nat.choose 2 1 := by
      have c0 : Nat.choose 2 0 = 1 := by decide
      have c1 : Nat.choose 2 1 = 2 := by decide
      have c2 : Nat.choose 2 2 = 1 := by decide
      rw [c0, c1, c2, show 2 - 1 = 1 by decide,
        Nat.choose_one_right, Nat.choose_one_right, Nat.choose_one_right]
      omega
    have hc : ((Nat.choose (M + 2 - 1) (2 - 1) * Nat.choose 2 0 +
        Nat.choose (M - 2 + 2 - 1) (2 - 1) * Nat.choose 2 2 : ℕ) : R) =
        ((Nat.choose (M - 1 + 2 - 1) (2 - 1) * Nat.choose 2 1 : ℕ) : R) :=
      congrArg Nat.cast h0
    push_cast at hc ⊢
    linear_combination hc

/-- Every interior rank-3 Koszul complex `K_N(W)` (`N ≥ 1`) has vanishing Euler characteristic. -/
theorem koszul_euler_three_eq_zero {N : ℕ} (hN : 1 ≤ N) :
    eulerChar 3 (koszulDim (R := R) 3 N) = 0 := by
  unfold eulerChar koszulDim
  simp only [sum_range_succ, range_zero, sum_empty, zero_add]
  rcases eq_or_lt_of_le hN with rfl | hN2
  · norm_num [Nat.choose]
  · rcases eq_or_lt_of_le (show 2 ≤ N by omega) with rfl | hN3
    · norm_num [Nat.choose]
    · have h1 : 1 ≤ N := by omega
      have h2 : 2 ≤ N := by omega
      have h3 : 3 ≤ N := by omega
      simp only [Nat.zero_le, h1, h2, h3, ite_true, Nat.sub_zero]
      have h0 : Nat.choose (N + 3 - 1) (3 - 1) * Nat.choose 3 0 +
          Nat.choose (N - 2 + 3 - 1) (3 - 1) * Nat.choose 3 2 =
          Nat.choose (N - 1 + 3 - 1) (3 - 1) * Nat.choose 3 1 +
          Nat.choose (N - 3 + 3 - 1) (3 - 1) * Nat.choose 3 3 := by
        have c0 : Nat.choose 3 0 = 1 := by decide
        have c1 : Nat.choose 3 1 = 3 := by decide
        have c2 : Nat.choose 3 2 = 3 := by decide
        have c3 : Nat.choose 3 3 = 1 := by decide
        rw [c0, c1, c2, c3, show 3 - 1 = 2 by decide]
        have hm3 : N = (N - 3) + 3 := by omega
        set m := N - 3
        have hs0 : N + 3 - 1 = (m + 3) + 2 := by omega
        have hs1 : N - 1 + 3 - 1 = (m + 2) + 2 := by omega
        have hs2 : N - 2 + 3 - 1 = (m + 1) + 2 := by omega
        have hs3 : N - 3 + 3 - 1 = m + 2 := by omega
        rw [hs0, hs1, hs2, hs3]
        have hnat : ∀ k : ℕ, 2 * Nat.choose (k + 2) 2 = (k + 2) * (k + 1) := fun k => by
          rw [Nat.choose_two_right, show k + 2 - 1 = k + 1 by omega, mul_comm (k + 2) (k + 1)]
          exact Nat.mul_div_cancel' (Nat.even_mul_succ_self (k + 1)).two_dvd
        have eq1 := hnat (m + 3)
        have eq2 := hnat (m + 1)
        have eq3 := hnat (m + 2)
        have eq4 := hnat m
        have hdouble : 2 * (Nat.choose (m + 3 + 2) 2 + 3 * Nat.choose (m + 1 + 2) 2) =
            2 * (3 * Nat.choose (m + 2 + 2) 2 + Nat.choose (m + 2) 2) := by
          calc 2 * (Nat.choose (m + 3 + 2) 2 + 3 * Nat.choose (m + 1 + 2) 2)
              = 2 * Nat.choose (m + 3 + 2) 2 + 3 * (2 * Nat.choose (m + 1 + 2) 2) := by ring
            _ = (m + 3 + 2) * (m + 3 + 1) + 3 * ((m + 1 + 2) * (m + 1 + 1)) := by rw [eq1, eq2]
            _ = 3 * ((m + 2 + 2) * (m + 2 + 1)) + (m + 2) * (m + 1) := by ring
            _ = 3 * (2 * Nat.choose (m + 2 + 2) 2) + 2 * Nat.choose (m + 2) 2 := by rw [← eq3, ← eq4]
            _ = 2 * (3 * Nat.choose (m + 2 + 2) 2 + Nat.choose (m + 2) 2) := by ring
        omega
      have hc : ((Nat.choose (N + 3 - 1) (3 - 1) * Nat.choose 3 0 +
          Nat.choose (N - 2 + 3 - 1) (3 - 1) * Nat.choose 3 2 : ℕ) : R) =
          ((Nat.choose (N - 1 + 3 - 1) (3 - 1) * Nat.choose 3 1 +
          Nat.choose (N - 3 + 3 - 1) (3 - 1) * Nat.choose 3 3 : ℕ) : R) :=
        congrArg Nat.cast h0
      push_cast at hc ⊢
      linear_combination hc

/-- **Concrete `(2, 3)` Two-Strand Koszul Bicomplex Vanishing Theorem.**
For every interior bidegree `M ≥ 1, N ≥ 1`, the `(V, W) = (2, 3)` Koszul bicomplex torsion
exponent vanishes identically over every commutative ring `R`. -/
theorem two_strand_koszul_two_three_torsion_zero {M N : ℕ} (hM : 1 ≤ M) (hN : 1 ≤ N) :
    bicomplexTorsionExp 2 3 (koszulDim (R := R) 2 M) (koszulDim (R := R) 3 N) = 0 :=
  two_strand_koszul_torsion_zero (koszul_euler_two_eq_zero hM) (koszul_euler_three_eq_zero hN)

end ClassicalKoszulSpecializations

end QOU.BraidsAndKnots.TwoStrandKoszulTorsionZero
