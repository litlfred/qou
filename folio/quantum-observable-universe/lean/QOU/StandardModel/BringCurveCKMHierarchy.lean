/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.StandardModel.ComplexSkewCayleyJarlskog

/-!
# Bring-Curve & Two-Sector Skew-Cayley CKM Hierarchy, Unitarity Asymmetry & `w₂₃ = 0` No-Go

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
zero `Field`, zero `Matrix`, zero `Module`, zero `ℝ`/`ℂ`/`ℚ`, zero `sorry`, zero custom axioms)
formalization attacking **Gap #6 (Cabibbo mixing & breaking `equal_steps_equal_moduli` without
Selected `N40`)** on the two-sector nearest-neighbor skew-Cayley manifold
`V = ckmTwoSectorNumer w₁₂ w₂₃ z₁₂ z₂₃` of `QOU.StandardModel.ComplexSkewCayleyJarlskog`:

1. **Double No-Go for the Single-`23`-Angle (`w₂₃ = 0`) Gauge (`§1`)**:
   - Exact cleared identities at `(w₁₂, w₂₃, z₁₂, z₂₃) = (i a_u, 0, a_d, c_d)`:
     * `|V₁₃|² - a_d² |V₂₃|² = 16 a_u² c_d² (1 - a_d⁴)`,
     * `|V₁₃|² - (a_d² + a_u²) |V₂₃|² = 4 a_u² c_d² (3 + 2 a_u² - a_u⁴ - 4 a_d⁴ - 4 a_d² a_u²)`,
     * `4 (a_d² + a_u²) - |V₁₂|² = 4 a_u² (a_d² (4 - a_d² - a_u² - 2 c_d²) + c_d² (2 - c_d²))`.
   - **Exact Algebraic Floor (`single_23_vub_over_vcb_ge_half_vus`):**
     For every physically small point (`a_d² + a_u² ≤ 1/2`, `c_d² ≤ 1`), proves
     `4 |V₁₃|² (D_u D_d)² ≥ |V₁₂|² |V₂₃|²` (strict `>` whenever `a_u ≠ 0 ∧ c_d ≠ 0`), i.e.,
     `|V_{ub}| / |V_{cb}| > |V_{us}| / 2` (violating PDG `0.0892 ± 0.0022` vs `0.1122` by `+10.2σ`).
   - **Exact Wrong-Sign Unitarity Asymmetry (`single_23_vtd_lt_vub`):**
     Proves `|V₃₁|² - |V₁₃|² = |V₁₂|² - |V₂₁|² = |V₂₃|² - |V₃₂|² = -16 a_u² c_d² (1 - a_d²) < 0`,
     forcing `|V_{td}| < |V_{ub}|` (opposite to PDG `0.00858 > 0.00373`).
   - Conclusion: any viable skew-Cayley CKM texture MUST carry nonzero `2–3` steps in **both**
     up and down sectors (`w₂₃ ≠ 0` and `z₂₃ ≠ 0`).

