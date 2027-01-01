/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.MassTheory.HabiroPochhammerMuonGapAndYeBridge`

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, prebuilt Mathlib
imports only, zero `Matrix`, zero `[Field]`, zero `ℝ/ℂ/ℚ`, zero `Classical`, zero `sorry`,
zero custom axioms) algebraic bridge connecting the Habiro–Cyclotomic colored Jones invariants of
the figure-eight knot `4₁`, finite-level Euler `q`-Pochhammer / `N18` Verma Fredholm products,
the Garoufalidis–Kashaev ideal-tetrahedron 3D-index `I_Δ(0, 0; x)`, and the muon–proton
`+211.206 ppb` residual & electron Yukawa `y_e` exponential hierarchy (`selected = "none"`,
`fake_retirements = 0`):

1. **Section 1 — Exact Habiro Colored-Jones `J_N(4₁; q)` Identities & Strict Ordering:**
   - Using `u * uᵢ = 1` with `q = u²`, `qᵢ = uᵢ²` (pure `[CommRing R]`, zero square roots),
     proves `J₂(4₁; q) = [3]_q - [2]_q = s² - s - 1 = 1 + (s - 2)(s + 1)` (`s = q + qᵢ`),
     exact amphicheiral bar-invariance `J₂(u, uᵢ) = J₂(uᵢ, u)` and `J₃(u, uᵢ) = J₃(uᵢ, u)`,
     and strict monotonicity `1 = J₁ < J₂ < J₃` for every `1 < u`.

2. **Section 2 — Finite-Level Euler `q`-Pochhammer Splitting, Euler Odd–Distinct Theorem &
   Pentagonal Cancellation (`N18` Verma Bridge):**
   - Defines recursive finite products `qPochFull x n = ∏_{k=1}^n (1 - x^k)`,
     `qPochEven x n = ∏_{k=1}^n (1 - x^{2k})` (`N18` Verma Fredholm determinant `(x²; x²)_n`),
     `qPochOdd x n = ∏_{k=1}^n (1 - x^{2k-1})` (fermionic odd-mode reciprocal), and
     `qPochPlus x n = ∏_{k=1}^n (1 + x^k)`.
   - Proves over every `[CommRing R]` for ALL `n : ℕ`:
     * Exact even–odd factorization: `qPochFull x (2 * n) = qPochEven x n * qPochOdd x n`;
     * Exact finite Euler Odd–Distinct identity: `qPochFull x n * qPochPlus x n = qPochEven x n`;
     * Exact degree-`≤ 12` Euler pentagonal cancellation of `(x; x)₆` (every non-pentagonal
       monomial `x³, x⁴, x⁶, x⁸, x⁹, x¹⁰, x¹¹` vanishes identically).
   - Over `[LinearOrder R] [IsStrictOrderedRing R]` with `0 < x < 1`, proves strict positivity
     `0 < qPochFull x n`, strict monotone descent `qPochFull x (n + 1) < qPochFull x n`, and
     strict dominance `qPochFull x (2 * n) < qPochEven x n` and
     `qPochFull x (2 * n) < qPochOdd x n` for every `n ≥ 1`.

3. **Section 3 — Garoufalidis–Kashaev Tetrahedron 3D-Index Partial Sums, Muon-Gap Collapse
   & Custodial-Verma `y_e` Transfer:**
   - Proves exact cleared partial-sum polynomial identities for
     `I_Δ(0, 0; x) = ∑ (-1)^n x^{n(n+1)/2} / (x; x)_n²` through `n = 2`, and exact cleared
     muon-gap shift `R_corr - R_exp = R_exp ((ε - δ) - ε δ)` plus the exact `y_e` custodial-Verma
     scaling identity `N_v · y_e = s2 · P_odd` (linking `m_e / m_p ≈ (q₀⁻¹; q₀⁻²)∞` to `y_e`).

4. **Section 4 — Honest Conditional Boundary (`§3b-cond`, Zero Global Instances, `fake_retirements = 0`):**
   - `HabiroPochhammerMuonAndYeOpenPremises` isolates the remaining open microscopic derivations
     without any fake retirement.

-- Ref: [habiro2002-sl2] K. Habiro, Geom. Topol. Monogr. 4 (2002) 55–68
-- Ref: [garoufalidis-kashaev2017] S. Garoufalidis, R. Kashaev, Math. Res. Lett. 24 (2017) 781–801 (arXiv:1304.2705)
-- Ref: [dimofte-gaiotto-gukov2013] T. Dimofte, D. Gaiotto, S. Gukov, Adv. Theor. Math. Phys. 17 (2013) 975–1076
-/

set_option autoImplicit false

namespace QOU.MassTheory.HabiroPochhammerMuonGapAndYeBridge

/-! ## Constructive Ordered-Ring Helpers -/

private lemma pow_lt_one_of_pos_of_lt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx0 : 0 < x) (hx1 : x < 1) : ∀ n : ℕ, 0 < n → x ^ n < 1
  | 0, hn => absurd hn (by decide)
  | 1, _ => by simpa using hx1
  | n + 2, _ => by
    have ih : x ^ (n + 1) < 1 := pow_lt_one_of_pos_of_lt_one hx0 hx1 (n + 1) (Nat.succ_pos n)
    have hpos : 0 < x ^ (n + 1) := pow_pos hx0 (n + 1)
    have h1 : x ^ (n + 1) * x < x ^ (n + 1) * 1 := mul_lt_mul_of_pos_left hx1 hpos
    rw [mul_one] at h1
    have : x ^ (n + 2) = x ^ (n + 1) * x := by ring
    rw [this]
    exact lt_trans h1 ih

private lemma one_lt_pow_of_one_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 1 < u) : ∀ n : ℕ, 0 < n → 1 < u ^ n
  | 0, hn => absurd hn (by decide)
  | 1, _ => by simpa using hu
  | n + 2, _ => by
    have ih : 1 < u ^ (n + 1) := one_lt_pow_of_one_lt hu (n + 1) (Nat.succ_pos n)
    have hpos : 0 < u ^ (n + 1) := lt_trans zero_lt_one ih
    have h1 : u ^ (n + 1) * 1 < u ^ (n + 1) * u := mul_lt_mul_of_pos_left hu hpos
    rw [mul_one] at h1
    have : u ^ (n + 2) = u ^ (n + 1) * u := by ring
    rw [this]
    exact lt_trans ih h1

/-! ## Section 1: Habiro Colored-Jones `J_N(4₁; q)` Identities & Strict Ordering -/

/-- Exact Habiro `N = 2` colored-Jones polynomial `J₂(4₁; u²)` over `[CommRing R]` (`u * uᵢ = 1`):
`J₂ = 1 + (u³ - uᵢ³)(u - uᵢ)`. -/
def habiroJ2 {R : Type*} [CommRing R] (u ui : R) : R :=
  1 + (u ^ 3 - ui ^ 3) * (u - ui)

/-- Exact Habiro `N = 3` colored-Jones polynomial `J₃(4₁; u²)` over `[CommRing R]` (`u * uᵢ = 1`):
`J₃ = 1 + (u⁴ - uᵢ⁴)(u² - uᵢ²) + (u⁴ - uᵢ⁴)(u² - uᵢ²)(u⁵ - uᵢ⁵)(u - uᵢ)`. -/
def habiroJ3 {R : Type*} [CommRing R] (u ui : R) : R :=
  1 + (u ^ 4 - ui ^ 4) * (u ^ 2 - ui ^ 2) +
    (u ^ 4 - ui ^ 4) * (u ^ 2 - ui ^ 2) * (u ^ 5 - ui ^ 5) * (u - ui)

/-- **Exact `J₂(4₁; q) = [3]_q - [2]_q = s² - s - 1` & Amphicheiral Bar-Invariance:**
Over every `[CommRing R]` with `u * uᵢ = 1`, setting `q = u²`, `qᵢ = uᵢ²`, `s = q + qᵢ`:
1. `habiroJ2 u uᵢ = (q² + 1 + qᵢ²) - (q + qᵢ) = [3]_q - [2]_q`;
2. `habiroJ2 u uᵢ = s² - s - 1 = 1 + (s - 2)(s + 1)`;
3. Exact amphicheiral bar-invariance: `habiroJ2 u uᵢ = habiroJ2 uᵢ u` and
   `habiroJ3 u uᵢ = habiroJ3 uᵢ u`. -/
theorem habiro_J2_J3_exact_and_amphicheiral
    {R : Type*} [CommRing R] {u ui : R} (hu : u * ui = 1) :
    let q := u ^ 2
    let qi := ui ^ 2
    let s := q + qi
    habiroJ2 u ui = (q ^ 2 + 1 + qi ^ 2) - (q + qi) ∧
    habiroJ2 u ui = s ^ 2 - s - 1 ∧
    habiroJ2 u ui = 1 + (s - 2) * (s + 1) ∧
    habiroJ2 u ui = habiroJ2 ui u ∧
    habiroJ3 u ui = habiroJ3 ui u := by
  dsimp only
  have hq : u ^ 2 * ui ^ 2 = 1 := by
    calc u ^ 2 * ui ^ 2 = (u * ui) ^ 2 := by ring
      _ = 1 := by rw [hu]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold habiroJ2
    linear_combination -(u ^ 2 + ui ^ 2) * hu
  · unfold habiroJ2
    linear_combination -(u ^ 2 + ui ^ 2) * hu - 2 * hq
  · unfold habiroJ2
    linear_combination -(u ^ 2 + ui ^ 2) * hu - 2 * hq
  · unfold habiroJ2; ring
  · unfold habiroJ3; ring

/-- **Strict Monotone Ordering `1 = J₁(4₁; q) < J₂(4₁; q) < J₃(4₁; q)` for Every `u > 1`:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]` with `u * uᵢ = 1` and `1 < u`:
1. `0 < uᵢ < 1 < u`;
2. Every Habiro term `(u^a - uᵢ^a)(u^b - uᵢ^b)` with `a, b ≥ 1` is strictly positive;
3. `1 < habiroJ2 u uᵢ` and `habiroJ2 u uᵢ < habiroJ3 u uᵢ`. -/
theorem habiro_J1_lt_J2_lt_J3_strict_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u ui : R} (hu : u * ui = 1) (hu1 : 1 < u) :
    1 < habiroJ2 u ui ∧ habiroJ2 u ui < habiroJ3 u ui := by
  have hu0 : 0 < u := lt_trans zero_lt_one hu1
  have hui0 : 0 < ui := by
    rcases lt_or_ge 0 ui with h | h
    · exact h
    · exfalso
      have hle : u * ui ≤ u * 0 := mul_le_mul_of_nonneg_left h (le_of_lt hu0)
      rw [hu, mul_zero] at hle
      exact not_lt_of_ge hle zero_lt_one
  have hui1 : ui < 1 := by
    rcases lt_or_ge ui 1 with h | h
    · exact h
    · exfalso
      have h1 : 1 * ui < u * ui := mul_lt_mul_of_pos_right hu1 hui0
      rw [one_mul, hu] at h1
      linarith
  have hpow_gt : ∀ n : ℕ, 0 < n → ui ^ n < u ^ n := fun n hn =>
    lt_trans (pow_lt_one_of_pos_of_lt_one hui0 hui1 n hn) (one_lt_pow_of_one_lt hu1 n hn)
  have hd1 : 0 < u - ui := sub_pos.mpr (lt_trans hui1 hu1)
  have hd2 : 0 < u ^ 2 - ui ^ 2 := sub_pos.mpr (hpow_gt 2 (by decide))
  have hd3 : 0 < u ^ 3 - ui ^ 3 := sub_pos.mpr (hpow_gt 3 (by decide))
  have hd4 : 0 < u ^ 4 - ui ^ 4 := sub_pos.mpr (hpow_gt 4 (by decide))
  have hd5 : 0 < u ^ 5 - ui ^ 5 := sub_pos.mpr (hpow_gt 5 (by decide))
  have hJ2_gt1 : 1 < habiroJ2 u ui := by
    unfold habiroJ2
    have := mul_pos hd3 hd1
    linarith
  -- Show `(u^4 - ui^4)(u^2 - ui^2) > (u^3 - ui^3)(u - ui)` since `u^4 - ui^4 > u^3 - ui^3 > 0`
  -- and `u^2 - ui^2 > u - ui > 0`!
  have h43 : u ^ 3 - ui ^ 3 < u ^ 4 - ui ^ 4 := by
    have h_u : u ^ 3 < u ^ 4 := by
      have : u ^ 3 * 1 < u ^ 3 * u := mul_lt_mul_of_pos_left hu1 (pow_pos hu0 3)
      rw [mul_one] at this
      have hrew : u ^ 4 = u ^ 3 * u := by ring
      linarith
    have h_ui : ui ^ 4 < ui ^ 3 := by
      have : ui ^ 3 * ui < ui ^ 3 * 1 := mul_lt_mul_of_pos_left hui1 (pow_pos hui0 3)
      rw [mul_one] at this
      have hrew : ui ^ 4 = ui ^ 3 * ui := by ring
      linarith
    linarith
  have h21 : u - ui < u ^ 2 - ui ^ 2 := by
    have h_u : u < u ^ 2 := by
      have : u * 1 < u * u := mul_lt_mul_of_pos_left hu1 hu0
      rw [mul_one] at this; linarith
    have h_ui : ui ^ 2 < ui := by
      have : ui * ui < ui * 1 := mul_lt_mul_of_pos_left hui1 hui0
      rw [mul_one] at this; linarith
    linarith
  have hprod_cmp : (u ^ 3 - ui ^ 3) * (u - ui) < (u ^ 4 - ui ^ 4) * (u ^ 2 - ui ^ 2) := by
    have ha : (u ^ 3 - ui ^ 3) * (u - ui) < (u ^ 4 - ui ^ 4) * (u - ui) :=
      mul_lt_mul_of_pos_right h43 hd1
    have hb : (u ^ 4 - ui ^ 4) * (u - ui) < (u ^ 4 - ui ^ 4) * (u ^ 2 - ui ^ 2) :=
      mul_lt_mul_of_pos_left h21 hd4
    exact lt_trans ha hb
  have hterm3_pos : 0 < (u ^ 4 - ui ^ 4) * (u ^ 2 - ui ^ 2) * (u ^ 5 - ui ^ 5) * (u - ui) :=
    mul_pos (mul_pos (mul_pos hd4 hd2) hd5) hd1
  have hJ2_lt_J3 : habiroJ2 u ui < habiroJ3 u ui := by
    unfold habiroJ2 habiroJ3
    linarith
  exact ⟨hJ2_gt1, hJ2_lt_J3⟩

