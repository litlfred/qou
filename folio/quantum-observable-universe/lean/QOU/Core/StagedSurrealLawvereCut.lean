/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.LawvereCut
import QOU.Core.TarskiSignKashaev
import QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence
import Mathlib.Algebra.Polynomial.Laurent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Surreal Pole-Jet Realization (`LaurentPolynomial`), Staged Categorical `LawvereCut`s, and Kashaev Galois-Conjugate Positivity

This module formalizes over commutative rings, Laurent polynomials, and `ℚ` (`0 sorry`, standard
axioms only, zero `[Field]` / `field_simp` binders, zero `QOU/Transcendental/` or `Real.*` imports)
the three algebraic structures that survive when we **refuse to collapse QOU observables to `ℝ`**
via the forgetful `Coev` axiom:

1. **§1 Surreal / Conway-Leader Pole-Jet Realization (`LaurentPolynomial R`, `T = ω`, `T⁻¹ = ε`):**
   - Whereas `QOU.Archimedean.SurrealPrune` (`SurrealGradingPrune.lean`) proved that projecting to
     `ℝ` collapses every positive standard real to a single Archimedean class (`ord_ω = 0`), working
     in `LaurentPolynomial R` (`R[T; T⁻¹]` with Conway leader `T 1 = ω` and infinitesimal
     `T (-1) = ω⁻¹ = ε`) preserves **both** positive pole grades `ω^{+k}` and negative formal-jet
     grades `ω^{-k}`.
   - Substituting the surreal infinitesimal deformation `y = 1 - ω⁻¹ = 1 - T (-1)` (`1 - y = T (-1)`)
     into the 2–3 Pachner 5-term pentagon for any degree-`N` polynomial jet `P` (`1 ≤ N`, after
     clearing `x^N`) produces an exact `LaurentPolynomial R` supported in Conway grades `[-N, +N]`
     whose:
     * **top `ω^{+N}` pole leader** is `P.coeff N * (x ^ N - 1) * (1 - x) ^ N`, and
     * **bottom `ω^{-N}` (`ε^{+N}`) infinitesimal jet coefficient** is
       `(-1) ^ N * P.coeff N * (1 - x ^ N)`.
     Over `ℚ` at `x = 2`, both extreme grades `+N` and `-N` are strictly non-zero for every
     non-constant polynomial jet `P` (`2 * P.natDegree` Conway-grade span).

2. **§2 Resource-Graded Category `StagedCut` over `QOU.Core.LawvereCut` (`0 Coev`, `0 ℝ`):**
   - Defines `StagedCut`, lifting `QOU.Core.LawvereCut.Cut ℚ` to a resource-graded pro-cut tower
     carrying constructive lower/upper rational brackets `(lo N, hi N)`, width `width N = hi N - lo N`,
     surreal birthday `birthday N`, cyclotomic degree `algDegree N`, and logarithmic house proxy
     `stageHeight N`.
   - Proves constructive cross-stage soundness `∀ M N, S.lo M ≤ S.hi N` **without `Coev`**,
     proves the division-free **staged rational Liouville root-exclusion theorem**
     (`(q_N : ℚ)^d * (L * S.width N) < 1 → P_ℚ.eval r ≠ 0` on `[S.lo N, S.hi N]`), defines
     order-preserving linear-distortion morphisms `StagedCut.Hom` (`id`, `comp`, `Iso`), and proves
     `no_hom_w0_to_w2` / `not_iso_w0_w2`: no morphism in `StagedCut` maps a sublinear/`O(ln N)`
     `W_0` torus-knot cut into a linear-volume `W_2` hyperbolic-knot cut, whereas collapsing to a
     point via `Coev` erases the `(w_N, H_N)` grading (`coev_collapse_erases_w0_w2_grading`).

3. **§3 Exact Positivity & Integrality of All Galois Conjugates of Dickson–Kashaev `J_N(4_1)`:**
   - Proves over any ordered commutative ring (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
     zero `[Field]` binders) that whenever all Dickson traces satisfy `dicksonC c (j + 1) ≤ 2`
     (representing `2 cos(2π r j / N) ≤ 2`), `1 ≤ kashaevFigureEight c N` (and `1 < kashaevFigureEight c N`
     for `N ≥ 2, c < 2`).
   - Deduces the algebraic Jensen / Mahler-to-norm identity `∏ i ∈ s, max 1 (v i) = ∏ i ∈ s, v i`
     (bridging `MathlibExt/MahlerJensen.lean` to `h_Weil(J_N) = ln Norm(J_N) / (φ(N)/2)` because
     every Galois conjugate satisfies `σ_r(J_N) ≥ 1`), and certifies over arbitrary `[CommRing R]`
     the exact positive integer Galois norms at `N = 3` (`13`), `N = 4` (`27`), `N = 5` (`2096`),
     and `N = 7` (`1332731`).

-- Ref: [lawvere1973] Lawvere, Rend. Sem. Mat. Fis. Milano 43 (1973) 135-166
-- Ref: [conway1976] Conway, On Numbers and Games (1976)
-- Ref: [gonshor1986] Gonshor, An Introduction to the Theory of Surreal Numbers, CUP (1986)
-- Ref: [alling1987] Alling, Foundations of Analysis over Surreal Number Fields, North-Holland (1987)
-- Ref: [zagier2010] Zagier, Quantum Modular Forms, Clay Math. Proc. 11 (2010) 659-675
-- Ref: [bettin-drappeau2019] Bettin & Drappeau, Math. Ann. 382 (2022) 1631-1679, arXiv:1905.02045
-- Ref: [yao-knuth1975] Yao & Knuth, Proc. Natl. Acad. Sci. USA 72 (1975) 4720-4722
-- Ref: [aistleitner-borda2025] Aistleitner & Borda, J. Eur. Math. Soc. 27 (2025) 5043-5092
-- Ref: [mahler1932] Mahler, J. Reine Angew. Math. 166 (1932) 118-136
-- Ref: [bugeaud2004] Bugeaud, Approximation by Algebraic Numbers, CUP (2004)
-/

set_option autoImplicit false

namespace QOU.Core
namespace StagedSurrealLawvereCut

open scoped BigOperators
open LaurentPolynomial
open QOU.Core.LawvereCut
open QOU.Core.TarskiSignKashaev
open QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence

/-! ## §1 Surreal / Conway-Leader Pole-Jet Realization (`LaurentPolynomial R`) -/

section SurrealPoleJetLaurent

variable {R : Type*} [CommRing R]

/-- Extract the coefficient of `T^m` (`ω^m`, Conway grade `m : ℤ`) from `f : LaurentPolynomial R`. -/
def laurentCoeff (f : LaurentPolynomial R) (m : ℤ) : R := f.coeff m

@[simp] theorem laurentCoeff_zero (m : ℤ) : laurentCoeff (0 : LaurentPolynomial R) m = 0 := rfl

@[simp] theorem laurentCoeff_add (f g : LaurentPolynomial R) (m : ℤ) :
    laurentCoeff (f + g) m = laurentCoeff f m + laurentCoeff g m := rfl

@[simp] theorem laurentCoeff_sub (f g : LaurentPolynomial R) (m : ℤ) :
    laurentCoeff (f - g) m = laurentCoeff f m - laurentCoeff g m := rfl

@[simp] theorem laurentCoeff_neg (f : LaurentPolynomial R) (m : ℤ) :
    laurentCoeff (-f) m = -laurentCoeff f m := rfl

theorem laurentCoeff_sum {ι : Type*} (s : Finset ι) (f : ι → LaurentPolynomial R) (m : ℤ) :
    laurentCoeff (∑ i ∈ s, f i) m = ∑ i ∈ s, laurentCoeff (f i) m := by
  induction s using Finset.cons_induction with
  | empty => rfl
  | cons a s ha ih => simp [Finset.sum_cons, ih]

theorem laurentCoeff_C_mul_T (r : R) (d m : ℤ) :
    laurentCoeff (C r * T d) m = if d = m then r else 0 := by
  rw [← single_eq_C_mul_T]
  change (Finsupp.single d r) m = if d = m then r else 0
  exact Finsupp.single_apply

theorem laurentCoeff_T (d m : ℤ) :
    laurentCoeff (T d : LaurentPolynomial R) m = if d = m then 1 else 0 := by
  have h := laurentCoeff_C_mul_T (1 : R) d m
  rwa [map_one, one_mul] at h

theorem laurentCoeff_C (r : R) (m : ℤ) :
    laurentCoeff (C r) m = if 0 = m then r else 0 := by
  have h := laurentCoeff_C_mul_T r 0 m
  rwa [T_zero, mul_one] at h

theorem laurentCoeff_C_mul (r : R) (f : LaurentPolynomial R) (m : ℤ) :
    laurentCoeff (C r * f) m = r * laurentCoeff f m := by
  classical
  induction f using LaurentPolynomial.induction_on' with
  | add g h ihg ihh =>
    rw [mul_add, laurentCoeff_add, laurentCoeff_add, ihg, ihh, mul_add]
  | C_mul_T d s =>
    rw [← mul_assoc, ← C.map_mul, laurentCoeff_C_mul_T, laurentCoeff_C_mul_T]
    split_ifs <;> ring