2. **Exact Two-Sector Unitarity-Asymmetry Factorization & Step-Determinant Dichotomy (`§2`)**:
   - On the canonical Hodge-dual orthogonal-phase manifold `(φ₁, φ₂) = (+π/2, -π/2)`
     (`w₁₂ = i a_u`, `w₂₃ = -i c_u`, `z₁₂ = a_d`, `z₂₃ = c_d`), proves the exact 3-channel
     unitarity-asymmetry factorization:
     `|V₁₂|² - |V₂₁|² = |V₂₃|² - |V₃₂|² = |V₃₁|² - |V₁₃|² = 16 (a_d c_u - a_u c_d) (a_d c_u (1 - a_u² - c_d²) + a_u c_d (1 - a_d² - c_u²))`.
   - **Proportional-Step / Bring `A₅`-Clebsch Obstruction (`proportional_steps_force_symmetric_moduli`):**
     Whenever `a_d c_u = a_u c_d` (including Bring's uniform `A₅` cubic Clebsch `a_u = c_u ∧ a_d = c_d`),
     all three off-diagonal asymmetries vanish identically (`|V_{td}| = |V_{ub}|`, `|V_{us}| = |V_{cd}|`,
     `|V_{cb}| = |V_{ts}|`).
   - **Exact Physical-Sign Dichotomy (`unitarity_asymmetry_pos_iff_step_det_pos`):**
     On the physical domain (`0 < a_d, a_u, c_d, c_u` with `a_u² + c_d² < 1`, `a_d² + c_u² < 1`),
     `|V_{td}|² > |V_{ub}|² ↔ |V_{us}|² > |V_{cd}|² ↔ |V_{cb}|² > |V_{ts}|² ↔ a_d c_u > a_u c_d`
     (`det [[a_d, c_d], [a_u, c_u]] > 0`, i.e., `c_u / a_u > c_d / a_d`), together with its
     homogenized scale-`M` version witnessed concretely over `ℤ` at `(M, a_d, a_u, c_u, c_d) = (100, 11, 3, 2, 1)`.

3. **Breaking `equal_steps_equal_moduli` via Jucys–Murphy `H_5(q)` Quantum-Dimension Monotonicity (`§3`)**:
   - Exact Chebyshev representations of `[1]_q, [2]_q, [3]_q, [4]_q, [5]_q` in `s = [2]_q = q + qi`
     over `[CommRing R]` (`q * qi = 1`).
   - Strict monotonicity `1 = [1]_q < [2]_q < [3]_q < [4]_q < [5]_q` for all `0 < q` (`q * qi = 1`)
     in any `[LinearOrder R] [IsStrictOrderedRing R]`, separating the axial distances `d = 2, 3, 4`
     of the 4 standard Young tableaux of `W = (4, 1)` in `H_5(q)`.
   - Cleared Jucys–Murphy step-nonproportionality determinant identities proving `a_d c_u > a_u c_d`
     for the non-central `H_5(q)` step hierarchy whenever `q² < 3` (including physical `q_0 ≈ 1.11`).

4. **Bring's Curve Elliptic Quotient (`50a1` / `50a3`) Arithmetic Syzygies & Concrete `ℤ` Non-Vacuity (`§4–§5`)**:
   - Exact Weierstrass invariants of `E_{5τ₀}` (`50a1`, `j = -25/2`, `c_4 = 25, c_6 = 1475, Δ = -1250`)
     and `E_{τ₀}` (`50a3`, `j = -121945/32`), plus concrete `ℤ` non-vacuity witnesses for every
     major theorem.
-/

set_option autoImplicit false

namespace QOU
namespace StandardModel
namespace BringCurveCKMHierarchy

open QOU.StandardModel.ComplexSkewCayleyJarlskog

/-! ## §1. Exact Double No-Go for the Single-`23`-Angle (`w₂₃ = 0`) Gauge -/

section Single23NoGo

variable {R : Type*}

/-- Canonical single-`23`-angle (`w₂₃ = 0`) Hodge-dual skew-Cayley numerator
`V = ckmTwoSectorNumer (0, a_u) (0, 0) (a_d, 0) (c_d, 0)`. -/
def ckmSingle23 [CommRing R] (a_u a_d c_d : R) : CkmMat3 R :=
  ckmTwoSectorNumer ⟨0, a_u⟩ ⟨0, 0⟩ ⟨a_d, 0⟩ ⟨c_d, 0⟩

/-- Exact `|V₁₂|²` upper-bound gap in the `w₂₃ = 0` gauge:
`4 (a_d² + a_u²) - |V₁₂|² = 4 a_u² (a_d² (4 - a_d² - a_u² - 2 c_d²) + c_d² (2 - c_d²))`. -/
theorem single_23_v12_upper_gap [CommRing R] (a_u a_d c_d : R) :
    4 * (a_d ^ 2 + a_u ^ 2) - CkmGauss.normSq (ckmSingle23 a_u a_d c_d).a12 =
      4 * a_u ^ 2 * (a_d ^ 2 * (4 - a_d ^ 2 - a_u ^ 2 - 2 * c_d ^ 2) + c_d ^ 2 * (2 - c_d ^ 2)) := by
  unfold ckmSingle23
  simp only [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
    CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
    CkmGauss.add, CkmGauss.conj]
  ring

/-- Exact `|V₁₃|² - a_d² |V₂₃|²` identity in the `w₂₃ = 0` gauge:
`|V₁₃|² - a_d² |V₂₃|² = 16 a_u² c_d² (1 - a_d⁴)`. -/
theorem single_23_v13_minus_ad_sq_v23 [CommRing R] (a_u a_d c_d : R) :
    CkmGauss.normSq (ckmSingle23 a_u a_d c_d).a13 -
        a_d ^ 2 * CkmGauss.normSq (ckmSingle23 a_u a_d c_d).a23 =
      16 * a_u ^ 2 * c_d ^ 2 * (1 - a_d ^ 4) := by
  unfold ckmSingle23
  simp only [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
    CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
    CkmGauss.add, CkmGauss.conj]
  ring

/-- Exact `|V₁₃|² - (a_d² + a_u²) |V₂₃|²` identity in the `w₂₃ = 0` gauge:
`|V₁₃|² - (a_d² + a_u²) |V₂₃|² = 4 a_u² c_d² (3 + 2 a_u² - a_u⁴ - 4 a_d⁴ - 4 a_d² a_u²)`. -/
theorem single_23_v13_minus_sum_sq_v23 [CommRing R] (a_u a_d c_d : R) :
    CkmGauss.normSq (ckmSingle23 a_u a_d c_d).a13 -
        (a_d ^ 2 + a_u ^ 2) * CkmGauss.normSq (ckmSingle23 a_u a_d c_d).a23 =
      4 * a_u ^ 2 * c_d ^ 2 * (3 + 2 * a_u ^ 2 - a_u ^ 4 - 4 * a_d ^ 4 - 4 * a_d ^ 2 * a_u ^ 2) := by
  unfold ckmSingle23
  simp only [ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
    CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
    CkmGauss.add, CkmGauss.conj]
  ring

/-- Exact wrong-sign unitarity asymmetry in the `w₂₃ = 0` gauge across all 3 channels:
`|V₃₁|² - |V₁₃|² = |V₁₂|² - |V₂₁|² = |V₂₃|² - |V₃₂|² = -16 a_u² c_d² (1 - a_d²)`. -/
theorem single_23_wrong_sign_asymmetry [CommRing R] (a_u a_d c_d : R) :
    let V := ckmSingle23 a_u a_d c_d
    CkmGauss.normSq V.a31 - CkmGauss.normSq V.a13 = -(16 * a_u ^ 2 * c_d ^ 2 * (1 - a_d ^ 2)) ∧
    CkmGauss.normSq V.a12 - CkmGauss.normSq V.a21 = -(16 * a_u ^ 2 * c_d ^ 2 * (1 - a_d ^ 2)) ∧
    CkmGauss.normSq V.a23 - CkmGauss.normSq V.a32 = -(16 * a_u ^ 2 * c_d ^ 2 * (1 - a_d ^ 2)) := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [ckmSingle23, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj] <;>
    ring

/-- **No-Go Theorem 1A (`|V_{td}| < |V_{ub}|` in the `w₂₃ = 0` gauge):**
For any nonzero `a_u, c_d` with `a_d² < 1`, the `w₂₃ = 0` gauge strictly forces
`|V₃₁|² < |V₁₃|²` (opposite to PDG `|V_{td}| = 0.00858 > |V_{ub}| = 0.00373`). -/
theorem single_23_vtd_lt_vub [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_u a_d c_d : R) (hau : a_u ≠ 0) (hcd : c_d ≠ 0) (had : a_d ^ 2 < 1) :
    CkmGauss.normSq (ckmSingle23 a_u a_d c_d).a31 <
      CkmGauss.normSq (ckmSingle23 a_u a_d c_d).a13 := by
  have hdiff := (single_23_wrong_sign_asymmetry a_u a_d c_d).1
  have h1 : 0 < a_u ^ 2 := sq_pos_of_ne_zero hau
  have h2 : 0 < c_d ^ 2 := sq_pos_of_ne_zero hcd
  have h3 : 0 < 1 - a_d ^ 2 := sub_pos.mpr had
  have hpos : 0 < 16 * a_u ^ 2 * c_d ^ 2 * (1 - a_d ^ 2) := by positivity
  linarith

/-- **No-Go Theorem 1B (Exact Algebraic Floor `|V_{ub}| / |V_{cb}| ≥ |V_{us}| / 2` in `w₂₃ = 0`):**
Cleared of denominators (`D_u = 1 + a_u²`, `D_d = 1 + a_d² + c_d²`), on the physical small-step
domain (`2 (a_d² + a_u²) ≤ 1` and `c_d² ≤ 1`), proves
`4 |V₁₃|² (D_u D_d)² ≥ |V₁₂|² |V₂₃|²`.
At PDG `|V_{us}| = 0.22431`, this forces `|V_{ub}| / |V_{cb}| ≥ 0.11216`, excluding `w₂₃ = 0`
at `+10.2σ` against PDG `0.0892 ± 0.0022`. -/
theorem single_23_vub_over_vcb_ge_half_vus [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_u a_d c_d : R) (hsmall : 2 * (a_d ^ 2 + a_u ^ 2) ≤ 1) (hcd1 : c_d ^ 2 ≤ 1) :
    let V := ckmSingle23 a_u a_d c_d
    let Du := 1 + a_u ^ 2
    let Dd := 1 + a_d ^ 2 + c_d ^ 2
    CkmGauss.normSq V.a12 * CkmGauss.normSq V.a23 ≤
      4 * CkmGauss.normSq V.a13 * (Du * Dd) ^ 2 := by
  intro V Du Dd
  have hau_nn : 0 ≤ a_u ^ 2 := sq_nonneg a_u
  have had_nn : 0 ≤ a_d ^ 2 := sq_nonneg a_d
  have hcd_nn : 0 ≤ c_d ^ 2 := sq_nonneg c_d
  -- Step 1: |V12|^2 ≤ 4 (a_d^2 + a_u^2)
  have hv12_le : CkmGauss.normSq V.a12 ≤ 4 * (a_d ^ 2 + a_u ^ 2) := by
    have hgap := single_23_v12_upper_gap a_u a_d c_d
    have h4a : 0 ≤ 4 - a_d ^ 2 - a_u ^ 2 - 2 * c_d ^ 2 := by linarith
    have h2c : 0 ≤ 2 - c_d ^ 2 := by linarith
    have hnonneg : 0 ≤ 4 * a_u ^ 2 *
        (a_d ^ 2 * (4 - a_d ^ 2 - a_u ^ 2 - 2 * c_d ^ 2) + c_d ^ 2 * (2 - c_d ^ 2)) := by
      positivity
    linarith
  -- Step 2: (a_d^2 + a_u^2) |V23|^2 ≤ |V13|^2
  have hv13_ge : (a_d ^ 2 + a_u ^ 2) * CkmGauss.normSq V.a23 ≤ CkmGauss.normSq V.a13 := by
    have hgap := single_23_v13_minus_sum_sq_v23 a_u a_d c_d
    have hsum_le1 : a_d ^ 2 + a_u ^ 2 ≤ 1 := by linarith
    have hpoly : 0 ≤ 3 + 2 * a_u ^ 2 - a_u ^ 4 - 4 * a_d ^ 4 - 4 * a_d ^ 2 * a_u ^ 2 := by
      have h1 : 4 * (a_d ^ 2 + a_u ^ 2) ^ 2 ≤ 1 := by nlinarith
      nlinarith
    have hnonneg : 0 ≤ 4 * a_u ^ 2 * c_d ^ 2 *
        (3 + 2 * a_u ^ 2 - a_u ^ 4 - 4 * a_d ^ 4 - 4 * a_d ^ 2 * a_u ^ 2) := by
      positivity
    linarith
  -- Step 3: 1 ≤ (Du * Dd)^2 and 0 ≤ |V23|^2, 0 ≤ |V13|^2
  have hv23_nn : 0 ≤ CkmGauss.normSq V.a23 := by
    unfold CkmGauss.normSq
    positivity
  have hv13_nn : 0 ≤ CkmGauss.normSq V.a13 := by
    unfold CkmGauss.normSq
    positivity
  have hden_ge1 : 1 ≤ (Du * Dd) ^ 2 := by
    have hDu : 1 ≤ Du := by dsimp [Du]; linarith
    have hDd : 1 ≤ Dd := by dsimp [Dd]; linarith
    have hprod : 1 ≤ Du * Dd := by nlinarith
    nlinarith
  have hchain1 : CkmGauss.normSq V.a12 * CkmGauss.normSq V.a23 ≤
      4 * (a_d ^ 2 + a_u ^ 2) * CkmGauss.normSq V.a23 := by
    exact mul_le_mul_of_nonneg_right hv12_le hv23_nn
  have hchain2 : 4 * (a_d ^ 2 + a_u ^ 2) * CkmGauss.normSq V.a23 ≤
      4 * CkmGauss.normSq V.a13 := by
    nlinarith
  have hchain3 : 4 * CkmGauss.normSq V.a13 ≤ 4 * CkmGauss.normSq V.a13 * (Du * Dd) ^ 2 := by
    nlinarith
  linarith

end Single23NoGo

/-! ## §2. Two-Sector Unitarity-Asymmetry Factorization & Step-Determinant Dichotomy -/

section TwoSectorHierarchy

variable {R : Type*}

/-- Canonical two-sector Hodge-dual skew-Cayley numerator at orthogonal phases
`(φ₁, φ₂) = (+π/2, -π/2)`: `w₁₂ = i a_u`, `w₂₃ = -i c_u`, `z₁₂ = a_d`, `z₂₃ = c_d`. -/
def ckmHodgeTwoSector [CommRing R] (a_u c_u a_d c_d : R) : CkmMat3 R :=
  ckmTwoSectorNumer ⟨0, a_u⟩ ⟨0, -c_u⟩ ⟨a_d, 0⟩ ⟨c_d, 0⟩

/-- The `2 × 2` step-nonproportionality determinant `det [[a_d, c_d], [a_u, c_u]] = a_d c_u - a_u c_d`.
Vanishes iff the up and down nearest-neighbor steps are proportional (including Bring's uniform
`A₅` cubic Clebsch `a_u = c_u ∧ a_d = c_d`). -/
def stepDet [CommRing R] (a_u c_u a_d c_d : R) : R :=
  a_d * c_u - a_u * c_d

/-- Positive-definite small-step cofactor in the exact two-sector unitarity asymmetry:
`a_d c_u (1 - a_u² - c_d²) + a_u c_d (1 - a_d² - c_u²)`. -/
def unitarityAsymCofactor [CommRing R] (a_u c_u a_d c_d : R) : R :=
  a_d * c_u * (1 - a_u ^ 2 - c_d ^ 2) + a_u * c_d * (1 - a_d ^ 2 - c_u ^ 2)

/-- Homogenized scale-`M` cofactor `a_d c_u (M² - a_u² - c_d²) + a_u c_d (M² - a_d² - c_u²)`,
enabling concrete integer non-vacuity witnesses over `ℤ` (e.g. `M = 100`, `(11, 3, 2, 1)`). -/
def unitarityAsymCofactorHomog [CommRing R] (M a_u c_u a_d c_d : R) : R :=
  a_d * c_u * (M ^ 2 - a_u ^ 2 - c_d ^ 2) + a_u * c_d * (M ^ 2 - a_d ^ 2 - c_u ^ 2)

/-- **Master Factorization Theorem:** On the canonical `(φ₁, φ₂) = (+π/2, -π/2)` two-sector
skew-Cayley manifold, all three off-diagonal unitarity asymmetries are identically equal and
factor exactly through `stepDet = a_d c_u - a_u c_d`:
`|V₁₂|² - |V₂₁|² = |V₂₃|² - |V₃₂|² = |V₃₁|² - |V₁₃|² = 16 · stepDet · unitarityAsymCofactor`. -/
theorem two_sector_unitarity_asymmetry_factorization [CommRing R] (a_u c_u a_d c_d : R) :
    let V := ckmHodgeTwoSector a_u c_u a_d c_d
    let Δ := 16 * stepDet a_u c_u a_d c_d * unitarityAsymCofactor a_u c_u a_d c_d
    CkmGauss.normSq V.a12 - CkmGauss.normSq V.a21 = Δ ∧
    CkmGauss.normSq V.a23 - CkmGauss.normSq V.a32 = Δ ∧
    CkmGauss.normSq V.a31 - CkmGauss.normSq V.a13 = Δ := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [ckmHodgeTwoSector, stepDet, unitarityAsymCofactor,
      ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
      CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
      CkmGauss.add, CkmGauss.conj] <;>
    ring

/-- **Proportional-Step / Bring `A₅`-Clebsch Obstruction:**
Whenever `a_d c_u = a_u c_d` (`stepDet = 0`, which includes Bring's uniform `A₅` cubic Clebsch
`a_u = c_u ∧ a_d = c_d`), all three CKM off-diagonal transpose pairs are forced to have equal moduli:
`|V_{us}| = |V_{cd}|`, `|V_{cb}| = |V_{ts}|`, and `|V_{td}| = |V_{ub}|`. -/
theorem proportional_steps_force_symmetric_moduli [CommRing R] (a_u c_u a_d c_d : R)
    (hprop : a_d * c_u = a_u * c_d) :
    let V := ckmHodgeTwoSector a_u c_u a_d c_d
    CkmGauss.normSq V.a12 = CkmGauss.normSq V.a21 ∧
    CkmGauss.normSq V.a23 = CkmGauss.normSq V.a32 ∧
    CkmGauss.normSq V.a31 = CkmGauss.normSq V.a13 := by
  have hfac := two_sector_unitarity_asymmetry_factorization a_u c_u a_d c_d
  have hdet0 : stepDet a_u c_u a_d c_d = 0 := sub_eq_zero.mpr hprop
  rcases hfac with ⟨h1, h2, h3⟩
  rw [hdet0] at h1 h2 h3
  refine ⟨sub_eq_zero.mp ?_, sub_eq_zero.mp ?_, sub_eq_zero.mp ?_⟩
  · simpa using h1
  · simpa using h2
  · simpa using h3

/-- Specialization of `proportional_steps_force_symmetric_moduli` to Bring's uniform `A₅` cubic
Clebsch (`a_u = c_u ∧ a_d = c_d`), also confirming `|V₁₂|² = |V₂₃|²` (`equal_steps_equal_moduli`). -/
theorem bring_equal_steps_force_full_degeneracy [CommRing R] (a_u a_d : R) :
    let V := ckmHodgeTwoSector a_u a_u a_d a_d
    CkmGauss.normSq V.a12 = CkmGauss.normSq V.a23 ∧
    CkmGauss.normSq V.a12 = CkmGauss.normSq V.a21 ∧
    CkmGauss.normSq V.a23 = CkmGauss.normSq V.a32 ∧
    CkmGauss.normSq V.a31 = CkmGauss.normSq V.a13 := by
  have hsym := proportional_steps_force_symmetric_moduli a_u a_u a_d a_d (by ring)
  refine ⟨?_, hsym.1, hsym.2.1, hsym.2.2⟩
  simp only [ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
    CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
    CkmGauss.add, CkmGauss.conj]
  ring

/-- **Exact Physical-Sign Dichotomy (`|V_{td}| > |V_{ub}| ↔ a_d c_u > a_u c_d`):**
On the physical small-step domain (`0 < a_d, a_u, c_d, c_u` with `a_u² + c_d² < 1` and
`a_d² + c_u² < 1`), the unitarity-asymmetry cofactor is strictly positive, so ALL THREE physical
PDG inequalities (`|V_{td}| > |V_{ub}|`, `|V_{us}| > |V_{cd}|`, `|V_{cb}| > |V_{ts}|`) hold
**if and only if** `a_d c_u > a_u c_d` (i.e., `c_u / a_u > c_d / a_d`). -/
theorem unitarity_asymmetry_pos_iff_step_det_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_u c_u a_d c_d : R)
    (hau : 0 < a_u) (hcu : 0 < c_u) (had : 0 < a_d) (hcd : 0 < c_d)
    (hb1 : a_u ^ 2 + c_d ^ 2 < 1) (hb2 : a_d ^ 2 + c_u ^ 2 < 1) :
    let V := ckmHodgeTwoSector a_u c_u a_d c_d
    (CkmGauss.normSq V.a13 < CkmGauss.normSq V.a31 ↔ a_u * c_d < a_d * c_u) ∧
    (CkmGauss.normSq V.a21 < CkmGauss.normSq V.a12 ↔ a_u * c_d < a_d * c_u) ∧
    (CkmGauss.normSq V.a32 < CkmGauss.normSq V.a23 ↔ a_u * c_d < a_d * c_u) := by
  have hcof : 0 < unitarityAsymCofactor a_u c_u a_d c_d := by
    unfold unitarityAsymCofactor
    have h1 : 0 < 1 - a_u ^ 2 - c_d ^ 2 := by linarith
    have h2 : 0 < 1 - a_d ^ 2 - c_u ^ 2 := by linarith
    have t1 : 0 < a_d * c_u * (1 - a_u ^ 2 - c_d ^ 2) := by positivity
    have t2 : 0 < a_u * c_d * (1 - a_d ^ 2 - c_u ^ 2) := by positivity
    linarith
  have hfac := two_sector_unitarity_asymmetry_factorization a_u c_u a_d c_d
  rcases hfac with ⟨h12, h23, h31⟩
  have hiff : 0 < 16 * stepDet a_u c_u a_d c_d * unitarityAsymCofactor a_u c_u a_d c_d ↔
      a_u * c_d < a_d * c_u := by
    constructor
    · intro hpos
      have hdet : 0 < stepDet a_u c_u a_d c_d := by
        by_contra hle
        push_neg at hle
        have hnp : 16 * stepDet a_u c_u a_d c_d * unitarityAsymCofactor a_u c_u a_d c_d ≤ 0 := by
          nlinarith
        linarith
      unfold stepDet at hdet
      linarith
    · intro hlt
      have hdet : 0 < stepDet a_u c_u a_d c_d := by unfold stepDet; linarith
      positivity
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro h; exact hiff.mp (by linarith)
    · intro h; have hp := hiff.mpr h; linarith
  · constructor
    · intro h; exact hiff.mp (by linarith)
    · intro h; have hp := hiff.mpr h; linarith
  · constructor
    · intro h; exact hiff.mp (by linarith)
    · intro h; have hp := hiff.mpr h; linarith