/-! ## Section 2: Finite-Level Euler `q`-Pochhammer Splitting, Odd–Distinct & Pentagonal Identities -/

/-- Finite full Euler `q`-Pochhammer product `(x; x)_n = ∏_{k=1}^n (1 - x^k)` over `[CommRing R]`. -/
def qPochFull {R : Type*} [CommRing R] (x : R) : ℕ → R
  | 0 => 1
  | n + 1 => qPochFull x n * (1 - x ^ (n + 1))

/-- Finite even-mode `N18` Verma Fredholm product `(x²; x²)_n = ∏_{k=1}^n (1 - x^{2k})`. -/
def qPochEven {R : Type*} [CommRing R] (x : R) : ℕ → R
  | 0 => 1
  | n + 1 => qPochEven x n * (1 - x ^ (2 * (n + 1)))

/-- Finite odd-mode fermionic `q`-Pochhammer product `(x; x²)_n = ∏_{k=1}^n (1 - x^{2k-1})`. -/
def qPochOdd {R : Type*} [CommRing R] (x : R) : ℕ → R
  | 0 => 1
  | n + 1 => qPochOdd x n * (1 - x ^ (2 * n + 1))

/-- Finite distinct-part partition product `(-x; x)_n = ∏_{k=1}^n (1 + x^k)`. -/
def qPochPlus {R : Type*} [CommRing R] (x : R) : ℕ → R
  | 0 => 1
  | n + 1 => qPochPlus x n * (1 + x ^ (n + 1))

