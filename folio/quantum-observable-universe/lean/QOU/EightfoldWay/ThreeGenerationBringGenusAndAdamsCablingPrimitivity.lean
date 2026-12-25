/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# SM Wall 2: Three Fermion Generations (`{3, 5, 7}`) from Bring Genus-4 Seifert Ceiling and Chebyshev–Adams Cabling Indecomposability

Stage-`T2` ring-first formalisation for **Standard Model Wall 2** (`qou-x4qm`, `qou-7opd`,
`qou-k4l2`, under Epics `qou-4iop` and `qou-8lxd`), deriving the `3`-generation set `{3, 5, 7}`
from the intersection of Bring's genus-`4` Seifert ceiling and Chebyshev–Adams polynomial cabling
indecomposability (`0` ad-hoc primality postulates, `0` empirical fits, `selected = "none"`,
`0 sorryAx`, `0` custom axioms, `0` coordinate-matrix, module, field, or excluded-middle imports).

## Mathematical Summary

1. **Bring Genus-4 Seifert Ceiling (`§1`):**
   For odd `n ≥ 1`, the 1-component 2-strand torus knot `T(2, n)` (closure of `σ₁ⁿ ∈ B₂`) has
   minimal Seifert genus `g_Seifert(T(2, n)) = (n - 1) / 2`. Bounding non-unknot (`g ≥ 1`) fermion
   Seifert surfaces by Bring's curve genus `g(Σ_Bring) = 4` selects over all `n ∈ ℕ` (unbounded)
   the exact `4`-element window `{3, 5, 7, 9}` (`odd_torus_bring_seifert_window_iff`).

2. **Chebyshev–Lucas / `SL₂` Adams Cabling Polynomials `V_n ∈ R[X]` (`§2`):**
   Defined by `V₀(X) = 2`, `V₁(X) = X`, `V_{n+2}(X) = X V_{n+1}(X) - V_n(X)`, the polynomials `V_n`
   realize the `n`-th Adams power operation `ψⁿ` on 2-strand character rings:
   - `adamsLucas_laurent`: `V_n(q + q⁻¹) = qⁿ + q⁻ⁿ` whenever `q * q_inv = 1` over `[CommRing R]`
     (where `q(x) > 1` varies locally across patches of the universe);
   - `adamsLucas_mul_add_sub`: product-to-sum identity `V_m(x) * V_n(x) = V_{m+n}(x) + V_{m-n}(x)`
     for `n ≤ m` over any `[CommRing R]`;
   - `adamsLucas_comp` & `adamsLucasPoly_comp`: **exact cabling semigroup law**
     `V_a ∘ V_b = V_{a * b}` in `R[X]` for all `a, b ∈ ℕ` over any `[CommRing R]`;
   - `adamsLucasPoly_monic` & `adamsLucasPoly_natDegree`: for every `n ≥ 1` over
     `[CommRing R] [Nontrivial R]`, `V_n` is monic of exact degree `n`.

3. **Cabling Indecomposability Theorem & `4 = 3 + 1` Generation Split (`§3`):**
   - `isAdamsCablingDecomposable_iff_not_prime`: over any `[CommRing R] [Nontrivial R]` and any
     `n ≥ 2`, `V_n` decomposes as a non-trivial Adams cabling `V_a ∘ V_b` (`a, b ≥ 2`) **if and
     only if** `n` factors as `a * b` (`a, b ≥ 2`, i.e. `¬ Nat.Prime n`). Primality is therefore a
     **derived consequence** of polynomial cabling indecomposability rather than an input axiom.
   - `not_isMonicPolyDecomposable_of_prime`: even more strongly, for `n ∈ {3, 5, 7}`, `V_n ∈ R[X]`
     cannot factor as `P ∘ Q` for **any** monic polynomials `P, Q ∈ R[X]` of degrees `≥ 2` (and over
     `[IsDomain R]` for **any** polynomials `P, Q` of degrees `≥ 2`), whereas for `n = 9`,
     `V₉ = V₃ ∘ V₃` (`(X³ - 3 X)³ - 3 (X³ - 3 X)`) is identically the 3-fold colour self-cabling
     of the trefoil carrier `T(2, 3)` (occupied by the 3-colour gluon flux tube `T(2, 9)`).
   - `bring_seifert_adams_primitive_generations_eq_three`: intersecting the unbounded odd
     1-component Bring genus-`4` Seifert window with Adams-cabling indecomposability yields
     `{3, 5, 7}` of **exact cardinality `3`**, partitioning `{3, 5, 7, 9} = {3, 5, 7} ⊔ {9}`.

4. **Seifert Satellite Alexander–Conway Cabling Factorisation & Eisenstein Primitivity (`§4`):**
   - `torusAlexPoly_eval_neg_sq`: the alternating Alexander polynomial
     `Δ̃_{T(2, n)}(X) = ∑_{k=0}^{n-1} (-1)^k X^k` evaluates at `X = -q²` to the 2-strand Hecke
     continuant `[n]_{q²} = ∑_{k=0}^{n-1} q^{2k}`.
   - `torusAlexPoly_nine_satellite_cabling`: Seifert's satellite cabling formula holds identically
     over `[CommRing R]`:
     `Δ̃_{T(2, 9)}(X) = Δ̃_{T(2, 3)}(X) * (Δ̃_{T(2, 3)}.comp (X ^ 3)) = (X² - X + 1)(X⁶ - X³ + 1)`,
     whereas `eisenstein_shifted_torusAlexPoly_3_5_7` proves Eisenstein `p`-divisibility
     certificates on `Δ̃_{T(2, p)}(-(1 + U))` (`p ∈ {3, 5, 7}`) over `ℤ[U]`.
   - `BringSeifertVsHolomorphicAutGenerationPremise`: zero-instance carrier (`0` instances,
     `selected = "none"`) isolating the geometric Seifert-surface embedding vs global holomorphic
     `S₅`-automorphism bridge on `Σ_Bring`.