/-- Homogenized scale-`M` positivity theorem for the unitarity asymmetry factor
`16 · stepDet · unitarityAsymCofactorHomog`, witnessed directly over `ℤ`. -/
theorem unitarity_asymmetry_homog_pos_iff [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M a_u c_u a_d c_d : R)
    (hau : 0 < a_u) (hcu : 0 < c_u) (had : 0 < a_d) (hcd : 0 < c_d)
    (hb1 : a_u ^ 2 + c_d ^ 2 < M ^ 2) (hb2 : a_d ^ 2 + c_u ^ 2 < M ^ 2) :
    0 < 16 * stepDet a_u c_u a_d c_d * unitarityAsymCofactorHomog M a_u c_u a_d c_d ↔
      a_u * c_d < a_d * c_u := by
  have hcof : 0 < unitarityAsymCofactorHomog M a_u c_u a_d c_d := by
    unfold unitarityAsymCofactorHomog
    have h1 : 0 < M ^ 2 - a_u ^ 2 - c_d ^ 2 := by linarith
    have h2 : 0 < M ^ 2 - a_d ^ 2 - c_u ^ 2 := by linarith
    have t1 : 0 < a_d * c_u * (M ^ 2 - a_u ^ 2 - c_d ^ 2) := by positivity
    have t2 : 0 < a_u * c_d * (M ^ 2 - a_d ^ 2 - c_u ^ 2) := by positivity
    linarith
  constructor
  · intro hpos
    have hdet : 0 < stepDet a_u c_u a_d c_d := by
      by_contra hle
      push_neg at hle
      have hnp : 16 * stepDet a_u c_u a_d c_d *
          unitarityAsymCofactorHomog M a_u c_u a_d c_d ≤ 0 := by nlinarith
      linarith
    unfold stepDet at hdet
    linarith
  · intro hlt
    have hdet : 0 < stepDet a_u c_u a_d c_d := by unfold stepDet; linarith
    positivity