theorem laurentCoeff_mul_T (f : LaurentPolynomial R) (d m : ℤ) :
    laurentCoeff (f * T d) m = laurentCoeff f (m - d) := by
  classical
  induction f using LaurentPolynomial.induction_on' with
  | add g h ihg ihh =>
    rw [add_mul, laurentCoeff_add, laurentCoeff_add, ihg, ihh]
  | C_mul_T k s =>
    rw [mul_assoc, ← T_add, laurentCoeff_C_mul_T, laurentCoeff_C_mul_T]
    split_ifs with h1 h2 h2
    · rfl
    · omega
    · omega
    · rfl

/-- Support of `(1 - T (-1))^k` (`(1 - ω⁻¹)^k`) lies strictly in formal-jet grades `[-k, 0]`. -/
theorem laurentCoeff_one_sub_T_neg_one_pow_eq_zero (k : ℕ) (m : ℤ)
    (hm : m < -(k : ℤ) ∨ 0 < m) :
    laurentCoeff ((1 - T (-1) : LaurentPolynomial R) ^ k) m = 0 := by
  induction k generalizing m with
  | zero =>
    rw [pow_zero]
    change laurentCoeff (C (1 : R)) m = 0
    rw [laurentCoeff_C]
    split_ifs with h0
    · omega
    · rfl
  | succ k ih =>
    have hexp : ((1 - T (-1) : LaurentPolynomial R) ^ (k + 1)) =
        (1 - T (-1)) ^ k - (1 - T (-1)) ^ k * T (-1) := by
      rw [pow_succ, mul_sub, mul_one]
    rw [hexp, laurentCoeff_sub, laurentCoeff_mul_T]
    have hm1 : m < -(k : ℤ) ∨ 0 < m := by omega
    have hm2 : m - (-1) < -(k : ℤ) ∨ 0 < m - (-1) := by omega
    rw [ih m hm1, ih (m - (-1)) hm2, sub_zero]

/-- Bottom surreal-jet coefficient at grade `-k` (`ω^{-k} = ε^k`) of `(1 - T (-1))^k` is `(-1)^k`. -/
theorem laurentCoeff_one_sub_T_neg_one_pow_bottom (k : ℕ) :
    laurentCoeff ((1 - T (-1) : LaurentPolynomial R) ^ k) (-(k : ℤ)) = (-1) ^ k := by
  induction k with
  | zero =>
    simp only [Nat.cast_zero, neg_zero, pow_zero]
    change laurentCoeff (C (1 : R)) 0 = 1
    rw [laurentCoeff_C, if_pos rfl]
  | succ k ih =>
    have hexp : ((1 - T (-1) : LaurentPolynomial R) ^ (k + 1)) =
        (1 - T (-1)) ^ k - (1 - T (-1)) ^ k * T (-1) := by
      rw [pow_succ, mul_sub, mul_one]
    rw [hexp, laurentCoeff_sub, laurentCoeff_mul_T]
    have h1 : laurentCoeff ((1 - T (-1) : LaurentPolynomial R) ^ k) (-((k + 1 : ℕ) : ℤ)) = 0 :=
      laurentCoeff_one_sub_T_neg_one_pow_eq_zero k (-((k + 1 : ℕ) : ℤ)) (by omega)
    have hidx : (-((k + 1 : ℕ) : ℤ)) - (-1) = -(k : ℤ) := by omega
    rw [h1, hidx, ih, pow_succ]
    ring

/-- Support of `(T 1 - 1)^k` (`(ω - 1)^k`) lies strictly in Conway pole grades `[0, k]`. -/
theorem laurentCoeff_T_one_sub_one_pow_eq_zero (k : ℕ) (m : ℤ)
    (hm : m < 0 ∨ (k : ℤ) < m) :
    laurentCoeff ((T 1 - 1 : LaurentPolynomial R) ^ k) m = 0 := by
  induction k generalizing m with
  | zero =>
    rw [pow_zero]
    change laurentCoeff (C (1 : R)) m = 0
    rw [laurentCoeff_C]
    split_ifs with h0
    · omega
    · rfl
  | succ k ih =>
    have hexp : ((T 1 - 1 : LaurentPolynomial R) ^ (k + 1)) =
        (T 1 - 1) ^ k * T 1 - (T 1 - 1) ^ k := by
      rw [pow_succ, mul_sub, mul_one]
    rw [hexp, laurentCoeff_sub, laurentCoeff_mul_T]
    have hm1 : m - 1 < 0 ∨ (k : ℤ) < m - 1 := by omega
    have hm2 : m < 0 ∨ (k : ℤ) < m := by omega
    rw [ih (m - 1) hm1, ih m hm2, sub_zero]

/-- Top Conway pole coefficient at grade `+k` (`ω^{+k}`) of `(T 1 - 1)^k` is `1`. -/
theorem laurentCoeff_T_one_sub_one_pow_top (k : ℕ) :
    laurentCoeff ((T 1 - 1 : LaurentPolynomial R) ^ k) (k : ℤ) = 1 := by
  induction k with
  | zero =>
    simp only [Nat.cast_zero, pow_zero]
    change laurentCoeff (C (1 : R)) 0 = 1
    rw [laurentCoeff_C, if_pos rfl]
  | succ k ih =>
    have hexp : ((T 1 - 1 : LaurentPolynomial R) ^ (k + 1)) =
        (T 1 - 1) ^ k * T 1 - (T 1 - 1) ^ k := by
      rw [pow_succ, mul_sub, mul_one]
    rw [hexp, laurentCoeff_sub, laurentCoeff_mul_T]
    have hidx : ((k + 1 : ℕ) : ℤ) - 1 = (k : ℤ) := by omega
    have h2 : laurentCoeff ((T 1 - 1 : LaurentPolynomial R) ^ k) ((k + 1 : ℕ) : ℤ) = 0 :=
      laurentCoeff_T_one_sub_one_pow_eq_zero k ((k + 1 : ℕ) : ℤ) (by omega)
    rw [hidx, ih, h2, sub_zero]

/-- **Surreal Pole-Jet 2–3 Pachner Pentagon in `LaurentPolynomial R` (`T = ω`, `T⁻¹ = ε`):**
Evaluating Suslin's 5-term Pachner pentagon on a degree-`N` polynomial jet `P` at the surreal
infinitesimal shift `y = 1 - ω⁻¹ = 1 - T (-1)` (`1 / (1 - y) = T 1 = ω`) after clearing `x^N`:
- `x^N P(x)` sits at grade `0`;
- `-x^N P(1 - ω⁻¹) + x^N P((1 - ω⁻¹)/x)` expands in negative formal-jet grades `ω^{-k}`;
- `-x^N P((1 - x⁻¹)/(1 - y⁻¹)) + x^N P((1 - x)/(1 - y))` expands in positive pole grades `ω^{+k}`. -/
noncomputable def pachnerLaurentPentagon (P : Polynomial R) (N : ℕ) (x : R) :
    LaurentPolynomial R :=
  ∑ k ∈ Finset.range (N + 1), C (P.coeff k) *
    (C (x ^ (N + k))
      - C (x ^ N) * (1 - T (-1)) ^ k
      + C (x ^ (N - k)) * (1 - T (-1)) ^ k
      - C (x ^ (N - k) * (1 - x) ^ k) * (T 1 - 1) ^ k
      + C (x ^ N * (1 - x) ^ k) * T (k : ℤ))