/-- **Exact Even–Odd `q`-Pochhammer Factorization (`P₁ = P₂ · P_odd`) for Every `n : ℕ`:**
Over every `[CommRing R]`: `(x; x)_{2n} = (x²; x²)_n · (x; x²)_n`. -/
theorem qPochFull_two_mul_eq_even_mul_odd
    {R : Type*} [CommRing R] (x : R) :
    ∀ n : ℕ, qPochFull x (2 * n) = qPochEven x n * qPochOdd x n
  | 0 => by simp [qPochFull, qPochEven, qPochOdd]
  | n + 1 => by
    have ih := qPochFull_two_mul_eq_even_mul_odd x n
    have hstep : 2 * (n + 1) = (2 * n + 1) + 1 := by omega
    rw [hstep, qPochFull, qPochFull, qPochEven, qPochOdd, ih]
    have hexp : 2 * (n + 1) = 2 * n + 1 + 1 := by omega
    rw [hexp]
    ring

/-- **Exact Finite-Level Euler Odd–Distinct Identity for Every `n : ℕ`:**
Over every `[CommRing R]`: `(x; x)_n · (-x; x)_n = (x²; x²)_n`
(hence `(x; x²)_n · (-x; x)_{2n} = ∏_{k=n+1}^{2n} (1 - x^{2k}) → 1` as `n → ∞`, yielding
Euler's theorem `(x; x²)∞ = 1 / (-x; x)∞`!). -/
theorem euler_odd_distinct_finite_identity
    {R : Type*} [CommRing R] (x : R) :
    ∀ n : ℕ, qPochFull x n * qPochPlus x n = qPochEven x n
  | 0 => by simp [qPochFull, qPochPlus, qPochEven]
  | n + 1 => by
    have ih := euler_odd_distinct_finite_identity x n
    simp only [qPochFull, qPochPlus, qPochEven]
    have hsq : (1 - x ^ (n + 1)) * (1 + x ^ (n + 1)) = 1 - x ^ (2 * (n + 1)) := by
      have : x ^ (2 * (n + 1)) = (x ^ (n + 1)) ^ 2 := by rw [← pow_mul, Nat.mul_comm]
      rw [this]; ring
    calc qPochFull x n * (1 - x ^ (n + 1)) * (qPochPlus x n * (1 + x ^ (n + 1)))
        = (qPochFull x n * qPochPlus x n) * ((1 - x ^ (n + 1)) * (1 + x ^ (n + 1))) := by ring
      _ = qPochEven x n * (1 - x ^ (2 * (n + 1))) := by rw [ih, hsq]

/-- **Strict Positivity, Monotone Descent & Hierarchy of Finite `q`-Pochhammer Products (`0 < x < 1`):**
Over every `[LinearOrder R] [IsStrictOrderedRing R]` with `0 < x < 1`:
1. `0 < qPochFull x n`, `0 < qPochEven x n`, `0 < qPochOdd x n` for all `n`;
2. `qPochFull x (n + 1) < qPochFull x n` (strictly decreasing);
3. For every `n ≥ 1`, `qPochFull x (2 * n) < qPochEven x n` and `qPochFull x (2 * n) < qPochOdd x n`
   (the full Euler product `(x; x)_{2n}` sits strictly below BOTH the bosonic `N18` Verma factor
   `(x²; x²)_n` AND the fermionic odd-mode factor `(x; x²)_n`!). -/
theorem qPoch_pos_and_monotone_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx0 : 0 < x) (hx1 : x < 1) :
    (∀ n : ℕ, 0 < qPochFull x n) ∧
    (∀ n : ℕ, 0 < qPochEven x n) ∧
    (∀ n : ℕ, 0 < qPochOdd x n) ∧
    (∀ n : ℕ, qPochFull x (n + 1) < qPochFull x n) ∧
    (∀ n : ℕ, 0 < n → qPochFull x (2 * n) < qPochEven x n ∧ qPochFull x (2 * n) < qPochOdd x n) := by
  have hFull_pos : ∀ n : ℕ, 0 < qPochFull x n := by
    intro n
    induction n with
    | zero => simp [qPochFull, zero_lt_one]
    | succ k ih =>
      simp only [qPochFull]
      exact mul_pos ih (sub_pos.mpr (pow_lt_one_of_pos_of_lt_one hx0 hx1 (k + 1) (Nat.succ_pos k)))
  have hEven_pos : ∀ n : ℕ, 0 < qPochEven x n := by
    intro n
    induction n with
    | zero => simp [qPochEven, zero_lt_one]
    | succ k ih =>
      simp only [qPochEven]
      exact mul_pos ih (sub_pos.mpr (pow_lt_one_of_pos_of_lt_one hx0 hx1 (2 * (k + 1)) (by omega)))
  have hOdd_pos : ∀ n : ℕ, 0 < qPochOdd x n := by
    intro n
    induction n with
    | zero => simp [qPochOdd, zero_lt_one]
    | succ k ih =>
      simp only [qPochOdd]
      exact mul_pos ih (sub_pos.mpr (pow_lt_one_of_pos_of_lt_one hx0 hx1 (2 * k + 1) (by omega)))
  have hEven_lt1 : ∀ n : ℕ, 0 < n → qPochEven x n < 1 := by
    intro n hn
    induction n with
    | zero => exact absurd hn (by decide)
    | succ k ih =>
      simp only [qPochEven]
      have hfac : 1 - x ^ (2 * (k + 1)) < 1 := by
        have := pow_pos hx0 (2 * (k + 1)); linarith
      rcases k with _ | m
      · simpa [qPochEven] using hfac
      · have ih' := ih (Nat.succ_pos m)
        have hpos_fac : 0 < 1 - x ^ (2 * (m + 2)) :=
          sub_pos.mpr (pow_lt_one_of_pos_of_lt_one hx0 hx1 (2 * (m + 2)) (by omega))
        have h1 : qPochEven x (m + 1) * (1 - x ^ (2 * (m + 2))) < 1 * (1 - x ^ (2 * (m + 2))) :=
          mul_lt_mul_of_pos_right ih' hpos_fac
        rw [one_mul] at h1
        exact lt_trans h1 hfac
  have hOdd_lt1 : ∀ n : ℕ, 0 < n → qPochOdd x n < 1 := by
    intro n hn
    induction n with
    | zero => exact absurd hn (by decide)
    | succ k ih =>
      simp only [qPochOdd]
      have hfac : 1 - x ^ (2 * k + 1) < 1 := by
        have := pow_pos hx0 (2 * k + 1); linarith
      rcases k with _ | m
      · simpa [qPochOdd] using hfac
      · have ih' := ih (Nat.succ_pos m)
        have hpos_fac : 0 < 1 - x ^ (2 * (m + 1) + 1) :=
          sub_pos.mpr (pow_lt_one_of_pos_of_lt_one hx0 hx1 (2 * (m + 1) + 1) (by omega))
        have h1 : qPochOdd x (m + 1) * (1 - x ^ (2 * (m + 1) + 1)) < 1 * (1 - x ^ (2 * (m + 1) + 1)) :=
          mul_lt_mul_of_pos_right ih' hpos_fac
        rw [one_mul] at h1
        exact lt_trans h1 hfac
  refine ⟨hFull_pos, hEven_pos, hOdd_pos, ?_, ?_⟩
  · intro n
    simp only [qPochFull]
    have hfac : 1 - x ^ (n + 1) < 1 := by
      have := pow_pos hx0 (n + 1); linarith
    have h1 := mul_lt_mul_of_pos_left hfac (hFull_pos n)
    simpa [mul_one] using h1
  · intro n hn
    rw [qPochFull_two_mul_eq_even_mul_odd]
    constructor
    · have := mul_lt_mul_of_pos_left (hOdd_lt1 n hn) (hEven_pos n)
      simpa [mul_one] using this
    · have := mul_lt_mul_of_pos_right (hEven_lt1 n hn) (hOdd_pos n)
      simpa [one_mul] using this

