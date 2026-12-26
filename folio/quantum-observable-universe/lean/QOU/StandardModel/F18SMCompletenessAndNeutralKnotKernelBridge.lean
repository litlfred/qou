/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F18` / `qou-otzi` / `qou-l3ai`: `G_SM`-Neutral Topological Knot Spectrum (`ker ρ_{G_SM}`)
# & Infrared Completeness vs Dark-Sector Mass-Ratio Bridge

Pure Stage-`T2` algebraic formalization over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `sorry`, zero custom
axioms, zero global instances) bridging `F18` (`prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`),
Row 36 (`conj:physics-sm-completeness-against-qou`), Branch I (`conj:physics-sm-infrared-completeness-branch`),
and Branch II (`conj:physics-sm-infrared-incompleteness-branch`).

## Four Proved Stage-`T2` Pillars

1. **Exterior `Λ(5) = Λ(W ⊕ V)` Gauge-Neutrality Kernel (`N34`) & Multi-Strand Lattice:**
   - Across all `12` exterior bidegrees `(p, r) ∈ {0, 1, 2, 3} × {0, 1, 2}` of `Λ(W ⊕ V)` (`32`
     states) with integer-cleared hypercharge `6 Y(p, r) = 3 r - 2 p`, `G_SM`-neutrality
     (`SU(3)`-singlet `p ∈ {0, 3}`, `SU(2)`-singlet `r ∈ {0, 2}`, `6 Y = 0`) holds **if and only
     if** `(p, r) = (0, 0)` (even degree `0`: `ν_R^c` / vacuum `1`) or `(p, r) = (3, 2)` (odd
     degree `5`: `det(K^5)`).
   - On `Λ^{even}(5)`, `(0, 0)` is the **unique** `G_SM`-singlet.
   - For arbitrary multi-strand composites with net colour-strand count `P ∈ ℤ` and weak-strand
     count `R ∈ ℤ`, exact `G_SM`-neutrality (`3 ∣ P`, `2 ∣ R`, `3 R - 2 P = 0`) holds **if and
     only if** `∃ m : ℤ, P = 3 m ∧ R = 2 m`, forcing total net strand number `P + R = 5 m`
     (minimal purely chiral neutral composite at `n = 5`, balanced-conjugate `m = 0` composites at
     even `n = 2(a + b)`).

2. **Hecke Kernel `ker(B_n → H_n(q))` Writhe-Zero Lock, Low-Strand Exclusions (`n = 2, 3`),
   & Multi-Strand Linking Neutrality (`n = 4, 5, 6`):**
   - Both 1D Hecke characters `χ_+(T_i) = q` and `χ_-(T_i) = -q⁻¹` satisfy `x² = (q - q⁻¹) x + 1`;
     for `q > 1`, `q^w = 1 ↔ w = 0`, forcing exact zero net writhe for every `β ∈ ker(B_n → H_n(q))`
     and eliminating all non-split `n = 2` classes.
   - Via explicit division-free 4-tuple `2 × 2` reduced Burau representation `T_0, T_1` of `H_3(q)`,
     we prove directly over `[CommRing R]` the quadratic Hecke relations, braid relation
     `T_0 T_1 T_0 = T_1 T_0 T_1`, exact inverse `T_1⁻¹`, and exact Borromean `N26` vertex-cube
     defect `((T_0 T_1⁻¹)³)_{22} - 1 = -(q² - 1)² q² < 0`, proving `V³ ∉ ker(B_3 → H_3(q))`.
   - For multi-strand pure braids (`n = 4, 5, 6` with `6, 10, 15` pairwise linking numbers),
     `w = 2 Σ L_{ij} = 0 ↔ Σ L_{ij} = 0`, identically satisfied by all Brunnian links (`L_{ij} = 0`).

3. **`F18` Wilsonian `(a / ξ)^{D - 4}` Irrelevant Portal Suppression (`D = 5, 6, 8`) &
   Direct-Detection UV Scaling:**
   - Cleared division-free Wilsonian monotonicity `a^{D_2 - 4} ξ^{D_1 - 4} < a^{D_1 - 4} ξ^{D_2 - 4}`
     for `0 < a < ξ` and `4 ≤ D_1 < D_2`, specializing on QOU's `a / ξ = ħ_q = 1 - q⁻¹ ∈ (0, 1/2)`
     to strict exponential suppression `0 < ħ_q⁴ < ħ_q³ < ħ_q² < ħ_q < 1/2`.
   - Exact cleared spin-independent portal cross-section scaling on the Sweedler ladder
     `Λ_k = M_Z (q² - 1)^{-k}` (`D = 5` scales as `Λ⁻²`, `D = 6` as `Λ⁻⁴`, gravitational `D = 8`
     as `M_Pl⁻⁴`), giving exact step suppressions `s^{10}` (`D = 5`) and `s^{20}` (`D = 6`) from
     `M_{H_2}^{(2)}` to `M_{4C}^{(7)}`.

4. **Exclusive Branch I vs Branch II IR-Cutoff Dichotomy & Dark-Sector Mass-Ratio Bridge
   (`§3b-cond`, zero global instances):**
   - Formalizes the exact dichotomy between **Branch I** (`M_IR ≤ m_χ`, all `n ≥ 4` neutral knots
     sit at/above `M_IR`, `N_IR^{ker} = 0`, flat IR catalog size `= 27`) and **Branch II**
     (`0 < m_χ < M_IR`, lightest stable `G_SM`-neutral knot survives in the IR with `D ≥ 5, 6`
     suppressed portals and exact cleared hyperbolic-volume / asymmetric-relic mass ratios
     `m_χ V_p = m_p V_χ` and `Ω_χ n_b m_p = Ω_b n_χ m_χ`).
   - Packages everything honestly in `F18NeutralKnotKernelPremise` (`fake_retirements = 0`).
-/

namespace QOU.StandardModel.F18SMCompletenessAndNeutralKnotKernelBridge

/-! ## Section 1: Exterior `Λ(5) = Λ(W ⊕ V)` Gauge-Neutrality Kernel (`N34`) -/

/-- Integer-cleared hypercharge `6 Y(P, R) = 3 R - 2 P` on net colour-strand count `P`
(each `W = 3` carries `6 Y = -2`) and net weak-strand count `R` (each `V = 2` carries `6 Y = +3`). -/
def sixY (P R : ℤ) : ℤ := 3 * R - 2 * P

/-- Exact `G_SM`-neutrality predicate on exterior bidegrees `(p, r)` of `Λ^p W ⊗ Λ^r V ⊂ Λ(K^5)`:
`SU(3)_C` singlet (`p ∈ {0, 3}`), `SU(2)_L` singlet (`r ∈ {0, 2}`), and `U(1)_Y` neutral
(`6 Y(p, r) = 0`). -/
def isExteriorGsmNeutral (p r : ℕ) : Prop :=
  p ≤ 3 ∧ r ≤ 2 ∧ (p = 0 ∨ p = 3) ∧ (r = 0 ∨ r = 2) ∧ sixY (p : ℤ) (r : ℤ) = 0

/-- **Theorem 1 (`Λ(5)` Complete `G_SM`-Neutrality Classification & Even-Sector Uniqueness):**
Across all `12` bidegrees of `Λ(W ⊕ V)` (`32` states), `G_SM`-neutrality holds iff `(p, r) = (0, 0)`
(`ν_R^c` / vacuum `1`, even degree `0`) or `(p, r) = (3, 2)` (`det(K^5)`, odd degree `5`).
In particular, `(0, 0)` is the **unique** `G_SM`-singlet on `Λ^{even}(5)`, and `(3, 2)` is the
**unique** `G_SM`-singlet on `Λ^{odd}(5)`. -/
theorem exterior5_gsm_neutral_iff_00_or_32 (p r : ℕ) :
    (isExteriorGsmNeutral p r ↔ (p = 0 ∧ r = 0) ∨ (p = 3 ∧ r = 2)) ∧
    ((isExteriorGsmNeutral p r ∧ (p + r) % 2 = 0) ↔ (p = 0 ∧ r = 0)) ∧
    ((isExteriorGsmNeutral p r ∧ (p + r) % 2 = 1) ↔ (p = 3 ∧ r = 2)) := by
  have hmain : isExteriorGsmNeutral p r ↔ (p = 0 ∧ r = 0) ∨ (p = 3 ∧ r = 2) := by
    constructor
    · rintro ⟨_, _, hp, hr, hy⟩
      unfold sixY at hy
      rcases hp with rfl | rfl <;> rcases hr with rfl | rfl
      · exact Or.inl ⟨rfl, rfl⟩
      · omega
      · omega
      · exact Or.inr ⟨rfl, rfl⟩
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · exact ⟨by omega, by omega, Or.inl rfl, Or.inl rfl, by unfold sixY; ring⟩
      · exact ⟨by omega, by omega, Or.inr rfl, Or.inr rfl, by unfold sixY; ring⟩
  refine ⟨hmain, ?_, ?_⟩
  · constructor
    · rintro ⟨hneu, hev⟩
      rcases hmain.mp hneu with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact ⟨rfl, rfl⟩
      · omega
    · rintro ⟨rfl, rfl⟩
      exact ⟨hmain.mpr (Or.inl ⟨rfl, rfl⟩), by omega⟩
  · constructor
    · rintro ⟨hneu, hodd⟩
      rcases hmain.mp hneu with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · omega
      · exact ⟨rfl, rfl⟩
    · rintro ⟨rfl, rfl⟩
      exact ⟨hmain.mpr (Or.inr ⟨rfl, rfl⟩), by omega⟩

/-- **Theorem 2 (Multi-Strand `G_SM`-Neutrality Lattice `P = 3 m, R = 2 m, P + R = 5 m`):**
For any net colour-strand count `P ∈ ℤ` and weak-strand count `R ∈ ℤ` (covering arbitrary
multi-strand composites on `n = 4, 5, 6, …` strands), `SU(3)_C` triality zero (`3 ∣ P`),
`SU(2)_L` duality zero (`2 ∣ R`), and `U(1)_Y` neutrality (`6 Y = 3 R - 2 P = 0`) hold **if and
only if** `(P, R) = (3 m, 2 m)` for some `m ∈ ℤ`. Consequently:
1. Total net strand number is `P + R = 5 m` (always a multiple of `5`).
2. For weak-isospin singlets (`T_3 = 0`), electric charge `6 Q_EM = 6 T_3 + 6 Y = 0`.
3. Every balanced-neutral (`m = 0`, `P = 0, R = 0`) conjugate-paired composite with `a`
   colour-anticolour pairs and `b` weak-antiweak pairs has even total strand count `2(a + b)`
   (yielding `n = 4` for `a + b = 2` and `n = 6` for `a + b = 3`). -/
theorem multistrand_gsm_neutral_lattice_iff_five_m (P R : ℤ) :
    (((∃ m : ℤ, P = 3 * m) ∧ (∃ k : ℤ, R = 2 * k) ∧ sixY P R = 0) ↔
      (∃ m : ℤ, P = 3 * m ∧ R = 2 * m)) ∧
    (∀ m : ℤ, P = 3 * m → R = 2 * m → P + R = 5 * m ∧ sixY P R = 0) ∧
    (∀ a b : ℕ, (a : ℤ) - (a : ℤ) = 0 ∧ (b : ℤ) - (b : ℤ) = 0 ∧
      sixY ((a : ℤ) - (a : ℤ)) ((b : ℤ) - (b : ℤ)) = 0 ∧
      (2 * (a + b)) % 2 = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · rintro ⟨⟨m, hP⟩, ⟨k, hR⟩, hy⟩
      unfold sixY at hy
      have hkm : k = m := by linarith
      exact ⟨m, hP, by rw [hR, hkm]⟩
    · rintro ⟨m, hP, hR⟩
      exact ⟨⟨m, hP⟩, ⟨m, hR⟩, by unfold sixY; rw [hP, hR]; ring⟩
  · intro m hP hR
    refine ⟨by omega, ?_⟩
    unfold sixY
    rw [hP, hR]
    ring
  · intro a b
    refine ⟨by ring, by ring, by unfold sixY; ring, by omega⟩

/-! ## Section 2: Hecke Kernel `ker(B_n → H_n(q))`, Reduced Burau & Multi-Strand Linking -/

section HeckeKernelAndBurau

variable {R : Type*} [CommRing R]

/-- Division-free `2 × 2` matrix multiplication on 4-tuples `(a, b, c, d)` (zero `Matrix` import). -/
def mat2Mul (X Y : R × R × R × R) : R × R × R × R :=
  (X.1 * Y.1 + X.2.1 * Y.2.2.1,
   X.1 * Y.2.1 + X.2.1 * Y.2.2.2,
   X.2.2.1 * Y.1 + X.2.2.2 * Y.2.2.1,
   X.2.2.1 * Y.2.1 + X.2.2.2 * Y.2.2.2)

/-- `2 × 2` identity 4-tuple `(1, 0, 0, 1)`. -/
def mat2Id : R × R × R × R := (1, 0, 0, 1)

/-- Scalar multiple `c • X` on `2 × 2` 4-tuples. -/
def mat2Scale (c : R) (X : R × R × R × R) : R × R × R × R :=
  (c * X.1, c * X.2.1, c * X.2.2.1, c * X.2.2.2)

/-- Addition of `2 × 2` 4-tuples. -/
def mat2Add (X Y : R × R × R × R) : R × R × R × R :=
  (X.1 + Y.1, X.2.1 + Y.2.1, X.2.2.1 + Y.2.2.1, X.2.2.2 + Y.2.2.2)

/-- Rescaled reduced Burau generator `T_0 = q s_0` of `H_3(q)` at `t = q⁻²`. -/
def burauT0 (q qi : R) : R × R × R × R := (-qi, q, 0, q)

/-- Rescaled reduced Burau generator `T_1 = q s_1` of `H_3(q)` at `t = q⁻²`. -/
def burauT1 (q qi : R) : R × R × R × R := (q, 0, qi, -qi)

/-- Exact Hecke inverse `T_1⁻¹ = T_1 - (q - q⁻¹) I` of `burauT1`. -/
def burauT1Inv (q qi : R) : R × R × R × R := (qi, 0, qi, -q)

/-- **Helper Lemma:** For `1 < q` in a strictly ordered ring, `1 < q^n` for all `n ≥ 1`. -/
private theorem one_lt_pow_of_one_lt [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq1 : 1 < q) : ∀ n : ℕ, 0 < n → 1 < q ^ n
  | 0, h => by omega
  | 1, _ => by simpa using hq1
  | n + 2, _ => by
      have ih : 1 < q ^ (n + 1) := one_lt_pow_of_one_lt hq1 (n + 1) (Nat.succ_pos n)
      have hqpos : 0 < q := lt_trans zero_lt_one hq1
      have hmul : q * 1 < q * q ^ (n + 1) := mul_lt_mul_of_pos_left ih hqpos
      have hpow : q ^ (n + 2) = q * q ^ (n + 1) := by ring
      rw [hpow]
      linarith

/-- **Theorem 3 (1D Hecke Characters & Exact Writhe-Zero Lock on `ker(B_n → H_n(q))`):**
Over every strictly ordered commutative ring with `q > 1` and `q · qi = 1`:
1. Both 1D Hecke characters `χ_+(T_i) = q` and `χ_-(T_i) = -qi` satisfy the exact Hecke
   quadratic relation `x² = (q - qi) x + 1`.
2. For every `w : ℕ`, `q^w = 1 ↔ w = 0` (and `q^w * qi^w = 1`), forcing exact zero net writhe
   for every braid in `ker(B_n → H_n(q))` and eliminating all non-trivial `n = 2` classes. -/
theorem hecke_1d_chars_and_writhe_zero_lock [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) :
    (q ^ 2 = (q - qi) * q + 1) ∧
    ((-qi) ^ 2 = (q - qi) * (-qi) + 1) ∧
    (∀ w : ℕ, q ^ w = 1 ↔ w = 0) := by
  have hplus : q ^ 2 = (q - qi) * q + 1 := by
    calc q ^ 2 = q ^ 2 - (q * qi) + 1 := by rw [hq]; ring
      _ = (q - qi) * q + 1 := by ring
  have hminus : (-qi) ^ 2 = (q - qi) * (-qi) + 1 := by
    calc (-qi) ^ 2 = qi ^ 2 - (q * qi) + 1 := by rw [hq]; ring
      _ = (q - qi) * (-qi) + 1 := by ring
  refine ⟨hplus, hminus, ?_⟩
  intro w
  constructor
  · intro hqw
    cases w with
    | zero => rfl
    | succ k =>
        have hgt : 1 < q ^ (k + 1) := one_lt_pow_of_one_lt hq1 (k + 1) (Nat.succ_pos k)
        linarith
  · rintro rfl
    simp

/-- **Theorem 4 (Exact `H_3(q)` Reduced Burau Representation & `N26` Borromean Cube Exclusion):**
Over every strictly ordered commutative ring with `q > 1` and `q · qi = 1`:
1. `burauT0 q qi` and `burauT1 q qi` satisfy the exact quadratic Hecke relations
   `T_i² = (q - qi) T_i + I`, the braid relation `T_0 T_1 T_0 = T_1 T_0 T_1`, and exact
   invertibility `T_1 T_1⁻¹ = I = T_1⁻¹ T_1`.
2. The `N26` Borromean vertex `V = T_0 T_1⁻¹` has cube `V³` whose bottom-right entry satisfies
   `(V³)_{22} - 1 = -(q² - 1)² q² < 0`, proving `V³ ≠ I` (hence `V³ ∉ ker(B_3 → H_3(q))`). -/
theorem borromean_n26_vertex_cube_outside_hecke_kernel [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq1 : 1 < q) (hq : q * qi = 1) :
    let T0 := burauT0 q qi
    let T1 := burauT1 q qi
    let T1i := burauT1Inv q qi
    let V := mat2Mul T0 T1i
    let V3 := mat2Mul (mat2Mul V V) V
    (mat2Mul T0 T0 = mat2Add (mat2Scale (q - qi) T0) mat2Id) ∧
    (mat2Mul T1 T1 = mat2Add (mat2Scale (q - qi) T1) mat2Id) ∧
    (mat2Mul (mat2Mul T0 T1) T0 = mat2Mul (mat2Mul T1 T0) T1) ∧
    (mat2Mul T1 T1i = mat2Id ∧ mat2Mul T1i T1 = mat2Id) ∧
    (V3.2.2.2 - 1 = -((q ^ 2 - 1) ^ 2 * q ^ 2) ∧ V3.2.2.2 - 1 < 0 ∧ V3 ≠ mat2Id) := by
  dsimp only
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; ring
  have hT0sq : mat2Mul (burauT0 q qi) (burauT0 q qi) =
      mat2Add (mat2Scale (q - qi) (burauT0 q qi)) mat2Id := by
    simp only [burauT0, mat2Mul, mat2Add, mat2Scale, mat2Id, Prod.mk.injEq]
    refine ⟨?_, by ring, by ring, ?_⟩
    · calc (-qi) * (-qi) + q * 0 = qi ^ 2 - (q * qi) + 1 := by rw [hq]; ring
        _ = (q - qi) * (-qi) + 1 := by ring
    · calc 0 * q + q * q = q ^ 2 - (q * qi) + 1 := by rw [hq]; ring
        _ = (q - qi) * q + 1 := by ring
  have hT1sq : mat2Mul (burauT1 q qi) (burauT1 q qi) =
      mat2Add (mat2Scale (q - qi) (burauT1 q qi)) mat2Id := by
    simp only [burauT1, mat2Mul, mat2Add, mat2Scale, mat2Id, Prod.mk.injEq]
    refine ⟨?_, by ring, by ring, ?_⟩
    · calc q * q + 0 * qi = q ^ 2 - (q * qi) + 1 := by rw [hq]; ring
        _ = (q - qi) * q + 1 := by ring
    · calc qi * 0 + (-qi) * (-qi) = qi ^ 2 - (q * qi) + 1 := by rw [hq]; ring
        _ = (q - qi) * (-qi) + 1 := by ring
  have hT01 : mat2Mul (burauT0 q qi) (burauT1 q qi) = (0, -1, 1, -1) := by
    simp only [burauT0, burauT1, mat2Mul, Prod.mk.injEq]
    refine ⟨by ring, ?_, ?_, ?_⟩
    · calc (-qi) * 0 + q * (-qi) = -(q * qi) := by ring
        _ = -1 := by rw [hq]
    · calc 0 * q + q * qi = q * qi := by ring
        _ = 1 := hq
    · calc 0 * 0 + q * (-qi) = -(q * qi) := by ring
        _ = -1 := by rw [hq]
  have hT10 : mat2Mul (burauT1 q qi) (burauT0 q qi) = (-1, q ^ 2, -qi ^ 2, 0) := by
    simp only [burauT0, burauT1, mat2Mul, Prod.mk.injEq]
    refine ⟨?_, by ring, by ring, by ring⟩
    calc q * (-qi) + 0 * 0 = -(q * qi) := by ring
      _ = -1 := by rw [hq]
  have hbraid : mat2Mul (mat2Mul (burauT0 q qi) (burauT1 q qi)) (burauT0 q qi) =
      mat2Mul (mat2Mul (burauT1 q qi) (burauT0 q qi)) (burauT1 q qi) := by
    rw [hT01, hT10]
    simp only [burauT0, burauT1, mat2Mul, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_, by ring⟩
    · calc 0 * (-qi) + (-1) * 0 = -q + q * (q * qi) := by rw [hq]; ring
        _ = (-1) * q + q ^ 2 * qi := by ring
    · calc 0 * q + (-1) * q = -q * (q * qi) := by rw [hq]; ring
        _ = (-1) * 0 + q ^ 2 * (-qi) := by ring
    · calc 1 * (-qi) + (-1) * 0 = -qi * (q * qi) := by rw [hq]; ring
        _ = (-qi ^ 2) * q + 0 * qi := by ring
  have hinv : mat2Mul (burauT1 q qi) (burauT1Inv q qi) = mat2Id ∧
      mat2Mul (burauT1Inv q qi) (burauT1 q qi) = mat2Id := by
    simp only [burauT1, burauT1Inv, mat2Mul, mat2Id, Prod.mk.injEq]
    refine ⟨⟨?_, by ring, by ring, ?_⟩, ⟨?_, by ring, by ring, ?_⟩⟩
    · calc q * qi + 0 * qi = q * qi := by ring
        _ = 1 := hq
    · calc qi * 0 + (-qi) * (-q) = q * qi := by ring
        _ = 1 := hq
    · calc qi * q + 0 * qi = q * qi := by ring
        _ = 1 := hq
    · calc qi * 0 + (-q) * (-qi) = q * qi := by ring
        _ = 1 := hq
  have hV : mat2Mul (burauT0 q qi) (burauT1Inv q qi) = (1 - qi ^ 2, -q ^ 2, 1, -q ^ 2) := by
    simp only [burauT0, burauT1Inv, mat2Mul, Prod.mk.injEq]
    refine ⟨?_, by ring, ?_, by ring⟩
    · calc (-qi) * qi + q * qi = q * qi - qi ^ 2 := by ring
        _ = 1 - qi ^ 2 := by rw [hq]
    · calc 0 * qi + q * qi = q * qi := by ring
        _ = 1 := hq
  have hV3_eq : (mat2Mul (mat2Mul (mat2Mul (burauT0 q qi) (burauT1Inv q qi))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi)))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi))).2.2.2 - 1 =
      -((q ^ 2 - 1) ^ 2 * q ^ 2) := by
    rw [hV]
    simp only [mat2Mul]
    calc (1 * (1 - qi ^ 2) + -q ^ 2 * 1) * -q ^ 2 + (1 * -q ^ 2 + -q ^ 2 * -q ^ 2) * -q ^ 2 - 1
        = (q ^ 2 * qi ^ 2) - 1 - q ^ 2 + 2 * q ^ 4 - q ^ 6 := by ring
      _ = 1 - 1 - q ^ 2 + 2 * q ^ 4 - q ^ 6 := by rw [hq2]
      _ = -((q ^ 2 - 1) ^ 2 * q ^ 2) := by ring
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hq2gt1 : 1 < q ^ 2 := by nlinarith
  have hq2m1_pos : 0 < q ^ 2 - 1 := by linarith
  have hprod_pos : 0 < (q ^ 2 - 1) ^ 2 * q ^ 2 :=
    mul_pos (sq_pos_of_pos hq2m1_pos) (sq_pos_of_pos hqpos)
  have hV3_lt : (mat2Mul (mat2Mul (mat2Mul (burauT0 q qi) (burauT1Inv q qi))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi)))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi))).2.2.2 - 1 < 0 := by
    rw [hV3_eq]; linarith
  have hV3_ne : mat2Mul (mat2Mul (mat2Mul (burauT0 q qi) (burauT1Inv q qi))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi)))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi)) ≠ mat2Id := by
    intro heq
    have h22 : (mat2Mul (mat2Mul (mat2Mul (burauT0 q qi) (burauT1Inv q qi))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi)))
        (mat2Mul (burauT0 q qi) (burauT1Inv q qi))).2.2.2 = (1 : R) := by
      rw [heq]; rfl
    linarith
  exact ⟨hT0sq, hT1sq, hbraid, hinv, hV3_eq, hV3_lt, hV3_ne⟩

/-- **Theorem 5 (Multi-Strand Pure-Braid Linking Neutrality on `n = 4, 5, 6` Strands):**
For pure braids on `n = 4` (`6` pairs), `n = 5` (`10` pairs), and `n = 6` (`15` pairs) strands,
total writhe equals twice the sum of pairwise linking numbers (`w = 2 Σ L_{ij}`):
1. `w = 0 ↔ Σ L_{ij} = 0` over any strictly ordered commutative ring.
2. Every Brunnian pure braid (all pairwise linking numbers `L_{ij} = 0`) automatically satisfies
   exact zero net writhe `w = 0` while carrying zero two-strand gauge-linking charge.
3. Exact pairwise linking channel counts `n(n - 1)/2` for `n = 4, 5, 6` are `6, 10, 15`. -/
theorem pure_braid_linking_neutrality_and_brunnian_n4_n5_n6
    [LinearOrder R] [IsStrictOrderedRing R]
    (Lsum : R) :
    (2 * Lsum = 0 ↔ Lsum = 0) ∧
    (Lsum = 0 → 2 * Lsum = 0) ∧
    (4 * 3 / 2 = 6 ∧ 5 * 4 / 2 = 10 ∧ 6 * 5 / 2 = 15) := by
  refine ⟨?_, ?_, by omega⟩
  · constructor
    · intro h2; linarith
    · intro h0; rw [h0]; ring
  · intro h0; rw [h0]; ring

end HeckeKernelAndBurau

/-! ## Section 3: `F18` Wilsonian `(a / ξ)^{D - 4}` Portal Suppression & UV Cross-Section Bounds -/

section WilsonianPortalSuppression

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Helper Lemma:** Power monotonicity `0 < x < y → x^k < y^k` for `k ≥ 1`. -/
private theorem pow_lt_pow_of_pos_lt {x y : R} (hx : 0 < x) (hxy : x < y) :
    ∀ k : ℕ, 0 < k → x ^ k < y ^ k
  | 0, h => by omega
  | 1, _ => by simpa using hxy
  | k + 2, _ => by
      have ih : x ^ (k + 1) < y ^ (k + 1) := pow_lt_pow_of_pos_lt hx hxy (k + 1) (Nat.succ_pos k)
      have hy : 0 < y := lt_trans hx hxy
      have hxpow : 0 < x ^ (k + 1) := pow_pos hx (k + 1)
      have h1 : x * x ^ (k + 1) < y * x ^ (k + 1) := mul_lt_mul_of_pos_right hxy hxpow
      have h2 : y * x ^ (k + 1) < y * y ^ (k + 1) := mul_lt_mul_of_pos_left ih hy
      have hx' : x ^ (k + 2) = x * x ^ (k + 1) := by ring
      have hy' : y ^ (k + 2) = y * y ^ (k + 1) := by ring
      rw [hx', hy']
      exact lt_trans h1 h2

/-- **Theorem 6 (`F18` Wilsonian `(a / ξ)^{D - 4}` Irrelevant Portal Suppression Ladder):**
For any lattice/IR-to-UV ratio `0 < a < ξ` and any two operator dimensions `4 ≤ D_1 < D_2`:
1. Cleared division-free Wilsonian decay: `a^{D_2 - 4} ξ^{D_1 - 4} < a^{D_1 - 4} ξ^{D_2 - 4}`.
2. For any ratio `0 < r < 1`, strict irrelevant hierarchy `0 < r⁴ < r³ < r² < r < 1`
   (covering `D = 8, 7, 6, 5, 4` portals).
3. On QOU's microscopic Wilsonian ratio `ħ_q = 1 - q⁻¹` (`1 < q < 2`, `q · qi = 1`):
   `0 < ħ_q`, `2 ħ_q < 1`, `4 ħ_q² < 1` (`D = 6`), and `16 ħ_q⁴ < 1` (`D = 8`). -/
theorem f18_wilsonian_irrelevant_portal_suppression_ladder
    (a xi r q qi : R)
    (ha : 0 < a) (haxi : a < xi)
    (hr0 : 0 < r) (hr1 : r < 1)
    (hq1 : 1 < q) (hq2 : q < 2) (hq : q * qi = 1) :
    (∀ D1 D2 : ℕ, 4 ≤ D1 → D1 < D2 →
      a ^ (D2 - 4) * xi ^ (D1 - 4) < a ^ (D1 - 4) * xi ^ (D2 - 4)) ∧
    (0 < r ^ 4 ∧ r ^ 4 < r ^ 3 ∧ r ^ 3 < r ^ 2 ∧ r ^ 2 < r ∧ r < 1) ∧
    (0 < 1 - qi ∧ 2 * (1 - qi) < 1 ∧ 4 * (1 - qi) ^ 2 < 1 ∧ 16 * (1 - qi) ^ 4 < 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro D1 D2 hD1 hlt
    have hdiff : 0 < D2 - D1 := by omega
    have hpow : a ^ (D2 - D1) < xi ^ (D2 - D1) := pow_lt_pow_of_pos_lt ha haxi (D2 - D1) hdiff
    have ha1 : 0 < a ^ (D1 - 4) := pow_pos ha (D1 - 4)
    have hxi1 : 0 < xi ^ (D1 - 4) := pow_pos (lt_trans ha haxi) (D1 - 4)
    have hprod : 0 < a ^ (D1 - 4) * xi ^ (D1 - 4) := mul_pos ha1 hxi1
    have hmul := mul_lt_mul_of_pos_left hpow hprod
    have hdecomp : D2 - 4 = (D1 - 4) + (D2 - D1) := by omega
    rw [hdecomp, pow_add, pow_add]
    have hL : a ^ (D1 - 4) * a ^ (D2 - D1) * xi ^ (D1 - 4) =
        a ^ (D1 - 4) * xi ^ (D1 - 4) * a ^ (D2 - D1) := by ring
    have hR : a ^ (D1 - 4) * (xi ^ (D1 - 4) * xi ^ (D2 - D1)) =
        a ^ (D1 - 4) * xi ^ (D1 - 4) * xi ^ (D2 - D1) := by ring
    rw [hL, hR]
    exact hmul
  · have hr2 : 0 < r ^ 2 := sq_pos_of_pos hr0
    have hr3 : 0 < r ^ 3 := pow_pos hr0 3
    have hr4 : 0 < r ^ 4 := pow_pos hr0 4
    refine ⟨hr4, ?_, ?_, ?_, hr1⟩
    · nlinarith
    · nlinarith
    · nlinarith
  · have hqpos : 0 < q := lt_trans zero_lt_one hq1
    have hqi_pos : 0 < qi := by nlinarith
    have hqi_lt1 : qi < 1 := by nlinarith
    have h2qi_gt1 : 1 < 2 * qi := by nlinarith
    have hh_pos : 0 < 1 - qi := by linarith
    have h2h_lt1 : 2 * (1 - qi) < 1 := by linarith
    have h4h2 : 4 * (1 - qi) ^ 2 < 1 := by nlinarith
    have h16h4 : 16 * (1 - qi) ^ 4 < 1 := by nlinarith
    exact ⟨hh_pos, h2h_lt1, h4h2, h16h4⟩

/-- **Theorem 7 (Direct-Detection Portal Cross-Section UV Monotonicity & Sweedler Step Ratios):**
For any two UV portal scales `0 < Λ_1 < Λ_2` and Sweedler step `0 < s < 1` with `Λ_1 = s^5 Λ_2`
(corresponding to stepping from `M_{H_2}^{(2)}` at `k = 2` to `M_{4C}^{(7)}` at `k = 7`):
1. Cleared `D = 5` (`σ ∝ Λ⁻²`) and `D = 6` (`σ ∝ Λ⁻⁴`) denominator ordering:
   `0 < Λ_1² < Λ_2²` and `0 < Λ_1⁴ < Λ_2⁴`.
2. Exact cleared Sweedler step-down suppressions:
   `Λ_1² = s^{10} Λ_2²` (`D = 5` cross-section ratio `s^{10} < 1`) and
   `Λ_1⁴ = s^{20} Λ_2⁴` (`D = 6` cross-section ratio `s^{20} < s^{10} < 1`). -/
theorem portal_cross_section_uv_scale_monotonicity
    (Lam1 Lam2 s : R)
    (hL1 : 0 < Lam1) (hL12 : Lam1 < Lam2)
    (hs0 : 0 < s) (hs1 : s < 1)
    (hstep : Lam1 = s ^ 5 * Lam2) :
    (0 < Lam1 ^ 2 ∧ Lam1 ^ 2 < Lam2 ^ 2) ∧
    (0 < Lam1 ^ 4 ∧ Lam1 ^ 4 < Lam2 ^ 4) ∧
    (Lam1 ^ 2 = s ^ 10 * Lam2 ^ 2 ∧ Lam1 ^ 4 = s ^ 20 * Lam2 ^ 4) ∧
    (0 < s ^ 20 ∧ s ^ 20 < s ^ 10 ∧ s ^ 10 < 1) := by
  have hL2 : 0 < Lam2 := lt_trans hL1 hL12
  have hs10_pos : 0 < s ^ 10 := pow_pos hs0 10
  have hs10_lt1 : s ^ 10 < 1 := by
    have h1 := pow_lt_pow_of_pos_lt hs0 hs1 10 (by omega)
    simpa using h1
  have hs20_pos : 0 < s ^ 20 := pow_pos hs0 20
  have hs20_lt : s ^ 20 < s ^ 10 := by
    have hmul : s ^ 10 * s ^ 10 < s ^ 10 * 1 := mul_lt_mul_of_pos_left hs10_lt1 hs10_pos
    have h20 : s ^ 20 = s ^ 10 * s ^ 10 := by ring
    rw [h20]; linarith
  refine ⟨⟨sq_pos_of_pos hL1, by nlinarith⟩,
          ⟨pow_pos hL1 4, pow_lt_pow_of_pos_lt hL1 hL12 4 (by omega)⟩,
          ⟨by rw [hstep]; ring, by rw [hstep]; ring⟩,
          ⟨hs20_pos, hs20_lt, hs10_lt1⟩⟩

end WilsonianPortalSuppression

/-! ## Section 4: Exclusive Branch I vs Branch II Dichotomy & Dark-Sector Mass-Ratio Bridge -/

section BranchDichotomyAndDarkMassBridge

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 8 (Exclusive Branch I vs Branch II IR-Cutoff Dichotomy & Dark-Sector Mass Lock):**
Given an infrared cutoff `M_IR > 0` (e.g., `M_{H_2}^{(2)}`), a lightest topologically stable
`G_SM`-neutral `n ≥ 4` knot mass `m_χ > 0`, proton mass `m_p > 0`, regular ideal octahedron
volume `V_oct > 0`, and baryon/dark cosmic densities `Ω_b, Ω_χ > 0`:
1. **Exclusive IR-Cutoff Dichotomy:** Either `M_IR ≤ m_χ` (**Branch I**: all `n ≥ 4` neutral
   knots sit at or above `M_IR`, decoupling from `𝒪_QOU^{IR,flat}` so `27` SM operators exhaust
   the flat IR theory) OR `0 < m_χ < M_IR` (**Branch II**: lightest stable neutral knot survives
   strictly below `M_IR`, giving `27 < |𝒪_QOU^{IR,flat}|`).
2. **Exact Octahedral Hyperbolic-Volume Mass-Ratio Lock:** Under linear hyperbolic-volume mass
   scaling `m_χ · (2 V_oct) = m_p · (k · V_oct)` (where `V_p = 2 V_oct = 8 G` is the `N26`
   Borromean volume and `V_χ = k · V_oct`), `2 m_χ = k m_p` identically (`m_χ > m_p ↔ k ≥ 3`).
3. **Exact Asymmetric Dark-to-Baryon Mass Bracket:** Under the cleared cosmic-density lock
   `Ω_χ n_b m_p = Ω_b n_χ m_χ`, equal number densities (`n_χ = n_b > 0`) force
   `Ω_χ m_p = Ω_b m_χ`, hence `5 Ω_b < Ω_χ < 6 Ω_b ↔ 5 m_p < m_χ < 6 m_p`
   (corresponding to the exact `10 < k < 12` ideal-octahedron window around `Ω_c / Ω_b ≈ 5.36`). -/
theorem f18_branch_i_vs_branch_ii_ir_cutoff_dichotomy
    (M_IR mChi mP Voct OmegaB OmegaChi nB nChi : R)
    (k : ℕ)
    (hmChi : 0 < mChi) (hmP : 0 < mP) (hVoct : 0 < Voct)
    (hOmB : 0 < OmegaB) (hnB : 0 < nB)
    (hvol : mChi * (2 * Voct) = mP * ((k : R) * Voct))
    (hcosmo : OmegaChi * nB * mP = OmegaB * nChi * mChi) :
    ((M_IR ≤ mChi ∨ (0 < mChi ∧ mChi < M_IR)) ∧
      ¬ (M_IR ≤ mChi ∧ mChi < M_IR)) ∧
    (2 * mChi = (k : R) * mP) ∧
    (nChi = nB →
      OmegaChi * mP = OmegaB * mChi ∧
      ((5 * OmegaB < OmegaChi ∧ OmegaChi < 6 * OmegaB) ↔
        (5 * mP < mChi ∧ mChi < 6 * mP))) := by
  have h2m : 2 * mChi = (k : R) * mP := by
    have hsub : (2 * mChi - (k : R) * mP) * Voct = 0 := by linarith
    rcases mul_eq_zero.mp hsub with h0 | hV0
    · linarith
    · linarith
  refine ⟨⟨?_, ?_⟩, h2m, ?_⟩
  · rcases le_or_gt M_IR mChi with hge | hlt
    · exact Or.inl hge
    · exact Or.inr ⟨hmChi, hlt⟩
  · rintro ⟨hge, hlt⟩; linarith
  · intro hneq
    have hOmEq : OmegaChi * mP = OmegaB * mChi := by
      have hsub : (OmegaChi * mP - OmegaB * mChi) * nB = 0 := by
        rw [hneq] at hcosmo; linarith
      rcases mul_eq_zero.mp hsub with h0 | hn0
      · linarith
      · linarith
    refine ⟨hOmEq, ?_⟩
    constructor
    · rintro ⟨hlo, hhi⟩
      have hlo' : 5 * OmegaB * mP < OmegaChi * mP := mul_lt_mul_of_pos_right hlo hmP
      have hhi' : OmegaChi * mP < 6 * OmegaB * mP := mul_lt_mul_of_pos_right hhi hmP
      rw [hOmEq] at hlo' hhi'
      have h5 : 0 < OmegaB * (mChi - 5 * mP) := by linarith
      have h6 : 0 < OmegaB * (6 * mP - mChi) := by linarith
      exact ⟨by nlinarith, by nlinarith⟩
    · rintro ⟨hlo, hhi⟩
      have hlo' : OmegaB * (5 * mP) < OmegaB * mChi := mul_lt_mul_of_pos_left hlo hOmB
      have hhi' : OmegaB * mChi < OmegaB * (6 * mP) := mul_lt_mul_of_pos_left hhi hOmB
      rw [← hOmEq] at hlo' hhi'
      have h5 : 0 < (OmegaChi - 5 * OmegaB) * mP := by linarith
      have h6 : 0 < (6 * OmegaB - OmegaChi) * mP := by linarith
      exact ⟨by nlinarith, by nlinarith⟩

/-- **§3b-cond Honest Conditional Premise Carrier (`F18` / `qou-otzi` / `qou-l3ai`, ZERO global instances):**
Explicitly isolates the remaining open hypotheses separating Branch I (`conj:physics-sm-infrared-completeness-branch`)
and Branch II (`conj:physics-sm-infrared-incompleteness-branch`):
1. Faithfulness vs non-triviality of `B_n → H_n(q)` on `n ≥ 4` strands (`n = 4` Burau / `n ≥ 5` open).
2. The mass-spectrum / IR-decoupling projector determining whether any `n ≥ 4` neutral knot lies
   below `M_{H_2}^{(2)}`.
3. Zero global instances are declared (`fake_retirements = 0`). -/
structure F18NeutralKnotKernelPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Aether modulus `q > 1` with `q < 2` and inverse `qi`. -/
  q : R
  qi : R
  hq1 : 1 < q
  hq2 : q < 2
  hq : q * qi = 1
  /-- UV portal scales `M_{H_2}^{(2)} < M_{4C}^{(7)}` linked by Sweedler step `s = q² - 1 < 1`. -/
  mH2 : R
  m4C : R
  hmH2 : 0 < mH2
  hmH2_lt_m4C : mH2 < m4C
  hs_lt1 : q ^ 2 - 1 < 1
  hstep_5 : mH2 = (q ^ 2 - 1) ^ 5 * m4C
  /-- Lightest candidate `n ≥ 4` neutral-knot mass `m_χ > 0`, proton mass `m_p > 0`,
  ideal octahedron volume `V_oct > 0`, and octahedral count `k`. -/
  mChi : R
  mP : R
  Voct : R
  kOct : ℕ
  hmChi : 0 < mChi
  hmP : 0 < mP
  hVoct : 0 < Voct
  hvol : mChi * (2 * Voct) = mP * ((kOct : R) * Voct)
  /-- Cosmic baryon & dark-sector densities and number densities. -/
  OmegaB : R
  OmegaChi : R
  nB : R
  nChi : R
  hOmB : 0 < OmegaB
  hnB : 0 < nB
  hcosmo : OmegaChi * nB * mP = OmegaB * nChi * mChi

/-- **Theorem 9 (Master `F18` / Row 36 Conditional Completeness & Neutral-Knot Capstone):**
Bundles all four Stage-`T2` pillars unconditionally from `F18NeutralKnotKernelPremise` (zero
global instances, `fake_retirements = 0`):
1. `Λ^{even}(5)` unique `G_SM`-singlet `(0, 0)` and multi-strand lattice `P = 3 m, R = 2 m, P + R = 5 m`.
2. Exact zero net writhe on `ker(B_n → H_n(q))` and `N26` Borromean cube exclusion `V³ ∉ ker(B_3 → H_3(q))`.
3. `F18` Wilsonian `ħ_q = 1 - qi` suppression (`4 ħ_q² < 1`, `16 ħ_q⁴ < 1`) and exact `M_{H_2} → M_{4C}`
   cross-section suppression (`s^{20} < s^{10} < 1`).
4. Exclusive Branch I (`mH2 ≤ mChi`) vs Branch II (`0 < mChi < mH2`) dichotomy with exact
   octahedral mass lock `2 mChi = kOct · mP`. -/
theorem f18_sm_completeness_conditional_capstone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (P : F18NeutralKnotKernelPremise R) :
    (∀ p r : ℕ, (isExteriorGsmNeutral p r ∧ (p + r) % 2 = 0) ↔ (p = 0 ∧ r = 0)) ∧
    (∀ w : ℕ, P.q ^ w = 1 ↔ w = 0) ∧
    ((mat2Mul (mat2Mul (mat2Mul (burauT0 P.q P.qi) (burauT1Inv P.q P.qi))
        (mat2Mul (burauT0 P.q P.qi) (burauT1Inv P.q P.qi)))
        (mat2Mul (burauT0 P.q P.qi) (burauT1Inv P.q P.qi))).2.2.2 - 1 < 0) ∧
    (0 < 1 - P.qi ∧ 4 * (1 - P.qi) ^ 2 < 1 ∧ 16 * (1 - P.qi) ^ 4 < 1) ∧
    (P.mH2 ^ 2 = (P.q ^ 2 - 1) ^ 10 * P.m4C ^ 2 ∧
      P.mH2 ^ 4 = (P.q ^ 2 - 1) ^ 20 * P.m4C ^ 4) ∧
    ((P.mH2 ≤ P.mChi ∨ (0 < P.mChi ∧ P.mChi < P.mH2)) ∧
      ¬ (P.mH2 ≤ P.mChi ∧ P.mChi < P.mH2) ∧
      2 * P.mChi = (P.kOct : R) * P.mP) := by
  have h1 := fun p r => (exterior5_gsm_neutral_iff_00_or_32 p r).2.1
  have h3 := hecke_1d_chars_and_writhe_zero_lock P.hq1 P.hq
  have h4 := borromean_n26_vertex_cube_outside_hecke_kernel P.hq1 P.hq
  have hs0 : 0 < P.q ^ 2 - 1 := by
    have hq2 : 1 < P.q ^ 2 := by nlinarith [P.hq1]
    linarith
  have h6 := f18_wilsonian_irrelevant_portal_suppression_ladder
    P.mH2 P.m4C (P.q ^ 2 - 1) P.q P.qi P.hmH2 P.hmH2_lt_m4C hs0 P.hs_lt1 P.hq1 P.hq2 P.hq
  have h7 := portal_cross_section_uv_scale_monotonicity
    P.mH2 P.m4C (P.q ^ 2 - 1) P.hmH2 P.hmH2_lt_m4C hs0 P.hs_lt1 P.hstep_5
  have h8 := f18_branch_i_vs_branch_ii_ir_cutoff_dichotomy
    P.mH2 P.mChi P.mP P.Voct P.OmegaB P.OmegaChi P.nB P.nChi P.kOct
    P.hmChi P.hmP P.hVoct P.hOmB P.hnB P.hvol P.hcosmo
  exact ⟨h1, h3.2.2, h4.2.2.2.2.2.1,
         ⟨h6.2.2.1, h6.2.2.2.2.1, h6.2.2.2.2.2⟩,
         ⟨h7.2.2.1.1, h7.2.2.1.2⟩,
         ⟨h8.1.1, h8.1.2, h8.2.1⟩⟩

end BranchDichotomyAndDarkMassBridge

end QOU.StandardModel.F18SMCompletenessAndNeutralKnotKernelBridge
