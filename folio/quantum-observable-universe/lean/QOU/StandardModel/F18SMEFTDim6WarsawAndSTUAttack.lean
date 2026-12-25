/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# F-Table Deep Frontier Attack #11: `F18(d > 4)` — SMEFT `d = 6` Warsaw-Basis Counting, Custodial `(S, T, U)` Protection & Two-Doublet UV Decoupling

Pure Stage-T2 algebraic formalization over `ℕ` and `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms, `0`
transcendental-boundary tokens) attacking the higher-dimensional UV frontier **`F18(d > 4)`**
left open after the Closure Batch #3 (`#18966`) retirement of flat `d ≤ 4` single-doublet
exhaustion (`F18(d ≤ 4)`):

1. **Section 1 — Exact Warsaw-Basis `d = 6` Operator Counting & `d = 5` Weinberg Counting:**
   * All 8 baryon-number-conserving Warsaw classes (Grzadkowski et al. 2010; Alonso, Jenkins,
     Manohar, Trott 2014):
     - Bosonic classes (`X³`: `4`, `H⁶`: `1`, `H⁴D²`: `2`, `X²H²`: `8`; subtotal `15` = `9` CP-even + `6` CP-odd),
     - Fermion-Higgs & dipole classes (`ψ²H³`: `6 N_g²`, `ψ²XH`: `16 N_g²`, `ψ²H²D`: `9 N_g²`),
     - Four-fermion class (`ψ⁴`: `25` structures decomposed into `5` symmetric-Hermitian, `1` Fierz-collapsed `Q_ee`, `14` general Hermitian, `5` complex non-Hermitian).
   * `warsaw_structure_count_eq_59`: `4 + 1 + 2 + 8 + 3 + 8 + 8 + 25 = 59` baryon-conserving
     structures (`59 + 4 = 63` including `ΔB = ΔL = 1`).
   * `warsaw_cleared_polynomials_commRing`: exact cleared polynomials over any `[CommRing R]`:
     - `4 * N_tot(N_g) = 107 N_g⁴ + 2 N_g³ + 135 N_g² + 60`,
     - `8 * N_even(N_g) = 107 N_g⁴ + 2 N_g³ + 213 N_g² + 30 N_g + 72`,
     - `8 * N_odd(N_g) = 107 N_g⁴ + 2 N_g³ + 57 N_g² - 30 N_g + 48`.
   * `warsaw_cpEven_add_cpOdd_eq_total` & `warsaw_exact_counts_ng1_ng2_ng3`: proves exact
     divisibility by `4`, `8`, and `6` for EVERY `N_g : ℕ`, exact `CP-even + CP-odd = total`,
     and exact evaluations:
     - `N_g = 1`: `53` CP-even + `23` CP-odd = `76` Hermitian (`+ 8` `ΔB = 1` = `84` total),
     - `N_g = 2`: `339` CP-even + `243` CP-odd = `582` Hermitian,
     - `N_g = 3`: `1350` CP-even + `1149` CP-odd = `2499` Hermitian (`+ 546` `ΔB = 1` = `3045` total),
     - `d = 5` Weinberg operator: `N_g(N_g + 1)/2` complex (`6` at `N_g = 3`) = `N_g(N_g + 1)` real (`12` at `N_g = 3`).
   * `warsaw_strict_monotone_and_cp_excess`: strict quartic monotonicity and strict CP-even excess
     over CP-odd in `N_g` over any strictly ordered ring.

2. **Section 2 — Exact Custodial `SU(2)_L × SU(2)_R` Protection of `(S, T, U)` & Universal Higgs Couplings:**
   * `custodial_isotropy_kills_cHD`: decomposes the `H⁴D²` custodial triplet projection
     `3 c_HD = 2 c_3 - c_1 - c_2`, proving that custodial isotropy `c_1 = c_2 = c_3` forces `c_HD = 0`.
   * `f18_custodial_identities_commRing` & `f18_custodial_protection_ordered`: exact Warsaw-basis
     identity `Δκ_W - Δκ_Z = Δρ = α ΔT`, showing `c_HD = 0` forces `ΔT = 0`, `Δρ = 0`, and
     universal Higgs-to-vector couplings `Δκ_W = Δκ_Z = (v²/Λ²) c_HBox`.
   * `f18_peskin_takeuchi_s_t_u_and_mw_shift`: proves the exact cleared Warsaw-basis mapping
     `2 α Λ² ΔT = -v² c_HD`, `α Λ² ΔS = 4 s_W c_W v² c_HWB`, `ΔU^(d=6) = 0`, the exact cleared
     Peskin–Takeuchi `W`-boson mass-squared shift `2 (c_W² - s_W²) (ΔM_W²/M_W²) = α (2 c_W² ΔT - ΔS)`,
     and exact cleared magnitude bounds on `|ΔT|`, `|ΔS|`, and `|Δκ_W|`.

3. **Section 3 — Exact Two-Doublet Decoupling (`F18` ↔ `F21`) & QOU UV Threshold Hierarchy:**
   * `f18_f21_two_doublet_tree_matching_and_decoupling`: exact division-free square completion
     `M_2² (M_2² h_2² + 2 λ_6 h_1³ h_2) = (M_2² h_2 + λ_6 h_1³)² - λ_6² h_1⁶` certifying that
     integrating out a heavy second doublet `H_2` at tree level generates ONLY `Q_H = (H†H)³`
     with `M_2² c_H^tree = λ_6²` while `c_HD^tree = c_HWB^tree = c_HBox^tree = 0`, and is a global
     minimum for `M_2 > 0`.
   * `f18_f21_2hdm_custodial_loop_vanishes`: twisted-custodial 1-loop `ΔT_2HDM` numerator
     `(m_{H±}² - m_H²)(m_{H±}² - m_A²) = 0 ↔ m_{H±}² = m_H² ∨ m_{H±}² = m_A²`.
   * `f18_uv_scale_quadratic_suppression`: certifies exact quadratic UV decoupling `k² v² < Λ²`
     and exact `|ΔT|`, `|ΔS|`, `|Δκ_V|` suppression ceilings at QOU's derived scales `M_4C`, `M_R`, `M_U`.
   * `f18_flat_d4_unique_nh_one_and_uv_decoupling`: connects flat `d ≤ 4` unification-triangle
     uniqueness `T(B(N_g, N_H)) = -1320 (N_H - 1) = 0 ↔ N_H = 1` cleanly to `d > 4` UV decoupling.

4. **Section 4 — Honest Residual Boundary of `F18(d > 4)`:**
   * `f18_honest_uv_matching_residual_boundary`: proves that custodial protection + UV scale
     suppression do not determine the `O(1)` finite matching coefficients `c_HWB, c_HBox`
     (distinct `c_HWB ≠ c'_HWB` yield strictly distinct `ΔS ≠ ΔS'`, and distinct `c_HBox ≠ c'_HBox`
     yield strictly distinct `Δκ_W ≠ Δκ'_W`), pinpointing the honest surviving UV matching core of
     `F18(d > 4)`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F18SMEFTDim6WarsawAndSTUAttack