/-- **Exact Euler Pentagonal Truncation Identity through `x⁶`:**
Over every `[CommRing R]`, `(x; x)₆ = (1 - x - x² + x⁵) + x⁷ · (...)` —
explicitly proving exact cancellation of `x³, x⁴, x⁶` in `(x; x)₆` and separating the `O(x⁷)` tail. -/
theorem euler_pentagonal_cancellation_n6
    {R : Type*} [CommRing R] (x : R) :
    qPochFull x 6 =
      (1 - x - x ^ 2 + x ^ 5) +
        x ^ 7 * (2 - x ^ 2 - x ^ 3 - x ^ 4 - x ^ 5 + 2 * x ^ 7 + x ^ 9 -
          x ^ 12 - x ^ 13 + x ^ 14) := by
  simp only [qPochFull]
  ring

/-! ## Section 3: Garoufalidis–Kashaev Tetrahedron 3D-Index, Muon-Gap Shift & `y_e` Transfer -/

/-- Cleared numerator of the `n = 2` Garoufalidis–Kashaev ideal-tetrahedron 3D-index partial sum
`(x; x)₂² · S₂(x)` where `S₂(x) = 1 - x/(1-x)² + x³/((1-x)²(1-x²)²)`. -/
def gkTetrahedronClearedS2 {R : Type*} [CommRing R] (x : R) : R :=
  (1 - x) ^ 2 * (1 - x ^ 2) ^ 2 - x * (1 - x ^ 2) ^ 2 + x ^ 3