/-- Exact equivalence with `clearedPachnerPentagon` evaluated at `y = 1 - T (-1)` in
`LaurentPolynomial R`: multiplying `clearedPachnerPentagon` by `T N = (1 - y)^{-N}` recovers
`pachnerLaurentPentagon` term-for-term. -/
theorem pachnerLaurentPentagon_eq_T_mul_cleared (P : Polynomial R) (N : ℕ) (x : R) :
    pachnerLaurentPentagon P N x =
      T (N : ℤ) * clearedPachnerPentagon (P.map C) N (C x) (1 - T (-1)) := by
  unfold pachnerLaurentPentagon clearedPachnerPentagon
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk_le : k ≤ N := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  have h1y : (1 : LaurentPolynomial R) - (1 - T (-1)) = T (-1) := sub_sub_cancel 1 (T (-1))
  have hTN : T (N : ℤ) * (T (-1) : LaurentPolynomial R) ^ N = 1 := by
    rw [T_pow, ← T_add]
    have hz : (N : ℤ) + (N : ℤ) * (-1) = 0 := by ring
    rw [hz, T_zero]
  have hTNk : T (N : ℤ) * (T (-1) : LaurentPolynomial R) ^ (N - k) = T (k : ℤ) := by
    rw [T_pow, ← T_add]
    congr 1
    omega
  have hyT : ((1 - T (-1) : LaurentPolynomial R) ^ k) * T (k : ℤ) = (T 1 - 1) ^ k := by
    have hTk : (T (k : ℤ) : LaurentPolynomial R) = (T 1) ^ k := by
      rw [T_pow, mul_one]
    have hbase : ((1 - T (-1) : LaurentPolynomial R) * T 1) = T 1 - 1 := by
      rw [sub_mul, one_mul, ← T_add]
      have hz : (-1 : ℤ) + 1 = 0 := by omega
      rw [hz, T_zero]
    rw [hTk, ← mul_pow, hbase]
  rw [Polynomial.coeff_map, h1y]
  simp only [← map_pow]
  calc
    C (P.coeff k) *
        (C (x ^ (N + k)) - C (x ^ N) * (1 - T (-1)) ^ k + C (x ^ (N - k)) * (1 - T (-1)) ^ k
          - C (x ^ (N - k) * (1 - x) ^ k) * (T 1 - 1) ^ k
          + C (x ^ N * (1 - x) ^ k) * T (k : ℤ))
      = C (P.coeff k) *
        (C (x ^ (N + k)) * (T (N : ℤ) * T (-1) ^ N)
          - C (x ^ N) * (T (N : ℤ) * T (-1) ^ N) * (1 - T (-1)) ^ k
          + C (x ^ (N - k)) * (T (N : ℤ) * T (-1) ^ N) * (1 - T (-1)) ^ k
          - C (x ^ (N - k) * (1 - x) ^ k) * ((1 - T (-1)) ^ k * (T (N : ℤ) * T (-1) ^ (N - k)))
          + C (x ^ N * (1 - x) ^ k) * (T (N : ℤ) * T (-1) ^ (N - k))) := by
        rw [hTN, hTNk, hyT]
        ring
    _ = T (N : ℤ) * (C (P.coeff k) *
        (C (x ^ N) * T (-1) ^ N * C (x ^ k)
          - C (x ^ N) * T (-1) ^ N * (1 - T (-1)) ^ k
          + C (x ^ (N - k)) * T (-1) ^ N * (1 - T (-1)) ^ k
          - C (x ^ (N - k)) * T (-1) ^ (N - k) * (1 - T (-1)) ^ k * (1 - C x) ^ k
          + C (x ^ N) * T (-1) ^ (N - k) * (1 - C x) ^ k)) := by
        simp only [pow_add, map_mul, map_pow, map_sub, map_one]
        ring

/-- Every Conway grade outside `[-N, +N]` vanishes in `pachnerLaurentPentagon P N x`. -/
theorem pachnerLaurentPentagon_support_subset (P : Polynomial R) (N : ℕ) (x : R) (m : ℤ)
    (hm : m < -(N : ℤ) ∨ (N : ℤ) < m) :
    laurentCoeff (pachnerLaurentPentagon P N x) m = 0 := by
  unfold pachnerLaurentPentagon
  rw [laurentCoeff_sum]
  refine Finset.sum_eq_zero fun k hk => ?_
  have hk_le : k ≤ N := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [laurentCoeff_C_mul]
  simp only [laurentCoeff_add, laurentCoeff_sub, laurentCoeff_C_mul, laurentCoeff_C, laurentCoeff_T]
  have h0m : (0 : ℤ) ≠ m := by omega
  have hkm : (k : ℤ) ≠ m := by omega
  have hneg : laurentCoeff ((1 - T (-1) : LaurentPolynomial R) ^ k) m = 0 :=
    laurentCoeff_one_sub_T_neg_one_pow_eq_zero k m (by omega)
  have hpos : laurentCoeff ((T 1 - 1 : LaurentPolynomial R) ^ k) m = 0 :=
    laurentCoeff_T_one_sub_one_pow_eq_zero k m (by omega)
  rw [if_neg h0m, if_neg hkm, hneg, hpos]
  ring

/-- **Top Conway Pole Leader (`ω^{+N}`):**
For `1 ≤ N`, the grade-`+N` coefficient of `pachnerLaurentPentagon P N x` isolates the top
polynomial jet coefficient `P.coeff N * (x ^ N - 1) * (1 - x) ^ N`. -/
theorem pachnerLaurentPentagon_top_pole_leader (P : Polynomial R) {N : ℕ} (hN : 1 ≤ N) (x : R) :
    laurentCoeff (pachnerLaurentPentagon P N x) (N : ℤ) =
      P.coeff N * (x ^ N - 1) * (1 - x) ^ N := by
  unfold pachnerLaurentPentagon
  rw [laurentCoeff_sum, Finset.sum_range_succ]
  have hlow : ∑ k ∈ Finset.range N, laurentCoeff (C (P.coeff k) *
      (C (x ^ (N + k))
        - C (x ^ N) * (1 - T (-1)) ^ k
        + C (x ^ (N - k)) * (1 - T (-1)) ^ k
        - C (x ^ (N - k) * (1 - x) ^ k) * (T 1 - 1) ^ k
        + C (x ^ N * (1 - x) ^ k) * T (k : ℤ))) (N : ℤ) = 0 := by
    refine Finset.sum_eq_zero fun k hk => ?_
    have hk_lt : k < N := Finset.mem_range.mp hk
    rw [laurentCoeff_C_mul]
    simp only [laurentCoeff_add, laurentCoeff_sub, laurentCoeff_C_mul, laurentCoeff_C, laurentCoeff_T]
    have h0N : (0 : ℤ) ≠ (N : ℤ) := by omega
    have hkN : (k : ℤ) ≠ (N : ℤ) := by omega
    have hneg : laurentCoeff ((1 - T (-1) : LaurentPolynomial R) ^ k) (N : ℤ) = 0 :=
      laurentCoeff_one_sub_T_neg_one_pow_eq_zero k (N : ℤ) (by omega)
    have hpos : laurentCoeff ((T 1 - 1 : LaurentPolynomial R) ^ k) (N : ℤ) = 0 :=
      laurentCoeff_T_one_sub_one_pow_eq_zero k (N : ℤ) (by omega)
    rw [if_neg h0N, if_neg hkN, hneg, hpos]
    ring
  rw [hlow, zero_add, laurentCoeff_C_mul]
  simp only [laurentCoeff_add, laurentCoeff_sub, laurentCoeff_C_mul, laurentCoeff_C, laurentCoeff_T]
  have h0N : (0 : ℤ) ≠ (N : ℤ) := by omega
  have hnegN : laurentCoeff ((1 - T (-1) : LaurentPolynomial R) ^ N) (N : ℤ) = 0 :=
    laurentCoeff_one_sub_T_neg_one_pow_eq_zero N (N : ℤ) (by omega)
  simp only [if_neg h0N, ite_true, hnegN, laurentCoeff_T_one_sub_one_pow_top N, Nat.sub_self, pow_zero]
  ring

/-- **Bottom Surreal Infinitesimal Jet Leader (`ω^{-N} = ε^{+N}`):**
For `1 ≤ N`, the grade-`(-N)` coefficient of `pachnerLaurentPentagon P N x` simultaneously isolates
`(-1)^N * P.coeff N * (1 - x ^ N)`. -/
theorem pachnerLaurentPentagon_bottom_jet_leader (P : Polynomial R) {N : ℕ} (hN : 1 ≤ N) (x : R) :
    laurentCoeff (pachnerLaurentPentagon P N x) (-(N : ℤ)) =
      (-1) ^ N * P.coeff N * (1 - x ^ N) := by
  unfold pachnerLaurentPentagon
  rw [laurentCoeff_sum, Finset.sum_range_succ]
  have hlow : ∑ k ∈ Finset.range N, laurentCoeff (C (P.coeff k) *
      (C (x ^ (N + k))
        - C (x ^ N) * (1 - T (-1)) ^ k
        + C (x ^ (N - k)) * (1 - T (-1)) ^ k
        - C (x ^ (N - k) * (1 - x) ^ k) * (T 1 - 1) ^ k
        + C (x ^ N * (1 - x) ^ k) * T (k : ℤ))) (-(N : ℤ)) = 0 := by
    refine Finset.sum_eq_zero fun k hk => ?_
    have hk_lt : k < N := Finset.mem_range.mp hk
    rw [laurentCoeff_C_mul]
    simp only [laurentCoeff_add, laurentCoeff_sub, laurentCoeff_C_mul, laurentCoeff_C, laurentCoeff_T]
    have h0N : (0 : ℤ) ≠ -(N : ℤ) := by omega
    have hkN : (k : ℤ) ≠ -(N : ℤ) := by omega
    have hneg : laurentCoeff ((1 - T (-1) : LaurentPolynomial R) ^ k) (-(N : ℤ)) = 0 :=
      laurentCoeff_one_sub_T_neg_one_pow_eq_zero k (-(N : ℤ)) (by omega)
    have hpos : laurentCoeff ((T 1 - 1 : LaurentPolynomial R) ^ k) (-(N : ℤ)) = 0 :=
      laurentCoeff_T_one_sub_one_pow_eq_zero k (-(N : ℤ)) (by omega)
    rw [if_neg h0N, if_neg hkN, hneg, hpos]
    ring
  rw [hlow, zero_add, laurentCoeff_C_mul]
  simp only [laurentCoeff_add, laurentCoeff_sub, laurentCoeff_C_mul, laurentCoeff_C, laurentCoeff_T]
  have h0N : (0 : ℤ) ≠ -(N : ℤ) := by omega
  have hNN : (N : ℤ) ≠ -(N : ℤ) := by omega
  have hposN : laurentCoeff ((T 1 - 1 : LaurentPolynomial R) ^ N) (-(N : ℤ)) = 0 :=
    laurentCoeff_T_one_sub_one_pow_eq_zero N (-(N : ℤ)) (by omega)
  rw [if_neg h0N, if_neg hNN, hposN, laurentCoeff_one_sub_T_neg_one_pow_bottom N, Nat.sub_self, pow_zero]
  ring

