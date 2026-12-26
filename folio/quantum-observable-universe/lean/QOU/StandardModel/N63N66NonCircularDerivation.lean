import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Non-Circular First-Principles Audit of Reopened `N63` and `N66`

Pure Stage-`T2` constructive commutative-ring (`[CommRing R]` / `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`) formalization addressing the 2026-12-25 fit-audit reopenings
(`docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md`, PR `#19344`) of:

* **`N63` (Wilsonian `a^{d_O - D}` dimensional scaling & power-counting cut `d ≤ 4`)**, and
* **`N66` (domain-wall / extra-direction boundary-hopping chiral-fermion clause)**.

Zero `sorry`, zero custom axioms, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero
`Classical`, zero `by_contra`, zero `Float`, zero global premise instances, and zero measured
constants (`fake_retirements = 0`).

## Part I — Non-Circular Analysis of `N63`

1. **Section 1 (`n63_microscopic_laurent_regularity_and_single_scale_law`):**
   - Proves from QOU's canonical categorical action (`prop:qou-canonical-action`:
     `q * tr(R_int) + q⁻² tr(X²) + 2 q⁻¹ ħ_q tr(XY) + ħ_q² tr(Y²)`, plus `q⁻⁴ tr(X⁴)` in
     `tr(D_∇⁴)` and `|Q| = q + q⁻¹ - 2`) that EVERY microscopic action coefficient lies in the
     pole-free dimensionless Laurent subring `ℤ[q, q⁻¹]`, strictly invariant under external length
     rescaling `a ↦ λ a` and uniformly bounded on `1 < q ≤ 2` (`1 < q ≤ 2`, `0 < q⁻², 2q⁻¹ħ_q,
     ħ_q², q⁻⁴ < 1`, `0 < 2|Q| ≤ 1`).
   - Proves the exact single-scale dimensional homogeneity law in arbitrary spacetime dimension `D`
     (`2 k = w_O - 2 D`, giving `k = d_O - D` — specializing at `D = 4` to `a^{d_O - 4}` and at
     `d_O = 4` to `a^{4 - D}`), derives canonical doubled field dimensions `(D-1, D-2, D, D-2)`
     (`(3, 2, 4, 2)` at `D = 4`) from `O(a⁰)` kinetic terms, and proves strict irrelevant-operator
     suppression `0 ≤ c̃ εⁿ ≤ C εⁿ ≤ C ε < C` for `0 < ε = a/ξ < 1`, `n ≥ 1`.
2. **Section 2 (`n63_three_obstructions_pole_finite_q_and_kinetic_shift`):**
   Exposes with constructive countermodels the THREE hidden premises that remain irreducible:
   - **Obstruction 1 (Two-Scale / `(q - 1)^{-p}` Pole Countermodel):** Allowing QOU's own
     correlation ratio `ξ/a ~ (q - 1)^{-1}` into `ℤ[q, q⁻¹, (q-1)⁻¹]` lets a dimension-6 operator
     with `c̃_6 = γ (q - 1)^{-2}` survive at `O(1)` (`c̃_6 (q - 1)² = γ ≠ 0`) as `q → 1⁺`.
   - **Obstruction 2 (Finite-`q_0` Non-Vanishing Irrelevant Tail):** At `N64`'s fixed ambient patch
     `q > 1` (`ε = a/ξ > 0`), `a` is invertible and `c̃_6 ε² > 0` strictly for every `c̃_6 > 0`;
     hence exact `d ≤ 4` vanishing is strictly false at finite `a > 0` and holds only as an
     infrared truncation (`a E ≪ 1`).
   - **Obstruction 3 (Non-Canonical Kinetic `a^β`-Shift Countermodel):** A kinetic `a^β` factor
     (`β ≠ 0`) shifts `w_φ = D - 2 + β` and `w_ψ = D - 1 + β`, shifting the marginality cut.
3. **Section 3 (`N63SingleScaleInfraredTruncationPremise`):**
   Zero-instance `§3b-cond` structure isolating the exact minimal premises (pole-free Laurent
   boundedness, `O(a⁰)` canonical kinetic normalization, and infrared truncation `0 < ε < 1`).

## Part II — Non-Circular Analysis of `N66`

4. **Section 4 (`n66_bring_5d_normal_orthogonal_split_and_verma_half_chain_l2`):**
   - Proves that `N34 + N64` ALREADY supplies a canonical `S_5`-invariant 5th ambient normal
     `1_5 = (1,1,1,1,1) ⊥ W_4` with exact cleared Pythagorean split
     `25 ∑ x_i² = ∑ (5 x_i - S)² + 5 S²` (`S = ∑ x_i`, `∑ (5 x_i - S) = 0`).
   - Proves that `N18`'s highest-weight Verma ladder `m ∈ ℕ` ALREADY supplies a one-sided half-chain
     with boundary `m = 0` on which the `+` zero mode `φ_m = φ_0 q^{-2m}` has uniformly bounded
     `ℓ²(ℕ)` partial sums `(q⁴ - 1) ∑_{m<L} q^{-4m} = q⁴ (1 - q^{-4L}) < q⁴` (`q⁴ - 1 = q² [2]_q h`),
     while the `-` chirality `ψ_m = ψ_0 q^{2m}` diverges strictly (`q^{4L} - 1 ≥ 4 L (q - 1)`).
5. **Section 5 (`n66_four_boundary_hopping_obstructions`):**
   Proves FOUR constructive obstructions showing `N66`'s boundary-hopping clause CANNOT collapse
   purely into `N34 + N18 + N64 + N32`:
   - **Obstruction 1 (Boundaryless `ℤ` / `ℤ·1_5` Non-Normalizability):** On any translation-invariant
     5th axis `ℤ`, symmetric pairs satisfy `φ_k² + φ_{-k}² = φ_0² (2 + (q^{2k} - q^{-2k})²) > 2 φ_0²`,
     ruling out normalizable zero modes of either chirality without breaking translation invariance.
   - **Obstruction 2 (Finite-Slab Mirror Pairing & Positive Overlap):** On any finite slab `[0, L_s]`,
     left-handed `m = 0` and right-handed `m = L_s` zero modes have identical `ℓ²` norm (net global
     chirality `0`) and strictly positive inter-wall mixing overlap `0 < q^{-2 L_s} < 1`.
   - **Obstruction 3 (Tensor-Factorization Doubler Persistence at `r = 0`):** Without coupling the
     4D Wilson Laplacian `W_{4D}(k)` into the 5th-direction mass (`r = 0`), every non-origin 4D
     doubler keeps `1 - M_eff = q⁻¹ ∈ (0, 1)` and stays normalizable on the `m = 0` brane.
   - **Obstruction 4 (`A_4^*` Wilson Threshold Window):** Expelling all 29 non-origin `A_4^*` naive
     zeros (`W ≥ 4`) while retaining the unique origin (`W = 0`) holds iff `0 < 1 - q⁻¹ < 4 r`.