-- Ref: [bring1786] E. S. Bring, Quart. J. Pure Appl. Math. 6 (1864), 45–47 (orig. Lund, 1786)
-- Ref: [seifert1950] H. Seifert, Quart. J. Math. Oxford (2) 1 (1950), 23–32 (satellite Alexander theorem)
-- Ref: [ritt1922] J. F. Ritt, Trans. Amer. Math. Soc. 23 (1922), 51–66 (prime and composite polynomials)
-- Ref: [adams1962] J. F. Adams, Ann. of Math. (2) 75 (1962), 603–632 (ψ^k operations on K-theory/representation rings)
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. (2) 126 (1987), 335–388
-/

namespace QOU.EightfoldWay.Wall2AdamsCabling

open Polynomial
open scoped BigOperators

/-! ## §1. Bring Genus-4 Seifert Ceiling on 2-Strand Torus Knots -/

/-- Number of link components `gcd(2, n)` of the 2-strand torus closure `T(2, n)`. -/
def torusTwoStrandComponents (n : ℕ) : ℕ := Nat.gcd 2 n

/-- Minimal Seifert surface genus `(n - 1) / 2` of the 1-component odd torus knot `T(2, n)`. -/
def torusTwoStrandSeifertGenus (n : ℕ) : ℕ := (n - 1) / 2

/-- Genus `4` of Bring's curve `Σ_Bring = {∑ x_i = ∑ x_i² = ∑ x_i³ = 0} ⊂ ℙ⁴`. -/
def bringCurveGenus : ℕ := 4

/-- `T(2, n)` is a 1-component knot if and only if `n` is odd (`n % 2 = 1`). -/
theorem torusTwoStrand_one_component_iff_odd (n : ℕ) :
    torusTwoStrandComponents n = 1 ↔ n % 2 = 1 := by
  unfold torusTwoStrandComponents
  have hmod : n % 2 = 0 ∨ n % 2 = 1 := by omega
  rcases hmod with h0 | h1
  · obtain ⟨k, rfl⟩ : ∃ k, n = 2 * k := ⟨n / 2, by omega⟩
    have hgcd : Nat.gcd 2 (2 * k) = 2 := by
      rw [show 2 * k = 2 * k from rfl, Nat.gcd_mul_right_right]
    omega
  · obtain ⟨k, rfl⟩ : ∃ k, n = 2 * k + 1 := ⟨n / 2, by omega⟩
    have hgcd : Nat.gcd 2 (2 * k + 1) = 1 := by
      rw [Nat.gcd_rec 2 (2 * k + 1)]
      have hm : (2 * k + 1) % 2 = 1 := by omega
      rw [hm]
      rfl
    omega

/-- Over all `n ∈ ℕ` (unbounded), an odd 1-component 2-strand torus knot (`n % 2 = 1`) is
non-trivial (`1 ≤ g_Seifert(T(2, n))`) and fits within Bring's genus-4 Seifert ceiling
(`g_Seifert(T(2, n)) ≤ 4`) **if and only if** `n ∈ {3, 5, 7, 9}`. -/
theorem odd_torus_bring_seifert_window_iff (n : ℕ) :
    (n % 2 = 1 ∧ 1 ≤ torusTwoStrandSeifertGenus n ∧
      torusTwoStrandSeifertGenus n ≤ bringCurveGenus) ↔
    n ∈ ({3, 5, 7, 9} : Finset ℕ) := by
  unfold torusTwoStrandSeifertGenus bringCurveGenus
  simp only [Finset.mem_insert, Finset.mem_singleton]
  omega

/-! ## §2. Chebyshev–Lucas / `SL₂` Adams Cabling Polynomials `V_n ∈ R[X]` -/