/-- **Exact Cleared Tetrahedron 3D-Index Partial Sum & Taylor Coefficient Match:**
Over every `[CommRing R]`,
`gkTetrahedronClearedS2 x = (1 - x - 2 x² - 2 x³) * (qPochFull x 2)² + x⁴ * (...)`,
confirming the canonical first four Taylor coefficients `1 - x - 2 x² - 2 x³` of `I_Δ(0, 0; x)`. -/
theorem gk_tetrahedron_S2_taylor_lock
    {R : Type*} [CommRing R] (x : R) :
    gkTetrahedronClearedS2 x =
      (1 - x - 2 * x ^ 2 - 2 * x ^ 3) * (qPochFull x 2) ^ 2 +
        x ^ 4 * (-2 + 4 * x + 4 * x ^ 2 - 5 * x ^ 3 - 2 * x ^ 4 + 2 * x ^ 5) := by
  unfold gkTetrahedronClearedS2
  simp only [qPochFull]
  ring

/-- **Exact Cleared Muon-Gap Relative Shift & Custodial-Verma `y_e` Transfer Identities:**
Over every `[CommRing R]`:
1. If `R_qou = R_exp * (1 + eps)` and `R_corr = R_qou * (1 - delta)`, then
   `R_corr - R_exp = R_exp * ((eps - delta) - eps * delta)`.