/-- **Dual Pole-and-Jet Non-Vanishing Theorem (`ℚ[ω, ω⁻¹]`):**
For every non-constant polynomial `P : Polynomial ℚ` (`1 ≤ P.natDegree`), evaluating the surreal
Pachner pentagon at `x = 2` produces **both** a non-zero Conway pole leader at `+P.natDegree`
and a non-zero infinitesimal jet leader at `-P.natDegree`. -/
theorem pachnerLaurentPentagon_pole_and_jet_nonvanishing (P : Polynomial ℚ)
    (hdeg : 1 ≤ P.natDegree) :
    laurentCoeff (pachnerLaurentPentagon P P.natDegree 2) (P.natDegree : ℤ) ≠ 0 ∧
      laurentCoeff (pachnerLaurentPentagon P P.natDegree 2) (-(P.natDegree : ℤ)) ≠ 0 := by
  have hP0 : P ≠ 0 := by
    intro h0
    rw [h0, Polynomial.natDegree_zero] at hdeg
    omega
  have hlead : P.coeff P.natDegree ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hP0
  have hgt : (1 : ℚ) < (2 : ℚ) ^ P.natDegree := one_lt_pow₀ (by norm_num) (by omega)
  refine ⟨?_, ?_⟩
  · rw [pachnerLaurentPentagon_top_pole_leader P hdeg 2]
    have hpow2 : (2 : ℚ) ^ P.natDegree - 1 ≠ 0 := by linarith
    have hm1 : (1 - (2 : ℚ)) ^ P.natDegree ≠ 0 := pow_ne_zero _ (by norm_num)
    exact mul_ne_zero (mul_ne_zero hlead hpow2) hm1
  · rw [pachnerLaurentPentagon_bottom_jet_leader P hdeg 2]
    have hsgn : (-1 : ℚ) ^ P.natDegree ≠ 0 := pow_ne_zero _ (by norm_num)
    have h1pow : (1 : ℚ) - (2 : ℚ) ^ P.natDegree ≠ 0 := by linarith
    exact mul_ne_zero (mul_ne_zero hsgn hlead) h1pow

end SurrealPoleJetLaurent

/-! ## §2 Resource-Graded Category `StagedCut` over `QOU.Core.LawvereCut` (`0 Coev`, `0 ℝ`) -/

section StagedLawvereCuts

/-- **Resource-Graded Staged Lawvere Cut (`StagedCut`):**
A constructive pro-cut tower over `ℚ` extending `QOU.Core.LawvereCut.Cut ℚ` with stagewise
rational brackets `(lo N, hi N)` (`lo` non-decreasing, `hi` non-increasing) and explicit stage
resource invariants `(birthday, algDegree, stageHeight)` without invoking `Coev` or `ℝ`. -/
structure StagedCut where
  /-- Stagewise Lawvere cut `c_N : Cut ℚ`. -/
  cut : ℕ → Cut ℚ
  /-- Constructive accepted lower probe `a_N ∈ lower_N`. -/
  lo : ℕ → ℚ
  /-- Constructive accepted upper probe `b_N ∈ upper_N`. -/
  hi : ℕ → ℚ
  lo_mem : ∀ N, (cut N).lower (lo N)
  hi_mem : ∀ N, (cut N).upper (hi N)
  /-- Nested refinement of lower brackets across stages. -/
  lo_mono : Monotone lo
  /-- Nested refinement of upper brackets across stages. -/
  hi_anti : Antitone hi
  /-- Surreal birthday / Gonshor sign-depth budget `b_N`. -/
  birthday : ℕ → ℕ
  /-- Cyclotomic / algebraic field degree `d_N` (e.g. `φ(N)/2` for `J_N(4_1)`). -/
  algDegree : ℕ → ℕ
  /-- Stage logarithmic complexity / house proxy `H_N` (e.g. `⌊ln |J_N|⌋` or bit-height). -/
  stageHeight : ℕ → ℕ

namespace StagedCut

/-- Constructive interval width `w_N = hi N - lo N` at stage `N`. -/
def width (S : StagedCut) (N : ℕ) : ℚ := S.hi N - S.lo N

/-- Pointwise soundness `lo N ≤ hi N` from Lawvere `ev` alone (no `Coev`). -/
theorem lo_le_hi (S : StagedCut) (N : ℕ) : S.lo N ≤ S.hi N :=
  (S.cut N).ev (S.lo N) (S.hi N) (S.lo_mem N) (S.hi_mem N)

/-- Non-negativity of stage width `0 ≤ w_N` without `Coev`. -/
theorem width_nonneg (S : StagedCut) (N : ℕ) : 0 ≤ S.width N :=
  sub_nonneg.mpr (S.lo_le_hi N)

/-- Stage `N` has constructive Lawvere resolution `WithinResolution (S.width N)`. -/
theorem withinResolution_width (S : StagedCut) (N : ℕ) :
    (S.cut N).WithinResolution (S.width N) :=
  ⟨S.lo N, S.hi N, S.lo_mem N, S.hi_mem N, le_rfl⟩

/-- Stage widths decrease monotonically with `N`. -/
theorem width_anti (S : StagedCut) : Antitone S.width := by
  intro M N hMN
  unfold width
  have hlo : S.lo M ≤ S.lo N := S.lo_mono hMN
  have hhi : S.hi N ≤ S.hi M := S.hi_anti hMN
  linarith

/-- **Constructive Cross-Stage Soundness (`cross_stage_ev`, `0 Coev`):**
Every accepted lower bracket at stage `M` lies at or below every accepted upper bracket at stage `N`. -/
theorem cross_stage_ev (S : StagedCut) (M N : ℕ) : S.lo M ≤ S.hi N := by
  have hlo : S.lo M ≤ S.lo (max M N) := S.lo_mono (le_max_left M N)
  have hmid : S.lo (max M N) ≤ S.hi (max M N) := S.lo_le_hi (max M N)
  have hhi : S.hi (max M N) ≤ S.hi N := S.hi_anti (le_max_right M N)
  exact le_trans hlo (le_trans hmid hhi)

/-- Whether a candidate `x : ℚ` lies inside every stage bracket of `S`. -/
def InAllStages (S : StagedCut) (x : ℚ) : Prop :=
  ∀ N : ℕ, S.lo N ≤ x ∧ x ≤ S.hi N

/-- **Purely Rational Staged Liouville Width Lower Bound (`0 ℝ`, `0 [Field]`):**
If `P : Polynomial ℤ` has degree `≤ d`, stage `N` has rational lower endpoint `S.lo N = p_N / q_N`
(`0 < q_N`) where `P_ℚ.eval (S.lo N) ≠ 0`, and `L ≥ 0` is a Lipschitz bound for `P_ℚ` on
`[S.lo N, S.hi N]`, then any rational root `r` of `P` lying in stage `N` forces the explicit
rational width lower bound `1 ≤ (q_N : ℚ)^d * (L * S.width N)`. -/
theorem staged_liouville_width_lower_bound (S : StagedCut) (P : Polynomial ℤ) {d N : ℕ}
    (hdeg : P.natDegree ≤ d) {p_N q_N : ℤ} (hq : 0 < q_N)
    (hlo_eq : S.lo N = (p_N : ℚ) / (q_N : ℚ))
    (hP_lo : (P.map (algebraMap ℤ ℚ)).eval (S.lo N) ≠ 0)
    {L : ℚ} (hL_lip : ∀ x : ℚ, S.lo N ≤ x → x ≤ S.hi N →
      |(P.map (algebraMap ℤ ℚ)).eval x - (P.map (algebraMap ℤ ℚ)).eval (S.lo N)| ≤ L * (x - S.lo N))
    (hL_nonneg : 0 ≤ L)
    {r : ℚ} (hr_lo : S.lo N ≤ r) (hr_hi : r ≤ S.hi N)
    (hr_root : (P.map (algebraMap ℤ ℚ)).eval r = 0) :
    (1 : ℚ) ≤ (q_N : ℚ) ^ d * (L * S.width N) := by
  have hP_pq : Polynomial.eval ((p_N : ℚ) / (q_N : ℚ)) (P.map (Int.castRingHom ℚ)) ≠ 0 := by
    change (P.map (algebraMap ℤ ℚ)).eval ((p_N : ℚ) / (q_N : ℚ)) ≠ 0
    rwa [← hlo_eq]
  have hliouv : 1 / (q_N : ℚ) ^ d ≤
      |(P.map (algebraMap ℤ ℚ)).eval ((p_N : ℚ) / (q_N : ℚ))| :=
    liouville_eval_rat_lower_bound P hdeg p_N hq hP_pq
  rw [← hlo_eq] at hliouv
  have hlip := hL_lip r hr_lo hr_hi
  rw [hr_root, zero_sub, abs_neg] at hlip
  have hwidth_le : r - S.lo N ≤ S.width N := by
    unfold width
    linarith
  have hLw : L * (r - S.lo N) ≤ L * S.width N :=
    mul_le_mul_of_nonneg_left hwidth_le hL_nonneg
  have habs_le : |(P.map (algebraMap ℤ ℚ)).eval (S.lo N)| ≤ L * S.width N :=
    le_trans hlip hLw
  have hq_pos : (0 : ℚ) < (q_N : ℚ) ^ d := by
    have hq_rat : (0 : ℚ) < (q_N : ℚ) := by exact_mod_cast hq
    exact pow_pos hq_rat d
  have hdiv_le : (1 : ℚ) / (q_N : ℚ) ^ d ≤ L * S.width N :=
    le_trans hliouv habs_le
  have hmul := mul_le_mul_of_nonneg_left hdiv_le (le_of_lt hq_pos)
  have hcancel : (q_N : ℚ) ^ d * ((1 : ℚ) / (q_N : ℚ) ^ d) = 1 :=
    mul_one_div_cancel (ne_of_gt hq_pos)
  rwa [hcancel] at hmul