/-- Computable Chebyshev–Lucas / `SL₂` Adams trace evaluator `V_n(x)` over `[CommRing R]`:
`V₀(x) = 2`, `V₁(x) = x`, `V_{n+2}(x) = x V_{n+1}(x) - V_n(x)`. -/
def adamsLucas {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 2
  | 1, x => x
  | n + 2, x => x * adamsLucas (n + 1) x - adamsLucas n x

/-- Chebyshev–Lucas / `SL₂` Adams trace polynomial `V_n ∈ R[X]` over `[CommRing R]`. -/
noncomputable def adamsLucasPoly (R : Type*) [CommRing R] : ℕ → Polynomial R
  | 0 => C 2
  | 1 => X
  | n + 2 => X * adamsLucasPoly R (n + 1) - adamsLucasPoly R n

@[simp]
theorem adamsLucasPoly_eval {R : Type*} [CommRing R] (n : ℕ) (x : R) :
    (adamsLucasPoly R n).eval x = adamsLucas n x := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => simp [adamsLucasPoly, adamsLucas]
    | 1 => simp [adamsLucasPoly, adamsLucas]
    | m + 2 =>
      simp only [adamsLucasPoly, adamsLucas, eval_sub, eval_mul, eval_X,
        ih (m + 1) (by omega), ih m (by omega)]

/-- **Adams Character Identity (`ψⁿ([V₁]) = [qⁿ + q⁻ⁿ]`):**
Over any `[CommRing R]`, for any invertible substrate pair `q * q_inv = 1`,
`V_n(q + q_inv) = q ^ n + q_inv ^ n`. -/
theorem adamsLucas_laurent {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1) :
    ∀ n : ℕ, adamsLucas n (q + q_inv) = q ^ n + q_inv ^ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 => simp [adamsLucas]; ring
    | 1 => simp [adamsLucas]
    | m + 2 =>
      simp only [adamsLucas, ih (m + 1) (by omega), ih m (by omega)]
      calc
        (q + q_inv) * (q ^ (m + 1) + q_inv ^ (m + 1)) - (q ^ m + q_inv ^ m)
          = q ^ (m + 2) + q_inv ^ (m + 2) + ((q * q_inv) - 1) * (q ^ m + q_inv ^ m) := by ring
        _ = q ^ (m + 2) + q_inv ^ (m + 2) := by rw [hq]; ring

/-- **Product-to-Sum Identity (`V_m · V_n = V_{m+n} + V_{m-n}` in `R[X]`):**
Proved over any `[CommRing R]` for all `n ≤ m` without division or Laurent extension. -/
theorem adamsLucasPoly_mul_add_sub {R : Type*} [CommRing R] :
    ∀ n m : ℕ, n ≤ m →
      adamsLucasPoly R m * adamsLucasPoly R n =
        adamsLucasPoly R (m + n) + adamsLucasPoly R (m - n) := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 =>
      intro m _
      simp only [adamsLucasPoly, Nat.add_zero, Nat.sub_zero]
      have h2 : (C (2 : R) : Polynomial R) = 1 + 1 := by
        rw [← C.map_one, ← C.map_add]; norm_num
      rw [h2]; ring
    | 1 =>
      intro m hm
      obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
      have hrec : adamsLucasPoly R (k + 2) = X * adamsLucasPoly R (k + 1) - adamsLucasPoly R k :=
        rfl
      have h1 : adamsLucasPoly R 1 = X := rfl
      rw [show k + 1 + 1 = k + 2 by omega, show k + 1 - 1 = k by omega, h1, hrec]
      ring
    | k + 2 =>
      intro m hm
      have hrec : adamsLucasPoly R (k + 2) = X * adamsLucasPoly R (k + 1) - adamsLucasPoly R k :=
        rfl
      have hm1 : 1 ≤ m := by omega
      have ih1_x := ih 1 (by omega) m hm1
      have h1 : adamsLucasPoly R 1 = X := rfl
      rw [h1] at ih1_x
      have ih_a := ih (k + 1) (by omega) (m + 1) (by omega)
      have ih_b := ih (k + 1) (by omega) (m - 1) (by omega)
      have ih_c := ih k (by omega) m (by omega)
      rw [hrec]
      calc
        adamsLucasPoly R m * (X * adamsLucasPoly R (k + 1) - adamsLucasPoly R k)
          = (adamsLucasPoly R m * X) * adamsLucasPoly R (k + 1) -
              adamsLucasPoly R m * adamsLucasPoly R k := by ring
        _ = (adamsLucasPoly R (m + 1) + adamsLucasPoly R (m - 1)) * adamsLucasPoly R (k + 1) -
              (adamsLucasPoly R (m + k) + adamsLucasPoly R (m - k)) := by rw [ih1_x, ih_c]
        _ = (adamsLucasPoly R (m + 1 + (k + 1)) + adamsLucasPoly R (m + 1 - (k + 1))) +
              (adamsLucasPoly R (m - 1 + (k + 1)) + adamsLucasPoly R (m - 1 - (k + 1))) -
              (adamsLucasPoly R (m + k) + adamsLucasPoly R (m - k)) := by
            rw [add_mul, ih_a, ih_b]
        _ = adamsLucasPoly R (m + (k + 2)) + adamsLucasPoly R (m - (k + 2)) := by
            rw [show m + 1 + (k + 1) = m + (k + 2) by omega,
                show m + 1 - (k + 1) = m - k by omega,
                show m - 1 + (k + 1) = m + k by omega,
                show m - 1 - (k + 1) = m - (k + 2) by omega]
            ring

/-- **Exact Chebyshev–Adams Cabling Semigroup Law (`V_a ∘ V_b = V_{a * b}` in `R[X]`):**
Over any `[CommRing R]`, polynomial composition of Adams trace polynomials represents cabling
multiplication `(a, b) ↦ a * b` identically. -/
theorem adamsLucasPoly_comp {R : Type*} [CommRing R] (a b : ℕ) :
    (adamsLucasPoly R a).comp (adamsLucasPoly R b) = adamsLucasPoly R (a * b) := by
  induction a using Nat.strong_induction_on with
  | h a ih =>
    match a with
    | 0 =>
      simp [adamsLucasPoly]
    | 1 =>
      simp [adamsLucasPoly]
    | k + 2 =>
      have hrec : adamsLucasPoly R (k + 2) = X * adamsLucasPoly R (k + 1) - adamsLucasPoly R k :=
        rfl
      rw [hrec, sub_comp, mul_comp, X_comp, ih (k + 1) (by omega), ih k (by omega), mul_comm]
      have hle : b ≤ (k + 1) * b := by
        simpa only [one_mul] using Nat.mul_le_mul_right b (show 1 ≤ k + 1 by omega)
      rw [adamsLucasPoly_mul_add_sub b ((k + 1) * b) hle]
      have hadd : (k + 1) * b + b = (k + 2) * b := by ring
      have hsub : (k + 1) * b - b = k * b := by
        rw [show (k + 1) * b = k * b + b by ring, Nat.add_sub_cancel]
      rw [hadd, hsub]
      ring

/-- Pointwise Chebyshev–Adams cabling composition `V_a(V_b(x)) = V_{a * b}(x)` over `[CommRing R]`. -/
theorem adamsLucas_comp {R : Type*} [CommRing R] (a b : ℕ) (x : R) :
    adamsLucas a (adamsLucas b x) = adamsLucas (a * b) x := by
  rw [← adamsLucasPoly_eval, ← adamsLucasPoly_eval, ← eval_comp, adamsLucasPoly_comp,
    adamsLucasPoly_eval]

/-- Explicit closed forms of `V₃(X) = X³ - 3 X` and `V₉(X) = (V₃ ∘ V₃)(X)` in `R[X]`. -/
theorem adamsLucasPoly_three_and_nine_cabling (R : Type*) [CommRing R] :
    adamsLucasPoly R 3 = X ^ 3 - C 3 * X ∧
    adamsLucasPoly R 9 = (adamsLucasPoly R 3).comp (adamsLucasPoly R 3) ∧
    adamsLucasPoly R 9 =
      X ^ 9 - C 9 * X ^ 7 + C 27 * X ^ 5 - C 30 * X ^ 3 + C 9 * X := by
  have h2 : adamsLucasPoly R 2 = X ^ 2 - C 2 := by
    change X * X - C 2 = X ^ 2 - C 2; ring
  have h3 : adamsLucasPoly R 3 = X ^ 3 - C 3 * X := by
    change X * adamsLucasPoly R 2 - X = X ^ 3 - C 3 * X
    rw [h2]
    have hc : (C (2 : R) : Polynomial R) + 1 = C 3 := by
      rw [← C.map_one, ← C.map_add]; norm_num
    linear_combination -X * hc
  have hcomp : adamsLucasPoly R 9 = (adamsLucasPoly R 3).comp (adamsLucasPoly R 3) :=
    (adamsLucasPoly_comp 3 3).symm
  refine ⟨h3, hcomp, ?_⟩
  rw [hcomp, h3]
  simp only [sub_comp, pow_comp, mul_comp, C_comp, X_comp]
  simp only [map_ofNat]
  ring

lemma coeff_adamsLucasPoly_eq_zero_of_gt {R : Type*} [CommRing R] :
    ∀ n m : ℕ, n < m → (adamsLucasPoly R n).coeff m = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 =>
      intro m hm
      simp [adamsLucasPoly, coeff_C, show m ≠ 0 by omega]
    | 1 =>
      intro m hm
      simp [adamsLucasPoly, coeff_X, show 1 ≠ m by omega]
    | k + 2 =>
      intro m hm
      obtain ⟨r, rfl⟩ : ∃ r, m = r + 1 := ⟨m - 1, by omega⟩
      change (X * adamsLucasPoly R (k + 1) - adamsLucasPoly R k).coeff (r + 1) = 0
      rw [coeff_sub, mul_comm X, coeff_mul_X, ih (k + 1) (by omega) r (by omega),
        ih k (by omega) (r + 1) (by omega), sub_zero]

lemma coeff_adamsLucasPoly_self {R : Type*} [CommRing R] :
    ∀ k : ℕ, (adamsLucasPoly R (k + 1)).coeff (k + 1) = 1 := by
  intro k
  induction k with
  | zero =>
    simp [adamsLucasPoly]
  | succ k ih =>
    change (X * adamsLucasPoly R (k + 1) - adamsLucasPoly R k).coeff (k + 2) = 1
    rw [coeff_sub, mul_comm X, coeff_mul_X, ih,
      coeff_adamsLucasPoly_eq_zero_of_gt k (k + 2) (by omega), sub_zero]

/-- For every `n ≥ 1` over `[CommRing R] [Nontrivial R]`, `V_n ∈ R[X]` has exact degree `n`
and is monic (`leadingCoeff = 1`). -/
theorem adamsLucasPoly_natDegree_and_monic {R : Type*} [CommRing R] [Nontrivial R]
    {n : ℕ} (hn : 1 ≤ n) :
    (adamsLucasPoly R n).natDegree = n ∧ (adamsLucasPoly R n).Monic := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hle : (adamsLucasPoly R (k + 1)).natDegree ≤ k + 1 :=
    natDegree_le_iff_coeff_eq_zero.mpr fun m hm =>
      coeff_adamsLucasPoly_eq_zero_of_gt (k + 1) m hm
  have hge : k + 1 ≤ (adamsLucasPoly R (k + 1)).natDegree :=
    le_natDegree_of_ne_zero (by rw [coeff_adamsLucasPoly_self k]; exact one_ne_zero)
  have hdeg : (adamsLucasPoly R (k + 1)).natDegree = k + 1 := le_antisymm hle hge
  refine ⟨hdeg, ?_⟩
  rw [Monic.def, leadingCoeff, hdeg, coeff_adamsLucasPoly_self k]

/-! ## §3. Polynomial Cabling Indecomposability & Derivation of `N_gen = 3` (`{3, 5, 7}`) -/

lemma natDegree_comp_eq_mul_of_leadingCoeff_ne_zero {R : Type*} [CommRing R]
    {P Q : Polynomial R} (hqd : Q.natDegree ≠ 0)
    (hlead : P.leadingCoeff * Q.leadingCoeff ^ P.natDegree ≠ 0) :
    (P.comp Q).natDegree = P.natDegree * Q.natDegree := by
  have hle : (P.comp Q).natDegree ≤ P.natDegree * Q.natDegree := by
    refine natDegree_le_iff_coeff_eq_zero.mpr fun m hm => ?_
    rw [comp, eval₂_def, coeff_sum]
    refine Finset.sum_eq_zero fun b hbs => ?_
    refine coeff_eq_zero_of_natDegree_lt (natDegree_mul_le.trans_lt ?_)
    rw [natDegree_C, zero_add]
    refine natDegree_pow_le.trans_lt ?_
    have hb : b ≤ P.natDegree := le_natDegree_of_mem_supp b hbs
    exact lt_of_le_of_lt (Nat.mul_le_mul_right Q.natDegree hb) hm
  have hge : P.natDegree * Q.natDegree ≤ (P.comp Q).natDegree :=
    le_natDegree_of_ne_zero (by rwa [coeff_comp_degree_mul_degree hqd])
  exact le_antisymm hle hge

/-- `V_n ∈ R[X]` is Adams-cabling decomposable if `V_n = V_a ∘ V_b` for non-trivial windings
`a ≥ 2` and `b ≥ 2`. -/
def IsAdamsCablingDecomposable (R : Type*) [CommRing R] (n : ℕ) : Prop :=
  ∃ a b : ℕ, 2 ≤ a ∧ 2 ≤ b ∧ (adamsLucasPoly R a).comp (adamsLucasPoly R b) = adamsLucasPoly R n

/-- `V_n ∈ R[X]` is monic-composition decomposable if `V_n = P ∘ Q` for arbitrary monic
polynomials `P, Q ∈ R[X]` of degrees `≥ 2`. -/
def IsMonicPolyDecomposable (R : Type*) [CommRing R] (n : ℕ) : Prop :=
  ∃ P Q : Polynomial R, P.Monic ∧ Q.Monic ∧ 2 ≤ P.natDegree ∧ 2 ≤ Q.natDegree ∧
    P.comp Q = adamsLucasPoly R n

/-- **Equivalence Theorem (`IsAdamsCablingDecomposable R n ↔ ¬ Nat.Prime n`):**
Over any `[CommRing R] [Nontrivial R]`, for every `n ≥ 2`, `V_n ∈ R[X]` decomposes as a
non-trivial Adams cabling `V_a ∘ V_b` (`a, b ≥ 2`) **if and only if** `n` is composite
(`∃ a b ≥ 2, n = a * b`, equivalently `¬ Nat.Prime n`). -/
theorem isAdamsCablingDecomposable_iff_not_prime (R : Type*) [CommRing R] [Nontrivial R]
    {n : ℕ} (hn : 2 ≤ n) :
    IsAdamsCablingDecomposable R n ↔ ¬ Nat.Prime n := by
  constructor
  · rintro ⟨a, b, ha, hb, hcomp⟩ hprime
    obtain ⟨hdegA, hmonA⟩ := adamsLucasPoly_natDegree_and_monic (R := R) (by omega : 1 ≤ a)
    obtain ⟨hdegB, hmonB⟩ := adamsLucasPoly_natDegree_and_monic (R := R) (by omega : 1 ≤ b)
    obtain ⟨hdegN, _⟩ := adamsLucasPoly_natDegree_and_monic (R := R) (by omega : 1 ≤ n)
    have hdeg_comp : ((adamsLucasPoly R a).comp (adamsLucasPoly R b)).natDegree = a * b := by
      rw [natDegree_comp_eq_mul_of_leadingCoeff_ne_zero (by omega)]
      · rw [hdegA, hdegB]
      · rw [hmonA.leadingCoeff, hmonB.leadingCoeff, one_pow, mul_one]
        exact one_ne_zero
    have hnab : n = a * b := by
      rw [← hdegN, ← hcomp, hdeg_comp]
    rcases hprime.eq_one_or_self_of_dvd a ⟨b, hnab⟩ with rfl | rfl
    · omega
    · have : a * 1 < a * b := Nat.mul_lt_mul_of_pos_left (by omega : 1 < b) (by omega : 0 < a)
      omega
  · intro hnot_prime
    rw [Nat.prime_def] at hnot_prime
    push_neg at hnot_prime
    obtain ⟨a, ha_dvd, ha_ne1, ha_nen⟩ := hnot_prime hn
    obtain ⟨b, rfl⟩ := ha_dvd
    have ha0 : a ≠ 0 := fun h => by subst h; omega
    have hb0 : b ≠ 0 := fun h => by subst h; omega
    have ha2 : 2 ≤ a := by omega
    have hb2 : 2 ≤ b := by
      by_contra hlt
      have hb1 : b = 1 := by omega
      subst hb1
      exact ha_nen (Nat.mul_one a).symm
    exact ⟨a, b, ha2, hb2, adamsLucasPoly_comp a b⟩

/-- **Strong Ritt-Degree Indecomposability (`not_isMonicPolyDecomposable_of_prime`):**
Over any `[CommRing R] [Nontrivial R]`, when `n` is prime (`n ∈ {3, 5, 7}`), `V_n ∈ R[X]` cannot
factor as `P ∘ Q` for **any** monic polynomials `P, Q ∈ R[X]` of degrees `≥ 2` (not even outside
the Chebyshev–Adams family!). -/
theorem not_isMonicPolyDecomposable_of_prime (R : Type*) [CommRing R] [Nontrivial R]
    {n : ℕ} (hp : Nat.Prime n) :
    ¬ IsMonicPolyDecomposable R n := by
  rintro ⟨P, Q, hP, hQ, hdP, hdQ, hcomp⟩
  obtain ⟨hdegN, _⟩ := adamsLucasPoly_natDegree_and_monic (R := R) hp.one_lt.le
  have hdeg_comp : (P.comp Q).natDegree = P.natDegree * Q.natDegree :=
    natDegree_comp_eq_mul_of_leadingCoeff_ne_zero (by omega)
      (by rw [hP.leadingCoeff, hQ.leadingCoeff, one_pow, mul_one]; exact one_ne_zero)
  have hfac : n = P.natDegree * Q.natDegree := by
    rw [← hdegN, ← hcomp, hdeg_comp]
  rcases hp.eq_one_or_self_of_dvd P.natDegree ⟨Q.natDegree, hfac⟩ with h1 | hself
  · omega
  · have : P.natDegree * 1 < P.natDegree * Q.natDegree :=
      Nat.mul_lt_mul_of_pos_left (by omega : 1 < Q.natDegree) (by omega : 0 < P.natDegree)
    omega

/-- Over an integral domain `[CommRing R] [IsDomain R]` (such as `ℤ`), `V_n ∈ R[X]` for prime
`n ∈ {3, 5, 7}` cannot factor as `P ∘ Q` for **any** polynomials `P, Q ∈ R[X]` of degrees `≥ 2`
whatsoever. -/
theorem not_anyPolyDecomposable_of_prime_domain (R : Type*) [CommRing R] [IsDomain R]
    {n : ℕ} (hp : Nat.Prime n) :
    ¬ ∃ P Q : Polynomial R, 2 ≤ P.natDegree ∧ 2 ≤ Q.natDegree ∧
      P.comp Q = adamsLucasPoly R n := by
  rintro ⟨P, Q, hdP, hdQ, hcomp⟩
  have hP0 : P ≠ 0 := fun h => by subst h; simp at hdP
  have hQ0 : Q ≠ 0 := fun h => by subst h; simp at hdQ
  obtain ⟨hdegN, _⟩ := adamsLucasPoly_natDegree_and_monic (R := R) hp.one_lt.le
  have hdeg_comp : (P.comp Q).natDegree = P.natDegree * Q.natDegree :=
    natDegree_comp_eq_mul_of_leadingCoeff_ne_zero (by omega)
      (mul_ne_zero (leadingCoeff_ne_zero.mpr hP0)
        (pow_ne_zero _ (leadingCoeff_ne_zero.mpr hQ0)))
  have hfac : n = P.natDegree * Q.natDegree := by
    rw [← hdegN, ← hcomp, hdeg_comp]
  rcases hp.eq_one_or_self_of_dvd P.natDegree ⟨Q.natDegree, hfac⟩ with h1 | hself
  · omega
  · have : P.natDegree * 1 < P.natDegree * Q.natDegree :=
      Nat.mul_lt_mul_of_pos_left (by omega : 1 < Q.natDegree) (by omega : 0 < P.natDegree)
    omega

/-- **Main SM Wall-2 Three-Generation Theorem (`bring_seifert_adams_primitive_generations_eq_three`):**
Over any `[CommRing R] [Nontrivial R]`, for every search horizon `N ≥ 10` (and over all `n ∈ ℕ`
unbounded), intersecting:
1. 1-component torus knot topology (`torusTwoStrandComponents n = 1`),
2. non-unknot Bring genus-`4` Seifert surface ceiling (`1 ≤ g_Seifert(T(2, n)) ≤ 4`), and
3. Chebyshev–Adams cabling indecomposability (`¬ IsAdamsCablingDecomposable R n`),
selects **uniquely `{3, 5, 7}` of exact cardinality `3`**, while the unique cabling-decomposable
member in the Bring genus-`4` window is **`9 = 3 * 3`** (`V₉ = V₃ ∘ V₃`, the 3-colour cabled
gluon carrier `T(2, 9)`), partitioning `{3, 5, 7, 9} = {3, 5, 7} ⊔ {9}` (`4 = 3 + 1`). -/
theorem bring_seifert_adams_primitive_generations_eq_three
    (R : Type*) [CommRing R] [Nontrivial R] :
    (∀ n : ℕ,
      (torusTwoStrandComponents n = 1 ∧
        1 ≤ torusTwoStrandSeifertGenus n ∧
        torusTwoStrandSeifertGenus n ≤ bringCurveGenus ∧
        ¬ IsAdamsCablingDecomposable R n) ↔
      n ∈ ({3, 5, 7} : Finset ℕ)) ∧
    (∀ n : ℕ,
      (torusTwoStrandComponents n = 1 ∧
        1 ≤ torusTwoStrandSeifertGenus n ∧
        torusTwoStrandSeifertGenus n ≤ bringCurveGenus ∧
        IsAdamsCablingDecomposable R n) ↔
      n = 9) ∧
    ({3, 5, 7} : Finset ℕ).card = 3 ∧
    IsMonicPolyDecomposable R 9 ∧
    ¬ IsMonicPolyDecomposable R 3 ∧
    ¬ IsMonicPolyDecomposable R 5 ∧
    ¬ IsMonicPolyDecomposable R 7 := by
  have hp3 : Nat.Prime 3 := by decide
  have hp5 : Nat.Prime 5 := by decide
  have hp7 : Nat.Prime 7 := by decide
  have hnp9 : ¬ Nat.Prime 9 := by decide
  have hmon3 : (adamsLucasPoly R 3).Monic :=
    (adamsLucasPoly_natDegree_and_monic (R := R) (by decide : 1 ≤ 3)).2
  have hdeg3 : (adamsLucasPoly R 3).natDegree = 3 :=
    (adamsLucasPoly_natDegree_and_monic (R := R) (by decide : 1 ≤ 3)).1
  refine ⟨?_, ?_, by decide, ?_,
    not_isMonicPolyDecomposable_of_prime R hp3,
    not_isMonicPolyDecomposable_of_prime R hp5,
    not_isMonicPolyDecomposable_of_prime R hp7⟩
  · intro n
    rw [torusTwoStrand_one_component_iff_odd]
    have hwin := odd_torus_bring_seifert_window_iff n
    constructor
    · rintro ⟨hodd, hg1, hg4, hprim⟩
      have hmem : n ∈ ({3, 5, 7, 9} : Finset ℕ) := hwin.mp ⟨hodd, hg1, hg4⟩
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem ⊢
      rcases hmem with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
      · exfalso
        exact hprim ((isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 9)).mpr hnp9)
    · intro hmem
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      rcases hmem with rfl | rfl | rfl
      · obtain ⟨hodd, hg1, hg4⟩ := hwin.mpr (by decide)
        exact ⟨hodd, hg1, hg4, fun hd =>
          (isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 3)).mp hd hp3⟩
      · obtain ⟨hodd, hg1, hg4⟩ := hwin.mpr (by decide)
        exact ⟨hodd, hg1, hg4, fun hd =>
          (isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 5)).mp hd hp5⟩
      · obtain ⟨hodd, hg1, hg4⟩ := hwin.mpr (by decide)
        exact ⟨hodd, hg1, hg4, fun hd =>
          (isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 7)).mp hd hp7⟩
  · intro n
    rw [torusTwoStrand_one_component_iff_odd]
    have hwin := odd_torus_bring_seifert_window_iff n
    constructor
    · rintro ⟨hodd, hg1, hg4, hdec⟩
      have hmem : n ∈ ({3, 5, 7, 9} : Finset ℕ) := hwin.mp ⟨hodd, hg1, hg4⟩
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      rcases hmem with rfl | rfl | rfl | rfl
      · exfalso
        exact (isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 3)).mp hdec hp3
      · exfalso
        exact (isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 5)).mp hdec hp5
      · exfalso
        exact (isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 7)).mp hdec hp7
      · rfl
    · rintro rfl
      obtain ⟨hodd, hg1, hg4⟩ := hwin.mpr (by decide)
      exact ⟨hodd, hg1, hg4,
        (isAdamsCablingDecomposable_iff_not_prime R (by decide : 2 ≤ 9)).mpr hnp9⟩
  · exact ⟨adamsLucasPoly R 3, adamsLucasPoly R 3, hmon3, hmon3, by omega, by omega,
      adamsLucasPoly_comp 3 3⟩