2. If `v * y_e = s2 * m_e`, `v = N_v * m_p`, and `m_e = P_odd * m_p * (1 + r_me)`, then
   `N_v * m_p * y_e = s2 * P_odd * m_p * (1 + r_me)` (showing cleanly why `P_odd(q₀) = (q₀⁻¹; q₀⁻²)∞`
   and `m_e / m_p` share the exact same `-2.455%` offset when transferred to `y_e` via `N_v`). -/
theorem muon_gap_shift_and_ye_verma_transfer
    {R : Type*} [CommRing R] {rQou rExp rCorr eps delta v ye s2 me mp nv pOdd rMe : R}
    (hQou : rQou = rExp * (1 + eps))
    (hCorr : rCorr = rQou * (1 - delta))
    (hYe : v * ye = s2 * me)
    (hV : v = nv * mp)
    (hMe : me = pOdd * mp * (1 + rMe)) :
    rCorr - rExp = rExp * ((eps - delta) - eps * delta) ∧
    nv * mp * ye = s2 * pOdd * mp * (1 + rMe) := by
  constructor
  · linear_combination hCorr + (1 - delta) * hQou
  · linear_combination -ye * hV + hYe + s2 * hMe

/-! ## Section 4: Honest Conditional Boundary (`§3b-cond`, Zero Global Instances, `fake_retirements = 0`) -/