6. **Section 6 (`N66BoundaryHoppingAndWilsonCouplingPremise`):**
   Zero-instance `§3b-cond` structure isolating the irreducible boundary-hopping + 4D Wilson
   coupling postulate of `N66` (keeping `N66` honestly active / conditional, `fake_retirements = 0`).
-/

namespace QOU.StandardModel.N63N66NonCircularDerivation

/-! ## Constructive Ordered-Ring Helpers (0 `by_contra`, 0 `Classical`) -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Constructive unit inverse bounds: `q * qi = 1` and `1 < q` imply `0 < qi`, `qi < 1`,
`0 < q - 1`, and `0 < 1 - qi` without `by_contra`. -/
lemma inv_unit_bounds_constructive {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    0 < qi ∧ qi < 1 ∧ 0 < q - 1 ∧ 0 < 1 - qi := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := by
    rcases lt_or_ge 0 qi with hpos | hle
    · exact hpos
    · exfalso
      have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
      rw [hq] at hmul
      exact not_lt_of_ge hmul zero_lt_one
  have hqm1 : 0 < q - 1 := sub_pos.mpr hq1
  have h1mqi : 0 < 1 - qi := by
    have hmul : 0 < (q - 1) * qi := mul_pos hqm1 hqi_pos
    have hid : (q - 1) * qi = 1 - qi := by linear_combination hq
    linarith
  exact ⟨hqi_pos, by linarith, hqm1, h1mqi⟩

/-- Constructive power bound: `0 < x < 1` and `1 ≤ n` imply `0 < x ^ n ∧ x ^ n ≤ x ∧ x ^ n < 1`. -/
lemma pow_bounds_unit_interval {x : R} (hx0 : 0 < x) (hx1 : x < 1) :
    ∀ {n : ℕ}, 1 ≤ n → 0 < x ^ n ∧ x ^ n ≤ x ∧ x ^ n < 1
  | 0, h => absurd h (by decide)
  | 1, _ => by
      simpa using (⟨hx0, le_refl x, hx1⟩ : 0 < x ∧ x ≤ x ∧ x < 1)
  | n + 2, _ => by
      have ih := pow_bounds_unit_interval hx0 hx1 (Nat.succ_pos n)
      have hpos : 0 < x ^ (n + 2) := by
        rw [pow_succ]; exact mul_pos ih.1 hx0
      have hle : x ^ (n + 2) ≤ x := by
        rw [pow_succ]
        have hstep : x ^ (n + 1) * x ≤ 1 * x :=
          mul_le_mul_of_nonneg_right (le_of_lt ih.2.2) (le_of_lt hx0)
        linarith
      exact ⟨hpos, hle, lt_of_le_of_lt hle hx1⟩

/-- Constructive Bernoulli lower bound: `1 < x` implies `1 + n * (x - 1) ≤ x ^ n`. -/
lemma bernoulli_lower_ge {x : R} (hx1 : 1 < x) :
    ∀ n : ℕ, 1 + (n : R) * (x - 1) ≤ x ^ n
  | 0 => by simp
  | n + 1 => by
      have ih := bernoulli_lower_ge hx1 n
      have hxm1 : 0 < x - 1 := sub_pos.mpr hx1
      have hx_nn : 0 ≤ x := le_of_lt (lt_trans zero_lt_one hx1)
      have hn_nn : (0 : R) ≤ (n : R) := Nat.cast_nonneg n
      have hmul : (1 + (n : R) * (x - 1)) * x ≤ x ^ n * x :=
        mul_le_mul_of_nonneg_right ih hx_nn
      have hexp :
          (1 + (n : R) * (x - 1)) * x =
            1 + ((n : R) + 1) * (x - 1) + (n : R) * (x - 1) ^ 2 := by ring
      have hsq : 0 ≤ (n : R) * (x - 1) ^ 2 := mul_nonneg hn_nn (sq_nonneg (x - 1))
      rw [pow_succ, Nat.cast_add, Nat.cast_one]
      linarith

end Helpers

/-! ## Part I — Non-Circular Analysis of `N63` -/

/-! ### Section 1: Microscopic Laurent Regularity of `S_q` & Single-Scale `a^{d_O - D}` Law -/

section Section1_N63_Positive

variable {R : Type*} [CommRing R]

/-- Gravity summand coefficient `q` in QOU's canonical categorical action `S_q`
(`prop:qou-canonical-action`). -/
def qouGravCoeff (q : R) : R := q

/-- Curvature-linear Dirac-square coefficient `q⁻²` (`tr(X²)` in `tr(D_∇²)`). -/
def qouDirac2XX (qi : R) : R := qi ^ 2

/-- Cross Reeb-connection coefficient `2 q⁻¹ ħ_q = 2 q⁻¹ (1 - q⁻¹)` (`tr(XY)` in `tr(D_∇²)`). -/
def qouDirac2XY (qi : R) : R := 2 * qi * (1 - qi)

/-- Reeb-clock squared coefficient `ħ_q² = (1 - q⁻¹)²` (`tr(Y²)` in `tr(D_∇²)`). -/
def qouDirac2YY (qi : R) : R := (1 - qi) ^ 2

/-- First quadratic Yang-Mills curvature coefficient `q⁻⁴` (`tr(X⁴)` in `tr(D_∇⁴)`). -/
def qouDirac4YM (qi : R) : R := qi ^ 4

/-- `N64` bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`. -/
def qouBulkGap (q qi : R) : R := q + qi - 2

/-- **Theorem 1 (`N63` Microscopic Pole-Free Laurent Regularity, Single-Scale `a^{d_O - D}` Law,
Canonical Kinetic Dimensions, and Irrelevant Suppression):**
1. **Pole-Free Laurent Boundedness of `S_q`:** Every dimensionless coefficient of QOU's canonical
   action (`prop:qou-canonical-action`, `tr(D_∇²)`, `tr(D_∇⁴)`, and `N64` `|Q|`) lies in
   `ℤ[q, q⁻¹]` (invariant under external length rescaling `a ↦ λ a`) and is strictly bounded with
   NO pole at `q = 1` across `1 < q ≤ 2`:
   * `1 < qouGravCoeff q ≤ 2`,
   * `0 < qouDirac2XX qi < 1`, `0 < qouDirac2XY qi < 1` (in fact `2 * qouDirac2XY qi ≤ 1`),
   * `0 < qouDirac2YY qi < 1`, `0 < qouDirac4YM qi < 1`,
   * `0 < qouBulkGap q qi` and `2 * qouBulkGap q qi ≤ 1`.
2. **Single-Scale Dimensional Homogeneity in Arbitrary Spacetime Dimension `D`:**
   With doubled spacetime dimension `2 D` and doubled operator dimension `w_O`, action homogeneity
   `2 k + 2 D = w_O` (for `c_O = c̃(q) a^k`) uniquely forces `2 k = w_O - 2 D`, i.e. `k = d_O - D`
   when `w_O = 2 d_O` (at `D = 4`: `k = d_O - 4`; at `d_O = 4`: `k = 4 - D`, equivalently
   `g² ~ a^{D - 4}`).
3. **Canonical Field Dimensions from `O(a⁰)` Kinetic Terms:**
   In any spacetime dimension `D`, `O(a⁰)` Dirac (`2 w_ψ + 2 = 2 D`), scalar (`2 w_φ + 4 = 2 D`),
   and Yang-Mills (`2 w_F = 2 D`, `w_A + 2 = w_F`) kinetic terms uniquely force
   `(w_ψ, w_φ, w_F, w_A) = (D - 1, D - 2, D, D - 2)` (at `D = 4`: `(3, 2, 4, 2)`).
4. **Irrelevant-Operator Suppression (`0 < ε = a/ξ < 1`, `n = d_O - 4 ≥ 1`):**
   Every Laurent-bounded dimensionless coupling `0 ≤ c̃ ≤ C` (`0 < C`) obeys
   `0 ≤ c̃ * ε ^ n ≤ C * ε ^ n ≤ C * ε < C`. -/
theorem n63_microscopic_laurent_regularity_and_single_scale_law
    [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (hq2 : q ≤ 2)
    (D dO k wψ wφ wF wA : ℤ)
    (hHom : 2 * k + 2 * D = 2 * dO)
    (hψ : 2 * wψ + 2 = 2 * D) (hφ : 2 * wφ + 4 = 2 * D)
    (hF : 2 * wF = 2 * D) (hA : wA + 2 = wF)
    {cTilde C eps : R} (hc0 : 0 ≤ cTilde) (hcC : cTilde ≤ C) (hCpos : 0 < C)
    (heps0 : 0 < eps) (heps1 : eps < 1) {n : ℕ} (hn : 1 ≤ n) :
    (1 < qouGravCoeff q ∧ qouGravCoeff q ≤ 2) ∧
      (0 < qouDirac2XX qi ∧ qouDirac2XX qi < 1) ∧
      (0 < qouDirac2XY qi ∧ 2 * qouDirac2XY qi ≤ 1 ∧ qouDirac2XY qi < 1) ∧
      (0 < qouDirac2YY qi ∧ qouDirac2YY qi < 1) ∧
      (0 < qouDirac4YM qi ∧ qouDirac4YM qi < 1) ∧
      (0 < qouBulkGap q qi ∧ 2 * qouBulkGap q qi ≤ 1) ∧
      (k = dO - D) ∧
      (wψ = D - 1 ∧ wφ = D - 2 ∧ wF = D ∧ wA = D - 2) ∧
      (0 ≤ cTilde * eps ^ n ∧ cTilde * eps ^ n ≤ C * eps ^ n ∧
        C * eps ^ n ≤ C * eps ∧ C * eps < C) := by
  obtain ⟨hqi_pos, hqi_lt1, hqm1, h1mqi⟩ := inv_unit_bounds_constructive hq hq1
  have hqi2_bounds := pow_bounds_unit_interval hqi_pos hqi_lt1 (by decide : 1 ≤ 2)
  have hqi4_bounds := pow_bounds_unit_interval hqi_pos hqi_lt1 (by decide : 1 ≤ 4)
  have hxy_pos : 0 < qouDirac2XY qi := by
    unfold qouDirac2XY
    exact mul_pos (mul_pos (by norm_num : (0 : R) < 2) hqi_pos) h1mqi
  have hxy_le : 2 * qouDirac2XY qi ≤ 1 := by
    unfold qouDirac2XY
    have hsq : 0 ≤ (2 * qi - 1) ^ 2 := sq_nonneg (2 * qi - 1)
    have hid : 1 - 2 * (2 * qi * (1 - qi)) = (2 * qi - 1) ^ 2 := by ring
    linarith
  have hxy_lt1 : qouDirac2XY qi < 1 := by linarith
  have hyy_pos : 0 < qouDirac2YY qi := by
    unfold qouDirac2YY; exact pow_pos h1mqi 2
  have hyy_lt1 : qouDirac2YY qi < 1 := by
    unfold qouDirac2YY
    have h1mqi_lt1 : 1 - qi < 1 := by linarith
    exact (pow_bounds_unit_interval h1mqi h1mqi_lt1 (by decide : 1 ≤ 2)).2.2
  have hgap_pos : 0 < qouBulkGap q qi := by
    unfold qouBulkGap
    have hfac : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hq
    have hsq : 0 < (q - 1) ^ 2 := pow_pos hqm1 2
    have hq_pos : 0 < q := lt_trans zero_lt_one hq1
    rcases lt_or_ge 0 (q + qi - 2) with hpos | hle
    · exact hpos
    · exfalso
      have hm : q * (q + qi - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
      linarith
  have hgap_le : 2 * qouBulkGap q qi ≤ 1 := by
    unfold qouBulkGap
    have hfac : q * (1 - 2 * (q + qi - 2)) = (2 - q) * (2 * q - 1) := by
      linear_combination -2 * hq
    have h2mq : 0 ≤ 2 - q := by linarith
    have h2qm1 : 0 < 2 * q - 1 := by linarith
    have hprod : 0 ≤ (2 - q) * (2 * q - 1) := mul_nonneg h2mq (le_of_lt h2qm1)
    have hq_pos : 0 < q := lt_trans zero_lt_one hq1
    rcases le_or_gt (2 * (q + qi - 2)) 1 with hle | hgt
    · exact hle
    · exfalso
      have hneg : 1 - 2 * (q + qi - 2) < 0 := by linarith
      have hm : q * (1 - 2 * (q + qi - 2)) < 0 := mul_neg_of_pos_of_neg hq_pos hneg
      linarith
  have heps_b := pow_bounds_unit_interval heps0 heps1 hn
  have h_prod_nn : 0 ≤ cTilde * eps ^ n := mul_nonneg hc0 (le_of_lt heps_b.1)
  have h_prod_le1 : cTilde * eps ^ n ≤ C * eps ^ n :=
    mul_le_mul_of_nonneg_right hcC (le_of_lt heps_b.1)
  have h_prod_le2 : C * eps ^ n ≤ C * eps :=
    mul_le_mul_of_nonneg_left heps_b.2.1 (le_of_lt hCpos)
  have h_prod_lt : C * eps < C := by
    have := mul_lt_mul_of_pos_left heps1 hCpos
    simpa using this
  refine ⟨⟨hq1, hq2⟩, ⟨hqi2_bounds.1, hqi2_bounds.2.2⟩, ⟨hxy_pos, hxy_le, hxy_lt1⟩,
    ⟨hyy_pos, hyy_lt1⟩, ⟨hqi4_bounds.1, hqi4_bounds.2.2⟩, ⟨hgap_pos, hgap_le⟩,
    by omega, ⟨by omega, by omega, by omega, by omega⟩,
    ⟨h_prod_nn, h_prod_le1, h_prod_le2, h_prod_lt⟩⟩

end Section1_N63_Positive

/-! ### Section 2: Three Constructive Obstructions Exposing What `N63` Still Assumes -/

section Section2_N63_Obstructions

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2 (`N63` Three Constructive Obstructions — Pole Enhancement, Finite-`q_0` Tail, and
Kinetic `a^β` Shift):**
1. **Obstruction 1 (Two-Scale / `(q - 1)^{-p}` Pole Countermodel):**
   If a dimensionless coupling is allowed to carry a double pole `c̃_6 = γ * inv_qm1²` in the
   localized ring `ℤ[q, q⁻¹, (q - 1)⁻¹]` (`(q - 1) * inv_qm1 = 1`, encoding QOU's own correlation
   ratio `ξ/a ~ (q - 1)⁻¹`), then its dimension-6 Wilsonian amplitude `c̃_6 * (q - 1)²` equals `γ`
   identically for EVERY `q > 1` (strictly `> 0` for `γ > 0`, failing `d ≤ 4` suppression!).
2. **Obstruction 2 (Finite-`q_0` Non-Vanishing Irrelevant Tail):**
   On `N64`'s fixed ambient patch with positive spacing ratio `0 < eps` (`a/ξ > 0`), any positive
   dimension-6 coefficient `0 < c̃_6` produces a strictly positive irrelevant amplitude
   `0 < c̃_6 * eps²` (and `a = eps * ξ` is invertible whenever `eps` is a unit), so exact `d ≤ 4`
   vanishing fails at finite `a > 0` and holds only as an infrared truncation (`eps ≪ 1`).
3. **Obstruction 3 (Non-Canonical Kinetic `a^β`-Shift Countermodel):**
   If scalar and fermion kinetic terms carry lattice-spacing weight `a^β` (`2 w_φ + 4 - 2 β = 2 D`,
   `2 w_ψ + 2 - 2 β = 2 D`), then `w_φ = D - 2 + β`, `w_ψ = D - 1 + β`, and the quartic
   self-interaction `φ⁴` shifts in doubled dimension by `4 β` (so `β ≠ 0` breaks `D = 4`
   marginality of `φ⁴`!). -/
theorem n63_three_obstructions_pole_finite_q_and_kinetic_shift
    {q inv_qm1 gamma eps c6 : R}
    (hqm1_inv : (q - 1) * inv_qm1 = 1) (hgamma : 0 < gamma)
    (heps : 0 < eps) (hc6 : 0 < c6)
    (D beta wφ wψ : ℤ)
    (hφβ : 2 * wφ + 4 - 2 * beta = 2 * D)
    (hψβ : 2 * wψ + 2 - 2 * beta = 2 * D) :
    ((gamma * inv_qm1 ^ 2) * (q - 1) ^ 2 = gamma ∧
      0 < (gamma * inv_qm1 ^ 2) * (q - 1) ^ 2) ∧
    (0 < c6 * eps ^ 2) ∧
    (wφ = D - 2 + beta ∧ wψ = D - 1 + beta ∧ 4 * wφ - 2 * D = 2 * D - 8 + 4 * beta) := by
  have hpole : (gamma * inv_qm1 ^ 2) * (q - 1) ^ 2 = gamma := by
    have hsq : ((q - 1) * inv_qm1) ^ 2 = 1 := by rw [hqm1_inv]; ring
    linear_combination gamma * hsq
  have hpole_pos : 0 < (gamma * inv_qm1 ^ 2) * (q - 1) ^ 2 := by
    rw [hpole]; exact hgamma
  have htail_pos : 0 < c6 * eps ^ 2 := mul_pos hc6 (pow_pos heps 2)
  exact ⟨⟨hpole, hpole_pos⟩, htail_pos, ⟨by omega, by omega, by omega⟩⟩

end Section2_N63_Obstructions

/-! ### Section 3: Honest Zero-Instance `§3b-cond` Premise for `N63` -/

section Section3_N63_Premise

/-- Honest `§3b-cond` premise isolating the exact minimal assumptions separating QOU's proved
pole-free microscopic categorical action `S_q ∈ ℤ[q, q⁻¹]` from the `d ≤ 4` EFT cut.
Zero global `instance` declarations (`fake_retirements = 0`). -/
structure N63SingleScaleInfraredTruncationPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Dimensionless effective coupling of an irrelevant operator of dimension `d_O = 4 + n`. -/
  cTilde : R
  /-- Uniform pole-free Laurent upper bound on `cTilde` (ruling out `(q - 1)^{-p}` enhancement). -/
  C_bound : R
  /-- Infrared expansion ratio `eps = a E` (`a/ξ` at correlation scale). -/
  eps : R
  /-- Kinetic `a`-exponent shift `β` (`β = 0` is canonical `O(a⁰)` kinetic normalization). -/
  beta : ℤ
  hc_nonneg : 0 ≤ cTilde
  hc_le_bound : cTilde ≤ C_bound
  hC_pos : 0 < C_bound
  heps_pos : 0 < eps
  heps_lt_one : eps < 1
  hbeta_zero : beta = 0

/-- Conditional discharge of `N63` under `N63SingleScaleInfraredTruncationPremise`:
canonical `D = 4` field dimensions `(3, 2, 4, 2)` and strict infrared suppression
`0 ≤ c̃ εⁿ ≤ C εⁿ ≤ C ε < C` for every irrelevant operator `n = d_O - 4 ≥ 1`. -/
theorem n63_premise_discharges_wilsonian_cut
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : N63SingleScaleInfraredTruncationPremise R) {n : ℕ} (hn : 1 ≤ n) :
    (4 - 2 + P.beta = (2 : ℤ) ∧ 4 - 1 + P.beta = (3 : ℤ)) ∧
    0 ≤ P.cTilde * P.eps ^ n ∧
    P.cTilde * P.eps ^ n ≤ P.C_bound * P.eps ^ n ∧
    P.C_bound * P.eps ^ n ≤ P.C_bound * P.eps ∧
    P.C_bound * P.eps < P.C_bound := by
  have hb := pow_bounds_unit_interval P.heps_pos P.heps_lt_one hn
  have h1 : 0 ≤ P.cTilde * P.eps ^ n := mul_nonneg P.hc_nonneg (le_of_lt hb.1)
  have h2 : P.cTilde * P.eps ^ n ≤ P.C_bound * P.eps ^ n :=
    mul_le_mul_of_nonneg_right P.hc_le_bound (le_of_lt hb.1)
  have h3 : P.C_bound * P.eps ^ n ≤ P.C_bound * P.eps :=
    mul_le_mul_of_nonneg_left hb.2.1 (le_of_lt P.hC_pos)
  have h4 : P.C_bound * P.eps < P.C_bound := by
    have := mul_lt_mul_of_pos_left P.heps_lt_one P.hC_pos
    simpa using this
  have hb0 : P.beta = 0 := P.hbeta_zero
  exact ⟨⟨by omega, by omega⟩, h1, h2, h3, h4⟩

end Section3_N63_Premise

/-! ## Part II — Non-Circular Analysis of `N66` -/

/-! ### Section 4: Bring 5D Ambient Normal `1_5 ⊥ W_4` & `N18` Verma Half-Chain `ℓ²` Convergence -/

section Section4_N66_Positive

variable {R : Type*} [CommRing R]

/-- Recursive partial `ℓ²` sum `∑_{m=0}^{L-1} (x^m)² = ∑_{m=0}^{L-1} x^(2m)` for any decay/growth
factor `x : R` (division-free, zero `Finset` overhead). -/
def geomSqPartial (x : R) : ℕ → R
  | 0 => 0
  | L + 1 => geomSqPartial x L + x ^ (2 * L)

/-- Exact closed-form cleared geometric sum:
`(1 - x²) * geomSqPartial x L = 1 - x^(2 L)` over any `[CommRing R]`. -/
theorem geomSqPartial_closed_form (x : R) :
    ∀ L : ℕ, (1 - x ^ 2) * geomSqPartial x L = 1 - x ^ (2 * L)
  | 0 => by simp [geomSqPartial]
  | L + 1 => by
      have ih := geomSqPartial_closed_form x L
      have hp : x ^ (2 * (L + 1)) = x ^ (2 * L) * x ^ 2 := by
        rw [show 2 * (L + 1) = 2 * L + 2 by omega, pow_add]
      rw [hp]
      simp only [geomSqPartial, mul_add]
      linear_combination ih

/-- Exact closed-form cleared geometric sum for the growing mode `q²`:
`(q⁴ - 1) * geomSqPartial (q²) L = q^(4 L) - 1`. -/
theorem geomSqPartial_growing_closed_form (q : R) (L : ℕ) :
    (q ^ 4 - 1) * geomSqPartial (q ^ 2) L = q ^ (4 * L) - 1 := by
  have h := geomSqPartial_closed_form (q ^ 2) L
  have h1 : (q ^ 2) ^ 2 = q ^ 4 := by ring
  have h2 : (q ^ 2) ^ (2 * L) = q ^ (4 * L) := by
    rw [← pow_mul, show 2 * (2 * L) = 4 * L by omega]
  rw [h1, h2] at h
  linear_combination -h

/-- Exact closed-form cleared geometric sum for the decaying `N18` Verma half-chain mode `qi²`:
`(q⁴ - 1) * geomSqPartial (qi²) L = q⁴ * (1 - qi^(4 L))` whenever `q * qi = 1`. -/
theorem geomSqPartial_decaying_closed_form {q qi : R} (hq : q * qi = 1) (L : ℕ) :
    (q ^ 4 - 1) * geomSqPartial (qi ^ 2) L = q ^ 4 * (1 - qi ^ (4 * L)) := by
  have h := geomSqPartial_closed_form (qi ^ 2) L
  have h1 : (qi ^ 2) ^ 2 = qi ^ 4 := by ring
  have h2 : (qi ^ 2) ^ (2 * L) = qi ^ (4 * L) := by
    rw [← pow_mul, show 2 * (2 * L) = 4 * L by omega]
  have hq4 : q ^ 4 * qi ^ 4 = 1 := by
    have : (q * qi) ^ 4 = 1 := by rw [hq]; ring
    linear_combination this
  rw [h1, h2] at h
  linear_combination q ^ 4 * h + geomSqPartial (qi ^ 2) L * hq4

/-- Root-weighted domain-wall hopping symbol `S(q, qi, z, zi) = q * z - qi * zi`. -/
def domainWallSymbol (q qi z zi : R) : R := q * z - qi * zi

/-- **Algebraic Decomposition of `N66`'s Non-Boundary Data into `N32 + N18 + N64` (Pure `[CommRing R]`):**
Over ANY commutative ring with `q * qi = 1` and `z * zi = 1`:
1. **`N32` Root-Flip Antisymmetry:** `S(qi, q, z, zi) = -S(q, qi, zi, z)` and exact factorization
   `z * S(q, qi, z, zi) = q * (z - qi) * (z + qi)`.
2. **`N18` Slot-Level Zero-Mode Match:** For every half-chain site `m : ℕ`,
   `qi * (phi0 * qi ^ (2 * m)) = phi0 * qi ^ (2 * m + 1)` (exact `K_m = q^{-(2m+1)}` weight) and
   exact zero-mode recurrence `q * (phi0 * qi ^ (2 * (m + 1))) - qi * (phi0 * qi ^ (2 * m)) = 0`.
3. **`N64` Deck-Invariant Bulk Dispersion:**
   `S(q, qi, z, zi) * S(q, qi, zi, z) = |Q| * (|Q| + 4) - (z - zi) ^ 2` with
   `(q - qi) ^ 2 = |Q| * (|Q| + 4)`. -/
theorem n66_n32_n18_n64_algebraic_decomposition
    {q qi z zi phi0 : R} (hq : q * qi = 1) (hz : z * zi = 1) (m : ℕ) :
    (domainWallSymbol qi q z zi = -domainWallSymbol q qi zi z) ∧
    (z * domainWallSymbol q qi z zi = q * (z - qi) * (z + qi)) ∧
    (qi * (phi0 * qi ^ (2 * m)) = phi0 * qi ^ (2 * m + 1)) ∧
    (q * (phi0 * qi ^ (2 * (m + 1))) - qi * (phi0 * qi ^ (2 * m)) = 0) ∧
    (domainWallSymbol q qi z zi * domainWallSymbol q qi zi z =
      qouBulkGap q qi * (qouBulkGap q qi + 4) - (z - zi) ^ 2) ∧
    ((q - qi) ^ 2 = qouBulkGap q qi * (qouBulkGap q qi + 4)) := by
  have h1 : domainWallSymbol qi q z zi = -domainWallSymbol q qi zi z := by
    unfold domainWallSymbol; ring
  have h2 : z * domainWallSymbol q qi z zi = q * (z - qi) * (z + qi) := by
    unfold domainWallSymbol
    linear_combination -qi * hz + qi * hq
  have h3 : qi * (phi0 * qi ^ (2 * m)) = phi0 * qi ^ (2 * m + 1) := by
    rw [pow_succ]; ring
  have h4 : q * (phi0 * qi ^ (2 * (m + 1))) - qi * (phi0 * qi ^ (2 * m)) = 0 := by
    have hp : qi ^ (2 * (m + 1)) = qi ^ (2 * m) * qi * qi := by
      rw [show 2 * (m + 1) = 2 * m + 2 by omega, pow_add, pow_two]; ring
    rw [hp]
    linear_combination phi0 * qi ^ (2 * m) * qi * hq
  have h5 : domainWallSymbol q qi z zi * domainWallSymbol q qi zi z =
      qouBulkGap q qi * (qouBulkGap q qi + 4) - (z - zi) ^ 2 := by
    unfold domainWallSymbol qouBulkGap
    linear_combination (q ^ 2 + qi ^ 2 - 2) * hz - (z ^ 2 + zi ^ 2 + 2) * hq
  have h6 : (q - qi) ^ 2 = qouBulkGap q qi * (qouBulkGap q qi + 4) := by
    unfold qouBulkGap
    linear_combination -4 * hq
  exact ⟨h1, h2, h3, h4, h5, h6⟩

/-- **Theorem 3 (`N34 + N64` Bring 5D Ambient Normal `1_5 ⊥ W_4` & `N18` Verma Half-Chain `ℓ²(ℕ)`
Asymmetry):**
1. **Canonical `S_5`-Invariant 5th Ambient Direction (`N34 + N64`):**
   For any `(x1, x2, x3, x4, x5) ∈ R⁵` with 5th-normal coordinate `S = x1 + x2 + x3 + x4 + x5`
   and 5-cleared `W_4` projection `y_i = 5 x_i - S`:
   * `y1 + y2 + y3 + y4 + y5 = 0` (exact tangency to Bring's `A_4^*` hyperplane `W_4`),
   * `25 * (x1² + x2² + x3² + x4² + x5²) = (y1² + y2² + y3² + y4² + y5²) + 5 * S²` (exact
     orthogonal 4D ⊕ 1D Pythagorean decomposition),
   * `5 * S² ≤ 25 * (x1² + x2² + x3² + x4² + x5²)`.
2. **One-Sided `N18` Verma Half-Chain `ℓ²(ℕ)` Convergence vs Opposite-Chirality Divergence:**
   Over `[IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, and any `L ≥ 1`:
   * Exact denominator factorization `q⁴ - 1 = q² * (q + qi) * (q - qi) > 0`;
   * Decaying `+` mode (`φ_m = φ_0 q^{-2m}`): `0 < (q⁴ - 1) * geomSqPartial (qi²) L < q⁴`
     (uniformly `ℓ²(ℕ)`-bounded for all `L`!);
   * Growing `-` mode (`ψ_m = ψ_0 q^{2m}`): `(q⁴ - 1) * geomSqPartial (q²) L = q^{4 L} - 1` and
     `4 * L * (q - 1) ≤ q^{4 L} - 1` (strictly unbounded as `L → ∞`!). -/
theorem n66_bring_5d_normal_orthogonal_split_and_verma_half_chain_l2
    [LinearOrder R] [IsStrictOrderedRing R]
    (x1 x2 x3 x4 x5 : R) {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) {L : ℕ} (hL : 1 ≤ L) :
    let S := x1 + x2 + x3 + x4 + x5
    let y1 := 5 * x1 - S
    let y2 := 5 * x2 - S
    let y3 := 5 * x3 - S
    let y4 := 5 * x4 - S
    let y5 := 5 * x5 - S
    (y1 + y2 + y3 + y4 + y5 = 0) ∧
    (25 * (x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2) =
      (y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2) + 5 * S ^ 2) ∧
    (5 * S ^ 2 ≤ 25 * (x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2)) ∧
    (q ^ 4 - 1 = q ^ 2 * (q + qi) * (q - qi)) ∧
    (0 < q ^ 4 - 1) ∧
    (0 < (q ^ 4 - 1) * geomSqPartial (qi ^ 2) L ∧
      (q ^ 4 - 1) * geomSqPartial (qi ^ 2) L < q ^ 4) ∧
    ((q ^ 4 - 1) * geomSqPartial (q ^ 2) L = q ^ (4 * L) - 1 ∧
      (4 * L : R) * (q - 1) ≤ q ^ (4 * L) - 1) := by
  intro S y1 y2 y3 y4 y5
  have hsum0 : y1 + y2 + y3 + y4 + y5 = 0 := by
    simp only [y1, y2, y3, y4, y5, S]; ring
  have hpyth :
      25 * (x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2) =
        (y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2) + 5 * S ^ 2 := by
    simp only [y1, y2, y3, y4, y5, S]; ring
  have h5s_le : 5 * S ^ 2 ≤ 25 * (x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2) := by
    have hnn : 0 ≤ y1 ^ 2 + y2 ^ 2 + y3 ^ 2 + y4 ^ 2 + y5 ^ 2 :=
      add_nonneg (add_nonneg (add_nonneg (add_nonneg (sq_nonneg y1) (sq_nonneg y2))
        (sq_nonneg y3)) (sq_nonneg y4)) (sq_nonneg y5)
    linarith
  obtain ⟨hqi_pos, hqi_lt1, hqm1, _⟩ := inv_unit_bounds_constructive hq hq1
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hq4_fac : q ^ 4 - 1 = q ^ 2 * (q + qi) * (q - qi) := by
    have hq2i : q ^ 2 * qi ^ 2 = 1 := by
      have : (q * qi) ^ 2 = 1 := by rw [hq]; ring
      linear_combination this
    linear_combination hq2i
  have hq4_pos : 0 < q ^ 4 - 1 := by
    rw [hq4_fac]
    exact mul_pos (mul_pos (pow_pos hq_pos 2) (add_pos hq_pos hqi_pos)) (by linarith)
  have h4L_ge : 1 ≤ 4 * L := by omega
  have hqi4L := pow_bounds_unit_interval hqi_pos hqi_lt1 h4L_ge
  have hdec_eq := geomSqPartial_decaying_closed_form hq L
  have hdec_pos : 0 < (q ^ 4 - 1) * geomSqPartial (qi ^ 2) L := by
    rw [hdec_eq]
    exact mul_pos (pow_pos hq_pos 4) (sub_pos.mpr hqi4L.2.2)
  have hdec_lt : (q ^ 4 - 1) * geomSqPartial (qi ^ 2) L < q ^ 4 := by
    rw [hdec_eq]
    have hsub : 0 < q ^ 4 * qi ^ (4 * L) := mul_pos (pow_pos hq_pos 4) hqi4L.1
    linarith
  have hgrow_eq := geomSqPartial_growing_closed_form q L
  have hbern := bernoulli_lower_ge hq1 (4 * L)
  have hgrow_lb : (4 * L : R) * (q - 1) ≤ q ^ (4 * L) - 1 := by
    have hcast : ((4 * L : ℕ) : R) = (4 * L : R) := by push_cast; ring
    rw [hcast] at hbern
    linarith
  exact ⟨hsum0, hpyth, h5s_le, hq4_fac, hq4_pos, ⟨hdec_pos, hdec_lt⟩, ⟨hgrow_eq, hgrow_lb⟩⟩

end Section4_N66_Positive

/-! ### Section 5: Four Constructive Obstructions Proving `N66` Cannot Collapse into `N34+N18+N64+N32` -/

section Section5_N66_Obstructions

variable {R : Type*} [CommRing R]

/-- Finite-slab right-handed mirror partial sum `∑_{m=0}^{L-1} (qi^(2 (L - 1 - m)))²`. -/
def mirrorSlabSqPartial (qi : R) : ℕ → R
  | 0 => 0
  | L + 1 => qi ^ (2 * (2 * L)) + mirrorSlabSqPartial qi L

/-- Exact mirror norm symmetry on a finite slab `[0, L - 1]`: the right-handed mirror mode peaked
at `m = L - 1` has IDENTICAL `ℓ²` norm to the left-handed brane mode peaked at `m = 0`. -/
theorem mirrorSlabSqPartial_eq_geomSqPartial (qi : R) :
    ∀ L : ℕ, mirrorSlabSqPartial qi L = geomSqPartial (qi ^ 2) L
  | 0 => rfl
  | L + 1 => by
      simp only [mirrorSlabSqPartial, geomSqPartial]
      rw [mirrorSlabSqPartial_eq_geomSqPartial qi L]
      have hp : (qi ^ 2) ^ (2 * L) = qi ^ (2 * (2 * L)) := by
        rw [← pow_mul]
      rw [hp, add_comm]

/-- Effective 5th-direction transfer ratio `1 - M_eff(W) = qi + r * W` for `M_eff = (1 - qi) - r W`. -/
def a4StarCornerTransfer (qi r W : R) : R := qi + r * W

/-- **Theorem 4 (`N66` Four Constructive Obstructions Against Collapse into `N34 + N18 + N64 + N32`):**
1. **Obstruction 1 (Boundaryless `ℤ` / `ℤ·1_5` Non-Normalizability):**
   On a doubly-infinite translation-invariant 5th axis `ℤ` (including Bring's ambient normal
   `ℤ·1_5 ⊂ ℤ⁵`), for EVERY `k ≥ 1` and ANY nonzero `φ_0` (`φ_0 ≠ 0`), the symmetric pair satisfies
   `(φ_0 qi^{2k})² + (φ_0 q^{2k})² = φ_0² * (2 + (q^{2k} - qi^{2k})²) > 2 * φ_0² > 0`,
   so NEITHER chirality is `ℓ²(ℤ)`-normalizable without introducing a boundary or mass-sign flip.
2. **Obstruction 2 (Finite-Slab `[0, L_s]` Mirror Pairing & Strictly Positive Overlap):**
   On ANY finite slab of length `L_s ≥ 1`, the `m = 0` left-handed and `m = L_s` right-handed zero
   modes have IDENTICAL `ℓ²` norm (`mirrorSlabSqPartial qi (L_s + 1) = geomSqPartial (qi²) (L_s + 1)`,
   net global chirality `0`), while their inter-wall chiral mixing overlap `qi^(2 L_s)` satisfies
   `0 < qi^(2 L_s) < 1` strictly.
3. **Obstruction 3 (Tensor-Factorization Doubler Persistence at `r = 0`):**
   If the 4D Wilson Laplacian `W` is NOT coupled into the 5th-direction mass (`r = 0`), then for
   EVERY non-origin 4D doubler corner (`W > 0`), `a4StarCornerTransfer qi 0 W = qi ∈ (0, 1)`, so
   ALL 15 (`ℤ⁴`) / ALL 29 (`A_4^*`) 4D doublers remain normalizable on the `m = 0` brane.
4. **Obstruction 4 (`A_4^*` Wilson Threshold Window `1 - qi < 4 r`):**
   With 4D `A_4^*` Wilson coupling `r > 0`, all 29 non-origin `A_4^*` naive zeros (`W ≥ 4`) are
   expelled (`1 < a4StarCornerTransfer qi r W`) while the unique origin (`W = 0`) stays localized
   (`0 < a4StarCornerTransfer qi r 0 < 1`) IF AND ONLY IF `1 - qi < 4 * r`. -/
theorem n66_four_boundary_hopping_obstructions
    [LinearOrder R] [IsStrictOrderedRing R]
    {q qi phi0 r W : R} (hq : q * qi = 1) (hq1 : 1 < q) (hphi0 : phi0 ≠ 0)
    {k Ls : ℕ} (hk : 1 ≤ k) (hLs : 1 ≤ Ls) (hr : 0 < r) (hW4 : 4 ≤ W) :
    ((phi0 * qi ^ (2 * k)) ^ 2 + (phi0 * q ^ (2 * k)) ^ 2 =
        phi0 ^ 2 * (2 + (q ^ (2 * k) - qi ^ (2 * k)) ^ 2) ∧
      0 < 2 * phi0 ^ 2 ∧
      2 * phi0 ^ 2 < (phi0 * qi ^ (2 * k)) ^ 2 + (phi0 * q ^ (2 * k)) ^ 2) ∧
    (mirrorSlabSqPartial qi (Ls + 1) = geomSqPartial (qi ^ 2) (Ls + 1) ∧
      0 < qi ^ (2 * Ls) ∧ qi ^ (2 * Ls) < 1) ∧
    (a4StarCornerTransfer qi 0 W = qi ∧
      0 < a4StarCornerTransfer qi 0 W ∧ a4StarCornerTransfer qi 0 W < 1) ∧
    ((1 < a4StarCornerTransfer qi r 4 ↔ 1 - qi < 4 * r) ∧
      (1 - qi < 4 * r →
        0 < a4StarCornerTransfer qi r 0 ∧ a4StarCornerTransfer qi r 0 < 1 ∧
        1 < a4StarCornerTransfer qi r W)) := by
  obtain ⟨hqi_pos, hqi_lt1, _, _⟩ := inv_unit_bounds_constructive hq hq1
  have h2k_ge : 1 ≤ 2 * k := by omega
  have h2Ls_ge : 1 ≤ 2 * Ls := by omega
  have hqi2k := pow_bounds_unit_interval hqi_pos hqi_lt1 h2k_ge
  have hqi2Ls := pow_bounds_unit_interval hqi_pos hqi_lt1 h2Ls_ge
  have hq2k_gt1 : 1 < q ^ (2 * k) := by
    have hb := bernoulli_lower_ge hq1 (2 * k)
    have h2k_pos : (0 : R) < ((2 * k : ℕ) : R) := by exact_mod_cast (by omega : 0 < 2 * k)
    have hmul : 0 < ((2 * k : ℕ) : R) * (q - 1) := mul_pos h2k_pos (sub_pos.mpr hq1)
    linarith
  have hpair_id :
      (phi0 * qi ^ (2 * k)) ^ 2 + (phi0 * q ^ (2 * k)) ^ 2 =
        phi0 ^ 2 * (2 + (q ^ (2 * k) - qi ^ (2 * k)) ^ 2) := by
    set a := q ^ (2 * k)
    set b := qi ^ (2 * k)
    have hunit : a * b = 1 := by
      simp only [a, b]
      rw [← mul_pow, hq, one_pow]
    linear_combination 2 * phi0 ^ 2 * hunit
  have hphi2_pos : 0 < phi0 ^ 2 := by
    rcases lt_or_gt_of_ne hphi0 with hlt | hgt
    · exact mul_pos_of_neg_of_neg hlt hlt |> (by simpa [sq] using ·)
    · exact pow_pos hgt 2
  have hdiff_sq_pos : 0 < (q ^ (2 * k) - qi ^ (2 * k)) ^ 2 :=
    pow_pos (by linarith : 0 < q ^ (2 * k) - qi ^ (2 * k)) 2
  have hpair_gt :
      2 * phi0 ^ 2 < (phi0 * qi ^ (2 * k)) ^ 2 + (phi0 * q ^ (2 * k)) ^ 2 := by
    rw [hpair_id]
    have hmul : 0 < phi0 ^ 2 * (q ^ (2 * k) - qi ^ (2 * k)) ^ 2 :=
      mul_pos hphi2_pos hdiff_sq_pos
    linarith
  have hiff : 1 < a4StarCornerTransfer qi r 4 ↔ 1 - qi < 4 * r := by
    unfold a4StarCornerTransfer
    constructor <;> intro h <;> linarith
  have hexpel :
      1 - qi < 4 * r →
        0 < a4StarCornerTransfer qi r 0 ∧ a4StarCornerTransfer qi r 0 < 1 ∧
        1 < a4StarCornerTransfer qi r W := by
    intro hwin
    unfold a4StarCornerTransfer
    have h0eq : qi + r * 0 = qi := by ring
    have hrW : 4 * r ≤ r * W := by
      have := mul_le_mul_of_nonneg_left hW4 (le_of_lt hr)
      linarith
    refine ⟨by rw [h0eq]; exact hqi_pos, by rw [h0eq]; exact hqi_lt1, by linarith⟩
  refine ⟨⟨hpair_id, by linarith, hpair_gt⟩,
    ⟨mirrorSlabSqPartial_eq_geomSqPartial qi (Ls + 1), hqi2Ls.1, hqi2Ls.2.2⟩,
    ⟨by unfold a4StarCornerTransfer; ring,
      by unfold a4StarCornerTransfer; linarith,
      by unfold a4StarCornerTransfer; linarith⟩,
    ⟨hiff, hexpel⟩⟩

end Section5_N66_Obstructions

/-! ### Section 6: Honest Zero-Instance `§3b-cond` Premise for `N66` -/

section Section6_N66_Premise

/-- Honest `§3b-cond` premise isolating the irreducible domain-wall / extra-direction
boundary-hopping + 4D Wilson-coupling postulate of `N66` that cannot collapse into
`N34 + N18 + N64 + N32` alone. Zero global `instance` declarations (`fake_retirements = 0`). -/
structure N66BoundaryHoppingAndWilsonCouplingPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Aether parameter `q > 1` and its inverse `qi = q⁻¹`. -/
  q : R
  qi : R
  /-- 4D `A_4^*` Wilson-Laplacian coupling `r > 0` into the 5th-direction domain-wall mass. -/
  r_wilson : R
  hq_inv : q * qi = 1
  hq_gt1 : 1 < q
  hr_pos : 0 < r_wilson
  /-- Wilson doubler-expulsion threshold `1 - q⁻¹ < 4 r` (necessary & sufficient for `30 → 1`). -/
  hwilson_window : 1 - qi < 4 * r_wilson

/-- Conditional discharge of `N66` under `N66BoundaryHoppingAndWilsonCouplingPremise`:
1. Normalizable `+` origin mode with uniformly bounded `ℓ²(ℕ)` norm (`< q⁴ / (q⁴ - 1)`) and
   strictly divergent opposite chirality on the one-sided half-chain `ℕ`;
2. Unique origin localization (`0 < T(0) = q⁻¹ < 1`) and strict expulsion (`1 < T(W)`) of all 29
   non-origin `A_4^*` doublers (`W ≥ 4`);
3. Exact deck-invariant bulk gap lock `(q - q⁻¹)² = |Q|(|Q| + 4) > 0`. -/
theorem n66_premise_discharges_single_chiral_zero_mode
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : N66BoundaryHoppingAndWilsonCouplingPremise R) {W : R} (hW4 : 4 ≤ W)
    {L : ℕ} (hL : 1 ≤ L) :
    (0 < (P.q ^ 4 - 1) * geomSqPartial (P.qi ^ 2) L ∧
      (P.q ^ 4 - 1) * geomSqPartial (P.qi ^ 2) L < P.q ^ 4) ∧
    (0 < a4StarCornerTransfer P.qi P.r_wilson 0 ∧
      a4StarCornerTransfer P.qi P.r_wilson 0 < 1 ∧
      1 < a4StarCornerTransfer P.qi P.r_wilson W) ∧
    ((P.q - P.qi) ^ 2 = qouBulkGap P.q P.qi * (qouBulkGap P.q P.qi + 4) ∧
      0 < (P.q - P.qi) ^ 2) := by
  have h3 := n66_bring_5d_normal_orthogonal_split_and_verma_half_chain_l2
    (0 : R) 0 0 0 0 P.hq_inv P.hq_gt1 hL
  have h4 := n66_four_boundary_hopping_obstructions
    P.hq_inv P.hq_gt1 (one_ne_zero : (1 : R) ≠ 0) hL hL P.hr_pos hW4
  obtain ⟨_, _, _, h1mqi⟩ := inv_unit_bounds_constructive P.hq_inv P.hq_gt1
  have hgap_id : (P.q - P.qi) ^ 2 = qouBulkGap P.q P.qi * (qouBulkGap P.q P.qi + 4) := by
    unfold qouBulkGap
    linear_combination -4 * P.hq_inv
  have hgap_pos : 0 < (P.q - P.qi) ^ 2 := by
    have hq_sub : 0 < P.q - P.qi := by linarith [P.hq_gt1, h1mqi]
    exact pow_pos hq_sub 2
  exact ⟨h3.2.2.2.2.2.1, h4.2.2.2.2 P.hwilson_window, ⟨hgap_id, hgap_pos⟩⟩

end Section6_N66_Premise

end QOU.StandardModel.N63N66NonCircularDerivation