/-! ## §4. Satellite Alexander–Conway Cabling Factorisation & Eisenstein Certificates -/

/-- Normalized alternating Alexander polynomial `Δ̃_{T(2, n)}(X) = ∑_{k=0}^{n-1} (-1)^k X^k` of the
2-strand torus knot `T(2, n)`. -/
noncomputable def torusAlexPoly (R : Type*) [CommRing R] (n : ℕ) : Polynomial R :=
  ∑ k ∈ Finset.range n, C ((-1 : R) ^ k) * X ^ k

/-- Clearing `(X + 1)`: for odd `n = 2 g + 1`, `(X + 1) * Δ̃_{T(2, 2g+1)}(X) = X^{2g+1} + 1`. -/
theorem mul_X_add_one_torusAlexPoly_odd {R : Type*} [CommRing R] (g : ℕ) :
    (X + 1) * torusAlexPoly R (2 * g + 1) = X ^ (2 * g + 1) + 1 := by
  induction g with
  | zero =>
    simp [torusAlexPoly]
  | succ g ih =>
    have hsplit : torusAlexPoly R (2 * (g + 1) + 1) =
        torusAlexPoly R (2 * g + 1) +
          C ((-1 : R) ^ (2 * g + 1)) * X ^ (2 * g + 1) +
          C ((-1 : R) ^ (2 * g + 2)) * X ^ (2 * g + 2) := by
      unfold torusAlexPoly
      rw [show 2 * (g + 1) + 1 = (2 * g + 1) + 1 + 1 by omega,
        Finset.sum_range_succ, Finset.sum_range_succ, add_assoc]
    have hodd : (-1 : R) ^ (2 * g + 1) = -1 := by
      rw [pow_add, pow_mul, neg_one_sq, one_pow, one_mul, pow_one]
    have heven : (-1 : R) ^ (2 * g + 2) = 1 := by
      rw [show 2 * g + 2 = 2 * (g + 1) by omega, pow_mul, neg_one_sq, one_pow]
    rw [hsplit, hodd, heven, map_neg, map_one]
    linear_combination ih