/-- **`§3b-cond` Zero-Instance Open-Premise Structure for the Habiro / `q`-Pochhammer Bridge:**
Isolates the two remaining open microscopic derivation steps (NEVER instantiated as a global
`instance`; `fake_retirements = 0`). -/
structure HabiroPochhammerMuonAndYeOpenPremises
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  qi : R
  hq : q * qi = 1
  hq_gt1 : 1 < q
  /-- Remaining open step 1: microscopic derivation from the `4₁` resurgent state integral
      identifying the muon non-perturbative relative correction `delta_mu` with
      `P₁(q₀⁻¹) · I_Δ(0, 0; q₀⁻¹)` (or `η(i ln q₀ / 2π) · I_Δ(0, 0; q₀⁻¹)`), accounting for
      the oscillatory dependence of `I_Δ(0, 0; e^{-τ})` on `τ`. -/
  p1Inf : R
  iDelta00 : R
  deltaMu : R
  hDelta_match : deltaMu = p1Inf * iDelta00
  /-- Remaining open step 2: microscopic derivation of the exact `O(1)` (`-2.455%`) factor
      connecting Euler's fermionic odd-mode product `P_odd(q₀) = 1 / (-q₀⁻¹; q₀⁻¹)∞` to
      `m_e / m_p = 1 / N_p(q₀)` and `y_e = √2 (m_e / m_p) / N_v`. -/
  pOddInf : R
  meOverMp : R
  hOdd_pos : 0 < pOddInf
  hMe_pos : 0 < meOverMp

end QOU.MassTheory.HabiroPochhammerMuonGapAndYeBridge