/-- **Constructive Staged Liouville Root-Exclusion Theorem (`staged_liouville_rat_exclusion`):**
Whenever `P_ℚ.eval (S.lo N) ≠ 0` and `(q_N : ℚ)^d * (L * S.width N) < 1`, **no** rational root
`r` of `P` can belong to stage `N` (nor a fortiori to `S.InAllStages`). -/
theorem staged_liouville_rat_exclusion (S : StagedCut) (P : Polynomial ℤ) {d N : ℕ}
    (hdeg : P.natDegree ≤ d) {p_N q_N : ℤ} (hq : 0 < q_N)
    (hlo_eq : S.lo N = (p_N : ℚ) / (q_N : ℚ))
    (hP_lo : (P.map (algebraMap ℤ ℚ)).eval (S.lo N) ≠ 0)
    {L : ℚ} (hL_lip : ∀ x : ℚ, S.lo N ≤ x → x ≤ S.hi N →
      |(P.map (algebraMap ℤ ℚ)).eval x - (P.map (algebraMap ℤ ℚ)).eval (S.lo N)| ≤ L * (x - S.lo N))
    (hL_nonneg : 0 ≤ L)
    (hsmall : (q_N : ℚ) ^ d * (L * S.width N) < 1)
    {r : ℚ} (hr_lo : S.lo N ≤ r) (hr_hi : r ≤ S.hi N) :
    (P.map (algebraMap ℤ ℚ)).eval r ≠ 0 := by
  intro hr_root
  have hge := S.staged_liouville_width_lower_bound P hdeg hq hlo_eq hP_lo hL_lip hL_nonneg hr_lo hr_hi hr_root
  linarith

/-- **Order-Preserving Linear-Distortion Morphism in the Resource-Graded Category `StagedCut`:**
A morphism `f : Hom S T` reindexes stages monotonically with linear stage distortion
`reindex N ≤ distortC * N + distortD`, dominates `T`'s stage house/complexity up to affine scaling,
and refines Lawvere interval widths up to a non-negative rational factor `widthScale`. -/
structure Hom (S T : StagedCut) where
  reindex : ℕ → ℕ
  reindex_mono : Monotone reindex
  distortC : ℕ
  distortD : ℕ
  reindex_le : ∀ N, reindex N ≤ distortC * N + distortD
  scaleK : ℕ
  offsetB : ℕ
  height_dom : ∀ N, T.stageHeight N ≤ scaleK * S.stageHeight (reindex N) + offsetB
  widthScale : ℚ
  widthScale_nonneg : 0 ≤ widthScale
  width_dom : ∀ N, T.width N ≤ widthScale * S.width (reindex N)

/-- Identity morphism on `S : StagedCut`. -/
def Hom.id (S : StagedCut) : Hom S S where
  reindex N := N
  reindex_mono _ _ h := h
  distortC := 1
  distortD := 0
  reindex_le N := by omega
  scaleK := 1
  offsetB := 0
  height_dom N := by omega
  widthScale := 1
  widthScale_nonneg := by norm_num
  width_dom N := by simp

/-- Composition of resource-graded `StagedCut` morphisms (pro-category stage pullback). -/
def Hom.comp {S T U : StagedCut} (g : Hom T U) (f : Hom S T) : Hom S U where
  reindex N := f.reindex (g.reindex N)
  reindex_mono := f.reindex_mono.comp g.reindex_mono
  distortC := f.distortC * g.distortC
  distortD := f.distortC * g.distortD + f.distortD
  reindex_le N := by
    calc f.reindex (g.reindex N)
        ≤ f.distortC * g.reindex N + f.distortD := f.reindex_le (g.reindex N)
      _ ≤ f.distortC * (g.distortC * N + g.distortD) + f.distortD :=
          Nat.add_le_add_right (Nat.mul_le_mul_left f.distortC (g.reindex_le N)) f.distortD
      _ = f.distortC * g.distortC * N + (f.distortC * g.distortD + f.distortD) := by ring
  scaleK := g.scaleK * f.scaleK
  offsetB := g.scaleK * f.offsetB + g.offsetB
  height_dom N := by
    calc U.stageHeight N
        ≤ g.scaleK * T.stageHeight (g.reindex N) + g.offsetB := g.height_dom N
      _ ≤ g.scaleK * (f.scaleK * S.stageHeight (f.reindex (g.reindex N)) + f.offsetB) + g.offsetB :=
          Nat.add_le_add_right (Nat.mul_le_mul_left g.scaleK (f.height_dom (g.reindex N))) g.offsetB
      _ = g.scaleK * f.scaleK * S.stageHeight (f.reindex (g.reindex N)) +
            (g.scaleK * f.offsetB + g.offsetB) := by ring
  widthScale := g.widthScale * f.widthScale
  widthScale_nonneg := mul_nonneg g.widthScale_nonneg f.widthScale_nonneg
  width_dom N := by
    have hg := g.width_dom N
    have hf := mul_le_mul_of_nonneg_left (f.width_dom (g.reindex N)) g.widthScale_nonneg
    linarith

/-- Isomorphism in the resource-graded category `StagedCut`. -/
structure Iso (S T : StagedCut) where
  hom : Hom S T
  inv : Hom T S

/-- **`W_0` Torus-Knot Complexity Class (`IsW0TorusClass`):**
Sublinear stage logarithmic house (`stageHeight m / m → 0` constructively, covering `O(1)` and
`O(ln m)` logarithmic house of torus knots such as `3_1`). -/
def IsW0TorusClass (S : StagedCut) : Prop :=
  ∀ M : ℕ, ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m → M * (S.stageHeight m + 1) ≤ m

/-- **`W_2` Hyperbolic-Knot Complexity Class (`IsW2HyperbolicClass`):**
Positive-simplicial-volume linear stage logarithmic house (`N ≤ c * (stageHeight N + 1)` for
`N ≥ N₀`, covering `ln J_N(4_1) ~ (Vol(4_1)/(2π)) N`). -/
def IsW2HyperbolicClass (T : StagedCut) : Prop :=
  ∃ c N₀ : ℕ, 1 ≤ c ∧ ∀ N : ℕ, N₀ ≤ N → N ≤ c * (T.stageHeight N + 1)