/-- **Unification with Two-Strand Hecke Continuant (`Δ̃_{T(2, n)}(-q²) = [n]_{q²}`):**
Evaluating the alternating Alexander polynomial at `X = -q²` recovers the 2-strand Hecke
continuant `∑_{k=0}^{n-1} q^{2k}` identically over any `[CommRing R]`. -/
theorem torusAlexPoly_eval_neg_sq {R : Type*} [CommRing R] (n : ℕ) (q : R) :
    (torusAlexPoly R n).eval (-(q ^ 2)) = ∑ k ∈ Finset.range n, q ^ (2 * k) := by
  unfold torusAlexPoly
  rw [eval_finset_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [eval_mul, eval_C, eval_pow, eval_X]
  calc
    (-1 : R) ^ k * (-(q ^ 2)) ^ k
      = (-1 : R) ^ k * ((-1 : R) ^ k * (q ^ 2) ^ k) := by
        rw [show -(q ^ 2) = (-1 : R) * (q ^ 2) by ring, mul_pow]
    _ = ((-1 : R) * (-1 : R)) ^ k * q ^ (2 * k) := by
        rw [← mul_assoc, ← mul_pow, ← pow_mul]
    _ = q ^ (2 * k) := by norm_num

/-- **Seifert Satellite Cabling Factorisation for `T(2, 9)` (`torusAlexPoly_nine_satellite_cabling`):**
Over any `[CommRing R]`, `Δ̃_{T(2, 9)}(X)` factors into the pattern trefoil Alexander polynomial
`Δ̃_{T(2, 3)}(X) = X² - X + 1 = Φ₆(X)` times the `X ↦ X³` stretched companion factor
`Δ̃_{T(2, 3)}(X³) = X⁶ - X³ + 1 = Φ₁₈(X)`. -/
theorem torusAlexPoly_nine_satellite_cabling (R : Type*) [CommRing R] :
    torusAlexPoly R 3 = X ^ 2 - X + 1 ∧
    torusAlexPoly R 9 = (torusAlexPoly R 3) * ((torusAlexPoly R 3).comp (X ^ 3)) ∧
    (torusAlexPoly R 3).comp (X ^ 3) = X ^ 6 - X ^ 3 + 1 := by
  have h3 : torusAlexPoly R 3 = X ^ 2 - X + 1 := by
    unfold torusAlexPoly
    simp [Finset.sum_range_succ]
    ring
  have hcomp3 : (torusAlexPoly R 3).comp (X ^ 3) = X ^ 6 - X ^ 3 + 1 := by
    rw [h3]
    simp only [add_comp, sub_comp, pow_comp, X_comp, one_comp]
    ring
  refine ⟨h3, ?_, hcomp3⟩
  rw [hcomp3, h3]
  unfold torusAlexPoly
  simp [Finset.sum_range_succ]
  ring

/-- **Eisenstein Irreducibility Certificates for `Δ̃_{T(2, p)}` (`p ∈ {3, 5, 7}`) over `ℤ[U]`:**
Under the unimodular shift `X ↦ -(1 + U)`, `Δ̃_{T(2, p)}(-(1 + U))` has degree `p - 1`, leading
coefficient `1`, every intermediate coefficient divisible by `p`, and constant term `p` (not
divisible by `p²`), certifying irreducibility of `Δ̃_{T(2, 3)}`, `Δ̃_{T(2, 5)}`, and `Δ̃_{T(2, 7)}`
over `ℚ[X]` in contrast to the reducible cabled product `Δ̃_{T(2, 9)} = Φ₆ · Φ₁₈`. -/
theorem eisenstein_shifted_torusAlexPoly_3_5_7 :
    (torusAlexPoly Int 3).comp (-(1 + X)) = X ^ 2 + C 3 * X + C 3 ∧
    (torusAlexPoly Int 5).comp (-(1 + X)) =
      X ^ 4 + C 5 * X ^ 3 + C 10 * X ^ 2 + C 10 * X + C 5 ∧
    (torusAlexPoly Int 7).comp (-(1 + X)) =
      X ^ 6 + C 7 * X ^ 5 + C 21 * X ^ 4 + C 35 * X ^ 3 + C 35 * X ^ 2 + C 21 * X + C 7 := by
  have h3 : torusAlexPoly Int 3 = X ^ 2 - X + 1 :=
    (torusAlexPoly_nine_satellite_cabling Int).1
  have h5 : torusAlexPoly Int 5 = X ^ 4 - X ^ 3 + X ^ 2 - X + 1 := by
    unfold torusAlexPoly; simp [Finset.sum_range_succ]; ring
  have h7 : torusAlexPoly Int 7 = X ^ 6 - X ^ 5 + X ^ 4 - X ^ 3 + X ^ 2 - X + 1 := by
    unfold torusAlexPoly; simp [Finset.sum_range_succ]; ring
  refine ⟨?_, ?_, ?_⟩
  · rw [h3]; simp only [add_comp, sub_comp, pow_comp, X_comp, one_comp, map_ofNat]; ring
  · rw [h5]; simp only [add_comp, sub_comp, pow_comp, X_comp, one_comp, map_ofNat]; ring
  · rw [h7]; simp only [add_comp, sub_comp, pow_comp, X_comp, one_comp, map_ofNat]; ring

/-- **Honest Zero-Instance Premise Carrier (`BringSeifertVsHolomorphicAutGenerationPremise`):**
Isolates the remaining geometric step of Standard Model Wall 2 (`selected = "none"`, `0` global
instances): proving from first principles of the QOU 3-manifold / Bring fibration that elementary
fermion generations are classified by topological Seifert-embedded Adams-cabling-primitive 2-strand
torus carriers on `Σ_Bring` (`1 ≤ g_Seifert ≤ 4` and `¬ IsAdamsCablingDecomposable`, yielding
`{3, 5, 7}` of count `3`, with `9 = 3 * 3` assigned to the 3-colour cabled gluon carrier `T(2, 9)`)
rather than by global holomorphic `Aut(Σ_Bring) ≅ S₅` cyclic subgroup embeddings (`{3, 5}` of
count `2`). -/
class BringSeifertVsHolomorphicAutGenerationPremise (R : Type*) [CommRing R] [Nontrivial R] :
    Type where
  /-- Physical fermion generation winding indices on Bring's curve. -/
  generationWindings : Finset ℕ
  /-- Every generation winding arises from a 1-component Adams-cabling-primitive Seifert carrier
  on Bring's genus-4 curve. -/
  generation_eq_seifert_adams_primitive :
    ∀ n : ℕ, n ∈ generationWindings ↔
      (torusTwoStrandComponents n = 1 ∧
        1 ≤ torusTwoStrandSeifertGenus n ∧
        torusTwoStrandSeifertGenus n ≤ bringCurveGenus ∧
        ¬ IsAdamsCablingDecomposable R n)

/-- Conditional consequence: under `BringSeifertVsHolomorphicAutGenerationPremise`, the fermion
generation set is uniquely `{3, 5, 7}` of cardinality `3`. -/
theorem generation_count_eq_three_of_premise (R : Type*) [CommRing R] [Nontrivial R]
    [P : BringSeifertVsHolomorphicAutGenerationPremise R] :
    P.generationWindings = ({3, 5, 7} : Finset ℕ) ∧ P.generationWindings.card = 3 := by
  have hmain := (bring_seifert_adams_primitive_generations_eq_three R).1
  have heq : P.generationWindings = ({3, 5, 7} : Finset ℕ) := by
    ext n
    rw [P.generation_eq_seifert_adams_primitive, hmain]
  exact ⟨heq, by rw [heq]; decide⟩

end QOU.EightfoldWay.Wall2AdamsCabling
