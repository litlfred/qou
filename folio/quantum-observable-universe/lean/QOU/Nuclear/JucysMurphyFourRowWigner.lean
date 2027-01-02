import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Four-Row Jucys–Murphy `[k⁴]` `A = 16` Zero-Crossing, `q`-Wigner `SU(4)` Cusp & Betti Filtration

Bean `qou-5p3j` (companion compute accelerator `qou-ca3j`).

This module formalizes — purely over `[CommRing R]`, noncommutative associative `R`-algebras
`[Ring A] [Algebra R A]`, strict linearly ordered commutative rings
`[CommRing L] [LinearOrder L] [IsStrictOrderedRing L]`, and `ℤ` (`0` `ℝ`/`ℂ` imports, `0` `[Field]`
binders, `0` `field_simp`, `0` `classical`, `0` `sorry`, `0` custom axioms, `outside boundary: 0`)
— the four algebraic pillars governing four-row spin–isospin Hecke representations across composite
nuclei:

1. **Master `d`-State Pauli Sandwich & Coester Floor Identity (Theorem 3.1):**
   - Over `[CommRing R]` with invertible Hecke parameter `q : Rˣ`, defines `qPow q m := ↑(q ^ m)`,
     `hStep q := q - q⁻¹`, and the balanced Laurent `q`-integer `qInt q m := [m]_q ∈ R` for all
     `m : ℤ` without dividing by `h`.
   - Proves `h_mul_qInt : h * [m]_q = q^m - q^{-m}`, `qInt_unit_one : [m]_1 = m`, the Coester-floor
     remainder identity `pauliNum q d - hStep q * qInt q d = 2 * qPow q (-(d : ℤ))`
     (`(q^d + q^{-d}) - h [d]_q = 2 q^{-d}`), the universal consecutive-multiplicity determinant
     `pauliNum q d * qInt q (d + 1) - pauliNum q (d + 1) * qInt q d = 2`, and the cleared rank-1
     antisymmetrizer sandwich `pauli_sandwich_cleared`.
   - Over `[CommRing L] [LinearOrder L] [IsStrictOrderedRing L]` with `(1 : L) < (q : L)`, proves
     for every `d ≥ 1` (and explicitly at `d = 4` for `A = 5` and `d = 16` for `A = 17`) that the
     finite-`d` Pauli penalty strictly exceeds both the classical `1 / d` baseline
     (`2 * [d]_q < d * (q^d + q^{-d})`) and the nonzero asymptotic Coester floor `h / 2 > 0`
     (`h * [d]_q < q^d + q^{-d}`), while decreasing strictly with `d`.

2. **All-Pairs Jucys–Murphy Reflection Decomposition & `[k, k, k, k]` `A = 16` Sign Reversal
   (Theorem 3.2):**
   - Over any noncommutative associative `R`-algebra `[Ring A] [Algebra R A]` with invertible
     braid generators `σ : ℕ → Aˣ` satisfying the balanced Hecke relation
     `(σ i : A) * (σ i : A) = 1 + h • (σ i : A)`, constructs the multiplicative Jucys–Murphy
     elements `J₁ = 1`, `J_{m+1} = σ_m J_m σ_m` and positive/negative braided reflections
     `T_{(i,m)}^±`, and proves by induction:
     `J_m - 1 = h • ∑_{i < m-1} T_{(i,m)}^+`, `1 - J_m⁻¹ = h • ∑_{i < m-1} T_{(i,m)}^-`, and
     `J_m - J_m⁻¹ = h • ∑_{i < m-1} (T_{(i,m)}^+ + T_{(i,m)}^-)`.
   - Proves over `[CommRing R]` that summing `[2(c - r)]_q` across the four spin–isospin rows
     `r ∈ {1, 2, 3, 4}` yields `[2c - 5]_q * [4]_q` (and `h * [2c - 5]_q * [4]_q` for
     `∑_{r=1}^4 (q^{2(c-r)} - q^{-2(c-r)})`), while summing over `k` closed `α`-columns
     `c = 1, …, k` yields the exact closed form
     `2 S_α(k; q) = -[4]_q * [k]_q * [k - 4]_q`.
   - Proves over any ordered ring with `q > 1`:
     * `S_α(k; q) > 0` (net attractive) for `k ∈ {1, 2, 3}` (`A = 4, 8, 12`: `⁴He, ⁸Be, ¹²C`),
     * `S_α(4; q) = 0` identically for **all** `q : Rˣ` in **any** `[CommRing R]` (`A = 16`: `¹⁶O`),
     * `S_α(k; q) < 0` (strictly repulsive) for **all** `k ≥ 5` (`A = 20, 24, …`).