/-- **Constructive `W_0` vs `W_2` Obstruction Theorem (`no_hom_w0_to_w2`, `0 ℝ`, `0 Coev`):**
No resource-graded morphism in `StagedCut` exists from a sublinear `W_0` torus-knot cut `S` to a
linear-volume `W_2` hyperbolic-knot cut `T`. -/
theorem no_hom_w0_to_w2 {S T : StagedCut} (hS : IsW0TorusClass S) (hT : IsW2HyperbolicClass T)
    (f : Hom S T) : False := by
  rcases hT with ⟨c, N₀, hc, hT_lin⟩
  rcases hS (2 * c * (f.scaleK + 1) * (f.distortC + 1) + 1) with ⟨m₀, hS_sub⟩
  set H_max : ℕ := ∑ j ∈ Finset.range m₀, S.stageHeight j
  set K_const : ℕ := c * (f.scaleK * H_max + f.offsetB + 1) +
    f.distortD + 2 * c * (f.distortC + 1) * (f.offsetB + 1) + 1
  set N : ℕ := max N₀ K_const
  have hN_ge_N0 : N₀ ≤ N := le_max_left _ _
  have hN_large : K_const ≤ N := le_max_right _ _
  have hT_N : N ≤ c * (T.stageHeight N + 1) := hT_lin N hN_ge_N0
  have hdom_N : T.stageHeight N ≤ f.scaleK * S.stageHeight (f.reindex N) + f.offsetB :=
    f.height_dom N
  by_cases hlt : f.reindex N < m₀
  · have hmem : f.reindex N ∈ Finset.range m₀ := Finset.mem_range.mpr hlt
    have hbound : S.stageHeight (f.reindex N) ≤ H_max :=
      Finset.single_le_sum (fun _ _ => Nat.zero_le _) hmem
    have h1 : T.stageHeight N ≤ f.scaleK * H_max + f.offsetB :=
      le_trans hdom_N (Nat.add_le_add_right (Nat.mul_le_mul_left f.scaleK hbound) f.offsetB)
    have h2 : c * (T.stageHeight N + 1) ≤ c * (f.scaleK * H_max + f.offsetB + 1) :=
      Nat.mul_le_mul_left c (Nat.add_le_add_right h1 1)
    have h3 : N ≤ c * (f.scaleK * H_max + f.offsetB + 1) := le_trans hT_N h2
    have h4 : c * (f.scaleK * H_max + f.offsetB + 1) + 1 ≤ K_const := by
      dsimp [K_const]
      omega
    omega
  · have hge : m₀ ≤ f.reindex N := Nat.le_of_not_lt hlt
    have hsub := hS_sub (f.reindex N) hge
    have hre := f.reindex_le N
    have h1 : N ≤ c * (f.scaleK * S.stageHeight (f.reindex N) + f.offsetB + 1) :=
      le_trans hT_N (Nat.mul_le_mul_left c (Nat.add_le_add_right hdom_N 1))
    have hmul1 : 2 * (f.distortC + 1) * N ≤
        2 * (f.distortC + 1) * (c * (f.scaleK * S.stageHeight (f.reindex N) + f.offsetB + 1)) :=
      Nat.mul_le_mul_left (2 * (f.distortC + 1)) h1
    have hstep : 2 * (f.distortC + 1) *
          (c * (f.scaleK * S.stageHeight (f.reindex N) + f.offsetB + 1)) ≤
        (2 * c * (f.scaleK + 1) * (f.distortC + 1) + 1) * (S.stageHeight (f.reindex N) + 1) +
          2 * c * (f.distortC + 1) * (f.offsetB + 1) := by
      have hk_le : 2 * (f.distortC + 1) * c * f.scaleK ≤
          2 * c * (f.scaleK + 1) * (f.distortC + 1) + 1 := by
        have : 2 * (f.distortC + 1) * c * f.scaleK + 2 * c * (f.distortC + 1) + 1 =
            2 * c * (f.scaleK + 1) * (f.distortC + 1) + 1 := by ring
        omega
      have hs_le : S.stageHeight (f.reindex N) ≤ S.stageHeight (f.reindex N) + 1 :=
        Nat.le_succ _
      have hprod := Nat.mul_le_mul hk_le hs_le
      have hexp : 2 * (f.distortC + 1) *
            (c * (f.scaleK * S.stageHeight (f.reindex N) + f.offsetB + 1)) =
          2 * (f.distortC + 1) * c * f.scaleK * S.stageHeight (f.reindex N) +
            2 * c * (f.distortC + 1) * (f.offsetB + 1) := by ring
      rw [hexp]
      exact Nat.add_le_add_right hprod _
    have hchain : 2 * (f.distortC + 1) * N ≤
        f.distortC * N + f.distortD + 2 * c * (f.distortC + 1) * (f.offsetB + 1) :=
      le_trans hmul1 (le_trans hstep (Nat.add_le_add_right (le_trans hsub hre) _))
    have hN_split : 2 * (f.distortC + 1) * N = f.distortC * N + f.distortC * N + 2 * N := by
      ring
    have hK_le : f.distortD + 2 * c * (f.distortC + 1) * (f.offsetB + 1) + 1 ≤ N := by
      have : f.distortD + 2 * c * (f.distortC + 1) * (f.offsetB + 1) + 1 ≤ K_const := by
        dsimp [K_const]
        omega
      exact le_trans this hN_large
    omega

/-- Corollary: No `W_0` torus-class `StagedCut` is isomorphic to a `W_2` hyperbolic-class `StagedCut`. -/
theorem not_iso_w0_w2 {S T : StagedCut} (hS : IsW0TorusClass S) (hT : IsW2HyperbolicClass T)
    (e : Iso S T) : False :=
  no_hom_w0_to_w2 hS hT e.hom

/-- Canonical `W_0` model `StagedCut` around `0` (`[-1/(N+1), 1/(N+1)]`, `stageHeight N = 0`). -/
def torusModelStagedCut : StagedCut where
  cut N := Cut.ofInterval (-(1 / ((N + 1 : ℕ) : ℚ))) (1 / ((N + 1 : ℕ) : ℚ))
    (by have h : (0 : ℚ) ≤ 1 / ((N + 1 : ℕ) : ℚ) := by positivity
        linarith)
  lo N := -(1 / ((N + 1 : ℕ) : ℚ))
  hi N := 1 / ((N + 1 : ℕ) : ℚ)
  lo_mem _ := le_rfl
  hi_mem _ := le_rfl
  lo_mono M N hMN := by
    have hpos : (0 : ℚ) < ((M + 1 : ℕ) : ℚ) := by positivity
    have hle : ((M + 1 : ℕ) : ℚ) ≤ ((N + 1 : ℕ) : ℚ) := by exact_mod_cast Nat.add_le_add_right hMN 1
    have hdiv := one_div_le_one_div_of_le hpos hle
    linarith
  hi_anti M N hMN := by
    have hpos : (0 : ℚ) < ((M + 1 : ℕ) : ℚ) := by positivity
    have hle : ((M + 1 : ℕ) : ℚ) ≤ ((N + 1 : ℕ) : ℚ) := by exact_mod_cast Nat.add_le_add_right hMN 1
    exact one_div_le_one_div_of_le hpos hle
  birthday N := N + 1
  algDegree N := N + 1
  stageHeight _ := 0

/-- Canonical `W_2` model `StagedCut` with the **identical** rational interval brackets around `0`
(`[-1/(N+1), 1/(N+1)]`) but linear hyperbolic house `stageHeight N = N`. -/
def hyperbolicModelStagedCut : StagedCut where
  cut N := Cut.ofInterval (-(1 / ((N + 1 : ℕ) : ℚ))) (1 / ((N + 1 : ℕ) : ℚ))
    (by have h : (0 : ℚ) ≤ 1 / ((N + 1 : ℕ) : ℚ) := by positivity
        linarith)
  lo N := -(1 / ((N + 1 : ℕ) : ℚ))
  hi N := 1 / ((N + 1 : ℕ) : ℚ)
  lo_mem _ := le_rfl
  hi_mem _ := le_rfl
  lo_mono := torusModelStagedCut.lo_mono
  hi_anti := torusModelStagedCut.hi_anti
  birthday N := N + 1
  algDegree N := N + 1
  stageHeight N := N

/-- **`Coev` Grading-Erasure Theorem (`coev_collapse_erases_w0_w2_grading`):**
`torusModelStagedCut` (`W_0`) and `hyperbolicModelStagedCut` (`W_2`) pinch to the **exact same**
rational point `{0}` (`∀ x : ℚ, torusModelStagedCut.InAllStages x ↔ hyperbolicModelStagedCut.InAllStages x`,
both equivalent to `x = 0`), so any forgetful `Coev`-collapsed point evaluation identifies them;
yet in `StagedCut` they are constructively separated (`¬ Nonempty (Iso torusModelStagedCut hyperbolicModelStagedCut)`). -/
theorem coev_collapse_erases_w0_w2_grading :
    IsW0TorusClass torusModelStagedCut ∧
      IsW2HyperbolicClass hyperbolicModelStagedCut ∧
      (∀ x : ℚ, torusModelStagedCut.InAllStages x ↔ x = 0) ∧
      (∀ x : ℚ, hyperbolicModelStagedCut.InAllStages x ↔ x = 0) ∧
      ¬ Nonempty (Iso torusModelStagedCut hyperbolicModelStagedCut) := by
  have hw0 : IsW0TorusClass torusModelStagedCut := fun M => ⟨M, fun m hm => by
    simp [torusModelStagedCut]
    omega⟩
  have hw2 : IsW2HyperbolicClass hyperbolicModelStagedCut := ⟨1, 0, le_rfl, fun N _ => by
    simp [hyperbolicModelStagedCut]⟩
  have hin0 : ∀ x : ℚ, torusModelStagedCut.InAllStages x ↔ x = 0 := by
    intro x
    constructor
    · intro hx
      by_contra hne
      obtain ⟨N, hN⟩ := exists_nat_gt (1 / |x|)
      have habs_pos : 0 < |x| := abs_pos.mpr hne
      have hN_pos : (0 : ℚ) < ((N + 1 : ℕ) : ℚ) := by positivity
      have hgt : 1 / |x| < ((N + 1 : ℕ) : ℚ) := by
        have h1 : (N : ℚ) < ((N + 1 : ℕ) : ℚ) := by exact_mod_cast Nat.lt_succ_self N
        linarith
      have hsmall : 1 / ((N + 1 : ℕ) : ℚ) < |x| := by
        rw [div_lt_iff₀ hN_pos]
        rw [div_lt_iff₀ habs_pos] at hgt
        linarith
      have hbr := hx N
      simp only [torusModelStagedCut] at hbr
      have habs_le : |x| ≤ 1 / ((N + 1 : ℕ) : ℚ) := abs_le.mpr hbr
      linarith
    · rintro rfl N
      simp only [torusModelStagedCut]
      exact ⟨by linarith [show (0 : ℚ) ≤ 1 / ((N + 1 : ℕ) : ℚ) by positivity], by positivity⟩
  refine ⟨hw0, hw2, hin0, hin0, ?_⟩
  rintro ⟨e⟩
  exact not_iso_w0_w2 hw0 hw2 e