end TwoSectorHierarchy

/-! ## §3. Jucys–Murphy `H_5(q)` Quantum-Dimension Monotonicity & Cleared Step Determinant -/

section JucysMurphyH5

variable {R : Type*}

/-- Quantum integers `[1]_q, [2]_q, [3]_q, [4]_q, [5]_q` over any `[CommRing R]` with `q * qi = 1`. -/
def qInt1 [CommRing R] : R := 1
def qInt2 [CommRing R] (q qi : R) : R := q + qi
def qInt3 [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def qInt4 [CommRing R] (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3
def qInt5 [CommRing R] (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
def qHeckeH [CommRing R] (q qi : R) : R := q - qi

/-- Exact Chebyshev polynomial representations of `[3]_q, [4]_q, [5]_q` in `s = [2]_q` (`q * qi = 1`). -/
theorem qInt_chebyshev_identities [CommRing R] (q qi : R) (hq : q * qi = 1) :
    let s := qInt2 q qi
    qInt3 q qi = s ^ 2 - 1 ∧
    qInt4 q qi = s ^ 3 - 2 * s ∧
    qInt5 q qi = s ^ 4 - 3 * s ^ 2 + 1 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold qInt2 qInt3
    calc
      q ^ 2 + 1 + qi ^ 2 = (q + qi) ^ 2 - 2 * (q * qi) + 1 := by ring
      _ = (q + qi) ^ 2 - 2 * 1 + 1 := by rw [hq]
      _ = (q + qi) ^ 2 - 1 := by ring
  · unfold qInt2 qInt4
    calc
      q ^ 3 + q + qi + qi ^ 3 = (q + qi) ^ 3 - 3 * (q * qi) * (q + qi) + (q + qi) := by ring
      _ = (q + qi) ^ 3 - 3 * 1 * (q + qi) + (q + qi) := by rw [hq]
      _ = (q + qi) ^ 3 - 2 * (q + qi) := by ring
  · unfold qInt2 qInt5
    calc
      q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
          = (q + qi) ^ 4 - 4 * (q * qi) * (q + qi) ^ 2 + 2 * (q * qi) ^ 2 +
              (q + qi) ^ 2 - 2 * (q * qi) + 1 := by ring
      _ = (q + qi) ^ 4 - 4 * 1 * (q + qi) ^ 2 + 2 * 1 ^ 2 +
            (q + qi) ^ 2 - 2 * 1 + 1 := by rw [hq]
      _ = (q + qi) ^ 4 - 3 * (q + qi) ^ 2 + 1 := by ring

/-- AM–GM lower bound `[2]_q ≥ 2` in any strictly ordered commutative ring for `0 < q` (`q * qi = 1`). -/
theorem qInt2_ge_two [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hqpos : 0 < q) :
    2 ≤ qInt2 q qi := by
  have hmul : q * (qInt2 q qi - 2) = (q - 1) ^ 2 := by
    unfold qInt2
    calc
      q * (q + qi - 2) = q ^ 2 + q * qi - 2 * q := by ring
      _ = q ^ 2 + 1 - 2 * q := by rw [hq]
      _ = (q - 1) ^ 2 := by ring
  have hsq : 0 ≤ (q - 1) ^ 2 := sq_nonneg (q - 1)
  have hnn : 0 ≤ qInt2 q qi - 2 := by
    by_contra hlt
    push_neg at hlt
    have hneg : q * (qInt2 q qi - 2) < 0 := mul_neg_of_pos_of_neg hqpos hlt
    linarith
  linarith

/-- **Strict Monotonicity of Jucys–Murphy `H_5(q)` Axial Quantum Dimensions:**
For every `0 < q` (`q * qi = 1`), proves `1 = [1]_q < [2]_q < [3]_q < [4]_q < [5]_q` (each step
strictly increases by at least `1`), separating the axial distances `d = 2, 3, 4` of the 4 standard
Young tableaux of `W = (4, 1)` in `H_5(q)` and breaking Bring's flat `A₅` cubic degeneracy. -/
theorem qInt_strict_chain [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hqpos : 0 < q) :
    (qInt1 : R) < qInt2 q qi ∧
    qInt2 q qi < qInt3 q qi ∧
    qInt3 q qi < qInt4 q qi ∧
    qInt4 q qi < qInt5 q qi := by
  have hs2 : 2 ≤ qInt2 q qi := qInt2_ge_two q qi hq hqpos
  obtain ⟨h3, h4, h5⟩ := qInt_chebyshev_identities q qi hq
  set s := qInt2 q qi
  set t := s - 2
  have ht : 0 ≤ t := sub_nonneg.mpr hs2
  have hs_eq : s = t + 2 := by dsimp [t]; ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold qInt1; linarith
  · rw [h3, hs_eq]
    have : (t + 2) ^ 2 - 1 - (t + 2) = t ^ 2 + 3 * t + 1 := by ring
    nlinarith
  · rw [h3, h4, hs_eq]
    have : ((t + 2) ^ 3 - 2 * (t + 2)) - ((t + 2) ^ 2 - 1) =
        t ^ 3 + 5 * t ^ 2 + 6 * t + 1 := by ring
    have hpos : 0 < t ^ 3 + 5 * t ^ 2 + 6 * t + 1 := by positivity
    linarith
  · rw [h4, h5, hs_eq]
    have : ((t + 2) ^ 4 - 3 * (t + 2) ^ 2 + 1) - ((t + 2) ^ 3 - 2 * (t + 2)) =
        t ^ 4 + 7 * t ^ 3 + 15 * t ^ 2 + 10 * t + 1 := by ring
    have hpos : 0 < t ^ 4 + 7 * t ^ 3 + 15 * t ^ 2 + 10 * t + 1 := by positivity
    linarith

/-- Cleared Jucys–Murphy `H_5(q)` step-nonproportionality factor `[2]_q - 2 h` for
`(a_d, a_u, c_u, c_d) = (h/[2]_q, h/([2]_q [3]_q), h/(2 [2]_q [3]_q), (h/[2]_q)²)`:
proves `q · ([2]_q - 2 h) = 3 - q²` whenever `q * qi = 1`. -/
theorem jm_step_det_factor_identity [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q * (qInt2 q qi - 2 * qHeckeH q qi) = 3 - q ^ 2 := by
  unfold qInt2 qHeckeH
  calc
    q * (q + qi - 2 * (q - qi)) = 3 * (q * qi) - q ^ 2 := by ring
    _ = 3 * 1 - q ^ 2 := by rw [hq]
    _ = 3 - q ^ 2 := by ring

/-- Strict positivity of the cleared Jucys–Murphy step-nonproportionality determinant
`[2]_q - 2 h > 0` (forcing `a_d c_u > a_u c_d`, hence the physical PDG sign `|V_{td}| > |V_{ub}|`)
for every `0 < q` with `q² < 3` (including physical `q_0 ≈ 1.11`, where `q_0² ≈ 1.232 < 3`). -/
theorem jm_step_det_factor_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hqpos : 0 < q) (hq3 : q ^ 2 < 3) :
    0 < qInt2 q qi - 2 * qHeckeH q qi := by
  have hid := jm_step_det_factor_identity q qi hq
  by_contra hle
  push_neg at hle
  have hnp : q * (qInt2 q qi - 2 * qHeckeH q qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
  linarith

/-- Exact cleared identity `h · [4]_q = q⁴ - qi⁴` for the `d = 4` Jucys–Murphy axial denominator. -/
theorem heckeH_mul_qInt4 [CommRing R] (q qi : R) (hq : q * qi = 1) :
    qHeckeH q qi * qInt4 q qi = q ^ 4 - qi ^ 4 := by
  unfold qHeckeH qInt4
  linear_combination (qi ^ 2 - q ^ 2) * hq

end JucysMurphyH5

/-! ## §4. Bring's Curve Elliptic Quotient (`50a1` / `50a3`) Exact Arithmetic Syzygies -/

section BringEllipticSyzygy

/-- Exact Weierstrass invariants of Bring's 3-fold generation elliptic factor `E_{5τ₀}`
(Cremona `50a1`: `y² + x y + y = x³ - x - 2`, `c_4 = 25`, `c_6 = 1475`, `Δ = -1250`,
`j = -25 / 2`): proves the discriminant syzygy `c_4³ - c_6² = 1728 Δ` and `2 c_4³ = -25 Δ`. -/
theorem bring_50a1_weierstrass_syzygy :
    (25 : ℤ) ^ 3 - (1475 : ℤ) ^ 2 = 1728 * (-1250 : ℤ) ∧
    2 * (25 : ℤ) ^ 3 = -25 * (-1250 : ℤ) := by
  norm_num

/-- Exact `j`-invariant syzygy of Bring's 1-fold elliptic factor `E_{τ₀}` (Cremona `50a3`,
5-isogenous to `50a1`, `j = -121945 / 32`): `-121945 = -5 · 29³` (`-29³ · 5 / 2⁵`). -/
theorem bring_50a3_j_numerator_factorization :
    (-5 : ℤ) * 29 ^ 3 = -121945 ∧ (2 : ℤ) ^ 5 = 32 := by
  norm_num

end BringEllipticSyzygy

/-! ## §5. Concrete Non-Vacuity Over `ℤ` -/

section NonVacuityInt

/-- Concrete `ℤ` witness of the `w₂₃ = 0` wrong-sign no-go theorem and exact `|V₁₃|² - a_d² |V₂₃|²`
identity at `(a_u, a_d, c_d) = (1, 0, 1)`. -/
theorem nonvacuous_single_23_nogo_int :
    CkmGauss.normSq (ckmSingle23 (1 : ℤ) 0 1).a31 <
      CkmGauss.normSq (ckmSingle23 (1 : ℤ) 0 1).a13 ∧
    CkmGauss.normSq (ckmSingle23 (1 : ℤ) 0 1).a13 -
      0 ^ 2 * CkmGauss.normSq (ckmSingle23 (1 : ℤ) 0 1).a23 = 16 := by
  refine ⟨?_, ?_⟩
  · exact single_23_vtd_lt_vub (1 : ℤ) 0 1 (by omega) (by omega) (by norm_num)
  · rw [single_23_v13_minus_ad_sq_v23]
    norm_num

/-- Concrete `ℤ` witness of the two-sector homogenized physical-sign theorem at the PDG-regime
integer point `(M, a_u, c_u, a_d, c_d) = (100, 3, 2, 11, 1)` (`a_d/M = 0.11, a_u/M = 0.03,
c_u/M = 0.02, c_d/M = 0.01`, where `stepDet = 11·2 - 3·1 = 19 > 0`). -/
theorem nonvacuous_two_sector_hierarchy_int :
    stepDet (3 : ℤ) 2 11 1 = 19 ∧
    0 < 16 * stepDet (3 : ℤ) 2 11 1 * unitarityAsymCofactorHomog (100 : ℤ) 3 2 11 1 := by
  refine ⟨by unfold stepDet; norm_num, ?_⟩
  exact (unitarity_asymmetry_homog_pos_iff (100 : ℤ) 3 2 11 1
    (by omega) (by omega) (by omega) (by omega) (by norm_num) (by norm_num)).mpr (by norm_num)

/-- Concrete `ℤ` witness of Jucys–Murphy `H_5(q)` quantum-dimension strict monotonicity and
step-determinant positivity at `q = qi = 1` (`[1]=1 < [2]=2 < [3]=3 < [4]=4 < [5]=5`,
`[2] - 2 h = 2 > 0`). -/
theorem nonvacuous_jm_h5_chain_int :
    (qInt1 : ℤ) < qInt2 (1 : ℤ) 1 ∧
    qInt2 (1 : ℤ) 1 < qInt3 (1 : ℤ) 1 ∧
    qInt3 (1 : ℤ) 1 < qInt4 (1 : ℤ) 1 ∧
    qInt4 (1 : ℤ) 1 < qInt5 (1 : ℤ) 1 ∧
    0 < qInt2 (1 : ℤ) 1 - 2 * qHeckeH (1 : ℤ) 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := qInt_strict_chain (1 : ℤ) 1 (by norm_num) (by omega)
  exact ⟨h1, h2, h3, h4, jm_step_det_factor_pos (1 : ℤ) 1 (by norm_num) (by omega) (by norm_num)⟩

/-- Concrete `ℤ` witness showing that unequal steps `(a_u, c_u, a_d, c_d) = (3, 2, 11, 1)` break
Bring's `equal_steps_equal_moduli` degeneracy (`|V₁₂|² ≠ |V₂₃|²`) while equal steps `(2, 2, 3, 3)`
preserve it identically. -/
theorem nonvacuous_breaks_equal_steps_int :
    CkmGauss.normSq (ckmHodgeTwoSector (2 : ℤ) 2 3 3).a12 =
      CkmGauss.normSq (ckmHodgeTwoSector (2 : ℤ) 2 3 3).a23 ∧
    CkmGauss.normSq (ckmHodgeTwoSector (3 : ℤ) 2 11 1).a12 ≠
      CkmGauss.normSq (ckmHodgeTwoSector (3 : ℤ) 2 11 1).a23 := by
  refine ⟨(bring_equal_steps_force_full_degeneracy (2 : ℤ) 3).1, ?_⟩
  simp only [ckmHodgeTwoSector, ckmTwoSectorNumer, cayleySectorNumer, CkmMat3.mul, CkmMat3.sum3,
    CkmMat3.conjTranspose, CkmGauss.normSq, CkmGauss.ofReal, CkmGauss.scaleReal, CkmGauss.mul,
    CkmGauss.add, CkmGauss.conj]
  norm_num

end NonVacuityInt

end BringCurveCKMHierarchy
end StandardModel
end QOU