3. **General Four-Row Nuclide Trace & `q`-Wigner `SU(4)` Supermultiplet Cusp Factorization
   (Theorem 3.3):**
   - For arbitrary four-row spin–isospin occupancies `(n₁, n₂, n₃, n₄)` (`{n↑, n↓, p↑, p↓}`), proves
     over `[CommRing R]` that the all-cells Jucys–Murphy eigenvalue sum satisfies
     `2 S_JM(n₁, n₂, n₃, n₄; q) = -([n₁]_q [n₁ - 1]_q + [n₂]_q [n₂ - 3]_q + [n₃]_q [n₃ - 5]_q + [n₄]_q [n₄ - 7]_q)`,
     reducing at `(k, k, k, k)` to `-[4]_q [k]_q [k - 4]_q`.
   - Proves over `[CommRing R]` for all `k δ : ℤ` (and for natural occupancies `δ ≤ k`) the exact
     `q`-Wigner `SU(4)` isospin asymmetry factorization
     `2 (S_JM(k+δ, k+δ, k-δ, k-δ; q) - S_JM(k, k, k, k; q)) = -[2]_q (q^{2k-4} + q^{-(2k-4)}) [δ]_q [δ + 2]_q`,
     together with exact `q = 1` specialization `-4 δ (δ + 2) = -T(T + 4)` at `T = 2δ` (recovering
     Wigner's `SU(4)` quadratic Casimir `-T²` and linear `N = Z` cusp `-4T = -2|N - Z|`).

4. **Simplicial Betti Filtration `(E, b₁, b₂)` on `(K₂, ∂Δ², ∂Δ³)` (`A = 2, 3, 4`):**
   - Constructs the explicit simplicial boundary operators `∂₁` and `∂₂` on `K₂` (`A = 2`),
     `∂Δ²` (`A = 3`), and `∂Δ³` (`A = 4`) over `[CommRing R]`, proves `∂₁ ∘ ∂₂ = 0`, characterizes
     `ker ∂₁` (ranks `0, 1, 3`) and `ker ∂₂` (ranks `0, 0, 1` — first `b₂ = 1` tetrahedral cavity at
     `A = 4`), certifies the filtration tuples `(1, 0, 0)`, `(3, 1, 0)`, `(6, 3, 1)`, and proves
     unique Möbius inversion of `(ε_edge, ε_loop, ε_cavity)` from `(B₂, B₃, B₄)`.

-- Ref: [gelfand-tsetlin1950]
-- Ref: [okounkov-vershik1996]
-- Ref: [vershik-okounkov2005]
-- Ref: [cherednik1991]
-- Ref: [cherednik1992]
-- Ref: [cherednik1995]
-- Ref: [murphy1992]
-- Ref: [ram1997]
-- Ref: [wigner1937]
-- Ref: [saito1969]
-/

set_option autoImplicit false

namespace QOU.Nuclear.JucysMurphyFourRowWigner

/-! ## 1. Laurent `q`-Powers and Division-Free Balanced `q`-Integers Over `[CommRing R]` -/

section LaurentQIntegers

variable {R : Type*} [CommRing R]

/-- Integer power `q^m ∈ R` of a unit `q : Rˣ` in an arbitrary commutative ring `R`. -/
def qPow (q : Rˣ) (m : ℤ) : R :=
  ((q ^ m : Rˣ) : R)

/-- Balanced Hecke step `h = q - q⁻¹ ∈ R`. -/
def hStep (q : Rˣ) : R :=
  qPow q 1 - qPow q (-1)

@[simp]
theorem qPow_zero (q : Rˣ) : qPow q 0 = 1 := by
  simp [qPow]

theorem qPow_one (q : Rˣ) : qPow q 1 = (q : R) := by
  simp [qPow]

theorem qPow_neg_one (q : Rˣ) : qPow q (-1) = ((q⁻¹ : Rˣ) : R) := by
  simp [qPow]

theorem qPow_add (q : Rˣ) (a b : ℤ) : qPow q (a + b) = qPow q a * qPow q b := by
  simp only [qPow, zpow_add, Units.val_mul]

theorem qPow_sub (q : Rˣ) (a b : ℤ) : qPow q (a - b) = qPow q a * qPow q (-b) := by
  rw [sub_eq_add_neg, qPow_add]

theorem qPow_mul_neg_cancel (q : Rˣ) (a : ℤ) : qPow q a * qPow q (-a) = 1 := by
  rw [← qPow_add, add_neg_cancel, qPow_zero]

@[simp]
theorem qPow_unit_one (m : ℤ) : qPow (1 : Rˣ) m = 1 := by
  simp [qPow]

@[simp]
theorem hStep_unit_one : hStep (1 : Rˣ) = 0 := by
  simp [hStep]

/-- Division-free balanced `q`-integer `[n]_q = ∑_{j=0}^{n-1} q^{n - 1 - 2j}` for `n : ℕ`,
defined recursively in any `[CommRing R]` without dividing by `h = q - q⁻¹`. -/
def qIntNat (q : Rˣ) : ℕ → R
  | 0 => 0
  | n + 1 => qPow q 1 * qIntNat q n + qPow q (-(n : ℤ))

/-- Division-free balanced `q`-integer `[m]_q ∈ R` for all `m : ℤ` over `[CommRing R]`. -/
def qInt (q : Rˣ) : ℤ → R
  | Int.ofNat n => qIntNat q n
  | Int.negSucc n => -qIntNat q (n + 1)

@[simp]
theorem qInt_zero (q : Rˣ) : qInt q 0 = 0 :=
  rfl

@[simp]
theorem qInt_one_idx (q : Rˣ) : qInt q 1 = 1 := by
  change qPow q 1 * 0 + qPow q 0 = 1
  simp

theorem qInt_two (q : Rˣ) : qInt q 2 = qPow q 1 + qPow q (-1) := by
  change qPow q 1 * (qPow q 1 * 0 + qPow q 0) + qPow q (-1) = qPow q 1 + qPow q (-1)
  simp

theorem qInt_three (q : Rˣ) : qInt q 3 = qPow q 2 + 1 + qPow q (-2) := by
  change qPow q 1 * (qPow q 1 * (qPow q 1 * 0 + qPow q 0) + qPow q (-1)) + qPow q (-2) =
    qPow q 2 + 1 + qPow q (-2)
  have h11 : qPow q 1 * qPow q 1 = qPow q 2 := by
    simpa using (qPow_add q 1 1).symm
  have h1m1 : qPow q 1 * qPow q (-1) = 1 := qPow_mul_neg_cancel q 1
  simp only [mul_zero, zero_add, qPow_zero, mul_one, mul_add, h11, h1m1]

theorem qInt_four (q : Rˣ) :
    qInt q 4 = qPow q 3 + qPow q 1 + qPow q (-1) + qPow q (-3) := by
  change qPow q 1 * qInt q 3 + qPow q (-3) =
    qPow q 3 + qPow q 1 + qPow q (-1) + qPow q (-3)
  rw [qInt_three]
  have h12 : qPow q 1 * qPow q 2 = qPow q 3 := by
    simpa using (qPow_add q 1 2).symm
  have h1m2 : qPow q 1 * qPow q (-2) = qPow q (-1) := by
    simpa using (qPow_add q 1 (-2)).symm
  simp only [mul_add, mul_one, h12, h1m2]

theorem qIntNat_succ_symm (q : Rˣ) (n : ℕ) :
    qIntNat q (n + 1) = qPow q (-1) * qIntNat q n + qPow q (n : ℤ) := by
  induction n with
  | zero =>
      simp [qIntNat]
  | succ n ih =>
      have hp1 : qPow q 1 * qPow q (n : ℤ) = qPow q (((n + 1 : ℕ) : ℤ)) := by
        rw [← qPow_add]; congr 1; push_cast; ring
      have hp2 : qPow q (-1) * qPow q (-(n : ℤ)) = qPow q (-((n + 1 : ℕ) : ℤ)) := by
        rw [← qPow_add]; congr 1; push_cast; ring
      calc
        qIntNat q (n + 2)
            = qPow q 1 * (qPow q (-1) * qIntNat q n + qPow q (n : ℤ)) +
                qPow q (-((n + 1 : ℕ) : ℤ)) := by
              rw [qIntNat, ih]
        _ = (qPow q 1 * qPow q (-1)) * qIntNat q n + qPow q 1 * qPow q (n : ℤ) +
              qPow q (-((n + 1 : ℕ) : ℤ)) := by ring
        _ = qIntNat q n + qPow q (((n + 1 : ℕ) : ℤ)) + qPow q (-((n + 1 : ℕ) : ℤ)) := by
              rw [qPow_mul_neg_cancel, one_mul, hp1]
        _ = (qPow q (-1) * qPow q 1) * qIntNat q n +
              qPow q (-1) * qPow q (-(n : ℤ)) + qPow q (((n + 1 : ℕ) : ℤ)) := by
              rw [hp2, mul_comm (qPow q (-1)) (qPow q 1), qPow_mul_neg_cancel, one_mul]
              ring
        _ = qPow q (-1) * (qPow q 1 * qIntNat q n + qPow q (-(n : ℤ))) +
              qPow q (((n + 1 : ℕ) : ℤ)) := by ring
        _ = qPow q (-1) * qIntNat q (n + 1) + qPow q (((n + 1 : ℕ) : ℤ)) := rfl

theorem qInt_ofNat (q : Rˣ) (n : ℕ) : qInt q (n : ℤ) = qIntNat q n :=
  rfl

theorem qInt_neg_ofNat (q : Rˣ) (n : ℕ) : qInt q (-(n : ℤ)) = -qIntNat q n := by
  cases n with
  | zero => simp [qInt, qIntNat]
  | succ n => rfl

/-- Odd parity `[-m]_q = -[m]_q` over `[CommRing R]` for all `m : ℤ`. -/
theorem qInt_neg (q : Rˣ) (m : ℤ) : qInt q (-m) = -qInt q m := by
  cases m with
  | ofNat n =>
      simpa [Int.ofNat_eq_coe, qInt_ofNat] using qInt_neg_ofNat q n
  | negSucc n =>
      have h1 : -(Int.negSucc n) = ((n + 1 : ℕ) : ℤ) := rfl
      rw [h1, qInt_ofNat]
      change qIntNat q (n + 1) = -(-qIntNat q (n + 1))
      ring

/-- Forward step `[m + 1]_q = q [m]_q + q^{-m}` for all `m : ℤ` over `[CommRing R]`. -/
theorem qInt_succ (q : Rˣ) (m : ℤ) :
    qInt q (m + 1) = qPow q 1 * qInt q m + qPow q (-m) := by
  cases m with
  | ofNat n =>
      have hcast : Int.ofNat n + 1 = ((n + 1 : ℕ) : ℤ) := rfl
      rw [hcast, qInt_ofNat]
      rfl
  | negSucc n =>
      cases n with
      | zero =>
          have hm : Int.negSucc 0 = (-1 : ℤ) := rfl
          rw [hm]
          norm_num
          change (0 : R) = qPow q 1 * (-qIntNat q 1) + qPow q 1
          have hq1 : qIntNat q 1 = 1 := qInt_one_idx q
          rw [hq1]
          ring
      | succ n =>
          have hstep : Int.negSucc (n + 1) + 1 = Int.negSucc n := rfl
          have hneg : -(Int.negSucc (n + 1)) = ((n + 2 : ℕ) : ℤ) := rfl
          rw [hstep, hneg]
          change -qIntNat q (n + 1) = qPow q 1 * (-qIntNat q (n + 2)) + qPow q ((n + 2 : ℕ) : ℤ)
          have hsym := qIntNat_succ_symm q (n + 1)
          have hmul : qPow q 1 * qIntNat q (n + 2) =
              qIntNat q (n + 1) + qPow q ((n + 2 : ℕ) : ℤ) := by
            rw [hsym, mul_add, ← mul_assoc, qPow_mul_neg_cancel, one_mul, ← qPow_add]
            have hc : (1 : ℤ) + ((n + 1 : ℕ) : ℤ) = ((n + 2 : ℕ) : ℤ) := by push_cast; ring
            rw [hc]
          linear_combination hmul

/-- Backward step `[m - 1]_q = q⁻¹ [m]_q - q^{-m}` for all `m : ℤ` over `[CommRing R]`. -/
theorem qInt_pred (q : Rˣ) (m : ℤ) :
    qInt q (m - 1) = qPow q (-1) * qInt q m - qPow q (-m) := by
  have hs := qInt_succ q (m - 1)
  have hm : m - 1 + 1 = m := by ring
  rw [hm] at hs
  have hmul : qPow q (-1) * qInt q m =
      qInt q (m - 1) + qPow q (-1) * qPow q (-(m - 1)) := by
    rw [hs, mul_add, ← mul_assoc, ← qPow_add]
    have h0 : (-1 : ℤ) + 1 = 0 := by norm_num
    rw [h0, qPow_zero, one_mul]
  have hexp : qPow q (-1) * qPow q (-(m - 1)) = qPow q (-m) := by
    rw [← qPow_add]
    have hc : (-1 : ℤ) + -(m - 1) = -m := by ring
    rw [hc]
  rw [hexp] at hmul
  linear_combination -hmul

/-- **Clearing `h = q - q⁻¹` over `[CommRing R]`:**
`(q - q⁻¹) * [m]_q = q^m - q^{-m}` holds in every commutative ring `R` for all `m : ℤ`. -/
theorem h_mul_qInt (q : Rˣ) (m : ℤ) :
    hStep q * qInt q m = qPow q m - qPow q (-m) := by
  have hnat : ∀ n : ℕ, hStep q * qInt q (n : ℤ) = qPow q (n : ℤ) - qPow q (-(n : ℤ)) := by
    intro n
    induction n with
    | zero => simp [qInt, qIntNat]
    | succ n ih =>
        have hc : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
        rw [hc, qInt_succ]
        calc
          hStep q * (qPow q 1 * qInt q (n : ℤ) + qPow q (-(n : ℤ)))
              = qPow q 1 * (hStep q * qInt q (n : ℤ)) +
                  (qPow q 1 - qPow q (-1)) * qPow q (-(n : ℤ)) := by
                unfold hStep
                ring
          _ = qPow q 1 * (qPow q (n : ℤ) - qPow q (-(n : ℤ))) +
                (qPow q 1 * qPow q (-(n : ℤ)) - qPow q (-1) * qPow q (-(n : ℤ))) := by
                rw [ih]
                ring
          _ = qPow q ((n : ℤ) + 1) - qPow q (-((n : ℤ) + 1)) := by
                rw [mul_sub, ← qPow_add, ← qPow_add, ← qPow_add]
                have h1 : (1 : ℤ) + (n : ℤ) = (n : ℤ) + 1 := by ring
                have h2 : (-1 : ℤ) + -(n : ℤ) = -((n : ℤ) + 1) := by ring
                rw [h1, h2]
                ring
  cases m with
  | ofNat n =>
      exact hnat n
  | negSucc n =>
      have hm : Int.negSucc n = -(((n + 1 : ℕ) : ℤ)) := rfl
      rw [hm, qInt_neg, neg_neg]
      linear_combination -(hnat (n + 1))

/-- **Classical `q = 1` Evaluation Over `[CommRing R]`:**
without limits or division, `[m]_1 = (m : R)` in every commutative ring `R` for all `m : ℤ`. -/
@[simp]
theorem qInt_unit_one (m : ℤ) : qInt (1 : Rˣ) m = (m : R) := by
  have hnat : ∀ n : ℕ, qIntNat (1 : Rˣ) n = (n : R) := by
    intro n
    induction n with
    | zero => simp [qIntNat]
    | succ n ih =>
        simp [qIntNat, ih]
  cases m with
  | ofNat n =>
      simpa [qInt] using hnat n
  | negSucc n =>
      simp only [qInt, hnat, Int.cast_negSucc, Nat.cast_add, Nat.cast_one]

/-- **Fundamental `q`-Integer Addition Law Over `[CommRing R]`:**
`[x + y]_q = q^y [x]_q + q^{-x} [y]_q` for all `x, y : ℤ`. -/
theorem qInt_add (q : Rˣ) (x y : ℤ) :
    qInt q (x + y) = qPow q y * qInt q x + qPow q (-x) * qInt q y := by
  have hpos : ∀ n : ℕ, ∀ a : ℤ,
      qInt q (a + (n : ℤ)) = qPow q (n : ℤ) * qInt q a + qPow q (-a) * qInt q (n : ℤ) := by
    intro n
    induction n with
    | zero =>
        intro a
        simp
    | succ n ih =>
        intro a
        have hc : a + ((n + 1 : ℕ) : ℤ) = (a + (n : ℤ)) + 1 := by push_cast; ring
        have hn : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
        rw [hc, qInt_succ, ih a, hn, qInt_succ]
        have hp1 : qPow q 1 * qPow q (n : ℤ) = qPow q ((n : ℤ) + 1) := by
          rw [← qPow_add]; congr 1; ring
        have hp2 : qPow q (-(a + (n : ℤ))) = qPow q (-a) * qPow q (-(n : ℤ)) := by
          rw [← qPow_add]; congr 1; ring
        calc
          qPow q 1 * (qPow q (n : ℤ) * qInt q a + qPow q (-a) * qInt q (n : ℤ)) +
              qPow q (-(a + (n : ℤ)))
              = (qPow q 1 * qPow q (n : ℤ)) * qInt q a +
                  qPow q (-a) * (qPow q 1 * qInt q (n : ℤ)) +
                  qPow q (-(a + (n : ℤ))) := by ring
          _ = qPow q ((n : ℤ) + 1) * qInt q a +
                qPow q (-a) * (qPow q 1 * qInt q (n : ℤ) + qPow q (-(n : ℤ))) := by
                rw [hp1, hp2]; ring
  cases y with
  | ofNat n =>
      exact hpos n x
  | negSucc n =>
      have hy : Int.negSucc n = -(((n + 1 : ℕ) : ℤ)) := rfl
      rw [hy]
      set k : ℤ := ((n + 1 : ℕ) : ℤ)
      have hk := hpos (n + 1) (x - k)
      have hxk : x - k + k = x := by ring
      rw [hxk] at hk
      have hmul : qPow q (-k) * qInt q x =
          qInt q (x - k) + qPow q (-x) * qInt q k := by
        calc
          qPow q (-k) * qInt q x
              = (qPow q (-k) * qPow q k) * qInt q (x - k) +
                  (qPow q (-k) * qPow q (-(x - k))) * qInt q k := by
                rw [hk]; ring
          _ = qInt q (x - k) + qPow q (-x) * qInt q k := by
                have h1 : qPow q (-k) * qPow q k = 1 := by
                  rw [← qPow_add]; simp
                have h2 : qPow q (-k) * qPow q (-(x - k)) = qPow q (-x) := by
                  rw [← qPow_add]
                  have hc : -k + -(x - k) = -x := by ring
                  rw [hc]
                rw [h1, one_mul, h2]
      rw [show x + -k = x - k from by ring, qInt_neg]
      linear_combination -hmul

/-- **Shifted Product Difference Identity Over `[CommRing R]`:**
`[a + 1]_q * [b + 1]_q - [a]_q * [b]_q = [a + b + 1]_q` for all `a, b : ℤ`. -/
theorem qInt_mul_succ_sub (q : Rˣ) (a b : ℤ) :
    qInt q (a + 1) * qInt q (b + 1) - qInt q a * qInt q b = qInt q (a + b + 1) := by
  have ha1 : qInt q (a + 1) = qPow q 1 * qInt q a + qPow q (-a) := qInt_succ q a
  have hb1 : qInt q (b + 1) = qPow q (-1) * qInt q b + qPow q b := by
    have hsym := qInt_add q 1 b
    rw [qInt_one_idx, mul_one] at hsym
    have hc : 1 + b = b + 1 := by ring
    rw [hc] at hsym
    linear_combination hsym
  have hp1b : qPow q 1 * qPow q b = qPow q (b + 1) := by
    rw [← qPow_add]; congr 1; ring
  calc
    qInt q (a + 1) * qInt q (b + 1) - qInt q a * qInt q b
        = (qPow q 1 * qInt q a + qPow q (-a)) * qInt q (b + 1) - qInt q a * qInt q b := by
          rw [ha1]
    _ = qPow q 1 * qInt q a * qInt q (b + 1) + qPow q (-a) * qInt q (b + 1) -
          qInt q a * qInt q b := by ring
    _ = qPow q 1 * qInt q a * (qPow q (-1) * qInt q b + qPow q b) +
          qPow q (-a) * qInt q (b + 1) - qInt q a * qInt q b := by
          congr 2; rw [hb1]
    _ = (qPow q 1 * qPow q (-1)) * (qInt q a * qInt q b) +
          (qPow q 1 * qPow q b) * qInt q a +
          qPow q (-a) * qInt q (b + 1) - qInt q a * qInt q b := by ring
    _ = qPow q (b + 1) * qInt q a + qPow q (-a) * qInt q (b + 1) := by
          rw [qPow_mul_neg_cancel, one_mul, hp1b]
          ring
    _ = qInt q (a + b + 1) := by
          have hadd := qInt_add q a (b + 1)
          have hc : a + (b + 1) = a + b + 1 := by ring
          rw [hc] at hadd
          exact hadd.symm

/-- **Symmetric `q`-Integer Shift Sum Over `[CommRing R]`:**
`[m + d]_q + [m - d]_q = (q^d + q^{-d}) * [m]_q` for all `m, d : ℤ`. -/
theorem qInt_add_add_qInt_sub (q : Rˣ) (m d : ℤ) :
    qInt q (m + d) + qInt q (m - d) = (qPow q d + qPow q (-d)) * qInt q m := by
  have h1 := qInt_add q m d
  have h2 := qInt_add q m (-d)
  rw [qInt_neg] at h2
  rw [sub_eq_add_neg, h1, h2]
  ring

end LaurentQIntegers

/-! ## 2. Theorem 3.1 — Master `d`-State Pauli Sandwich & Coester Floor -/

section PauliSandwichAndCoesterFloor

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- Cleared numerator `q^d + q^{-d}` of the `d`-state Pauli exchange eigenvalue
`f_d(q) = -(q^d + q^{-d}) / (2 [d]_q)`. -/
def pauliNum (q : Rˣ) (d : ℕ) : R :=
  qPow q (d : ℤ) + qPow q (-(d : ℤ))

/-- Cleared denominator `2 [d]_q` of the `d`-state Pauli exchange eigenvalue. -/
def pauliDen (q : Rˣ) (d : ℕ) : R :=
  2 * qInt q (d : ℤ)

/-- **Cleared Rank-`1` Antisymmetrizer Pauli Sandwich Identity (Theorem 3.1, `[CommRing R]`):**
whenever `[d]_q • p_pos = q^d • p` and `[d]_q • p_neg = q^{-d} • p` for the antisymmetrizer
projections `p_pos = π(P_d⁻ σ_d P_d⁻)`, `p_neg = π(P_d⁻ σ_d⁻¹ P_d⁻)`, and `p = π(P_d⁻)` in any
`R`-module `M`, the doubled symmetric exchange sandwich `p_sym2 = -(p_pos + p_neg)`
(`2 P_exch^sym = -(σ_d + σ_d⁻¹)`) satisfies
`(2 [d]_q) • p_sym2 = -(2 (q^d + q^{-d})) • p` (and `[d]_q • p_sym2 = -(q^d + q^{-d}) • p`). -/
theorem pauli_sandwich_cleared {M : Type*} [AddCommGroup M] [Module R M]
    (q : Rˣ) (d : ℕ) {p p_pos p_neg : M}
    (hpos : qInt q (d : ℤ) • p_pos = qPow q (d : ℤ) • p)
    (hneg : qInt q (d : ℤ) • p_neg = qPow q (-(d : ℤ)) • p) :
    qInt q (d : ℤ) • (-(p_pos + p_neg)) = (-pauliNum q d) • p ∧
    pauliDen q d • (-(p_pos + p_neg)) = (-(2 * pauliNum q d)) • p := by
  have h1 : qInt q (d : ℤ) • (-(p_pos + p_neg)) = (-pauliNum q d) • p := by
    rw [smul_neg, smul_add, hpos, hneg, ← add_smul, ← neg_smul]
    rfl
  refine ⟨h1, ?_⟩
  unfold pauliDen
  rw [mul_smul, h1, ← mul_smul]
  congr 1
  ring

/-- **Exact Coester-Floor Remainder Identity (Theorem 3.1, `[CommRing R]`):**
`(q^d + q^{-d}) - h [d]_q = 2 q^{-d}`, clearing `-((q^d + q^{-d}) / (2 [d]_q)) = -h/2 - q^{-d}/[d]_q`
and isolating the exact asymptotic Coester floor `-h / 2` plus geometric tail `-q^{-d} / [d]_q`. -/
theorem pauli_coester_floor_remainder (q : Rˣ) (d : ℕ) :
    pauliNum q d - hStep q * qInt q (d : ℤ) = 2 * qPow q (-(d : ℤ)) := by
  unfold pauliNum
  rw [h_mul_qInt]
  ring

/-- **Universal Consecutive-Multiplicity Pauli Determinant (`[CommRing R]`):**
for every `d : ℕ`, `(q^d + q^{-d}) [d + 1]_q - (q^{d+1} + q^{-(d+1)}) [d]_q = 2` identically in
every commutative ring `R`. -/
theorem pauliNum_mul_qInt_succ_sub (q : Rˣ) (d : ℕ) :
    pauliNum q d * qInt q ((d + 1 : ℕ) : ℤ) -
      pauliNum q (d + 1) * qInt q (d : ℤ) = 2 := by
  induction d with
  | zero =>
      unfold pauliNum
      simp
      norm_num
  | succ n ih =>
      have hrec_qInt : qInt q (((n + 2 : ℕ) : ℤ)) =
          (qPow q 1 + qPow q (-1)) * qInt q (((n + 1 : ℕ) : ℤ)) - qInt q (n : ℤ) := by
        have h := qInt_add_add_qInt_sub q (((n + 1 : ℕ) : ℤ)) 1
        have hadd : ((n + 1 : ℕ) : ℤ) + 1 = ((n + 2 : ℕ) : ℤ) := by push_cast; ring
        have hsub : ((n + 1 : ℕ) : ℤ) - 1 = (n : ℤ) := by push_cast; ring
        rw [hadd, hsub] at h
        linear_combination h
      have hrec_pow : pauliNum q (n + 2) =
          (qPow q 1 + qPow q (-1)) * pauliNum q (n + 1) - pauliNum q n := by
        unfold pauliNum
        have a1 : qPow q 1 * qPow q (((n + 1 : ℕ) : ℤ)) = qPow q (((n + 2 : ℕ) : ℤ)) := by
          rw [← qPow_add]; congr 1; push_cast; ring
        have a2 : qPow q (-1) * qPow q (-(((n + 1 : ℕ) : ℤ))) =
            qPow q (-(((n + 2 : ℕ) : ℤ))) := by
          rw [← qPow_add]; congr 1; push_cast; ring
        have a3 : qPow q 1 * qPow q (-(((n + 1 : ℕ) : ℤ))) = qPow q (-(n : ℤ)) := by
          rw [← qPow_add]; congr 1; push_cast; ring
        have a4 : qPow q (-1) * qPow q (((n + 1 : ℕ) : ℤ)) = qPow q (n : ℤ) := by
          rw [← qPow_add]; congr 1; push_cast; ring
        calc
          qPow q (((n + 2 : ℕ) : ℤ)) + qPow q (-(((n + 2 : ℕ) : ℤ)))
              = (qPow q 1 * qPow q (((n + 1 : ℕ) : ℤ)) +
                  qPow q (-1) * qPow q (-(((n + 1 : ℕ) : ℤ)))) +
                (qPow q 1 * qPow q (-(((n + 1 : ℕ) : ℤ))) +
                  qPow q (-1) * qPow q (((n + 1 : ℕ) : ℤ))) -
                (qPow q (n : ℤ) + qPow q (-(n : ℤ))) := by
                rw [a1, a2, a3, a4]; ring
          _ = (qPow q 1 + qPow q (-1)) *
                (qPow q (((n + 1 : ℕ) : ℤ)) + qPow q (-(((n + 1 : ℕ) : ℤ)))) -
              (qPow q (n : ℤ) + qPow q (-(n : ℤ))) := by ring
      rw [hrec_qInt, hrec_pow]
      linear_combination ih

/-- Classical `q = 1` Pauli baseline `(q^d + q^{-d})|_{q=1} = 2` and `(2 [d]_q)|_{q=1} = 2 d`. -/
theorem pauli_classical_unit_one (d : ℕ) :
    pauliNum (1 : Rˣ) d = 2 ∧ pauliDen (1 : Rˣ) d = 2 * (d : R) := by
  constructor
  · unfold pauliNum
    simp
    norm_num
  · unfold pauliDen
    simp

end CommRingIdentities

section OrderedRingBounds

variable {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]

theorem qPow_pos_of_one_lt (q : Lˣ) (hq : (1 : L) < (q : L)) :
    ∀ m : ℤ, (0 : L) < qPow q m := by
  have hqpos : (0 : L) < (q : L) := lt_trans zero_lt_one hq
  have hqinv_pos : (0 : L) < ((q⁻¹ : Lˣ) : L) := by
    by_contra hle
    push_neg at hle
    have hmul : (q : L) * ((q⁻¹ : Lˣ) : L) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    have h1 : (q : L) * ((q⁻¹ : Lˣ) : L) = 1 := Units.mul_inv q
    rw [h1] at hmul
    linarith
  have hnat : ∀ n : ℕ, (0 : L) < qPow q (n : ℤ) ∧ (0 : L) < qPow q (-(n : ℤ)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
        have hc : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
        have hcm : -((n + 1 : ℕ) : ℤ) = -(n : ℤ) + (-1) := by push_cast; ring
        constructor
        · rw [hc, qPow_add, qPow_one]
          exact mul_pos ih.1 hqpos
        · rw [hcm, qPow_add, qPow_neg_one]
          exact mul_pos ih.2 hqinv_pos
  intro m
  cases m with
  | ofNat n => exact (hnat n).1
  | negSucc n =>
      have hm : Int.negSucc n = -(((n + 1 : ℕ) : ℤ)) := rfl
      rw [hm]
      exact (hnat (n + 1)).2

theorem hStep_pos_of_one_lt (q : Lˣ) (hq : (1 : L) < (q : L)) :
    (0 : L) < hStep q := by
  have hinv_pos : (0 : L) < qPow q (-1) := qPow_pos_of_one_lt q hq (-1)
  have hmul : qPow q (-1) * 1 < qPow q (-1) * qPow q 1 := by
    rw [qPow_one]
    exact mul_lt_mul_of_pos_left hq hinv_pos
  have hcancel : qPow q (-1) * qPow q 1 = 1 := by
    rw [mul_comm]; exact qPow_mul_neg_cancel q 1
  rw [mul_one, hcancel] at hmul
  unfold hStep
  have h1 : qPow q 1 = (q : L) := qPow_one q
  linarith

theorem one_lt_qPow_pos_nat (q : Lˣ) (hq : (1 : L) < (q : L)) :
    ∀ n : ℕ, 1 ≤ n → (1 : L) < qPow q (n : ℤ) := by
  intro n hn
  induction n with
  | zero => exact absurd hn (by omega)
  | succ n ih =>
      cases n with
      | zero =>
          simpa [qPow_one] using hq
      | succ k =>
          have hk : (1 : L) < qPow q (((k + 1 : ℕ) : ℤ)) := ih (by omega)
          have hc : ((k + 2 : ℕ) : ℤ) = ((k + 1 : ℕ) : ℤ) + 1 := by push_cast; ring
          rw [hc, qPow_add, qPow_one]
          calc
            (1 : L) < qPow q (((k + 1 : ℕ) : ℤ)) * 1 := by rw [mul_one]; exact hk
            _ < qPow q (((k + 1 : ℕ) : ℤ)) * (q : L) :=
              mul_lt_mul_of_pos_left hq (lt_trans zero_lt_one hk)

theorem qInt_pos_of_pos (q : Lˣ) (hq : (1 : L) < (q : L)) {m : ℤ} (hm : 0 < m) :
    (0 : L) < qInt q m := by
  have hnat : ∀ n : ℕ, 1 ≤ n → (0 : L) < qInt q (n : ℤ) := by
    intro n hn
    induction n with
    | zero => exact absurd hn (by omega)
    | succ n ih =>
        cases n with
        | zero => simp
        | succ k =>
            have hk : (0 : L) < qInt q (((k + 1 : ℕ) : ℤ)) := ih (by omega)
            have hc : ((k + 2 : ℕ) : ℤ) = ((k + 1 : ℕ) : ℤ) + 1 := by push_cast; ring
            rw [hc, qInt_succ]
            have hq1 : (0 : L) < qPow q 1 := qPow_pos_of_one_lt q hq 1
            have hqn : (0 : L) < qPow q (-(((k + 1 : ℕ) : ℤ))) :=
              qPow_pos_of_one_lt q hq (-(((k + 1 : ℕ) : ℤ)))
            exact add_pos (mul_pos hq1 hk) hqn
  cases m with
  | ofNat n =>
      have hn : 1 ≤ n := by
        simp only [Int.ofNat_eq_coe] at hm
        omega
      exact hnat n hn
  | negSucc n =>
      exact absurd hm (by omega)

theorem qInt_lt_zero_of_neg (q : Lˣ) (hq : (1 : L) < (q : L)) {m : ℤ} (hm : m < 0) :
    qInt q m < 0 := by
  have hpos : (0 : L) < qInt q (-m) := qInt_pos_of_pos q hq (by omega)
  have hneg := qInt_neg q (-m)
  rw [neg_neg] at hneg
  rw [hneg]
  linarith

/-- Symmetric `q`-cosh comparison: `(q^a + q^{-a}) - (q^b + q^{-b}) = q^{-a}(q^{a-b} - 1)(q^{a+b} - 1) > 0`
for `0 ≤ b < a` and `q > 1`. -/
theorem qPow_cosh_strictMono (q : Lˣ) (hq : (1 : L) < (q : L))
    {b a : ℕ} (hba : b < a) :
    qPow q (b : ℤ) + qPow q (-(b : ℤ)) < qPow q (a : ℤ) + qPow q (-(a : ℤ)) := by
  have hfac : (qPow q (a : ℤ) + qPow q (-(a : ℤ))) - (qPow q (b : ℤ) + qPow q (-(b : ℤ))) =
      qPow q (-(a : ℤ)) * (qPow q (((a - b : ℕ) : ℤ)) - 1) *
        (qPow q (((a + b : ℕ) : ℤ)) - 1) := by
    have p_a : qPow q (-(a : ℤ)) * qPow q (((a - b : ℕ) : ℤ)) * qPow q (((a + b : ℕ) : ℤ)) =
        qPow q (a : ℤ) := by
      rw [← qPow_add, ← qPow_add]
      congr 1
      omega
    have p_mb : qPow q (-(a : ℤ)) * qPow q (((a - b : ℕ) : ℤ)) = qPow q (-(b : ℤ)) := by
      rw [← qPow_add]
      congr 1
      omega
    have p_b : qPow q (-(a : ℤ)) * qPow q (((a + b : ℕ) : ℤ)) = qPow q (b : ℤ) := by
      rw [← qPow_add]
      congr 1
      omega
    calc
      (qPow q (a : ℤ) + qPow q (-(a : ℤ))) - (qPow q (b : ℤ) + qPow q (-(b : ℤ)))
          = qPow q (-(a : ℤ)) * qPow q (((a - b : ℕ) : ℤ)) * qPow q (((a + b : ℕ) : ℤ)) -
              qPow q (-(a : ℤ)) * qPow q (((a - b : ℕ) : ℤ)) -
              qPow q (-(a : ℤ)) * qPow q (((a + b : ℕ) : ℤ)) +
              qPow q (-(a : ℤ)) := by
            rw [p_a, p_mb, p_b]; ring
      _ = qPow q (-(a : ℤ)) * (qPow q (((a - b : ℕ) : ℤ)) - 1) *
            (qPow q (((a + b : ℕ) : ℤ)) - 1) := by ring
  have hp1 : (0 : L) < qPow q (-(a : ℤ)) := qPow_pos_of_one_lt q hq (-(a : ℤ))
  have hp2 : (0 : L) < qPow q (((a - b : ℕ) : ℤ)) - 1 := by
    have hgt := one_lt_qPow_pos_nat q hq (a - b) (by omega)
    linarith
  have hp3 : (0 : L) < qPow q (((a + b : ℕ) : ℤ)) - 1 := by
    have hgt := one_lt_qPow_pos_nat q hq (a + b) (by omega)
    linarith
  have hprod : (0 : L) < qPow q (-(a : ℤ)) * (qPow q (((a - b : ℕ) : ℤ)) - 1) *
      (qPow q (((a + b : ℕ) : ℤ)) - 1) :=
    mul_pos (mul_pos hp1 hp2) hp3
  linarith

/-- Two-step `q`-integer jump `[s + 2]_q = [s]_q + (q^{s+1} + q^{-(s+1)})` over `[CommRing R]`. -/
theorem qInt_add_two_eq_add_pauliNum {R : Type*} [CommRing R] (q : Rˣ) (s : ℕ) :
    qInt q (((s + 2 : ℕ) : ℤ)) = qInt q (s : ℤ) + pauliNum q (s + 1) := by
  have hs1 : ((s + 2 : ℕ) : ℤ) = ((s + 1 : ℕ) : ℤ) + 1 := by push_cast; ring
  have hs2 : (s : ℤ) = ((s + 1 : ℕ) : ℤ) - 1 := by push_cast; ring
  have hq1 := h_mul_qInt q (((s + 1 : ℕ) : ℤ))
  unfold hStep at hq1
  have hsucc := qInt_succ q (((s + 1 : ℕ) : ℤ))
  have hpred := qInt_pred q (((s + 1 : ℕ) : ℤ))
  rw [hs1, hs2]
  unfold pauliNum
  linear_combination hsucc - hpred + hq1

/-- **Master `d`-State Pauli & Coester Floor Bounds (Theorem 3.1, `q > 1`):**
for every state multiplicity `d ≥ 1` (including `d = 4` at `A = 5` and `d = 16` at `A = 17`):
1. `0 < hStep q` and `0 < pauliDen q d` (nonzero asymptotic Coester floor `h / 2 > 0`);
2. `hStep q * qInt q d < pauliNum q d` (cleared `-((q^d + q^{-d}) / (2 [d]_q)) < -h / 2`);
3. `pauliDen q d < (d : L) * pauliNum q d` (cleared `-((q^d + q^{-d}) / (2 [d]_q)) < -1 / d`);
4. `pauliNum q (d + 1) * qInt q d < pauliNum q d * qInt q (d + 1)` (strictly decreasing magnitude
   toward the Coester floor as `d` increases). -/
theorem pauli_sandwich_ordered_bounds (q : Lˣ) (hq : (1 : L) < (q : L))
    {d : ℕ} (hd : 1 ≤ d) :
    (0 : L) < hStep q ∧
    (0 : L) < pauliDen q d ∧
    hStep q * qInt q (d : ℤ) < pauliNum q d ∧
    pauliDen q d < (d : L) * pauliNum q d ∧
    pauliNum q (d + 1) * qInt q (d : ℤ) < pauliNum q d * qInt q ((d + 1 : ℕ) : ℤ) := by
  have hh : (0 : L) < hStep q := hStep_pos_of_one_lt q hq
  have hqd : (0 : L) < qInt q (d : ℤ) := qInt_pos_of_pos q hq (by omega)
  have hden : (0 : L) < pauliDen q d := by
    unfold pauliDen
    linarith
  have hrem := pauli_coester_floor_remainder q d
  have htail : (0 : L) < qPow q (-(d : ℤ)) := qPow_pos_of_one_lt q hq (-(d : ℤ))
  have hfloor : hStep q * qInt q (d : ℤ) < pauliNum q d := by linarith
  have hdet := pauliNum_mul_qInt_succ_sub q d
  have hmono : pauliNum q (d + 1) * qInt q (d : ℤ) <
      pauliNum q d * qInt q ((d + 1 : ℕ) : ℤ) := by linarith
  have htwo_step : ∀ n : ℕ,
      (1 ≤ n → 2 * qInt q (n : ℤ) < (n : L) * pauliNum q n) ∧
      (2 * qInt q (((n + 1 : ℕ) : ℤ)) < ((n + 1 : ℕ) : L) * pauliNum q (n + 1)) := by
    intro n
    induction n with
    | zero =>
        refine ⟨fun h0 => absurd h0 (by omega), ?_⟩
        unfold pauliNum
        have h01 := qPow_cosh_strictMono q hq (b := 0) (a := 1) (by omega)
        simp only [zero_add, Nat.cast_zero, neg_zero, qPow_zero, Nat.cast_one, one_mul,
          qInt_one_idx, mul_one] at h01 ⊢
        linarith
    | succ s ihs =>
        refine ⟨fun _ => ihs.2, ?_⟩
        rw [qInt_add_two_eq_add_pauliNum q s, mul_add]
        have hcosh := qPow_cosh_strictMono q hq (b := s + 1) (a := s + 2) (by omega)
        have hle_s : 2 * qInt q (s : ℤ) ≤ (s : L) * pauliNum q (s + 2) := by
          cases s with
          | zero =>
              simp only [Nat.cast_zero, qInt_zero, mul_zero, zero_mul, le_refl]
          | succ t =>
              have iht := ihs.1 (by omega)
              have hcosht := qPow_cosh_strictMono q hq (b := t + 1) (a := t + 3) (by omega)
              have htpos : (0 : L) < ((t + 1 : ℕ) : L) := by positivity
              have hmul_t : ((t + 1 : ℕ) : L) * pauliNum q (t + 1) <
                  ((t + 1 : ℕ) : L) * pauliNum q (t + 3) :=
                mul_lt_mul_of_pos_left hcosht htpos
              exact le_of_lt (lt_trans iht hmul_t)
        have h2lt : 2 * pauliNum q (s + 1) < 2 * pauliNum q (s + 2) := by
          unfold pauliNum at hcosh ⊢
          linarith
        have hcast : ((s + 2 : ℕ) : L) * pauliNum q (s + 2) =
            (s : L) * pauliNum q (s + 2) + 2 * pauliNum q (s + 2) := by
          push_cast; ring
        linarith
  have hclass : pauliDen q d < (d : L) * pauliNum q d := by
    unfold pauliDen
    exact (htwo_step d).1 hd
  exact ⟨hh, hden, hfloor, hclass, hmono⟩

/-- Explicit `d = 4` (`A = 5` unbinding) and `d = 16` (`A = 17` oxygen-core closure) specialization
of Theorem 3.1 over any strict linearly ordered commutative ring with `q > 1`. -/
theorem pauli_d4_and_d16_bounds (q : Lˣ) (hq : (1 : L) < (q : L)) :
    pauliDen q 4 < 4 * pauliNum q 4 ∧
    pauliDen q 16 < 16 * pauliNum q 16 ∧
    hStep q * qInt q 4 < pauliNum q 4 ∧
    hStep q * qInt q 16 < pauliNum q 16 ∧
    pauliNum q 16 * qInt q 4 < pauliNum q 4 * qInt q 16 := by
  have h4 := pauli_sandwich_ordered_bounds q hq (d := 4) (by omega)
  have h16 := pauli_sandwich_ordered_bounds q hq (d := 16) (by omega)
  have hstep : ∀ k : ℕ, 1 ≤ k →
      pauliNum q (4 + k) * qInt q 4 < pauliNum q 4 * qInt q ((4 + k : ℕ) : ℤ) := by
    intro k hk
    induction k with
    | zero => exact absurd hk (by omega)
    | succ m ihm =>
        cases m with
        | zero =>
            simpa using h4.2.2.2.2
        | succ r =>
            have prev := ihm (by omega)
            have cur := (pauli_sandwich_ordered_bounds q hq (d := 4 + (r + 1)) (by omega)).2.2.2.2
            have hpos_m : (0 : L) < qInt q (((4 + (r + 1) : ℕ) : ℤ)) :=
              qInt_pos_of_pos q hq (by omega)
            have hpos_next : (0 : L) < qInt q (((4 + (r + 2) : ℕ) : ℤ)) :=
              qInt_pos_of_pos q hq (by omega)
            have hpos_4 : (0 : L) < qInt q 4 := qInt_pos_of_pos q hq (by omega)
            have hm1 : pauliNum q (4 + (r + 2)) * qInt q (((4 + (r + 1) : ℕ) : ℤ)) * qInt q 4 <
                pauliNum q (4 + (r + 1)) * qInt q (((4 + (r + 2) : ℕ) : ℤ)) * qInt q 4 :=
              mul_lt_mul_of_pos_right cur hpos_4
            have hm2 : pauliNum q (4 + (r + 1)) * qInt q 4 * qInt q (((4 + (r + 2) : ℕ) : ℤ)) <
                pauliNum q 4 * qInt q (((4 + (r + 1) : ℕ) : ℤ)) *
                  qInt q (((4 + (r + 2) : ℕ) : ℤ)) :=
              mul_lt_mul_of_pos_right prev hpos_next
            have hcomb : (pauliNum q (4 + (r + 2)) * qInt q 4) *
                  qInt q (((4 + (r + 1) : ℕ) : ℤ)) <
                (pauliNum q 4 * qInt q (((4 + (r + 2) : ℕ) : ℤ))) *
                  qInt q (((4 + (r + 1) : ℕ) : ℤ)) := by
              calc
                (pauliNum q (4 + (r + 2)) * qInt q 4) * qInt q (((4 + (r + 1) : ℕ) : ℤ))
                    = pauliNum q (4 + (r + 2)) * qInt q (((4 + (r + 1) : ℕ) : ℤ)) * qInt q 4 := by
                      ring
                _ < pauliNum q (4 + (r + 1)) * qInt q (((4 + (r + 2) : ℕ) : ℤ)) * qInt q 4 := hm1
                _ = pauliNum q (4 + (r + 1)) * qInt q 4 * qInt q (((4 + (r + 2) : ℕ) : ℤ)) := by
                      ring
                _ < pauliNum q 4 * qInt q (((4 + (r + 1) : ℕ) : ℤ)) *
                      qInt q (((4 + (r + 2) : ℕ) : ℤ)) := hm2
                _ = (pauliNum q 4 * qInt q (((4 + (r + 2) : ℕ) : ℤ))) *
                      qInt q (((4 + (r + 1) : ℕ) : ℤ)) := by ring
            exact lt_of_mul_lt_mul_right hcomb (le_of_lt hpos_m)
  have h4_16 := hstep 12 (by omega)
  have hc4 : pauliDen q 4 < 4 * pauliNum q 4 := by simpa using h4.2.2.2.1
  have hc16 : pauliDen q 16 < 16 * pauliNum q 16 := by simpa using h16.2.2.2.1
  exact ⟨hc4, hc16, h4.2.2.1, h16.2.2.1, by simpa using h4_16⟩

end OrderedRingBounds

end PauliSandwichAndCoesterFloor

/-! ## 3. Theorem 3.2(1) — Noncommutative Jucys–Murphy All-Pairs Reflection Decomposition -/

section NoncommutativeJucysMurphyReflections

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Inductive multiplicative Jucys–Murphy elements `J_0 = 1`, `J_{m+1} = σ_m J_m σ_m` (0-indexed:
`jmUnit σ 0 = J₁ = 1`, `jmUnit σ m = J_{m+1}`) as units in an arbitrary noncommutative ring `A`. -/
def jmUnit (σ : ℕ → Aˣ) : ℕ → Aˣ
  | 0 => 1
  | m + 1 => σ m * jmUnit σ m * σ m

/-- Positive braided reflection unit `T_{(i, m)}^+ = σ_{m-1} ⋯ σ_{i+1} σ_i σ_{i+1} ⋯ σ_{m-1}` in
`Aˣ` for `i < m`. -/
def reflUnit (σ : ℕ → Aˣ) (i : ℕ) : ℕ → Aˣ
  | 0 => 1
  | m + 1 => if i = m then σ m else σ m * reflUnit σ i m * σ m

/-- Positive braided reflection `T_{(i, m)}^+ ∈ A` for `i < m`. -/
def reflPos (σ : ℕ → Aˣ) (i m : ℕ) : A :=
  ((reflUnit σ i m : Aˣ) : A)

/-- Negative braided reflection `T_{(i, m)}^- = (T_{(i, m)}^+)⁻¹ ∈ A` for `i < m`. -/
def reflNeg (σ : ℕ → Aˣ) (i m : ℕ) : A :=
  (((reflUnit σ i m)⁻¹ : Aˣ) : A)

theorem reflPos_step_lt (σ : ℕ → Aˣ) {i m : ℕ} (hi : i < m) :
    reflPos σ i (m + 1) = (σ m : A) * reflPos σ i m * (σ m : A) := by
  unfold reflPos
  dsimp only [reflUnit]
  rw [if_neg (Nat.ne_of_lt hi)]
  simp only [Units.val_mul]

theorem reflPos_diag (σ : ℕ → Aˣ) (m : ℕ) :
    reflPos σ m (m + 1) = (σ m : A) := by
  unfold reflPos
  dsimp only [reflUnit]
  rw [if_pos rfl]

theorem reflNeg_step_lt (σ : ℕ → Aˣ) {i m : ℕ} (hi : i < m) :
    reflNeg σ i (m + 1) = (((σ m)⁻¹ : Aˣ) : A) * reflNeg σ i m * (((σ m)⁻¹ : Aˣ) : A) := by
  unfold reflNeg
  dsimp only [reflUnit]
  rw [if_neg (Nat.ne_of_lt hi)]
  simp only [mul_inv_rev, Units.val_mul, mul_assoc]

theorem reflNeg_diag (σ : ℕ → Aˣ) (m : ℕ) :
    reflNeg σ m (m + 1) = (((σ m)⁻¹ : Aˣ) : A) := by
  unfold reflNeg
  dsimp only [reflUnit]
  rw [if_pos rfl]

/-- From `(σ_m : A) * (σ_m : A) = 1 + h • (σ_m : A)` in any associative `R`-algebra `A`, the
inverse generator automatically satisfies `(σ_m⁻¹)² = 1 - h • σ_m⁻¹`. -/
theorem hecke_inv_sq {u : Aˣ} {h : R}
    (hu : (u : A) * (u : A) = 1 + h • (u : A)) :
    (((u⁻¹ : Aˣ) : A) * ((u⁻¹ : Aˣ) : A)) = 1 - h • ((u⁻¹ : Aˣ) : A) := by
  have hmul : ((u⁻¹ : Aˣ) : A) * ((u : A) * (u : A)) * ((u⁻¹ : Aˣ) : A) = 1 := by
    calc
      ((u⁻¹ : Aˣ) : A) * ((u : A) * (u : A)) * ((u⁻¹ : Aˣ) : A)
          = (((u⁻¹ : Aˣ) : A) * (u : A)) * ((u : A) * ((u⁻¹ : Aˣ) : A)) := by
            simp only [mul_assoc]
      _ = 1 * 1 := by rw [Units.inv_mul, Units.mul_inv]
      _ = 1 := mul_one 1
  rw [hu] at hmul
  have hexp : ((u⁻¹ : Aˣ) : A) * (1 + h • (u : A)) * ((u⁻¹ : Aˣ) : A) =
      ((u⁻¹ : Aˣ) : A) * ((u⁻¹ : Aˣ) : A) + h • ((u⁻¹ : Aˣ) : A) := by
    rw [mul_add, mul_one, add_mul, mul_smul_comm, smul_mul_assoc,
      Units.inv_mul, one_mul]
  rw [hexp] at hmul
  exact eq_sub_of_add_eq hmul

/-- **Exact All-Pairs Jucys–Murphy Reflection Decomposition (Theorem 3.2(1), Noncommutative `A`):**
in any associative `R`-algebra `A` with invertible Hecke generators `σ : ℕ → Aˣ` satisfying
`σ_i² = 1 + h • σ_i`, for every `m : ℕ`:
1. `J_{m+1} - 1 = h • ∑_{i < m} T_{(i, m)}^+`;
2. `1 - J_{m+1}⁻¹ = h • ∑_{i < m} T_{(i, m)}^-`;
3. `J_{m+1} - J_{m+1}⁻¹ = h • ∑_{i < m} (T_{(i, m)}^+ + T_{(i, m)}^-)`. -/
theorem jucys_murphy_all_pairs_reflection_decomp (σ : ℕ → Aˣ) (h : R)
    (hHecke : ∀ i : ℕ, (σ i : A) * (σ i : A) = 1 + h • (σ i : A)) (m : ℕ) :
    ((jmUnit σ m : A) - 1 = h • ∑ i ∈ Finset.range m, reflPos σ i m) ∧
    (1 - (((jmUnit σ m)⁻¹ : Aˣ) : A) = h • ∑ i ∈ Finset.range m, reflNeg σ i m) ∧
    ((jmUnit σ m : A) - (((jmUnit σ m)⁻¹ : Aˣ) : A) =
      h • ∑ i ∈ Finset.range m, (reflPos σ i m + reflNeg σ i m)) := by
  have h12 :
      ((jmUnit σ m : A) - 1 = h • ∑ i ∈ Finset.range m, reflPos σ i m) ∧
      (1 - (((jmUnit σ m)⁻¹ : Aˣ) : A) = h • ∑ i ∈ Finset.range m, reflNeg σ i m) := by
    induction m with
    | zero =>
        simp [jmUnit]
    | succ m ih =>
        constructor
        · have hj : (jmUnit σ m : A) = 1 + h • ∑ i ∈ Finset.range m, reflPos σ i m :=
            eq_add_of_sub_eq' ih.1
          have hsum_mul : ((σ m : A) * (∑ i ∈ Finset.range m, reflPos σ i m)) * (σ m : A) =
              ∑ i ∈ Finset.range m, ((σ m : A) * reflPos σ i m * (σ m : A)) := by
            rw [Finset.mul_sum, Finset.sum_mul]
          calc
            (jmUnit σ (m + 1) : A) - 1
                = (σ m : A) * (1 + h • ∑ i ∈ Finset.range m, reflPos σ i m) * (σ m : A) - 1 := by
                  simp only [jmUnit, Units.val_mul, hj]
            _ = (σ m : A) * (σ m : A) - 1 +
                  h • (((σ m : A) * (∑ i ∈ Finset.range m, reflPos σ i m)) * (σ m : A)) := by
                  rw [mul_add, mul_one, add_mul, mul_smul_comm, smul_mul_assoc, add_sub_right_comm]
            _ = h • (σ m : A) +
                  h • ∑ i ∈ Finset.range m, ((σ m : A) * reflPos σ i m * (σ m : A)) := by
                  rw [hHecke m, add_sub_cancel_left, hsum_mul]
            _ = h • ∑ i ∈ Finset.range (m + 1), reflPos σ i (m + 1) := by
                  rw [Finset.sum_range_succ, reflPos_diag, ← smul_add, add_comm]
                  congr 2
                  refine Finset.sum_congr rfl fun i hi => ?_
                  exact (reflPos_step_lt σ (Finset.mem_range.mp hi)).symm
        · have hjinv : (((jmUnit σ m)⁻¹ : Aˣ) : A) =
              1 - h • ∑ i ∈ Finset.range m, reflNeg σ i m := by
            have h1 : (1 : A) = h • ∑ i ∈ Finset.range m, reflNeg σ i m +
                (((jmUnit σ m)⁻¹ : Aˣ) : A) := sub_eq_iff_eq_add.mp ih.2
            exact eq_sub_of_add_eq' h1.symm
          have hinv_step : (((jmUnit σ (m + 1))⁻¹ : Aˣ) : A) =
              (((σ m)⁻¹ : Aˣ) : A) * (((jmUnit σ m)⁻¹ : Aˣ) : A) * (((σ m)⁻¹ : Aˣ) : A) := by
            simp only [jmUnit, mul_inv_rev, Units.val_mul, mul_assoc]
          have hsum_inv :
              ((((σ m)⁻¹ : Aˣ) : A) * (∑ i ∈ Finset.range m, reflNeg σ i m)) *
                (((σ m)⁻¹ : Aˣ) : A) =
              ∑ i ∈ Finset.range m,
                ((((σ m)⁻¹ : Aˣ) : A) * reflNeg σ i m * (((σ m)⁻¹ : Aˣ) : A)) := by
            rw [Finset.mul_sum, Finset.sum_mul]
          calc
            1 - (((jmUnit σ (m + 1))⁻¹ : Aˣ) : A)
                = 1 - (((σ m)⁻¹ : Aˣ) : A) *
                    (1 - h • ∑ i ∈ Finset.range m, reflNeg σ i m) *
                    (((σ m)⁻¹ : Aˣ) : A) := by
                  rw [hinv_step, hjinv]
            _ = 1 - (((σ m)⁻¹ : Aˣ) : A) * (((σ m)⁻¹ : Aˣ) : A) +
                  h • (((((σ m)⁻¹ : Aˣ) : A) *
                    (∑ i ∈ Finset.range m, reflNeg σ i m)) *
                    (((σ m)⁻¹ : Aˣ) : A)) := by
                  rw [mul_sub, mul_one, sub_mul, mul_smul_comm, smul_mul_assoc, sub_sub_eq_add_sub,
                    add_sub_right_comm]
            _ = h • (((σ m)⁻¹ : Aˣ) : A) +
                  h • ∑ i ∈ Finset.range m,
                    ((((σ m)⁻¹ : Aˣ) : A) * reflNeg σ i m * (((σ m)⁻¹ : Aˣ) : A)) := by
                  rw [hecke_inv_sq (hHecke m), sub_sub_cancel, hsum_inv]
            _ = h • ∑ i ∈ Finset.range (m + 1), reflNeg σ i (m + 1) := by
                  rw [Finset.sum_range_succ, reflNeg_diag, ← smul_add, add_comm]
                  congr 2
                  refine Finset.sum_congr rfl fun i hi => ?_
                  exact (reflNeg_step_lt σ (Finset.mem_range.mp hi)).symm
  refine ⟨h12.1, h12.2, ?_⟩
  have hsplit : (jmUnit σ m : A) - (((jmUnit σ m)⁻¹ : Aˣ) : A) =
      ((jmUnit σ m : A) - 1) + (1 - (((jmUnit σ m)⁻¹ : Aˣ) : A)) := by
    abel
  rw [hsplit, h12.1, h12.2, ← smul_add, Finset.sum_add_distrib]

end NoncommutativeJucysMurphyReflections

/-! ## 4. Theorem 3.2(2)–(3) & Theorem 3.3 — Four-Row Nuclide Trace, `A = 16` Zero-Crossing & `q`-Wigner `SU(4)` Cusp -/

section FourRowWignerAndZeroCrossing

section CommRingTheorems

variable {R : Type*} [CommRing R]

/-- Twice the Jucys–Murphy fermionic exchange contribution `-[2(c - r)]_q` of cell `(r, c)`
(`1 ≤ r ≤ 4`, `1 ≤ c`). -/
def cellJMTwo (q : Rˣ) (r c : ℤ) : R :=
  -qInt q (2 * (c - r))

/-- Incremental `c`-th `α`-cluster column sum `2 ΔE_α(c; q) = -∑_{r=1}^4 [2(c - r)]_q` across the
four spin–isospin rows `r = 1, 2, 3, 4`. -/
def alphaColumnDeltaTwo (q : Rˣ) (c : ℤ) : R :=
  cellJMTwo q 1 c + cellJMTwo q 2 c + cellJMTwo q 3 c + cellJMTwo q 4 c

/-- Cumulative `k`-`α` spin–isospin exchange trace `2 S_α(k; q) = ∑_{c=1}^k 2 ΔE_α(c; q)` on the
four-row rectangular Young diagram `[k, k, k, k] ⊢ 4k` (`A = 4k`). -/
def alphaClusterJMTwo (q : Rˣ) (k : ℕ) : R :=
  ∑ j ∈ Finset.range k, alphaColumnDeltaTwo q ((j : ℤ) + 1)

/-- General four-row nuclide Jucys–Murphy cell sum
`2 S_JM(n₁, n₂, n₃, n₄; q) = ∑_{r=1}^4 ∑_{c=1}^{n_r} (-[2(c - r)]_q)` for arbitrary occupancies
`(n₁, n₂, n₃, n₄)` (`{n↑, n↓, p↑, p↓}`). -/
def jmFourRowCellSumTwo (q : Rˣ) (n₁ n₂ n₃ n₄ : ℕ) : R :=
  (∑ j ∈ Finset.range n₁, cellJMTwo q 1 ((j : ℤ) + 1)) +
  (∑ j ∈ Finset.range n₂, cellJMTwo q 2 ((j : ℤ) + 1)) +
  (∑ j ∈ Finset.range n₃, cellJMTwo q 3 ((j : ℤ) + 1)) +
  (∑ j ∈ Finset.range n₄, cellJMTwo q 4 ((j : ℤ) + 1))

/-- Closed-form polynomial evaluation of `2 S_JM(n₁, n₂, n₃, n₄; q)` for arbitrary integer row
parameters `(n₁, n₂, n₃, n₄)` over `[CommRing R]`. -/
def jmFourRowClosedTwo (q : Rˣ) (n₁ n₂ n₃ n₄ : ℤ) : R :=
  -(qInt q n₁ * qInt q (n₁ - 1) +
    qInt q n₂ * qInt q (n₂ - 3) +
    qInt q n₃ * qInt q (n₃ - 5) +
    qInt q n₄ * qInt q (n₄ - 7))

/-- **Exact Four-Row Column Identity (Theorem 3.2(2), `[CommRing R]`):**
summing `[2(c - r)]_q` across `r = 1, 2, 3, 4` equals `[2c - 5]_q * [4]_q`, and multiplying by
`h = q - q⁻¹` yields `∑_{r=1}^4 (q^{2(c-r)} - q^{-2(c-r)}) = h * [2c - 5]_q * [4]_q`. -/
theorem alphaColumnDeltaTwo_eq (q : Rˣ) (c : ℤ) :
    alphaColumnDeltaTwo q c = -qInt q (2 * c - 5) * qInt q 4 ∧
    (qPow q (2 * (c - 1)) - qPow q (-(2 * (c - 1)))) +
    (qPow q (2 * (c - 2)) - qPow q (-(2 * (c - 2)))) +
    (qPow q (2 * (c - 3)) - qPow q (-(2 * (c - 3)))) +
    (qPow q (2 * (c - 4)) - qPow q (-(2 * (c - 4)))) =
      hStep q * qInt q (2 * c - 5) * qInt q 4 := by
  have h14 := qInt_add_add_qInt_sub q (2 * c - 5) 3
  have h23 := qInt_add_add_qInt_sub q (2 * c - 5) 1
  have c1 : 2 * c - 5 + 3 = 2 * (c - 1) := by ring
  have c4 : 2 * c - 5 - 3 = 2 * (c - 4) := by ring
  have c2 : 2 * c - 5 + 1 = 2 * (c - 2) := by ring
  have c3 : 2 * c - 5 - 1 = 2 * (c - 3) := by ring
  rw [c1, c4] at h14
  rw [c2, c3] at h23
  have hsum : qInt q (2 * (c - 1)) + qInt q (2 * (c - 2)) +
      qInt q (2 * (c - 3)) + qInt q (2 * (c - 4)) =
      qInt q (2 * c - 5) * qInt q 4 := by
    rw [qInt_four]
    linear_combination h14 + h23
  refine ⟨?_, ?_⟩
  · unfold alphaColumnDeltaTwo cellJMTwo
    linear_combination -hsum
  · rw [← h_mul_qInt, ← h_mul_qInt, ← h_mul_qInt, ← h_mul_qInt]
    linear_combination hStep q * hsum

/-- **Exact Cumulative `[k, k, k, k]` `α`-Cluster Factorization (Theorem 3.2(2), `[CommRing R]`):**
for every `k : ℕ`, `2 S_α(k; q) = -[4]_q * [k]_q * [k - 4]_q` identically in every `[CommRing R]`. -/
theorem alphaClusterJMTwo_eq (q : Rˣ) (k : ℕ) :
    alphaClusterJMTwo q k = -qInt q 4 * qInt q (k : ℤ) * qInt q ((k : ℤ) - 4) := by
  induction k with
  | zero =>
      simp [alphaClusterJMTwo]
  | succ k ih =>
      unfold alphaClusterJMTwo at ih ⊢
      rw [Finset.sum_range_succ, ih, (alphaColumnDeltaTwo_eq q ((k : ℤ) + 1)).1]
      have hstep := qInt_mul_succ_sub q (k : ℤ) ((k : ℤ) - 4)
      have hc1 : ((k + 1 : ℕ) : ℤ) = (k : ℤ) + 1 := by push_cast; ring
      have hc2 : (k : ℤ) + 1 - 4 = (k : ℤ) - 4 + 1 := by ring
      have hc3 : 2 * ((k : ℤ) + 1) - 5 = (k : ℤ) + ((k : ℤ) - 4) + 1 := by ring
      rw [hc1, hc2, hc3]
      linear_combination (qInt q 4) * hstep

/-- **Universal `A = 16` (`¹⁶O`, `k = 4`) Exact Zero-Crossing (Theorem 3.2(3), `[CommRing R]`):**
`2 S_α(4; q) = 0` holds identically for **all** invertible `q : Rˣ` in **every** commutative ring `R`. -/
@[simp]
theorem alphaClusterJMTwo_at_four_eq_zero (q : Rˣ) :
    alphaClusterJMTwo q 4 = 0 := by
  rw [alphaClusterJMTwo_eq]
  norm_num

/-- Light-cluster mirror identity `2 S_α(1; q) = 2 S_α(3; q) = [4]_q [3]_q` (`⁴He` and `¹²C`) and
peak `2 S_α(2; q) = [4]_q [2]_q²` (`⁸Be`) over `[CommRing R]`. -/
theorem alphaClusterJMTwo_light_values (q : Rˣ) :
    alphaClusterJMTwo q 1 = qInt q 4 * qInt q 3 ∧
    alphaClusterJMTwo q 2 = qInt q 4 * qInt q 2 * qInt q 2 ∧
    alphaClusterJMTwo q 3 = qInt q 4 * qInt q 3 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [alphaClusterJMTwo_eq]
    have h : ((1 : ℕ) : ℤ) - 4 = -3 := by norm_num
    rw [h, qInt_neg, Nat.cast_one, qInt_one_idx]
    ring
  · rw [alphaClusterJMTwo_eq]
    have h : ((2 : ℕ) : ℤ) - 4 = -2 := by norm_num
    rw [h, qInt_neg]
    norm_cast
    ring
  · rw [alphaClusterJMTwo_eq]
    have h : ((3 : ℕ) : ℤ) - 4 = -1 := by norm_num
    rw [h, qInt_neg]
    norm_num

/-- **Single-Row Jucys–Murphy Sum Over `[CommRing R]`:**
for any row index `r : ℤ` and row length `n : ℕ`,
`∑_{c=1}^n (-[2(c - r)]_q) = -[n]_q * [n + 1 - 2r]_q`. -/
theorem row_cellJMTwo_sum (q : Rˣ) (r : ℤ) (n : ℕ) :
    ∑ j ∈ Finset.range n, cellJMTwo q r ((j : ℤ) + 1) =
      -qInt q (n : ℤ) * qInt q ((n : ℤ) + 1 - 2 * r) := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      unfold cellJMTwo
      have hstep := qInt_mul_succ_sub q (n : ℤ) ((n : ℤ) + 1 - 2 * r)
      have hc1 : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
      have hc2 : (n : ℤ) + 1 + 1 - 2 * r = ((n : ℤ) + 1 - 2 * r) + 1 := by ring
      have hc3 : 2 * (((n : ℤ) + 1) - r) = (n : ℤ) + ((n : ℤ) + 1 - 2 * r) + 1 := by ring
      rw [hc1, hc2, hc3]
      linear_combination hstep

/-- **General Four-Row Nuclide Trace Formula (Theorem 3.3(1), `[CommRing R]`):**
for arbitrary occupancies `(n₁, n₂, n₃, n₄ : ℕ)` (`{n↑, n↓, p↑, p↓}`),
`2 S_JM(n₁, n₂, n₃, n₄; q) = -([n₁]_q [n₁ - 1]_q + [n₂]_q [n₂ - 3]_q + [n₃]_q [n₃ - 5]_q + [n₄]_q [n₄ - 7]_q)`. -/
theorem jmFourRowCellSumTwo_eq_closed (q : Rˣ) (n₁ n₂ n₃ n₄ : ℕ) :
    jmFourRowCellSumTwo q n₁ n₂ n₃ n₄ =
      jmFourRowClosedTwo q (n₁ : ℤ) (n₂ : ℤ) (n₃ : ℤ) (n₄ : ℤ) := by
  unfold jmFourRowCellSumTwo jmFourRowClosedTwo
  rw [row_cellJMTwo_sum, row_cellJMTwo_sum, row_cellJMTwo_sum, row_cellJMTwo_sum]
  have h1 : (n₁ : ℤ) + 1 - 2 * 1 = (n₁ : ℤ) - 1 := by ring
  have h2 : (n₂ : ℤ) + 1 - 2 * 2 = (n₂ : ℤ) - 3 := by ring
  have h3 : (n₃ : ℤ) + 1 - 2 * 3 = (n₃ : ℤ) - 5 := by ring
  have h4 : (n₄ : ℤ) + 1 - 2 * 4 = (n₄ : ℤ) - 7 := by ring
  rw [h1, h2, h3, h4]
  ring

/-- Rectangular `[k, k, k, k]` specialization of Theorem 3.3(1) recovers Theorem 3.2(2)
`-[4]_q * [k]_q * [k - 4]_q` over `[CommRing R]` for all `k : ℤ`. -/
theorem jmFourRowClosedTwo_rect_eq (q : Rˣ) (k : ℤ) :
    jmFourRowClosedTwo q k k k k = -qInt q 4 * qInt q k * qInt q (k - 4) := by
  unfold jmFourRowClosedTwo
  have h14 := qInt_add_add_qInt_sub q (k - 4) 3
  have h23 := qInt_add_add_qInt_sub q (k - 4) 1
  have c1 : k - 4 + 3 = k - 1 := by ring
  have c4 : k - 4 - 3 = k - 7 := by ring
  have c2 : k - 4 + 1 = k - 3 := by ring
  have c3 : k - 4 - 1 = k - 5 := by ring
  rw [c1, c4] at h14
  rw [c2, c3] at h23
  rw [qInt_four]
  linear_combination (-qInt q k) * (h14 + h23)

theorem jmFourRowCellSumTwo_rect_eq_alphaCluster (q : Rˣ) (k : ℕ) :
    jmFourRowCellSumTwo q k k k k = alphaClusterJMTwo q k := by
  rw [jmFourRowCellSumTwo_eq_closed, jmFourRowClosedTwo_rect_eq, alphaClusterJMTwo_eq]

/-- **Exact `q`-Wigner `SU(4)` Isospin Asymmetry Factorization (Theorem 3.3(2), `[CommRing R]`):**
for all `k δ : ℤ` over any commutative ring `R`,
`2 (S_JM(k+δ, k+δ, k-δ, k-δ; q) - S_JM(k, k, k, k; q)) = -[2]_q (q^{2k-4} + q^{-(2k-4)}) [δ]_q [δ + 2]_q`. -/
theorem jmFourRowClosedTwo_wigner_isospin_diff (q : Rˣ) (k δ : ℤ) :
    jmFourRowClosedTwo q (k + δ) (k + δ) (k - δ) (k - δ) -
      jmFourRowClosedTwo q k k k k =
      -qInt q 2 * (qPow q (2 * k - 4) + qPow q (-(2 * k - 4))) *
        qInt q δ * qInt q (δ + 2) := by
  have hpair : ∀ x y : ℤ,
      jmFourRowClosedTwo q x x y y =
        -qInt q 2 * (qInt q x * qInt q (x - 2) + qInt q y * qInt q (y - 6)) := by
    intro x y
    unfold jmFourRowClosedTwo
    have hx := qInt_add_add_qInt_sub q (x - 2) 1
    have hy := qInt_add_add_qInt_sub q (y - 6) 1
    have cx1 : x - 2 + 1 = x - 1 := by ring
    have cx2 : x - 2 - 1 = x - 3 := by ring
    have cy1 : y - 6 + 1 = y - 5 := by ring
    have cy2 : y - 6 - 1 = y - 7 := by ring
    rw [cx1, cx2] at hx
    rw [cy1, cy2] at hy
    rw [qInt_two]
    linear_combination (-qInt q x) * hx + (-qInt q y) * hy
  rw [hpair (k + δ) (k - δ), hpair k k]
  let G : ℤ → R := fun d =>
    (qInt q (k + d) * qInt q (k + d - 2) + qInt q (k - d) * qInt q (k - d - 6)) -
      (qInt q k * qInt q (k - 2) + qInt q k * qInt q (k - 6))
  let H : ℤ → R := fun d =>
    (qPow q (2 * k - 4) + qPow q (-(2 * k - 4))) * qInt q d * qInt q (d + 2)
  have hstepGH : ∀ d : ℤ, G (d + 1) - G d = H (d + 1) - H d := by
    intro d
    have s1 := qInt_mul_succ_sub q (k + d) (k + d - 2)
    have s2 := qInt_mul_succ_sub q (k - d - 1) (k - d - 7)
    have s3 := qInt_mul_succ_sub q d (d + 2)
    have hc1 : k + (d + 1) = k + d + 1 := by ring
    have hc2 : k + d + 1 - 2 = (k + d - 2) + 1 := by ring
    have hc3 : (k + d) + (k + d - 2) + 1 = 2 * k + 2 * d - 1 := by ring
    have hc4 : k - (d + 1) = k - d - 1 := by ring
    have hc5 : k - d - 1 - 6 = k - d - 7 := by ring
    have hc6 : k - d - 1 + 1 = k - d := by ring
    have hc7 : k - d - 7 + 1 = k - d - 6 := by ring
    have hc8 : (k - d - 1) + (k - d - 7) + 1 = 2 * k - 2 * d - 7 := by ring
    have hc9 : d + 1 + 2 = d + 2 + 1 := by ring
    have hc10 : d + (d + 2) + 1 = 2 * d + 3 := by ring
    rw [hc3] at s1
    rw [hc6, hc7, hc8] at s2
    rw [hc10] at s3
    have hshift := qInt_add_add_qInt_sub q (2 * d + 3) (2 * k - 4)
    have hs_plus : (2 * d + 3) + (2 * k - 4) = 2 * k + 2 * d - 1 := by ring
    have hs_minus : (2 * d + 3) - (2 * k - 4) = -(2 * k - 2 * d - 7) := by ring
    rw [hs_plus, hs_minus, qInt_neg] at hshift
    dsimp only [G, H]
    rw [hc1, hc2, hc4, hc5, hc9]
    linear_combination s1 - s2 - (qPow q (2 * k - 4) + qPow q (-(2 * k - 4))) * s3 + hshift
  have hG0 : G 0 = H 0 := by
    dsimp only [G, H]
    simp
  have hpos : ∀ n : ℕ, G (n : ℤ) = H (n : ℤ) := by
    intro n
    induction n with
    | zero => exact hG0
    | succ n ih =>
        have hc : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
        rw [hc]
        linear_combination ih + hstepGH (n : ℤ)
  have hneg : ∀ n : ℕ, G (-((n : ℤ))) = H (-((n : ℤ))) := by
    intro n
    induction n with
    | zero => simpa using hG0
    | succ n ih =>
        have hc : -(((n + 1 : ℕ) : ℤ)) + 1 = -(n : ℤ) := by push_cast; ring
        have hst := hstepGH (-(((n + 1 : ℕ) : ℤ)))
        rw [hc] at hst
        linear_combination ih - hst
  have hGH : G δ = H δ := by
    cases δ with
    | ofNat n => exact hpos n
    | negSucc n =>
        have hm : Int.negSucc n = -(((n + 1 : ℕ) : ℤ)) := rfl
        rw [hm]
        exact hneg (n + 1)
  dsimp only [G, H] at hGH
  linear_combination (-qInt q 2) * hGH

/-- Natural-occupancy `A = 4k` (`δ ≤ k`, `N = 2(k + δ)`, `Z = 2(k - δ)`) version of the `q`-Wigner
`SU(4)` isospin asymmetry factorization directly on `jmFourRowCellSumTwo`. -/
theorem jmFourRowCellSumTwo_wigner_isospin_diff (q : Rˣ) {k δ : ℕ} (hδ : δ ≤ k) :
    jmFourRowCellSumTwo q (k + δ) (k + δ) (k - δ) (k - δ) -
      jmFourRowCellSumTwo q k k k k =
      -qInt q 2 * (qPow q (2 * (k : ℤ) - 4) + qPow q (-(2 * (k : ℤ) - 4))) *
        qInt q (δ : ℤ) * qInt q ((δ : ℤ) + 2) := by
  rw [jmFourRowCellSumTwo_eq_closed, jmFourRowCellSumTwo_eq_closed]
  have hadd : ((k + δ : ℕ) : ℤ) = (k : ℤ) + (δ : ℤ) := by push_cast; ring
  have hsub : ((k - δ : ℕ) : ℤ) = (k : ℤ) - (δ : ℤ) := Nat.cast_sub hδ
  rw [hadd, hsub]
  exact jmFourRowClosedTwo_wigner_isospin_diff q (k : ℤ) (δ : ℤ)

/-- **Exact Classical `q = 1` Wigner `SU(4)` Supermultiplet Casimir & Linear Cusp Recovery
(Theorem 3.3(3), `[CommRing R]`):**
evaluating at `q = (1 : Rˣ)` gives `-4 δ (δ + 2) = -T(T + 4)` for `T = 2δ`, and on `ℤ` with
neutron excess `d = N - Z = 4δ` (`T = 2|δ| = |d| / 2`), `4 * (-T(T + 4)) = -d² - 8|d|`
(recovering both the quadratic isospin parabola `-T²` and the linear Wigner `N = Z` cusp `-4T`). -/
theorem wigner_su4_classical_casimir_and_cusp (k δ : ℤ) :
    (jmFourRowClosedTwo (1 : Rˣ) (k + δ) (k + δ) (k - δ) (k - δ) -
      jmFourRowClosedTwo (1 : Rˣ) k k k k : R) =
      -4 * (δ : R) * ((δ : R) + 2) ∧
    (-4 * (δ : R) * ((δ : R) + 2)) = -(2 * (δ : R)) * (2 * (δ : R) + 4) ∧
    (4 * (-4 * |δ| * (|δ| + 2)) : ℤ) = -(4 * δ) ^ 2 - 8 * |4 * δ| := by
  refine ⟨?_, by ring, ?_⟩
  · rw [jmFourRowClosedTwo_wigner_isospin_diff]
    simp only [qInt_unit_one, qPow_unit_one]
    push_cast
    ring
  · rcases le_total 0 δ with hδ | hδ
    · have h1 : |δ| = δ := abs_of_nonneg hδ
      have h2 : |(4 : ℤ) * δ| = 4 * δ := abs_of_nonneg (by omega)
      rw [h1, h2]
      ring
    · have h1 : |δ| = -δ := abs_of_nonpos hδ
      have h2 : |(4 : ℤ) * δ| = -(4 * δ) := abs_of_nonpos (by omega)
      rw [h1, h2]
      ring

end CommRingTheorems

section OrderedSignTrichotomy

variable {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]

/-- **Universal `[k, k, k, k]` `A = 16` Sign Reversal (Theorem 3.2(3), `q > 1`):**
for every `(q : Lˣ)` with `(1 : L) < (q : L)`:
1. **Light `α`-nuclei `k ∈ {1, 2, 3}` (`A = 4, 8, 12`: `⁴He, ⁸Be, ¹²C`):**
   `0 < alphaClusterJMTwo q k` (net attractive), with `alphaClusterJMTwo q 1 < alphaClusterJMTwo q 2`;
2. **Closed tetrahedral `p`-shell `k = 4` (`A = 16`: `¹⁶O`):**
   `alphaClusterJMTwo q 4 = 0`;
3. **Mid-shell and heavy `α`-nuclei `k ≥ 5` (`A = 20, 24, …`):**
   `alphaClusterJMTwo q k < 0` (strictly repulsive for **all** `k ≥ 5`). -/
theorem alpha_cluster_jm_sign_reversal (q : Lˣ) (hq : (1 : L) < (q : L)) :
    (0 : L) < alphaClusterJMTwo q 1 ∧
    (0 : L) < alphaClusterJMTwo q 2 ∧
    (0 : L) < alphaClusterJMTwo q 3 ∧
    alphaClusterJMTwo q 1 < alphaClusterJMTwo q 2 ∧
    alphaClusterJMTwo q 4 = 0 ∧
    ∀ k : ℕ, 5 ≤ k → alphaClusterJMTwo q k < 0 := by
  have h4pos : (0 : L) < qInt q 4 := qInt_pos_of_pos q hq (by omega)
  have h3pos : (0 : L) < qInt q 3 := qInt_pos_of_pos q hq (by omega)
  have h2pos : (0 : L) < qInt q 2 := qInt_pos_of_pos q hq (by omega)
  have hvals := alphaClusterJMTwo_light_values q
  have hk1 : (0 : L) < alphaClusterJMTwo q 1 := by
    rw [hvals.1]
    exact mul_pos h4pos h3pos
  have hk2 : (0 : L) < alphaClusterJMTwo q 2 := by
    rw [hvals.2.1]
    exact mul_pos (mul_pos h4pos h2pos) h2pos
  have hk3 : (0 : L) < alphaClusterJMTwo q 3 := by
    rw [hvals.2.2]
    exact mul_pos h4pos h3pos
  have h1lt2 : alphaClusterJMTwo q 1 < alphaClusterJMTwo q 2 := by
    rw [hvals.1, hvals.2.1]
    have hsq : qInt q 2 * qInt q 2 - qInt q 3 = 1 := by
      rw [qInt_two, qInt_three]
      have h11 : qPow q 1 * qPow q 1 = qPow q 2 := by rw [← qPow_add]; norm_num
      have h1m1 : qPow q 1 * qPow q (-1) = 1 := qPow_mul_neg_cancel q 1
      have hm11 : qPow q (-1) * qPow q (-1) = qPow q (-2) := by rw [← qPow_add]; norm_num
      calc
        (qPow q 1 + qPow q (-1)) * (qPow q 1 + qPow q (-1)) - (qPow q 2 + 1 + qPow q (-2))
            = qPow q 1 * qPow q 1 + 2 * (qPow q 1 * qPow q (-1)) +
                qPow q (-1) * qPow q (-1) - (qPow q 2 + 1 + qPow q (-2)) := by ring
        _ = 1 := by rw [h11, h1m1, hm11]; ring
    have hdiff : qInt q 4 * qInt q 2 * qInt q 2 - qInt q 4 * qInt q 3 = qInt q 4 := by
      calc
        qInt q 4 * qInt q 2 * qInt q 2 - qInt q 4 * qInt q 3
            = qInt q 4 * (qInt q 2 * qInt q 2 - qInt q 3) := by ring
        _ = qInt q 4 := by rw [hsq, mul_one]
    linarith
  refine ⟨hk1, hk2, hk3, h1lt2, alphaClusterJMTwo_at_four_eq_zero q, ?_⟩
  intro k hk
  rw [alphaClusterJMTwo_eq]
  have hk_pos : (0 : L) < qInt q (k : ℤ) := qInt_pos_of_pos q hq (by omega)
  have hkm4_pos : (0 : L) < qInt q ((k : ℤ) - 4) := qInt_pos_of_pos q hq (by omega)
  have hprod : (0 : L) < qInt q 4 * qInt q (k : ℤ) * qInt q ((k : ℤ) - 4) :=
    mul_pos (mul_pos h4pos hk_pos) hkm4_pos
  linarith

/-- **Strict Negativity & Mass-Growth of `q`-Wigner `SU(4)` Isospin Asymmetry (Theorem 3.3(3), `q > 1`):**
for `q > 1` and `δ ≥ 1`, the isospin asymmetry shift is strictly negative, and its hyperbolic mass
prefactor `q^{2k-4} + q^{-(2k-4)}` grows strictly monotonically for `k₂ > k₁ ≥ 2`. -/
theorem wigner_isospin_penalty_and_growth (q : Lˣ) (hq : (1 : L) < (q : L))
    {k₁ k₂ δ : ℕ} (hk₁ : 2 ≤ k₁) (hk : k₁ < k₂) (hδ : 1 ≤ δ) :
    jmFourRowClosedTwo q ((k₁ : ℤ) + (δ : ℤ)) ((k₁ : ℤ) + (δ : ℤ))
      ((k₁ : ℤ) - (δ : ℤ)) ((k₁ : ℤ) - (δ : ℤ)) -
      jmFourRowClosedTwo q (k₁ : ℤ) (k₁ : ℤ) (k₁ : ℤ) (k₁ : ℤ) < 0 ∧
    (2 : L) ≤ qPow q (2 * (k₁ : ℤ) - 4) + qPow q (-(2 * (k₁ : ℤ) - 4)) ∧
    qPow q (2 * (k₁ : ℤ) - 4) + qPow q (-(2 * (k₁ : ℤ) - 4)) <
      qPow q (2 * (k₂ : ℤ) - 4) + qPow q (-(2 * (k₂ : ℤ) - 4)) := by
  rw [jmFourRowClosedTwo_wigner_isospin_diff]
  have h2pos : (0 : L) < qInt q 2 := qInt_pos_of_pos q hq (by omega)
  have hcosh1_pos : (0 : L) < qPow q (2 * (k₁ : ℤ) - 4) + qPow q (-(2 * (k₁ : ℤ) - 4)) :=
    add_pos (qPow_pos_of_one_lt q hq _) (qPow_pos_of_one_lt q hq _)
  have hd_pos : (0 : L) < qInt q (δ : ℤ) := qInt_pos_of_pos q hq (by omega)
  have hd2_pos : (0 : L) < qInt q ((δ : ℤ) + 2) := qInt_pos_of_pos q hq (by omega)
  have hprod : (0 : L) < qInt q 2 *
      (qPow q (2 * (k₁ : ℤ) - 4) + qPow q (-(2 * (k₁ : ℤ) - 4))) *
      qInt q (δ : ℤ) * qInt q ((δ : ℤ) + 2) :=
    mul_pos (mul_pos (mul_pos h2pos hcosh1_pos) hd_pos) hd2_pos
  have hc1 : 2 * (k₁ : ℤ) - 4 = ((2 * k₁ - 4 : ℕ) : ℤ) := by omega
  have hc2 : 2 * (k₂ : ℤ) - 4 = ((2 * k₂ - 4 : ℕ) : ℤ) := by omega
  have hge2 : (2 : L) ≤ qPow q (2 * (k₁ : ℤ) - 4) + qPow q (-(2 * (k₁ : ℤ) - 4)) := by
    rw [hc1]
    cases h0 : 2 * k₁ - 4 with
    | zero =>
        simp
        norm_num
    | succ m =>
        have hgt := qPow_cosh_strictMono q hq (b := 0) (a := m + 1) (by omega)
        simp only [Nat.cast_zero, neg_zero, qPow_zero] at hgt
        linarith
  have hlt : qPow q (2 * (k₁ : ℤ) - 4) + qPow q (-(2 * (k₁ : ℤ) - 4)) <
      qPow q (2 * (k₂ : ℤ) - 4) + qPow q (-(2 * (k₂ : ℤ) - 4)) := by
    rw [hc1, hc2]
    exact qPow_cosh_strictMono q hq (b := 2 * k₁ - 4) (a := 2 * k₂ - 4) (by omega)
  exact ⟨by linarith, hge2, hlt⟩

end OrderedSignTrichotomy

end FourRowWignerAndZeroCrossing

/-! ## 5. Simplicial Betti Filtration `(E, b₁, b₂)` on `(K₂, ∂Δ², ∂Δ³)` (`A = 2, 3, 4`) -/

section SimplicialBettiFiltration

variable {R : Type*} [CommRing R]

/-- Edge count `E = A(A - 1)/2`, 1-skeleton cycle rank `b₁(K_A) = (A - 1)(A - 2)/2`, and 2-sphere
boundary cavity rank `b₂(∂Δ^{A-1})` (`1` at `A = 4`, `0` for `A < 4`) on `(K₂, ∂Δ², ∂Δ³)`. -/
def simplicialBettiFiltration (A : ℕ) : ℕ × ℕ × ℕ :=
  (A * (A - 1) / 2, (A - 1) * (A - 2) / 2, if A = 4 then 1 else 0)

/-- Exact filtration tuples `(1, 0, 0)` at `A = 2` (`²H`, `K₂`), `(3, 1, 0)` at `A = 3` (`³H`,
`∂Δ²`), and `(6, 3, 1)` at `A = 4` (`⁴He`, `∂Δ³`, first non-zero `b₂ = 1` cavity). -/
theorem simplicialBettiFiltration_light_nuclei :
    simplicialBettiFiltration 2 = (1, 0, 0) ∧
    simplicialBettiFiltration 3 = (3, 1, 0) ∧
    simplicialBettiFiltration 4 = (6, 3, 1) := by
  decide

/-- Simplicial boundary `∂₁ : C₁(K₂; R) → C₀(K₂; R)` at `A = 2` (`e₀₁ ↦ (-v₀, +v₁)`). -/
def d1K2 (e01 : R) : R × R :=
  (-e01, e01)

/-- Simplicial boundary `∂₁ : C₁(∂Δ²; R) → C₀(∂Δ²; R)` at `A = 3` on oriented edges
`(e₀₁, e₀₂, e₁₂)`. -/
def d1Delta2Boundary (c : R × R × R) : R × R × R :=
  (-c.1 - c.2.1, c.1 - c.2.2, c.2.1 + c.2.2)

/-- Simplicial boundary `∂₁ : C₁(K₄; R) → C₀(K₄; R)` at `A = 4` on the `6` oriented edges
`(e₀₁, e₀₂, e₀₃, e₁₂, e₁₃, e₂₃)`. -/
def d1K4 (c : Fin 6 → R) : Fin 4 → R :=
  ![-c 0 - c 1 - c 2, c 0 - c 3 - c 4, c 1 + c 3 - c 5, c 2 + c 4 + c 5]

/-- Simplicial boundary `∂₂ : C₂(∂Δ³; R) → C₁(K₄; R)` at `A = 4` on the `4` oriented triangular
faces `(f₁₂₃, f₀₂₃, f₀₁₃, f₀₁₂)` of `∂Δ³`, using `∂₂[v_i, v_j, v_k] = e_{jk} - e_{ik} + e_{ij}` on
edges `(e₀₁, e₀₂, e₀₃, e₁₂, e₁₃, e₂₃)`. -/
def d2Delta3Boundary (f : Fin 4 → R) : Fin 6 → R :=
  ![f 2 + f 3, f 1 - f 3, -f 1 - f 2, f 0 + f 3, -f 0 + f 2, f 0 + f 1]

/-- Canonical `3`-parameter basis `(u, v, w) ↦ C₁(K₄; R)` of `ker ∂₁(K₄)` over `[CommRing R]`
(parametrized by the three incident edges `(e₁₂, e₁₃, e₂₃) = (u, v, w)`). -/
def cycleBasisK4 (u v w : R) : Fin 6 → R :=
  ![u + v, -u + w, -v - w, u, v, w]

/-- Fundamental `2`-sphere cavity generator `s • (f₁₂₃ - f₀₂₃ + f₀₁₃ - f₀₁₂)` of `ker ∂₂(∂Δ³)`
over `[CommRing R]`. -/
def cavityClassDelta3 (s : R) : Fin 4 → R :=
  ![s, -s, s, -s]

/-- **Chain-Complex Boundary Identity `∂₁ ∘ ∂₂ = 0` on `∂Δ³` (`[CommRing R]`):** -/
theorem d1K4_comp_d2Delta3Boundary (f : Fin 4 → R) :
    d1K4 (d2Delta3Boundary f) = 0 := by
  ext i
  fin_cases i <;> (dsimp [d1K4, d2Delta3Boundary]; ring)

/-- **Exact Cycle-Space Characterizations on `(K₂, ∂Δ², ∂Δ³)` Over `[CommRing R]`:**
1. `ker ∂₁(K₂) = {0}` (rank `b₁ = 0`);
2. `ker ∂₁(∂Δ²) = R · (1, -1, 1)` (free of rank `b₁ = 1`);
3. `ker ∂₁(K₄) = im cycleBasisK4 ≅ R³` (free of rank `b₁(K₄) = 3`);
4. `ker ∂₂(∂Δ³) = im cavityClassDelta3 ≅ R¹` (free of rank `b₂(∂Δ³) = 1`). -/
theorem simplicial_cycle_kernels_light_nuclei :
    (∀ e : R, d1K2 e = (0, 0) ↔ e = 0) ∧
    (∀ c : R × R × R, d1Delta2Boundary c = (0, 0, 0) ↔ ∃ t : R, c = (t, -t, t)) ∧
    (∀ c : Fin 6 → R, d1K4 c = 0 ↔ ∃ u v w : R, c = cycleBasisK4 u v w) ∧
    (∀ f : Fin 4 → R, d2Delta3Boundary f = 0 ↔ ∃ s : R, f = cavityClassDelta3 s) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro e
    simp [d1K2]
  · intro ⟨c01, c02, c12⟩
    constructor
    · intro h
      unfold d1Delta2Boundary at h
      have h1 : -c01 - c02 = 0 := congrArg Prod.fst h
      have h2 : c01 - c12 = 0 := congrArg (fun p => p.2.1) h
      refine ⟨c01, ?_⟩
      refine Prod.ext rfl (Prod.ext ?_ ?_)
      · linear_combination -h1
      · linear_combination -h2
    · rintro ⟨t, heq⟩
      rw [heq]
      unfold d1Delta2Boundary
      refine Prod.ext (by ring) (Prod.ext (by ring) (by ring))
  · intro c
    constructor
    · intro h
      have h1 : c 0 - c 3 - c 4 = 0 := congrFun h 1
      have h2 : c 1 + c 3 - c 5 = 0 := congrFun h 2
      have h3 : c 2 + c 4 + c 5 = 0 := congrFun h 3
      refine ⟨c 3, c 4, c 5, ?_⟩
      ext i
      fin_cases i
      · change c 0 = c 3 + c 4
        linear_combination h1
      · change c 1 = -c 3 + c 5
        linear_combination h2
      · change c 2 = -c 4 - c 5
        linear_combination h3
      · rfl
      · rfl
      · rfl
    · rintro ⟨u, v, w, rfl⟩
      ext i
      fin_cases i <;> (dsimp [d1K4, cycleBasisK4]; ring)
  · intro f
    constructor
    · intro h
      have h0 : f 2 + f 3 = 0 := congrFun h 0
      have h1 : f 1 - f 3 = 0 := congrFun h 1
      have h3 : f 0 + f 3 = 0 := congrFun h 3
      refine ⟨f 0, ?_⟩
      ext i
      fin_cases i
      · rfl
      · change f 1 = -f 0
        linear_combination h1 + h3
      · change f 2 = f 0
        linear_combination h0 - h3
      · change f 3 = -f 0
        linear_combination h3
    · rintro ⟨s, rfl⟩
      ext i
      fin_cases i <;> (dsimp [d2Delta3Boundary, cavityClassDelta3]; ring)

/-- Betti-graded cluster binding functional `E · ε_edge + b₁ · ε_loop + b₂ · ε_cav` and its unique
Möbius cumulant inversion `(ε_edge, ε_loop, ε_cav) = (B₂, B₃ - 3 B₂, B₄ - 3 B₃ + 3 B₂)` over
`[CommRing R]`. -/
def bettiGradedBinding (ε_edge ε_loop ε_cav : R) (A : ℕ) : R :=
  let (e, b1, b2) := simplicialBettiFiltration A
  (e : R) * ε_edge + (b1 : R) * ε_loop + (b2 : R) * ε_cav

theorem bettiGradedBinding_mobius_inversion (B₂ B₃ B₄ : R) :
    bettiGradedBinding B₂ (B₃ - 3 * B₂) (B₄ - 3 * B₃ + 3 * B₂) 2 = B₂ ∧
    bettiGradedBinding B₂ (B₃ - 3 * B₂) (B₄ - 3 * B₃ + 3 * B₂) 3 = B₃ ∧
    bettiGradedBinding B₂ (B₃ - 3 * B₂) (B₄ - 3 * B₃ + 3 * B₂) 4 = B₄ := by
  refine ⟨?_, ?_, ?_⟩
  · unfold bettiGradedBinding simplicialBettiFiltration; dsimp; ring
  · unfold bettiGradedBinding simplicialBettiFiltration; dsimp; ring
  · unfold bettiGradedBinding simplicialBettiFiltration; dsimp; ring

end SimplicialBettiFiltration

/-! ## 6. Master Package Theorem Referenced by `prop:jucys-murphy-four-row-wigner-cusp` -/

/-- **Master Package Theorem (`prop:jucys-murphy-four-row-wigner-cusp`):**
bundles Theorem 3.1 (Coester floor remainder and consecutive-multiplicity Pauli determinant),
Theorem 3.2 (`[k, k, k, k]` column/cumulative factorization and universal `A = 16` zero-crossing),
Theorem 3.3 (general four-row nuclide trace, `q`-Wigner `SU(4)` isospin asymmetry factorization, and
classical `q = 1` `-T(T + 4)` recovery), and the `(K₂, ∂Δ², ∂Δ³)` simplicial Betti filtration over
arbitrary `[CommRing R]`. -/
theorem jucys_murphy_four_row_wigner_cusp_package {R : Type*} [CommRing R]
    (q : Rˣ) (d k : ℕ) (n₁ n₂ n₃ n₄ : ℕ) (kz δ : ℤ) :
    (pauliNum q d - hStep q * qInt q (d : ℤ) = 2 * qPow q (-(d : ℤ))) ∧
    (pauliNum q d * qInt q ((d + 1 : ℕ) : ℤ) - pauliNum q (d + 1) * qInt q (d : ℤ) = 2) ∧
    (alphaClusterJMTwo q k = -qInt q 4 * qInt q (k : ℤ) * qInt q ((k : ℤ) - 4)) ∧
    (alphaClusterJMTwo q 4 = 0) ∧
    (jmFourRowCellSumTwo q n₁ n₂ n₃ n₄ =
      jmFourRowClosedTwo q (n₁ : ℤ) (n₂ : ℤ) (n₃ : ℤ) (n₄ : ℤ)) ∧
    (jmFourRowClosedTwo q (kz + δ) (kz + δ) (kz - δ) (kz - δ) -
      jmFourRowClosedTwo q kz kz kz kz =
      -qInt q 2 * (qPow q (2 * kz - 4) + qPow q (-(2 * kz - 4))) *
        qInt q δ * qInt q (δ + 2)) ∧
    ((jmFourRowClosedTwo (1 : Rˣ) (kz + δ) (kz + δ) (kz - δ) (kz - δ) -
      jmFourRowClosedTwo (1 : Rˣ) kz kz kz kz : R) =
      -4 * (δ : R) * ((δ : R) + 2)) ∧
    (simplicialBettiFiltration 2 = (1, 0, 0) ∧
     simplicialBettiFiltration 3 = (3, 1, 0) ∧
     simplicialBettiFiltration 4 = (6, 3, 1)) :=
  ⟨pauli_coester_floor_remainder q d,
    pauliNum_mul_qInt_succ_sub q d,
    alphaClusterJMTwo_eq q k,
    alphaClusterJMTwo_at_four_eq_zero q,
    jmFourRowCellSumTwo_eq_closed q n₁ n₂ n₃ n₄,
    jmFourRowClosedTwo_wigner_isospin_diff q kz δ,
    (wigner_su4_classical_casimir_and_cusp (R := R) kz δ).1,
    simplicialBettiFiltration_light_nuclei⟩

end QOU.Nuclear.JucysMurphyFourRowWigner