end StagedCut

end StagedLawvereCuts

/-! ## §3 Exact Positivity & Integrality of All Galois Conjugates of Dickson–Kashaev `J_N(4_1)` -/

section KashaevGaloisConjugatePositivity

/-- Over any ordered commutative ring `R`, if the Dickson trace values `dicksonC c (j + 1)` are
bounded above by `2` for `j < k` (modeling `2 cos(2π r (j+1) / N) ≤ 2`), then the `k`-th Kashaev
product summand `∏_{j=0}^{k-1} (2 - C_{j+1}(c))` is non-negative. -/
theorem kashaevFigureEight_term_nonneg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c : R} {k : ℕ}
    (hbd : ∀ j < k, dicksonC c (j + 1) ≤ 2) :
    0 ≤ ∏ j ∈ Finset.range k, (2 - dicksonC c (j + 1)) := by
  refine Finset.prod_nonneg fun j hj => ?_
  exact sub_nonneg.mpr (hbd j (Finset.mem_range.mp hj))

/-- **Universal Galois-Conjugate Lower Bound (`1 ≤ kashaevFigureEight c N`):**
Over any ordered commutative ring `R` (zero `[Field]` binders), for every `N ≥ 1` and trace `c : R`
satisfying `∀ j < N - 1, dicksonC c (j + 1) ≤ 2`, the Kashaev invariant satisfies
`1 ≤ kashaevFigureEight c N`. -/
theorem one_le_kashaevFigureEight {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c : R} {N : ℕ} (hN : 1 ≤ N)
    (hbd : ∀ j < N - 1, dicksonC c (j + 1) ≤ 2) :
    1 ≤ kashaevFigureEight c N := by
  unfold kashaevFigureEight
  have h0_mem : 0 ∈ Finset.range N := Finset.mem_range.mpr (by omega)
  have hle := Finset.single_le_sum
    (f := fun k => ∏ j ∈ Finset.range k, (2 - dicksonC c (j + 1)))
    (fun k hk => kashaevFigureEight_term_nonneg fun j hj =>
      hbd j (by have hk_lt := Finset.mem_range.mp hk; omega))
    h0_mem
  simpa using hle

/-- **Strict Galois-Conjugate Positivity (`1 + (2 - c) ≤ kashaevFigureEight c N`):**
For `N ≥ 2` and `c < 2` with `∀ j < N - 1, dicksonC c (j + 1) ≤ 2`, we have
`1 + (2 - c) ≤ kashaevFigureEight c N`, and hence `1 < kashaevFigureEight c N`. -/
theorem one_lt_kashaevFigureEight {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c : R} {N : ℕ} (hN : 2 ≤ N) (hc : c < 2)
    (hbd : ∀ j < N - 1, dicksonC c (j + 1) ≤ 2) :
    1 < kashaevFigureEight c N := by
  rcases Nat.exists_eq_add_of_le hN with ⟨m, rfl⟩
  have hsplit : Finset.range (2 + m) = insert 0 (insert 1 (Finset.Ico 2 (2 + m))) := by
    ext k
    simp only [Finset.mem_range, Finset.mem_insert, Finset.mem_Ico]
    omega
  unfold kashaevFigureEight
  rw [hsplit, Finset.sum_insert (by simp), Finset.sum_insert (by simp)]
  have hrest : 0 ≤ ∑ k ∈ Finset.Ico 2 (2 + m), ∏ j ∈ Finset.range k, (2 - dicksonC c (j + 1)) := by
    refine Finset.sum_nonneg fun k hk => ?_
    have hk_lt : k < 2 + m := (Finset.mem_Ico.mp hk).2
    exact kashaevFigureEight_term_nonneg fun j hj => hbd j (by omega)
  simp only [Finset.prod_range_zero, Finset.prod_range_one, Nat.zero_add, dicksonC_one]
  linarith

/-- **Algebraic Jensen / Mahler-to-Norm Identity (`max_one_kashaevFigureEight_eq`):**
Because `1 ≤ kashaevFigureEight c N`, the local Jensen factor `max 1 (σ_r(J_N))` (compare
`MathlibExt/MahlerJensen.lean`: `mahlerMeasure_eq_leadingCoeff_mul_prod_roots`) equals `σ_r(J_N)`
without truncation, so the Mahler measure over all real cyclotomic conjugates equals the exact
field norm `∏_{r} σ_r(J_N)`. -/
theorem max_one_kashaevFigureEight_eq {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c : R} {N : ℕ} (hN : 1 ≤ N)
    (hbd : ∀ j < N - 1, dicksonC c (j + 1) ≤ 2) :
    max (1 : R) (kashaevFigureEight c N) = kashaevFigureEight c N :=
  max_eq_right (one_le_kashaevFigureEight hN hbd)

theorem prod_max_one_eq_prod_of_one_le {ι R : Type*} [CommRing R] [LinearOrder R]
    (s : Finset ι) (v : ι → R) (hv : ∀ i ∈ s, 1 ≤ v i) :
    ∏ i ∈ s, max (1 : R) (v i) = ∏ i ∈ s, v i :=
  Finset.prod_congr rfl fun i hi => max_eq_right (hv i hi)

/-- Exact integer Kashaev norms at `N = 3` (`c = -1`, `d_3 = 1`) and `N = 4` (`c = 0`, `d_4 = 1`). -/
theorem kashaevFigureEight_three_four :
    kashaevFigureEight (-1 : ℤ) 3 = 13 ∧ kashaevFigureEight (0 : ℤ) 4 = 27 := by
  constructor <;>
    simp [kashaevFigureEight, Finset.sum_range_succ, Finset.prod_range_succ, dicksonC]