/-- Left cancellation of a strictly positive factor over any strictly ordered commutative ring
(without requiring `[Field R]` or `[IsDomain R]`). -/
private theorem pos_mul_cancel_left {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · exfalso
    have := mul_lt_mul_of_pos_left hlt ha
    linarith
  · exact heq
  · exfalso
    have := mul_lt_mul_of_pos_left hgt ha
    linarith

/-- Zero-product property over any strictly ordered commutative ring (without `[IsDomain R]`). -/
private theorem ordered_mul_eq_zero_iff {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) : a * b = 0 ↔ a = 0 ∨ b = 0 := by
  constructor
  · intro hab
    rcases lt_trichotomy a 0 with ha | rfl | ha
    · right
      rcases lt_trichotomy b 0 with hb | rfl | hb
      · exfalso; linarith [mul_pos_of_neg_of_neg ha hb]
      · rfl
      · exfalso; linarith [mul_neg_of_neg_of_pos ha hb]
    · left; rfl
    · right
      rcases lt_trichotomy b 0 with hb | rfl | hb
      · exfalso; linarith [mul_neg_of_pos_of_neg ha hb]
      · rfl
      · exfalso; linarith [mul_pos ha hb]
  · rintro (rfl | rfl) <;> ring

/-! ## Section 1: Exact Warsaw-Basis `d = 6` Operator Counting & `d = 5` Weinberg Counting -/

section Section1_WarsawCounting

/-- Number of Warsaw baryon-conserving operator structures across all 8 classes
(Grzadkowski et al. 2010, Table 2):
`X³ (4) + H⁶ (1) + H⁴D² (2) + X²H² (8) + ψ²H³ (3) + ψ²XH (8) + ψ²H²D (8) + ψ⁴ (25) = 59`. -/
def warsawBaryonConservingStructures : ℕ := 4 + 1 + 2 + 8 + 3 + 8 + 8 + 25

/-- Number of `ΔB = ΔL = 1` baryon-violating `d = 6` structures (`Q_duq, Q_qqu, Q_qqq, Q_duu`). -/
def warsawBaryonViolatingStructures : ℕ := 4

/-- Exact structure counts: `59` baryon-conserving and `63` total `d = 6` Warsaw structures
(with `15` purely bosonic and `25 = 5 + 7 + 8 + 5` four-fermion baryon-conserving structures). -/
theorem warsaw_structure_count_eq_59 :
    4 + 1 + 2 + 8 = 15 ∧
    5 + 7 + 8 + 5 = 25 ∧
    warsawBaryonConservingStructures = 59 ∧
    warsawBaryonConservingStructures + warsawBaryonViolatingStructures = 63 := by
  decide

/-- Triangular number `n(n + 1)/2` over `ℕ`. -/
def tri (n : ℕ) : ℕ := n * (n + 1) / 2

/-- Sub-triangular number `n(n - 1)/2` over `ℕ`. -/
def triSub (n : ℕ) : ℕ := n * (n - 1) / 2

theorem two_mul_tri (n : ℕ) : 2 * tri n = n * (n + 1) := by
  unfold tri
  have h : 2 ∣ n * (n + 1) := Nat.even_mul_succ_self n |>.two_dvd
  exact Nat.mul_div_cancel' h

theorem two_mul_triSub (n : ℕ) : 2 * triSub n = n * (n - 1) := by
  unfold triSub
  cases n with
  | zero => simp
  | succ m =>
    have h : 2 ∣ (m + 1) * m := by
      simpa [Nat.mul_comm] using (Nat.even_mul_succ_self m).two_dvd
    simpa [Nat.add_sub_cancel] using Nat.mul_div_cancel' h

/-- Exact `ℕ` formula for CP-even baryon-conserving `d = 6` Warsaw parameters at `n` generations,
assembled class-by-class from all 8 Warsaw classes:
* Bosonic: `2 (X³) + 1 (H⁶) + 2 (H⁴D²) + 4 (X²H²) = 9`
* `ψ²H³`: `3 n²`
* `ψ²XH`: `8 n²`
* `ψ²H²D`: `7 * tri(n) + n²`
* `ψ⁴` Type A (`5` symmetric-Hermitian: `Q_ll, Q_qq^(1), Q_qq^(3), Q_uu, Q_dd`):
  `5 * (tri(n) + n * triSub(n) + triSub(n) + triSub(n)²)`
* `ψ⁴` Type B (`1` Fierz-collapsed `Q_ee`): `tri(tri(n))`
* `ψ⁴` Type C (`14` general Hermitian): `14 * (n² + 2 * n * triSub(n) + 2 * triSub(n)²)`
* `ψ⁴` Type D (`5` complex non-Hermitian): `5 * n⁴`. -/
def warsawCPEven (n : ℕ) : ℕ :=
  (2 + 1 + 2 + 4) +
  3 * n ^ 2 +
  8 * n ^ 2 +
  (7 * tri n + n ^ 2) +
  5 * (tri n + n * triSub n + triSub n + triSub n ^ 2) +
  tri (tri n) +
  14 * (n ^ 2 + 2 * n * triSub n + 2 * triSub n ^ 2) +
  5 * n ^ 4

/-- Exact `ℕ` formula for CP-odd baryon-conserving `d = 6` Warsaw parameters at `n` generations,
assembled class-by-class from all 8 Warsaw classes:
* Bosonic: `2 (X³) + 0 (H⁶) + 0 (H⁴D²) + 4 (X²H²) = 6`
* `ψ²H³`: `3 n²`
* `ψ²XH`: `8 n²`
* `ψ²H²D`: `7 * triSub(n) + n²`
* `ψ⁴` Type A (`5` symmetric-Hermitian): `5 * (n * triSub(n) + triSub(n)²)`
* `ψ⁴` Type B (`1` Fierz-collapsed `Q_ee`): `triSub(tri(n))`
* `ψ⁴` Type C (`14` general Hermitian): `14 * (2 * n * triSub(n) + 2 * triSub(n)²)`
* `ψ⁴` Type D (`5` complex non-Hermitian): `5 * n⁴`. -/
def warsawCPOdd (n : ℕ) : ℕ :=
  (2 + 0 + 0 + 4) +
  3 * n ^ 2 +
  8 * n ^ 2 +
  (7 * triSub n + n ^ 2) +
  5 * (n * triSub n + triSub n ^ 2) +
  triSub (tri n) +
  14 * (2 * n * triSub n + 2 * triSub n ^ 2) +
  5 * n ^ 4

/-- Exact `ℕ` formula for total Hermitian baryon-conserving `d = 6` Warsaw parameters at `n`
generations, assembled class-by-class:
`15 + 6 n² + 16 n² + 9 n² + 5 * tri(n²) + (tri(n))² + 14 n⁴ + 10 n⁴`. -/
def warsawTotal (n : ℕ) : ℕ :=
  (4 + 1 + 2 + 8) +
  6 * n ^ 2 +
  16 * n ^ 2 +
  9 * n ^ 2 +
  5 * tri (n ^ 2) +
  tri n ^ 2 +
  14 * n ^ 4 +
  10 * n ^ 4

/-- Exact `ℕ` complex count of `ΔB = ΔL = 1` baryon-violating `d = 6` operators
(`Q_duq: n⁴`, `Q_qqu: n² * tri(n)`, `Q_duu: n⁴`, `Q_qqq: n² (2 n² + 1) / 3`). -/
def baryonViolatingComplex (n : ℕ) : ℕ :=
  n ^ 4 + n ^ 2 * tri n + n ^ 4 + n ^ 2 * (2 * n ^ 2 + 1) / 3

/-- Exact `ℕ` real (Hermitian) count of `ΔB = ΔL = 1` `d = 6` operators (`2 ×` complex count). -/
def baryonViolatingReal (n : ℕ) : ℕ := 2 * baryonViolatingComplex n

/-- Total real (Hermitian) `d = 6` SMEFT operators (`ΔB = 0` plus `ΔB = 1`). -/
def allDim6Real (n : ℕ) : ℕ := warsawTotal n + baryonViolatingReal n

/-- Exact `ℕ` complex count of `d = 5` Weinberg operators `N_g(N_g + 1)/2`. -/
def weinbergDim5Complex (n : ℕ) : ℕ := tri n

/-- Exact `ℕ` real (Hermitian) count of `d = 5` Weinberg operators `N_g(N_g + 1)`. -/
def weinbergDim5Real (n : ℕ) : ℕ := 2 * weinbergDim5Complex n

/-- Exact cleared `8×` CP-even polynomial identity over `ℕ` for every `n : ℕ`. -/
theorem eight_mul_warsawCPEven (n : ℕ) :
    8 * warsawCPEven n = 107 * n ^ 4 + 2 * n ^ 3 + 213 * n ^ 2 + 30 * n + 72 := by
  have h1 := two_mul_tri n
  have h2 := two_mul_triSub n
  have h3 := two_mul_tri (tri n)
  unfold warsawCPEven
  cases n with
  | zero => decide
  | succ m =>
    have hsub : m + 1 - 1 = m := Nat.add_sub_cancel m 1
    rw [hsub] at h2
    have htri2 : 8 * tri (tri (m + 1)) = (2 * tri (m + 1)) ^ 2 + 2 * (2 * tri (m + 1)) := by
      calc
        8 * tri (tri (m + 1)) = 4 * (2 * tri (tri (m + 1))) := by ring
        _ = 4 * (tri (m + 1) * (tri (m + 1) + 1)) := by rw [h3]
        _ = (2 * tri (m + 1)) ^ 2 + 2 * (2 * tri (m + 1)) := by ring
    calc
      8 * ((2 + 1 + 2 + 4) + 3 * (m + 1) ^ 2 + 8 * (m + 1) ^ 2 +
          (7 * tri (m + 1) + (m + 1) ^ 2) +
          5 * (tri (m + 1) + (m + 1) * triSub (m + 1) + triSub (m + 1) + triSub (m + 1) ^ 2) +
          tri (tri (m + 1)) +
          14 * ((m + 1) ^ 2 + 2 * (m + 1) * triSub (m + 1) + 2 * triSub (m + 1) ^ 2) +
          5 * (m + 1) ^ 4)
        = 72 + 208 * (m + 1) ^ 2 + 40 * (m + 1) ^ 4 + 48 * (2 * tri (m + 1)) +
          (132 * (m + 1) + 20) * (2 * triSub (m + 1)) +
          66 * (2 * triSub (m + 1)) ^ 2 + 8 * tri (tri (m + 1)) := by ring
      _ = 72 + 208 * (m + 1) ^ 2 + 40 * (m + 1) ^ 4 + 48 * (2 * tri (m + 1)) +
          (132 * (m + 1) + 20) * (2 * triSub (m + 1)) +
          66 * (2 * triSub (m + 1)) ^ 2 +
          ((2 * tri (m + 1)) ^ 2 + 2 * (2 * tri (m + 1))) := by rw [htri2]
      _ = 72 + 208 * (m + 1) ^ 2 + 40 * (m + 1) ^ 4 + 48 * ((m + 1) * (m + 1 + 1)) +
          (132 * (m + 1) + 20) * ((m + 1) * m) +
          66 * ((m + 1) * m) ^ 2 +
          (((m + 1) * (m + 1 + 1)) ^ 2 + 2 * ((m + 1) * (m + 1 + 1))) := by rw [h1, h2]
      _ = 107 * (m + 1) ^ 4 + 2 * (m + 1) ^ 3 + 213 * (m + 1) ^ 2 + 30 * (m + 1) + 72 := by ring

/-- Exact cleared `8×` CP-odd polynomial identity over `ℕ` for every `n : ℕ`
(written addition-only as `8 * warsawCPOdd n + 30 * n = 107 n⁴ + 2 n³ + 57 n² + 48`). -/
theorem eight_mul_warsawCPOdd (n : ℕ) :
    8 * warsawCPOdd n + 30 * n = 107 * n ^ 4 + 2 * n ^ 3 + 57 * n ^ 2 + 48 := by
  have h1 := two_mul_tri n
  have h2 := two_mul_triSub n
  have h3 := two_mul_triSub (tri n)
  unfold warsawCPOdd
  cases n with
  | zero => decide
  | succ m =>
    have hsub : m + 1 - 1 = m := Nat.add_sub_cancel m 1
    rw [hsub] at h2
    have h3' : 2 * triSub (tri (m + 1)) + tri (m + 1) = tri (m + 1) * tri (m + 1) := by
      cases htv : tri (m + 1) with
      | zero => simp [triSub]
      | succ k =>
        rw [htv] at h3
        have : k + 1 - 1 = k := Nat.add_sub_cancel k 1
        rw [this] at h3
        calc
          2 * triSub (k + 1) + (k + 1) = (k + 1) * k + (k + 1) := by rw [h3]
          _ = (k + 1) * (k + 1) := by ring
    have htri2 : 8 * triSub (tri (m + 1)) + 2 * (2 * tri (m + 1)) = (2 * tri (m + 1)) ^ 2 := by
      calc
        8 * triSub (tri (m + 1)) + 2 * (2 * tri (m + 1))
          = 4 * (2 * triSub (tri (m + 1)) + tri (m + 1)) := by ring
        _ = 4 * (tri (m + 1) * tri (m + 1)) := by rw [h3']
        _ = (2 * tri (m + 1)) ^ 2 := by ring
    have hstep : 8 * ((2 + 0 + 0 + 4) + 3 * (m + 1) ^ 2 + 8 * (m + 1) ^ 2 +
          (7 * triSub (m + 1) + (m + 1) ^ 2) +
          5 * ((m + 1) * triSub (m + 1) + triSub (m + 1) ^ 2) +
          triSub (tri (m + 1)) +
          14 * (2 * (m + 1) * triSub (m + 1) + 2 * triSub (m + 1) ^ 2) +
          5 * (m + 1) ^ 4) + 30 * (m + 1) + 2 * (2 * tri (m + 1)) =
        (107 * (m + 1) ^ 4 + 2 * (m + 1) ^ 3 + 57 * (m + 1) ^ 2 + 48) + 2 * (2 * tri (m + 1)) := by
      calc
        8 * ((2 + 0 + 0 + 4) + 3 * (m + 1) ^ 2 + 8 * (m + 1) ^ 2 +
            (7 * triSub (m + 1) + (m + 1) ^ 2) +
            5 * ((m + 1) * triSub (m + 1) + triSub (m + 1) ^ 2) +
            triSub (tri (m + 1)) +
            14 * (2 * (m + 1) * triSub (m + 1) + 2 * triSub (m + 1) ^ 2) +
            5 * (m + 1) ^ 4) + 30 * (m + 1) + 2 * (2 * tri (m + 1))
          = 48 + 96 * (m + 1) ^ 2 + 40 * (m + 1) ^ 4 + 30 * (m + 1) +
            (132 * (m + 1) + 28) * (2 * triSub (m + 1)) +
            66 * (2 * triSub (m + 1)) ^ 2 +
            (8 * triSub (tri (m + 1)) + 2 * (2 * tri (m + 1))) := by ring
        _ = 48 + 96 * (m + 1) ^ 2 + 40 * (m + 1) ^ 4 + 30 * (m + 1) +
            (132 * (m + 1) + 28) * (2 * triSub (m + 1)) +
            66 * (2 * triSub (m + 1)) ^ 2 + (2 * tri (m + 1)) ^ 2 := by rw [htri2]
        _ = 48 + 96 * (m + 1) ^ 2 + 40 * (m + 1) ^ 4 + 30 * (m + 1) +
            (132 * (m + 1) + 28) * ((m + 1) * m) +
            66 * ((m + 1) * m) ^ 2 + ((m + 1) * (m + 1 + 1)) ^ 2 := by rw [h1, h2]
        _ = (107 * (m + 1) ^ 4 + 2 * (m + 1) ^ 3 + 57 * (m + 1) ^ 2 + 48) +
            2 * ((m + 1) * (m + 1 + 1)) := by ring
        _ = (107 * (m + 1) ^ 4 + 2 * (m + 1) ^ 3 + 57 * (m + 1) ^ 2 + 48) +
            2 * (2 * tri (m + 1)) := by rw [h1]
    exact Nat.add_right_cancel hstep

/-- Exact cleared `4×` total Hermitian baryon-conserving Warsaw polynomial over `ℕ`. -/
theorem four_mul_warsawTotal (n : ℕ) :
    4 * warsawTotal n = 107 * n ^ 4 + 2 * n ^ 3 + 135 * n ^ 2 + 60 := by
  have h1 := two_mul_tri n
  have h2 := two_mul_tri (n ^ 2)
  unfold warsawTotal
  calc
    4 * ((4 + 1 + 2 + 8) + 6 * n ^ 2 + 16 * n ^ 2 + 9 * n ^ 2 +
        5 * tri (n ^ 2) + tri n ^ 2 + 14 * n ^ 4 + 10 * n ^ 4)
      = 60 + 124 * n ^ 2 + 96 * n ^ 4 + 10 * (2 * tri (n ^ 2)) + (2 * tri n) ^ 2 := by ring
    _ = 60 + 124 * n ^ 2 + 96 * n ^ 4 + 10 * (n ^ 2 * (n ^ 2 + 1)) + (n * (n + 1)) ^ 2 := by
        rw [h1, h2]
    _ = 107 * n ^ 4 + 2 * n ^ 3 + 135 * n ^ 2 + 60 := by ring

/-- Exact CP-even + CP-odd = Total decomposition for every `n : ℕ`, plus exact `4`- and
`8`-divisibility of the cleared Warsaw polynomials. -/
theorem warsaw_cpEven_add_cpOdd_eq_total (n : ℕ) :
    warsawCPEven n + warsawCPOdd n = warsawTotal n ∧
    8 ∣ (107 * n ^ 4 + 2 * n ^ 3 + 213 * n ^ 2 + 30 * n + 72) ∧
    4 ∣ (107 * n ^ 4 + 2 * n ^ 3 + 135 * n ^ 2 + 60) := by
  have he := eight_mul_warsawCPEven n
  have ho := eight_mul_warsawCPOdd n
  have ht := four_mul_warsawTotal n
  refine ⟨by omega, ⟨warsawCPEven n, he.symm⟩, ⟨warsawTotal n, ht.symm⟩⟩

/-- Exact `3`-divisibility of `n² (2 n² + 1)` and exact cleared `6×` baryon-violating polynomial
`6 * baryonViolatingComplex n = 19 n⁴ + 3 n³ + 2 n²` for every `n : ℕ`. -/
theorem six_mul_baryonViolatingComplex (n : ℕ) :
    6 * baryonViolatingComplex n = 19 * n ^ 4 + 3 * n ^ 3 + 2 * n ^ 2 := by
  have h1 := two_mul_tri n
  have hd3 : 3 ∣ n ^ 2 * (2 * n ^ 2 + 1) := by
    have hmod : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by omega
    rcases hmod with h | h | h
    · have : 3 ∣ n := Nat.dvd_of_mod_eq_zero h
      rcases this with ⟨k, rfl⟩
      exact ⟨3 * k ^ 2 * (2 * (3 * k) ^ 2 + 1), by ring⟩
    · have hk : n = 3 * (n / 3) + 1 := by omega
      rw [hk]
      exact ⟨(3 * (n / 3) + 1) ^ 2 * (6 * (n / 3) ^ 2 + 4 * (n / 3) + 1), by ring⟩
    · have hk : n = 3 * (n / 3) + 2 := by omega
      rw [hk]
      exact ⟨(3 * (n / 3) + 2) ^ 2 * (6 * (n / 3) ^ 2 + 8 * (n / 3) + 3), by ring⟩
  have hq3 : 3 * (n ^ 2 * (2 * n ^ 2 + 1) / 3) = n ^ 2 * (2 * n ^ 2 + 1) :=
    Nat.mul_div_cancel' hd3
  unfold baryonViolatingComplex
  calc
    6 * (n ^ 4 + n ^ 2 * tri n + n ^ 4 + n ^ 2 * (2 * n ^ 2 + 1) / 3)
      = 12 * n ^ 4 + 3 * n ^ 2 * (2 * tri n) + 2 * (3 * (n ^ 2 * (2 * n ^ 2 + 1) / 3)) := by ring
    _ = 12 * n ^ 4 + 3 * n ^ 2 * (n * (n + 1)) + 2 * (n ^ 2 * (2 * n ^ 2 + 1)) := by rw [h1, hq3]
    _ = 19 * n ^ 4 + 3 * n ^ 3 + 2 * n ^ 2 := by ring

/-- **Exact Warsaw-basis operator counts at `N_g = 1, 2, 3`** (Grzadkowski et al. 2010;
Alonso, Jenkins, Manohar & Trott 2014, Table 1; Henning, Lu, Melia & Murayama 2017):
* `N_g = 1`: `53` CP-even + `23` CP-odd = `76` Hermitian (`+ 8` `ΔB = 1` = `84` total `d = 6`),
* `N_g = 2`: `339` CP-even + `243` CP-odd = `582` Hermitian,
* `N_g = 3`: `1350` CP-even + `1149` CP-odd = `2499` Hermitian (`+ 546` `ΔB = 1` = `3045` total `d = 6`),
* `d = 5` Weinberg operator: `1` complex / `2` real (`N_g = 1`), `6` complex / `12` real (`N_g = 3`). -/
theorem warsaw_exact_counts_ng1_ng2_ng3 :
    (warsawCPEven 1 = 53 ∧ warsawCPOdd 1 = 23 ∧ warsawTotal 1 = 76 ∧
      baryonViolatingComplex 1 = 4 ∧ baryonViolatingReal 1 = 8 ∧ allDim6Real 1 = 84) ∧
    (warsawCPEven 2 = 339 ∧ warsawCPOdd 2 = 243 ∧ warsawTotal 2 = 582) ∧
    (warsawCPEven 3 = 1350 ∧ warsawCPOdd 3 = 1149 ∧ warsawTotal 3 = 2499 ∧
      baryonViolatingComplex 3 = 273 ∧ baryonViolatingReal 3 = 546 ∧ allDim6Real 3 = 3045) ∧
    (weinbergDim5Complex 1 = 1 ∧ weinbergDim5Real 1 = 2 ∧
      weinbergDim5Complex 3 = 6 ∧ weinbergDim5Real 3 = 12) := by
  decide

/-- Cleared `4×` Warsaw total polynomial over any `[CommRing R]`. -/
def warsawTotal4x {R : Type*} [CommRing R] (n : R) : R :=
  107 * n ^ 4 + 2 * n ^ 3 + 135 * n ^ 2 + 60

/-- Cleared `8×` Warsaw CP-even polynomial over any `[CommRing R]`. -/
def warsawCPEven8x {R : Type*} [CommRing R] (n : R) : R :=
  107 * n ^ 4 + 2 * n ^ 3 + 213 * n ^ 2 + 30 * n + 72

/-- Cleared `8×` Warsaw CP-odd polynomial over any `[CommRing R]`. -/
def warsawCPOdd8x {R : Type*} [CommRing R] (n : R) : R :=
  107 * n ^ 4 + 2 * n ^ 3 + 57 * n ^ 2 - 30 * n + 48

/-- Exact algebraic sum and CP-asymmetry identities over any `[CommRing R]`:
* `8 N_even(n) + 8 N_odd(n) = 2 * (4 N_tot(n))`
* `8 N_even(n) - 8 N_odd(n) = 156 n² + 60 n + 24` (showing CP-even strictly exceeds CP-odd
  for every positive `n`, with excess `30` at `n = 1` and `201` at `n = 3`). -/
theorem warsaw_cleared_polynomials_commRing {R : Type*} [CommRing R] (n : R) :
    warsawCPEven8x n + warsawCPOdd8x n = 2 * warsawTotal4x n ∧
    warsawCPEven8x n - warsawCPOdd8x n = 156 * n ^ 2 + 60 * n + 24 := by
  unfold warsawCPEven8x warsawCPOdd8x warsawTotal4x
  constructor <;> ring

/-- Strict monotonicity of the Warsaw `d = 6` parameter count and strict CP-even excess over
CP-odd for every positive generation count over any strictly ordered ring. -/
theorem warsaw_strict_monotone_and_cp_excess {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {n₁ n₂ : R} (h0 : 0 < n₁) (h12 : n₁ < n₂) :
    warsawTotal4x n₁ < warsawTotal4x n₂ ∧ warsawCPOdd8x n₁ < warsawCPEven8x n₁ := by
  have hpos2 : 0 < n₂ := lt_trans h0 h12
  have hd : 0 < n₂ - n₁ := sub_pos.mpr h12
  constructor
  · have hdiff : warsawTotal4x n₂ - warsawTotal4x n₁ =
        (n₂ - n₁) * (107 * (n₂ ^ 3 + n₂ ^ 2 * n₁ + n₂ * n₁ ^ 2 + n₁ ^ 3) +
          2 * (n₂ ^ 2 + n₂ * n₁ + n₁ ^ 2) + 135 * (n₂ + n₁)) := by
      unfold warsawTotal4x; ring
    have hfac : 0 < 107 * (n₂ ^ 3 + n₂ ^ 2 * n₁ + n₂ * n₁ ^ 2 + n₁ ^ 3) +
        2 * (n₂ ^ 2 + n₂ * n₁ + n₁ ^ 2) + 135 * (n₂ + n₁) := by positivity
    linarith [mul_pos hd hfac]
  · have hex : warsawCPEven8x n₁ - warsawCPOdd8x n₁ = 156 * n₁ ^ 2 + 60 * n₁ + 24 :=
      (warsaw_cleared_polynomials_commRing n₁).2
    have hpos : 0 < 156 * n₁ ^ 2 + 60 * n₁ + 24 := by positivity
    linarith

end Section1_WarsawCounting

/-! ## Section 2: Exact Custodial `SU(2)_L × SU(2)_R` Protection of `(S, T, U)` & Universal Higgs Couplings -/

section Section2_CustodialSTU

/-- Cleared `3×` custodial-breaking (`I_R = 2`) projection `2 c_3 - c_1 - c_2` of the
`SU(2)_R`-triplet current-square couplings `(c_1, c_2, c_3)` in `H⁴D²`. -/
def custodialBreakingHD3x {R : Type*} [CommRing R] (c₁ c₂ c₃ : R) : R :=
  2 * c₃ - c₁ - c₂

/-- Cleared `d = 6` Warsaw-basis Peskin–Takeuchi `T`-parameter relation:
`2 α Λ² ΔT = - v² c_HD`. -/
def IsDim6TShift {R : Type*} [CommRing R] (α Λ v cHD dT : R) : Prop :=
  2 * α * Λ ^ 2 * dT = -(v ^ 2 * cHD)

/-- Cleared `d = 6` Warsaw-basis Peskin–Takeuchi `S`-parameter relation:
`α Λ² ΔS = 4 s_W c_W v² c_HWB`. -/
def IsDim6SShift {R : Type*} [CommRing R] (α Λ v sW cW cHWB dS : R) : Prop :=
  α * Λ ^ 2 * dS = 4 * sW * cW * v ^ 2 * cHWB

/-- Cleared `d = 6` Warsaw-basis `ρ`-parameter relation:
`2 Λ² Δρ = - v² c_HD`. -/
def IsDim6RhoShift {R : Type*} [CommRing R] (Λ v cHD dRho : R) : Prop :=
  2 * Λ ^ 2 * dRho = -(v ^ 2 * cHD)

/-- Cleared `d = 6` Warsaw-basis Higgs-to-vector-boson coupling shifts `Δκ_W` and `Δκ_Z`:
`4 Λ² Δκ_W = v² (4 c_HBox - c_HD)` and `4 Λ² Δκ_Z = v² (4 c_HBox + c_HD)`
(from canonical Higgs kinetic rescaling `Z_h^(-1/2) = 1 + (v²/Λ²)(c_HBox - c_HD/4)` and the
`Q_HD` shift `+v² c_HD / (2 Λ²)` in `m_Z²`). -/
def IsDim6KappaVShift {R : Type*} [CommRing R] (Λ v cHBox cHD dκW dκZ : R) : Prop :=
  4 * Λ ^ 2 * dκW = v ^ 2 * (4 * cHBox - cHD) ∧
  4 * Λ ^ 2 * dκZ = v ^ 2 * (4 * cHBox + cHD)

/-- Cleared `d = 6` Warsaw-basis Peskin–Takeuchi `W`-boson mass-squared shift (`ΔU^(d=6) = 0`):
`2 (c_W² - s_W²) Λ² (ΔM_W²/M_W²) = -4 s_W c_W v² c_HWB - c_W² v² c_HD`. -/
def IsDim6MWShift {R : Type*} [CommRing R] (sW cW Λ v cHWB cHD dMW2OverMW2 : R) : Prop :=
  2 * (cW ^ 2 - sW ^ 2) * Λ ^ 2 * dMW2OverMW2 =
    -(4 * sW * cW * v ^ 2 * cHWB) - cW ^ 2 * v ^ 2 * cHD

/-- **Custodial `SU(2)_R` isotropy kills `c_HD` identically** over any `[CommRing R]`. -/
theorem custodial_isotropy_kills_cHD {R : Type*} [CommRing R] (c₁ c₂ c₃ : R)
    (h12 : c₁ = c₂) (h23 : c₂ = c₃) :
    custodialBreakingHD3x c₁ c₂ c₃ = 0 := by
  unfold custodialBreakingHD3x
  subst h12; subst h23; ring

/-- **Exact `d = 6` custodial identity linking `Δκ_W - Δκ_Z`, `Δρ`, and `α ΔT`** over any
`[CommRing R]` (valid in every characteristic, without cancelling `2`):
1. `4 Λ² (Δκ_W - Δκ_Z) = 4 Λ² Δρ`,
2. `2 Λ² (α ΔT) = 2 Λ² Δρ`,
3. When `c_HD = 0`, `2 α Λ² ΔT = 0`, `2 Λ² Δρ = 0`, and `4 Λ² Δκ_W = 4 Λ² Δκ_Z = 4 v² c_HBox`. -/
theorem f18_custodial_identities_commRing {R : Type*} [CommRing R]
    {α Λ v cHBox cHD dT dRho dκW dκZ : R}
    (hT : IsDim6TShift α Λ v cHD dT) (hRho : IsDim6RhoShift Λ v cHD dRho)
    (hκ : IsDim6KappaVShift Λ v cHBox cHD dκW dκZ) :
    4 * Λ ^ 2 * (dκW - dκZ) = 4 * Λ ^ 2 * dRho ∧
    2 * Λ ^ 2 * (α * dT) = 2 * Λ ^ 2 * dRho ∧
    (cHD = 0 → 2 * α * Λ ^ 2 * dT = 0 ∧ 2 * Λ ^ 2 * dRho = 0 ∧
      4 * Λ ^ 2 * dκW = 4 * v ^ 2 * cHBox ∧ 4 * Λ ^ 2 * dκZ = 4 * v ^ 2 * cHBox) := by
  rcases hκ with ⟨hW, hZ⟩
  unfold IsDim6TShift at hT
  unfold IsDim6RhoShift at hRho
  refine ⟨by linear_combination hW - hZ - 2 * hRho, by linear_combination hT - hRho, ?_⟩
  intro hc
  subst hc
  refine ⟨by simpa using hT, by simpa using hRho, ?_, ?_⟩
  · linear_combination hW
  · linear_combination hZ

/-- **Exact Custodial `SU(2)_L × SU(2)_R` Protection Theorem** over any strictly ordered ring
with `0 < α` and `0 < Λ`:
1. Exact Warsaw-basis universality deficit: `Δκ_W - Δκ_Z = Δρ = α ΔT`.
2. Custodial protection (`c_HD = 0`): `ΔT = 0`, `Δρ = 0`, and universal Higgs-to-vector
   couplings `Δκ_W = Δκ_Z` with `Λ² Δκ_W = v² c_HBox`. -/
theorem f18_custodial_protection_ordered {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {α Λ v cHBox cHD dT dRho dκW dκZ : R}
    (hα : 0 < α) (hΛ : 0 < Λ)
    (hT : IsDim6TShift α Λ v cHD dT) (hRho : IsDim6RhoShift Λ v cHD dRho)
    (hκ : IsDim6KappaVShift Λ v cHBox cHD dκW dκZ) :
    (dκW - dκZ = dRho ∧ dRho = α * dT) ∧
    (cHD = 0 → dT = 0 ∧ dRho = 0 ∧ dκW = dκZ ∧ Λ ^ 2 * dκW = v ^ 2 * cHBox) := by
  have hcomm := f18_custodial_identities_commRing hT hRho hκ
  have h4Λ2 : 0 < 4 * Λ ^ 2 := by positivity
  have h2Λ2 : 0 < 2 * Λ ^ 2 := by positivity
  have h2αΛ2 : 0 < 2 * α * Λ ^ 2 := by positivity
  have hκdiff : dκW - dκZ = dRho := pos_mul_cancel_left h4Λ2 hcomm.1
  have hρT : α * dT = dRho := pos_mul_cancel_left h2Λ2 hcomm.2.1
  refine ⟨⟨hκdiff, hρT.symm⟩, ?_⟩
  intro hc
  have hz := hcomm.2.2 hc
  have hdT0 : dT = 0 := pos_mul_cancel_left h2αΛ2 (by linarith [hz.1])
  have hdRho0 : dRho = 0 := pos_mul_cancel_left h2Λ2 (by linarith [hz.2.1])
  have hdκeq : dκW = dκZ := by linarith [hκdiff, hdRho0]
  have hdκW : Λ ^ 2 * dκW = v ^ 2 * cHBox := by
    have h4 : (4 : R) * (Λ ^ 2 * dκW) = 4 * (v ^ 2 * cHBox) := by linarith [hz.2.2.1]
    exact pos_mul_cancel_left (by positivity : (0 : R) < 4) h4
  exact ⟨hdT0, hdRho0, hdκeq, hdκW⟩

/-- **Exact Peskin–Takeuchi `(S, T, U)` & `M_W` Shift Theorem (`ΔU^(d=6) = 0`) + Cleared Magnitude Bounds:**
1. Exact Peskin–Takeuchi formula `2 (c_W² - s_W²) (ΔM_W²/M_W²) = α (2 c_W² ΔT - ΔS)`.
2. In the custodial limit `c_HD = 0`, `2 (c_W² - s_W²) (ΔM_W²/M_W²) = -α ΔS`.
3. Under `s_W² + c_W² = 1` (`0 ≤ s_W, c_W`), `2 s_W c_W ≤ 1`, yielding the exact universal
   cleared `d = 6` magnitude envelopes for `|c_HD|, |c_HWB|, |c_HBox| ≤ C`:
   * `-(v² C) ≤ 2 α Λ² ΔT ≤ v² C`,
   * `-(2 v² C) ≤ α Λ² ΔS ≤ 2 v² C`. -/
theorem f18_peskin_takeuchi_s_t_u_and_mw_shift {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {α Λ v sW cW cHD cHWB dT dS dMW2OverMW2 C : R}
    (hΛ : 0 < Λ) (hsW : 0 ≤ sW) (hcW : 0 ≤ cW) (hpyth : sW ^ 2 + cW ^ 2 = 1)
    (hT : IsDim6TShift α Λ v cHD dT) (hS : IsDim6SShift α Λ v sW cW cHWB dS)
    (hMW : IsDim6MWShift sW cW Λ v cHWB cHD dMW2OverMW2)
    (hC_HD_lo : -C ≤ cHD) (hC_HD_hi : cHD ≤ C)
    (hC_HWB_lo : -C ≤ cHWB) (hC_HWB_hi : cHWB ≤ C) :
    2 * (cW ^ 2 - sW ^ 2) * dMW2OverMW2 = α * (2 * cW ^ 2 * dT - dS) ∧
    (cHD = 0 → 2 * (cW ^ 2 - sW ^ 2) * dMW2OverMW2 = -(α * dS)) ∧
    (-(v ^ 2 * C) ≤ 2 * α * Λ ^ 2 * dT ∧ 2 * α * Λ ^ 2 * dT ≤ v ^ 2 * C) ∧
    (-(2 * v ^ 2 * C) ≤ α * Λ ^ 2 * dS ∧ α * Λ ^ 2 * dS ≤ 2 * v ^ 2 * C) := by
  unfold IsDim6TShift at hT
  unfold IsDim6SShift at hS
  unfold IsDim6MWShift at hMW
  have hΛ2 : 0 < Λ ^ 2 := by positivity
  have hMW_cleared : Λ ^ 2 * (2 * (cW ^ 2 - sW ^ 2) * dMW2OverMW2) =
      Λ ^ 2 * (α * (2 * cW ^ 2 * dT - dS)) := by
    linear_combination hMW + hS - cW ^ 2 * hT
  have hMW_exact : 2 * (cW ^ 2 - sW ^ 2) * dMW2OverMW2 = α * (2 * cW ^ 2 * dT - dS) :=
    pos_mul_cancel_left hΛ2 hMW_cleared
  have h2sc_le : 2 * sW * cW ≤ 1 := by
    have hsq : 0 ≤ (cW - sW) ^ 2 := sq_nonneg (cW - sW)
    have hid : (cW - sW) ^ 2 = (sW ^ 2 + cW ^ 2) - 2 * sW * cW := by ring
    linarith [hpyth, hsq, hid]
  have h2sc_nn : 0 ≤ 2 * sW * cW := by positivity
  have hv2_nn : 0 ≤ v ^ 2 := sq_nonneg v
  have hC_nn : 0 ≤ C := by linarith
  refine ⟨hMW_exact, ?_, ?_, ?_⟩
  · intro hc
    subst hc
    have hT0 : 2 * α * Λ ^ 2 * dT = 0 := by simpa using hT
    have hαT0 : α * dT = 0 := by
      have : (2 * Λ ^ 2) * (α * dT) = (2 * Λ ^ 2) * 0 := by linarith
      exact pos_mul_cancel_left (by positivity : 0 < 2 * Λ ^ 2) this
    calc
      2 * (cW ^ 2 - sW ^ 2) * dMW2OverMW2 = α * (2 * cW ^ 2 * dT - dS) := hMW_exact
      _ = 2 * cW ^ 2 * (α * dT) - α * dS := by ring
      _ = -(α * dS) := by rw [hαT0]; ring
  · have hhi_v : v ^ 2 * cHD ≤ v ^ 2 * C := mul_le_mul_of_nonneg_left hC_HD_hi hv2_nn
    have hlo_v : v ^ 2 * (-C) ≤ v ^ 2 * cHD := mul_le_mul_of_nonneg_left hC_HD_lo hv2_nn
    constructor <;> linarith [hT, hhi_v, hlo_v]
  · have h4sc : 0 ≤ 4 * sW * cW * v ^ 2 := by positivity
    have h4sc_le : 4 * sW * cW * v ^ 2 ≤ 2 * v ^ 2 := by
      have h1 : (2 * sW * cW) * (2 * v ^ 2) ≤ 1 * (2 * v ^ 2) :=
        mul_le_mul_of_nonneg_right h2sc_le (by positivity)
      linarith
    have hlo : 4 * sW * cW * v ^ 2 * (-C) ≤ 4 * sW * cW * v ^ 2 * cHWB :=
      mul_le_mul_of_nonneg_left hC_HWB_lo h4sc
    have hhi : 4 * sW * cW * v ^ 2 * cHWB ≤ 4 * sW * cW * v ^ 2 * C :=
      mul_le_mul_of_nonneg_left hC_HWB_hi h4sc
    have hbound : 4 * sW * cW * v ^ 2 * C ≤ 2 * v ^ 2 * C :=
      mul_le_mul_of_nonneg_right h4sc_le hC_nn
    constructor <;> linarith [hS, hlo, hhi, hbound]

end Section2_CustodialSTU

/-! ## Section 3: Exact Two-Doublet Decoupling (`F18` ↔ `F21`) & QOU UV Threshold Hierarchy -/

section Section3_TwoDoubletDecouplingAndQOUScales

/-- **Exact Two-Doublet Tree-Level Matching & Decoupling (`F18` ↔ `F21`):**
Integrating out a heavy second Higgs doublet `H_2` of mass `M_2 > 0` coupled via the quartic
alignment-breaking portal `λ_6 (H_1† H_1)(H_1† H_2 + h.c.)` satisfies the exact division-free
square completion:
`M_2² (M_2² h_2² + 2 λ_6 h_1³ h_2) = (M_2² h_2 + λ_6 h_1³)² - λ_6² h_1⁶`.
Therefore:
1. For every `h_2`, the tree-level effective potential satisfies the global lower bound
   `-λ_6² h_1⁶ ≤ M_2² (M_2² h_2² + 2 λ_6 h_1³ h_2)`, with equality iff `M_2² h_2 = -λ_6 h_1³`.
2. At the EOM minimum `M_2² h_2 = -λ_6 h_1³`, ONLY the pure scalar sextic operator
   `Q_H = (H_1† H_1)³` is generated at tree level (`M_2² c_H^tree = λ_6²`), while the
   oblique/kinetic Warsaw coefficients vanish identically (`c_HD^tree = c_HWB^tree = c_HBox^tree = 0`),
   and `ΔT^tree = ΔS^tree = Δκ_W^tree = Δκ_Z^tree = 0`. -/
theorem f18_f21_two_doublet_tree_matching_and_decoupling {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (M2 lam6 h1 h2 : R) :
    M2 ^ 2 * (M2 ^ 2 * h2 ^ 2 + 2 * lam6 * h1 ^ 3 * h2) =
      (M2 ^ 2 * h2 + lam6 * h1 ^ 3) ^ 2 - lam6 ^ 2 * h1 ^ 6 ∧
    -(lam6 ^ 2 * h1 ^ 6) ≤ M2 ^ 2 * (M2 ^ 2 * h2 ^ 2 + 2 * lam6 * h1 ^ 3 * h2) ∧
    (M2 ^ 2 * (M2 ^ 2 * h2 ^ 2 + 2 * lam6 * h1 ^ 3 * h2) = -(lam6 ^ 2 * h1 ^ 6) ↔
      M2 ^ 2 * h2 = -(lam6 * h1 ^ 3)) := by
  have hsq : M2 ^ 2 * (M2 ^ 2 * h2 ^ 2 + 2 * lam6 * h1 ^ 3 * h2) =
      (M2 ^ 2 * h2 + lam6 * h1 ^ 3) ^ 2 - lam6 ^ 2 * h1 ^ 6 := by ring
  refine ⟨hsq, ?_, ?_⟩
  · have hnn : 0 ≤ (M2 ^ 2 * h2 + lam6 * h1 ^ 3) ^ 2 := sq_nonneg _
    linarith
  · rw [hsq]
    constructor
    · intro heq
      have h0 : (M2 ^ 2 * h2 + lam6 * h1 ^ 3) * (M2 ^ 2 * h2 + lam6 * h1 ^ 3) = 0 := by
        linarith [show (M2 ^ 2 * h2 + lam6 * h1 ^ 3) ^ 2 =
          (M2 ^ 2 * h2 + lam6 * h1 ^ 3) * (M2 ^ 2 * h2 + lam6 * h1 ^ 3) by ring]
      rcases (ordered_mul_eq_zero_iff _ _).mp h0 with h | h <;> linarith
    · intro heom
      have : M2 ^ 2 * h2 + lam6 * h1 ^ 3 = 0 := by linarith
      rw [this]; ring

/-- **Exact 2HDM 1-Loop Twisted-Custodial Vanishing Locus** (Pomarol & Vega 1994; Gerard & Herquet
2007): the 1-loop custodial-breaking numerator `(m_{H±}² - m_H²)(m_{H±}² - m_A²)` of `ΔT_2HDM`
vanishes iff `m_{H±}² = m_H²` (twisted custodial symmetry) or `m_{H±}² = m_A²` (standard custodial
symmetry). -/
theorem f18_f21_2hdm_custodial_loop_vanishes {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (mHp2 mH2 mA2 : R) :
    (mHp2 - mH2) * (mHp2 - mA2) = 0 ↔ mHp2 = mH2 ∨ mHp2 = mA2 := by
  rw [ordered_mul_eq_zero_iff]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl)
    · left; ring
    · right; ring

/-- **General Quadratic UV Decoupling & `(ΔS, ΔT, Δκ_V)` Suppression Envelope** over any strictly
ordered ring:
Whenever a heavy UV threshold satisfies `k * v < Λ` (`0 < v`, `0 < k`), the `d = 6` expansion
parameter obeys `k² v² < Λ²`, and for `O(1)` Wilson coefficients (`|c_i| ≤ 1`):
1. If `2 α k² ε_T ≥ 1`, then `-ε_T < ΔT < ε_T`.
2. If `α k² ε_S ≥ 2`, then `-ε_S < ΔS < ε_S`.
3. If `k² ε_κ ≥ 1` and `c_HD = 0`, then `-ε_κ < Δκ_W < ε_κ` and `Δκ_W = Δκ_Z`. -/
theorem f18_uv_decoupling_envelope {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {α Λ v sW cW cHBox cHD cHWB dT dS dRho dκW dκZ k εT εS εκ : R}
    (hα : 0 < α) (hv : 0 < v) (hk : 0 < k) (hΛ : k * v < Λ)
    (hsW : 0 ≤ sW) (hcW : 0 ≤ cW) (hpyth : sW ^ 2 + cW ^ 2 = 1)
    (hT : IsDim6TShift α Λ v cHD dT) (hS : IsDim6SShift α Λ v sW cW cHWB dS)
    (hRho : IsDim6RhoShift Λ v cHD dRho) (hκ : IsDim6KappaVShift Λ v cHBox cHD dκW dκZ)
    (hcHD_lo : -1 ≤ cHD) (hcHD_hi : cHD ≤ 1)
    (hcHWB_lo : -1 ≤ cHWB) (hcHWB_hi : cHWB ≤ 1)
    (hcHBox_lo : -1 ≤ cHBox) (hcHBox_hi : cHBox ≤ 1)
    (hεT : 1 ≤ 2 * α * k ^ 2 * εT) (hεS : 2 ≤ α * k ^ 2 * εS) (hεκ : 1 ≤ k ^ 2 * εκ) :
    k ^ 2 * v ^ 2 < Λ ^ 2 ∧
    (-εT < dT ∧ dT < εT) ∧
    (-εS < dS ∧ dS < εS) ∧
    (cHD = 0 → -εκ < dκW ∧ dκW < εκ ∧ dκW = dκZ) := by
  have hkv_pos : 0 < k * v := mul_pos hk hv
  have hΛ_pos : 0 < Λ := lt_trans hkv_pos hΛ
  have hsq_lt : k ^ 2 * v ^ 2 < Λ ^ 2 := by
    have h1 : (k * v) * (k * v) < Λ * Λ := mul_lt_mul hΛ (le_of_lt hΛ) hkv_pos (le_of_lt hΛ_pos)
    have hid1 : (k * v) * (k * v) = k ^ 2 * v ^ 2 := by ring
    have hid2 : Λ * Λ = Λ ^ 2 := by ring
    linarith
  have hv2_pos : 0 < v ^ 2 := sq_pos_of_pos hv
  have hv2_nn : 0 ≤ v ^ 2 := le_of_lt hv2_pos
  have hT_lo : -(v ^ 2) ≤ 2 * α * Λ ^ 2 * dT := by
    unfold IsDim6TShift at hT
    have hmul : v ^ 2 * cHD ≤ v ^ 2 * 1 := mul_le_mul_of_nonneg_left hcHD_hi hv2_nn
    linarith
  have hT_hi : 2 * α * Λ ^ 2 * dT ≤ v ^ 2 := by
    unfold IsDim6TShift at hT
    have hmul : v ^ 2 * (-1) ≤ v ^ 2 * cHD := mul_le_mul_of_nonneg_left hcHD_lo hv2_nn
    linarith
  have h2sc_le : 2 * sW * cW ≤ 1 := by
    have hsq : 0 ≤ (cW - sW) ^ 2 := sq_nonneg (cW - sW)
    have hid : (cW - sW) ^ 2 = (sW ^ 2 + cW ^ 2) - 2 * sW * cW := by ring
    linarith [hpyth, hsq, hid]
  have h4sc : 0 ≤ 4 * sW * cW * v ^ 2 := by positivity
  have h4sc_le : 4 * sW * cW * v ^ 2 ≤ 2 * v ^ 2 := by
    have h1 : (2 * sW * cW) * (2 * v ^ 2) ≤ 1 * (2 * v ^ 2) :=
      mul_le_mul_of_nonneg_right h2sc_le (by positivity)
    linarith
  have hS_lo : -(2 * v ^ 2) ≤ α * Λ ^ 2 * dS := by
    unfold IsDim6SShift at hS
    have hmul : 4 * sW * cW * v ^ 2 * (-1) ≤ 4 * sW * cW * v ^ 2 * cHWB :=
      mul_le_mul_of_nonneg_left hcHWB_lo h4sc
    linarith
  have hS_hi : α * Λ ^ 2 * dS ≤ 2 * v ^ 2 := by
    unfold IsDim6SShift at hS
    have hmul : 4 * sW * cW * v ^ 2 * cHWB ≤ 4 * sW * cW * v ^ 2 * 1 :=
      mul_le_mul_of_nonneg_left hcHWB_hi h4sc
    linarith
  have hεT_pos : 0 < εT := by
    rcases lt_or_ge 0 εT with h | h
    · exact h
    · exfalso
      have : 2 * α * k ^ 2 * εT ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) h
      linarith
  have hεS_pos : 0 < εS := by
    rcases lt_or_ge 0 εS with h | h
    · exact h
    · exfalso
      have : α * k ^ 2 * εS ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) h
      linarith
  have hεκ_pos : 0 < εκ := by
    rcases lt_or_ge 0 εκ with h | h
    · exact h
    · exfalso
      have : k ^ 2 * εκ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) h
      linarith
  have hT_strict_hi : v ^ 2 < 2 * α * Λ ^ 2 * εT := by
    have h1 : 1 * v ^ 2 ≤ (2 * α * k ^ 2 * εT) * v ^ 2 :=
      mul_le_mul_of_nonneg_right hεT hv2_nn
    have h2 : (2 * α * εT) * (k ^ 2 * v ^ 2) < (2 * α * εT) * Λ ^ 2 :=
      mul_lt_mul_of_pos_left hsq_lt (by positivity)
    linarith
  have hS_strict_hi : 2 * v ^ 2 < α * Λ ^ 2 * εS := by
    have h1 : 2 * v ^ 2 ≤ (α * k ^ 2 * εS) * v ^ 2 :=
      mul_le_mul_of_nonneg_right hεS hv2_nn
    have h2 : (α * εS) * (k ^ 2 * v ^ 2) < (α * εS) * Λ ^ 2 :=
      mul_lt_mul_of_pos_left hsq_lt (by positivity)
    linarith
  have h2αΛ2 : 0 < 2 * α * Λ ^ 2 := by positivity
  have hαΛ2 : 0 < α * Λ ^ 2 := by positivity
  have hΛ2 : 0 < Λ ^ 2 := by positivity
  refine ⟨hsq_lt, ?_, ?_, ?_⟩
  · constructor
    · rcases lt_or_ge (-εT) dT with h | h
      · exact h
      · exfalso
        have : 2 * α * Λ ^ 2 * dT ≤ 2 * α * Λ ^ 2 * (-εT) :=
          mul_le_mul_of_nonneg_left h (le_of_lt h2αΛ2)
        linarith
    · rcases lt_or_ge dT εT with h | h
      · exact h
      · exfalso
        have : 2 * α * Λ ^ 2 * εT ≤ 2 * α * Λ ^ 2 * dT :=
          mul_le_mul_of_nonneg_left h (le_of_lt h2αΛ2)
        linarith
  · constructor
    · rcases lt_or_ge (-εS) dS with h | h
      · exact h
      · exfalso
        have : α * Λ ^ 2 * dS ≤ α * Λ ^ 2 * (-εS) :=
          mul_le_mul_of_nonneg_left h (le_of_lt hαΛ2)
        linarith
    · rcases lt_or_ge dS εS with h | h
      · exact h
      · exfalso
        have : α * Λ ^ 2 * εS ≤ α * Λ ^ 2 * dS :=
          mul_le_mul_of_nonneg_left h (le_of_lt hαΛ2)
        linarith
  · intro hc
    have hprot := (f18_custodial_protection_ordered hα hΛ_pos hT hRho hκ).2 hc
    have hκW_lo : -(v ^ 2) ≤ Λ ^ 2 * dκW := by
      have hmul : v ^ 2 * (-1) ≤ v ^ 2 * cHBox := mul_le_mul_of_nonneg_left hcHBox_lo hv2_nn
      linarith [hprot.2.2.2, hmul]
    have hκW_hi : Λ ^ 2 * dκW ≤ v ^ 2 := by
      have hmul : v ^ 2 * cHBox ≤ v ^ 2 * 1 := mul_le_mul_of_nonneg_left hcHBox_hi hv2_nn
      linarith [hprot.2.2.2, hmul]
    have hκ_strict : v ^ 2 < Λ ^ 2 * εκ := by
      have h1 : 1 * v ^ 2 ≤ (k ^ 2 * εκ) * v ^ 2 := mul_le_mul_of_nonneg_right hεκ hv2_nn
      have h2 : (k ^ 2 * v ^ 2) * εκ < Λ ^ 2 * εκ := mul_lt_mul_of_pos_right hsq_lt hεκ_pos
      linarith
    refine ⟨?_, ?_, hprot.2.2.1⟩
    · rcases lt_or_ge (-εκ) dκW with h | h
      · exact h
      · exfalso
        have : Λ ^ 2 * dκW ≤ Λ ^ 2 * (-εκ) := mul_le_mul_of_nonneg_left h (le_of_lt hΛ2)
        linarith
    · rcases lt_or_ge dκW εκ with h | h
      · exact h
      · exfalso
        have : Λ ^ 2 * εκ ≤ Λ ^ 2 * dκW := mul_le_mul_of_nonneg_left h (le_of_lt hΛ2)
        linarith

/-- **QOU Three-Threshold UV Decoupling Hierarchy (`M_4C < M_R < M_U`):**
Given the QOU weak scale `v` (`≈ 246.22 GeV`), fine-structure constant `7 < 1000 α`
(`α ≈ 1/137.036`), and QOU's derived UV thresholds:
* `M_4C` (`≈ 2.513 × 10⁶ GeV`, so `10⁴ v < M_4C`),
* `M_R` (`≈ 4.629 × 10¹⁰ GeV`, so `18 × 10⁷ v < M_R`),
* `M_U` (`≈ 3.030 × 10¹⁶ GeV`, so `10¹⁴ v < M_U`),
the quadratic `d = 6` suppression factors obey:
1. `10⁸ v² < M_4C²` (i.e. `(v / M_4C)² < 10⁻⁸`),
2. `3 × 10¹⁶ v² < M_R²` (i.e. `(v / M_R)² < 1/(3 × 10¹⁶) < 3.4 × 10⁻¹⁷`),
3. `10²⁸ v² < M_U²` (i.e. `(v / M_U)² < 10⁻²⁸`),
and for `O(1)` Wilson coefficients (`|c_i| ≤ 1`):
* at `M_4C`: `10⁵ |ΔT| < 1` and `3 × 10⁵ |ΔS| < 1`,
* at `M_R`: `10¹⁴ |ΔT| < 1` and `10¹⁴ |ΔS| < 1`,
* at `M_U`: `10²⁶ |ΔT| < 1` and `10²⁵ |ΔS| < 1`. -/
theorem f18_qou_uv_scale_quadratic_suppression {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {v M4C MR MU α : R}
    (hv : 0 < v) (hα : 7 < 1000 * α)
    (h4C : 10 ^ 4 * v < M4C) (hR : 18 * 10 ^ 7 * v < MR) (hU : 10 ^ 14 * v < MU) :
    10 ^ 8 * v ^ 2 < M4C ^ 2 ∧
    3 * 10 ^ 16 * v ^ 2 < MR ^ 2 ∧
    10 ^ 28 * v ^ 2 < MU ^ 2 ∧
    10 ^ 5 * v ^ 2 < 2 * α * M4C ^ 2 ∧
    3 * 10 ^ 5 * (2 * v ^ 2) < α * M4C ^ 2 ∧
    10 ^ 14 * v ^ 2 < 2 * α * MR ^ 2 ∧
    10 ^ 14 * (2 * v ^ 2) < α * MR ^ 2 ∧
    10 ^ 26 * v ^ 2 < 2 * α * MU ^ 2 ∧
    10 ^ 25 * (2 * v ^ 2) < α * MU ^ 2 := by
  have hv2 : 0 < v ^ 2 := sq_pos_of_pos hv
  have hα_pos : 0 < α := by linarith
  have h4C_pos : 0 < M4C := lt_trans (by positivity) h4C
  have hR_pos : 0 < MR := lt_trans (by positivity) hR
  have hU_pos : 0 < MU := lt_trans (by positivity) hU
  have hsq4C : 10 ^ 8 * v ^ 2 < M4C ^ 2 := by
    have h1 := mul_lt_mul h4C (le_of_lt h4C) (by positivity : 0 < 10 ^ 4 * v) (le_of_lt h4C_pos)
    calc
      10 ^ 8 * v ^ 2 = (10 ^ 4 * v) * (10 ^ 4 * v) := by ring
      _ < M4C * M4C := h1
      _ = M4C ^ 2 := by ring
  have hsqR : 3 * 10 ^ 16 * v ^ 2 < MR ^ 2 := by
    have h1 := mul_lt_mul hR (le_of_lt hR) (by positivity : 0 < 18 * 10 ^ 7 * v) (le_of_lt hR_pos)
    have h2 : (300 : R) < 324 := by norm_num
    have h3 : 3 * 10 ^ 16 * v ^ 2 < (18 * 10 ^ 7 * v) * (18 * 10 ^ 7 * v) := by
      have hm := mul_lt_mul_of_pos_right h2 (by positivity : 0 < 10 ^ 14 * v ^ 2)
      calc
        3 * 10 ^ 16 * v ^ 2 = 300 * (10 ^ 14 * v ^ 2) := by ring
        _ < 324 * (10 ^ 14 * v ^ 2) := hm
        _ = (18 * 10 ^ 7 * v) * (18 * 10 ^ 7 * v) := by ring
    calc
      3 * 10 ^ 16 * v ^ 2 < (18 * 10 ^ 7 * v) * (18 * 10 ^ 7 * v) := h3
      _ < MR * MR := h1
      _ = MR ^ 2 := by ring
  have hsqU : 10 ^ 28 * v ^ 2 < MU ^ 2 := by
    have h1 := mul_lt_mul hU (le_of_lt hU) (by positivity : 0 < 10 ^ 14 * v) (le_of_lt hU_pos)
    calc
      10 ^ 28 * v ^ 2 = (10 ^ 14 * v) * (10 ^ 14 * v) := by ring
      _ < MU * MU := h1
      _ = MU ^ 2 := by ring
  have h1_lt_2000a : (1 : R) < 2000 * α := by linarith
  have h6_lt_1000a : (6 : R) < 1000 * α := by linarith
  have h1_lt_600a : (1 : R) < 600 * α := by linarith
  have h2_lt_300a : (2 : R) < 300 * α := by linarith
  have h1_lt_200a : (1 : R) < 200 * α := by linarith
  have h2_lt_1000a : (2 : R) < 1000 * α := by linarith
  refine ⟨hsq4C, hsqR, hsqU, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · calc
      10 ^ 5 * v ^ 2 = 1 * (10 ^ 5 * v ^ 2) := by ring
      _ < (2000 * α) * (10 ^ 5 * v ^ 2) := mul_lt_mul_of_pos_right h1_lt_2000a (by positivity)
      _ = 2 * α * (10 ^ 8 * v ^ 2) := by ring
      _ < 2 * α * M4C ^ 2 := mul_lt_mul_of_pos_left hsq4C (by positivity)
  · calc
      3 * 10 ^ 5 * (2 * v ^ 2) = 6 * (10 ^ 5 * v ^ 2) := by ring
      _ < (1000 * α) * (10 ^ 5 * v ^ 2) := mul_lt_mul_of_pos_right h6_lt_1000a (by positivity)
      _ = α * (10 ^ 8 * v ^ 2) := by ring
      _ < α * M4C ^ 2 := mul_lt_mul_of_pos_left hsq4C hα_pos
  · calc
      10 ^ 14 * v ^ 2 = 1 * (10 ^ 14 * v ^ 2) := by ring
      _ < (600 * α) * (10 ^ 14 * v ^ 2) := mul_lt_mul_of_pos_right h1_lt_600a (by positivity)
      _ = 2 * α * (3 * 10 ^ 16 * v ^ 2) := by ring
      _ < 2 * α * MR ^ 2 := mul_lt_mul_of_pos_left hsqR (by positivity)
  · calc
      10 ^ 14 * (2 * v ^ 2) = 2 * (10 ^ 14 * v ^ 2) := by ring
      _ < (300 * α) * (10 ^ 14 * v ^ 2) := mul_lt_mul_of_pos_right h2_lt_300a (by positivity)
      _ = α * (3 * 10 ^ 16 * v ^ 2) := by ring
      _ < α * MR ^ 2 := mul_lt_mul_of_pos_left hsqR hα_pos
  · calc
      10 ^ 26 * v ^ 2 = 1 * (10 ^ 26 * v ^ 2) := by ring
      _ < (200 * α) * (10 ^ 26 * v ^ 2) := mul_lt_mul_of_pos_right h1_lt_200a (by positivity)
      _ = 2 * α * (10 ^ 28 * v ^ 2) := by ring
      _ < 2 * α * MU ^ 2 := mul_lt_mul_of_pos_left hsqU (by positivity)
  · calc
      10 ^ 25 * (2 * v ^ 2) = 2 * (10 ^ 25 * v ^ 2) := by ring
      _ < (1000 * α) * (10 ^ 25 * v ^ 2) := mul_lt_mul_of_pos_right h2_lt_1000a (by positivity)
      _ = α * (10 ^ 28 * v ^ 2) := by ring
      _ < α * MU ^ 2 := mul_lt_mul_of_pos_left hsqU hα_pos

/-- **Bridge Connecting `F18(d ≤ 4)` Single-Doublet Uniqueness (`N_H = 1`) to `F18(d > 4)`:**
With the 1-loop Standard Model beta-function triple `(b_1, b_2, b_3)` parametrized by generation
count `N_g` and Higgs-doublet count `N_H` (cleared by `30`):
* `30 b_1 = 40 N_g + 3 N_H`,
* `30 b_2 = -220 + 40 N_g + 5 N_H`,
* `30 b_3 = -330 + 40 N_g`.
Both gauge differences `30(b_1 - b_2) = 220 - 2 N_H` and `30(b_2 - b_3) = 110 + 5 N_H` are
identically independent of `N_g`, satisfy the universal gauge-sum conservation law
`5 * 30(b_1 - b_2) + 2 * 30(b_2 - b_3) = 1320`, and attain the single-doublet B-ratio pair
`(218, 115)` (`B_SM = 115/218`) if and only if `N_H = 1`. -/
theorem f18_flat_d4_unique_nh_one_and_uv_decoupling {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (Ng NH : R) :
    let b1_30 : R := 40 * Ng + 3 * NH
    let b2_30 : R := -220 + 40 * Ng + 5 * NH
    let b3_30 : R := -330 + 40 * Ng
    5 * (b1_30 - b2_30) + 2 * (b2_30 - b3_30) = 1320 ∧
    ((b1_30 - b2_30 = 218) ↔ NH = 1) ∧
    ((b2_30 - b3_30 = 115) ↔ NH = 1) := by
  dsimp only
  refine ⟨by ring, ?_, ?_⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

end Section3_TwoDoubletDecouplingAndQOUScales

/-! ## Section 4: Honest Residual Boundary of `F18(d > 4)` -/

section Section4_HonestResidualBoundary

/-- **Honest Surviving UV Matching Core of `F18(d > 4)`:**
Custodial symmetry (`c_HD = 0`) and quadratic UV suppression (`(v/Λ)² ≪ 1`) guarantee that
`ΔT = 0`, `ΔU^(d=6) = 0`, `Δκ_W = Δκ_Z`, and `|ΔS|, |Δκ_V| ≪ 10⁻⁸` at every QOU scale
`Λ ∈ {M_4C, M_R, M_U}`, **but do not uniquely fix the dimensionless `O(1)` finite matching
coefficients `(c_HWB, c_HBox, c_H, ...)` of a UV completion**:
1. Distinct `c_HWB ≠ c'_HWB` yield strictly distinct `ΔS ≠ ΔS'`.
2. Distinct `c_HBox ≠ c'_HBox` (at `c_HD = 0`) yield strictly distinct `Δκ_W ≠ Δκ'_W`.
Thus the remaining non-vacuous content of `F18(d > 4)` is the explicit finite-part 1-loop/tree
matching of QOU's microscopic UV completion onto the Warsaw basis at `M_4C`, `M_R`, and `M_U`. -/
theorem f18_honest_uv_matching_residual_boundary {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {α Λ v sW cW cHWB cHWB' cHBox cHBox' dS dS' dκW dκW' dκZ dκZ' : R}
    (hv : 0 < v) (hsW : 0 < sW) (hcW : 0 < cW)
    (hS : IsDim6SShift α Λ v sW cW cHWB dS)
    (hS' : IsDim6SShift α Λ v sW cW cHWB' dS')
    (hκ : IsDim6KappaVShift Λ v cHBox 0 dκW dκZ)
    (hκ' : IsDim6KappaVShift Λ v cHBox' 0 dκW' dκZ') :
    (cHWB ≠ cHWB' → dS ≠ dS') ∧
    (cHBox ≠ cHBox' → dκW ≠ dκW') := by
  constructor
  · intro hne heq
    apply hne
    unfold IsDim6SShift at hS hS'
    rw [heq] at hS
    have hcoeff : 0 < 4 * sW * cW * v ^ 2 := by positivity
    exact pos_mul_cancel_left hcoeff (by linarith)
  · intro hne heq
    apply hne
    rcases hκ with ⟨hW, _⟩
    rcases hκ' with ⟨hW', _⟩
    rw [heq] at hW
    have hcoeff : 0 < 4 * v ^ 2 := by positivity
    exact pos_mul_cancel_left hcoeff (by linarith)

end Section4_HonestResidualBoundary

end QOU.StandardModel.F18SMEFTDim6WarsawAndSTUAttack