/-- **Exact Quadratic Field Norm at `N = 5` (`[CommRing R]`):**
Modulo `Ψ₅(c) = c² + c - 1 = 0`, the Galois conjugate `-1 - c` also satisfies `Ψ₅(-1 - c) = 0`, and
the exact field norm `Norm_{ℚ(ζ₅)⁺/ℚ}(J₅(4_1))` is the positive integer `2096` (`= 2⁴ × 131`). -/
theorem kashaevFigureEight_five_norm {R : Type*} [CommRing R] (c : R)
    (hc : c ^ 2 + c - 1 = 0) :
    (-1 - c) ^ 2 + (-1 - c) - 1 = 0 ∧
      kashaevFigureEight c 5 * kashaevFigureEight (-1 - c) 5 = 2096 := by
  have hc' : (-1 - c) ^ 2 + (-1 - c) - 1 = 0 := by linear_combination hc
  refine ⟨hc', ?_⟩
  rw [kashaevFigureEight_five c hc, kashaevFigureEight_five (-1 - c) hc']
  linear_combination -16 * hc

/-- Over any ordered commutative ring, **every** Galois conjugate root `c` of `Ψ₅(c) = c² + c - 1 = 0`
satisfies `40 < kashaevFigureEight c 5 ∧ kashaevFigureEight c 5 < 52` (in particular `> 1`!). -/
theorem kashaevFigureEight_five_all_conjugates_gt_one {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {c : R} (hc : c ^ 2 + c - 1 = 0) :
    40 < kashaevFigureEight c 5 ∧ kashaevFigureEight c 5 < 52 := by
  rw [kashaevFigureEight_five c hc]
  have hsq : (2 * c + 1) ^ 2 < 3 ^ 2 := by
    have hid : (2 * c + 1) ^ 2 = 4 * (c ^ 2 + c - 1) + 5 := by ring
    rw [hid, hc]
    norm_num
  have habs : |2 * c + 1| < 3 := by
    have h3 : |(3 : R)| = 3 := abs_of_nonneg (by norm_num)
    rw [← h3]
    exact sq_lt_sq.mp hsq
  rcases abs_lt.mp habs with ⟨hlo, hhi⟩
  constructor <;> linarith

/-- **Exact Cubic Field Norm at `N = 7` (`[CommRing R]`):**
Modulo `Ψ₇(c) = c³ + c² - 2c - 1 = 0`, the Galois conjugates `c₂ = c² - 2` and `c₃ = -c² - c + 1`
satisfy `Ψ₇(c₂) = 0` and `Ψ₇(c₃) = 0`, and the exact field norm `Norm_{ℚ(ζ₇)⁺/ℚ}(J₇(4_1))` is
the positive integer `1332731`. -/
theorem kashaevFigureEight_seven_norm {R : Type*} [CommRing R] (c : R)
    (hc : c ^ 3 + c ^ 2 - 2 * c - 1 = 0) :
    (c ^ 2 - 2) ^ 3 + (c ^ 2 - 2) ^ 2 - 2 * (c ^ 2 - 2) - 1 = 0 ∧
      (-c ^ 2 - c + 1) ^ 3 + (-c ^ 2 - c + 1) ^ 2 - 2 * (-c ^ 2 - c + 1) - 1 = 0 ∧
      kashaevFigureEight c 7 * kashaevFigureEight (c ^ 2 - 2) 7 *
        kashaevFigureEight (-c ^ 2 - c + 1) 7 = 1332731 := by
  have hc2 : (c ^ 2 - 2) ^ 3 + (c ^ 2 - 2) ^ 2 - 2 * (c ^ 2 - 2) - 1 = 0 := by
    linear_combination (c ^ 3 - c ^ 2 - 2 * c + 1) * hc
  have hc3 : (-c ^ 2 - c + 1) ^ 3 + (-c ^ 2 - c + 1) ^ 2 - 2 * (-c ^ 2 - c + 1) - 1 = 0 := by
    linear_combination (-c ^ 3 - 2 * c ^ 2 + c + 1) * hc
  refine ⟨hc2, hc3, ?_⟩
  rw [kashaevFigureEight_seven c hc, kashaevFigureEight_seven (c ^ 2 - 2) hc2,
    kashaevFigureEight_seven (-c ^ 2 - c + 1) hc3]
  linear_combination
    (1331 * c ^ 7 + 4356 * c ^ 6 + 10164 * c ^ 5 - 605 * c ^ 4 - 24321 * c ^ 3
      + 52267 * c ^ 2 + 244538 * c - 56018) * hc

end KashaevGaloisConjugatePositivity

/-! ## Bundled statement of `thm:staged-surreal-lawvere-cuts` -/

/-- **`thm:staged-surreal-lawvere-cuts`, parts 1–3.**
1. Over any commutative ring, the cleared Pachner pentagon at `y = 1 - T⁻¹` is supported in
   grades `[-N, N]`, with extreme coefficients `p_N (x^N - 1)(1 - x)^N` and
   `(-1)^N p_N (1 - x^N)`; over `ℚ` at `x = 2` both are non-zero whenever `p_N ≠ 0`.
2. Staged cuts satisfy cross-stage soundness `l_M ≤ u_N`; the staged Liouville criterion excludes
   rational roots when `q_N^d L w_N < 1`; no morphism goes from a `W₀` cut to a `W₂` cut.
3. Under `c_j ≤ 2`, every conjugate satisfies `σ(J_N(4₁)) ≥ 1`, so `max(1, σ) = σ`; the norms are
   `13`, `27`, `2096`, `1332731` at `N = 3, 4, 5, 7`. -/
theorem staged_surreal_lawvere_cuts :
    -- Part 1: support and extreme coefficients over any commutative ring
    (∀ (R : Type) [CommRing R] (P : Polynomial R) (N : ℕ) (x : R) (m : ℤ),
      (m < -(N : ℤ) ∨ (N : ℤ) < m) →
      laurentCoeff (pachnerLaurentPentagon P N x) m = 0) ∧
    (∀ (R : Type) [CommRing R] (P : Polynomial R) (N : ℕ) (x : R), 1 ≤ N →
      laurentCoeff (pachnerLaurentPentagon P N x) (N : ℤ) =
          P.coeff N * (x ^ N - 1) * (1 - x) ^ N ∧
        laurentCoeff (pachnerLaurentPentagon P N x) (-(N : ℤ)) =
          (-1) ^ N * P.coeff N * (1 - x ^ N)) ∧
    (∀ (P : Polynomial ℚ) (N : ℕ), 1 ≤ N → P.coeff N ≠ 0 →
      laurentCoeff (pachnerLaurentPentagon P N 2) (N : ℤ) ≠ 0 ∧
        laurentCoeff (pachnerLaurentPentagon P N 2) (-(N : ℤ)) ≠ 0) ∧
    -- Part 2
    (∀ (S : StagedCut) (M N : ℕ), S.lo M ≤ S.hi N) ∧
    (∀ (S : StagedCut) (P : Polynomial ℤ) (d N : ℕ), P.natDegree ≤ d →
      ∀ (p_N q_N : ℤ), 0 < q_N → S.lo N = (p_N : ℚ) / (q_N : ℚ) →
      (P.map (algebraMap ℤ ℚ)).eval (S.lo N) ≠ 0 →
      ∀ L : ℚ, (∀ x : ℚ, S.lo N ≤ x → x ≤ S.hi N →
        |(P.map (algebraMap ℤ ℚ)).eval x - (P.map (algebraMap ℤ ℚ)).eval (S.lo N)| ≤
          L * (x - S.lo N)) →
      0 ≤ L → (q_N : ℚ) ^ d * (L * S.width N) < 1 →
      ∀ r : ℚ, S.lo N ≤ r → r ≤ S.hi N → (P.map (algebraMap ℤ ℚ)).eval r ≠ 0) ∧
    (∀ S T : StagedCut, StagedCut.IsW0TorusClass S → StagedCut.IsW2HyperbolicClass T →
      ¬ Nonempty (StagedCut.Hom S T)) ∧
    -- Part 3
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (c : R) (N : ℕ),
      1 ≤ N → (∀ j < N - 1, dicksonC c (j + 1) ≤ 2) →
      1 ≤ kashaevFigureEight c N ∧ max (1 : R) (kashaevFigureEight c N) = kashaevFigureEight c N) ∧
    (kashaevFigureEight (-1 : ℤ) 3 = 13 ∧ kashaevFigureEight (0 : ℤ) 4 = 27) ∧
    (∀ (R : Type) [CommRing R] (c : R), c ^ 2 + c - 1 = 0 →
      kashaevFigureEight c 5 * kashaevFigureEight (-1 - c) 5 = 2096) ∧
    (∀ (R : Type) [CommRing R] (c : R), c ^ 3 + c ^ 2 - 2 * c - 1 = 0 →
      kashaevFigureEight c 7 * kashaevFigureEight (c ^ 2 - 2) 7 *
        kashaevFigureEight (-c ^ 2 - c + 1) 7 = 1332731) := by
  refine ⟨fun _ _ P N x m hm => pachnerLaurentPentagon_support_subset P N x m hm,
    fun _ _ P N x hN => ⟨pachnerLaurentPentagon_top_pole_leader P hN x,
      pachnerLaurentPentagon_bottom_jet_leader P hN x⟩, ?_,
    fun S M N => S.cross_stage_ev M N,
    fun S P d N hdeg p_N q_N hq hlo hP L hL hL0 hsmall r hr1 hr2 =>
      S.staged_liouville_rat_exclusion P hdeg hq hlo hP hL hL0 hsmall hr1 hr2,
    fun S T hS hT ⟨f⟩ => StagedCut.no_hom_w0_to_w2 hS hT f,
    fun R _ _ _ c N hN hbd => ⟨one_le_kashaevFigureEight hN hbd,
      max_one_kashaevFigureEight_eq hN hbd⟩,
    kashaevFigureEight_three_four,
    fun R _ c hc => (kashaevFigureEight_five_norm c hc).2,
    fun R _ c hc => (kashaevFigureEight_seven_norm c hc).2.2⟩
  intro P N hN hp
  have hgt : (1 : ℚ) < (2 : ℚ) ^ N := one_lt_pow₀ (by norm_num) (by omega)
  refine ⟨?_, ?_⟩
  · rw [pachnerLaurentPentagon_top_pole_leader P hN 2]
    have hpow2 : (2 : ℚ) ^ N - 1 ≠ 0 := by linarith
    have hm1 : (1 - (2 : ℚ)) ^ N ≠ 0 := pow_ne_zero _ (by norm_num)
    exact mul_ne_zero (mul_ne_zero hp hpow2) hm1
  · rw [pachnerLaurentPentagon_bottom_jet_leader P hN 2]
    have hsgn : (-1 : ℚ) ^ N ≠ 0 := pow_ne_zero _ (by norm_num)
    have h1pow : (1 : ℚ) - (2 : ℚ) ^ N ≠ 0 := by linarith
    exact mul_ne_zero (mul_ne_zero hsgn hp) h1pow

end StagedSurrealLawvereCut
end QOU.Core
