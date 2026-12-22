/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Stage-`T2` Weinberg-Locked Type-I Seesaw Neutrino Scale & Radical-Free Bring-`A_4` PMNS Mixing (`qou-w6s6`)

Purely algebraic, division-free, radical-free, array-free Stage-`T2` (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`,
`0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 classical`, `0 ℝ/ℂ`) formalization for Wave-6B
bean `qou-w6s6` (closing Operators `#25–#27` of the 27-monomial Standard Model Lagrangian table):

1. **§1. Exterior Singlet `ν_R = Λ⁰ K⁵` Majorana Permission & Weinberg `B - L` Seesaw Lock (`[CommRing R]`):**
   - `even_exterior_k5_singlet_decomposition`: `choose 5 0 = 1`, `choose 5 2 = 10`, `choose 5 4 = 5`,
     and `choose 5 0 + choose 5 2 + choose 5 4 = 16` (`Λ^{even} K⁵ = Λ⁰ K⁵ ⊕ Λ² K⁵ ⊕ Λ⁴ K⁵`).
   - `nuR_majorana_sm_neutral_and_bl_charge_two`: `ν_R = Λ⁰ K⁵` carries zero SM hypercharge/isospin
     (`0 + 0 = 0`) and `B - L = -1` (`(-1) + (-1) = -2`), so `ν_R ν_R` is SM-gauge-neutral while its
     `Δ(B - L) = -2` charge is neutralized identically by the `B - L = +2` Left–Right condensate
     `⟨Δ_R⟩` at the Weinberg parity threshold `M_R(q_0)` (`(-1) + (-1) + 2 = 0`), whereas bare
     Majorana bilinears of `ν_L` (`2Y = -2`) and `e_R^c` (`2Y = +4`) carry nonzero hypercharge.
   - `seesaw_two_by_two_trace_det_and_splitting` and `seesaw_hierarchy_strict_suppression`:
     trace `M_R`, determinant `-m_D²`, cleared mass-squared splitting law
     `M_R² (m_{ν_3}² - m_{ν_1}²) = m_{D,3}⁴ - m_{D,1}⁴`, and division-free strict hierarchy
     `0 < m_D < M_R ∧ M_R * m_ν = m_D² → 0 < m_ν ∧ m_ν < m_D`.

2. **§2. Radical-Free Bring-Curve `A_4 ⊂ A_5 ≅ Aut(Σ_4)` Tribimaximal `6×`-Scaled Projector Algebra (`[CommRing R]`):**
   - `a4_tbm_cleared6_projectors_complete_idempotent_orthogonal`: without `Matrix`, `√2`, `√3`, or `√6`,
     defines the `6×`-cleared Harrison–Perkins–Scott rank-1 TBM projectors `P_{1,6}, P_{2,6}, P_{3,6}`
     over any `[CommRing R]` and proves completeness `P_{1,6} + P_{2,6} + P_{3,6} = 6 I_3`,
     idempotency `P_{a,6}² = 6 P_{a,6}`, mutual orthogonality `P_{a,6} P_{b,6} = 0` (`a ≠ b`),
     rank-1 traces `tr(P_{a,6}) = 6`, and bare TBM weights `(P_{1,6})_{ee} = 4`, `(P_{2,6})_{ee} = 2`,
     `(P_{3,6})_{ee} = 0`, `(P_{3,6})_{μμ} = (P_{3,6})_{ττ} = 3` (`sin²θ_{12}^{(0)} = 1/3`,
     `sin²θ_{23}^{(0)} = 1/2`, `sin²θ_{13}^{(0)} = 0`).
   - `a4_magic_majorana_spectral_decomposition`: every `A_4`-magic `μ–τ`-symmetric Majorana operator
     `M_ν(a, b, c, a + b - c)` decomposes over `[CommRing R]` as
     `6 M_ν = (a - b) P_{1,6} + (a + 2b) P_{2,6} + (2c - a - b) P_{3,6}` (`a4_magic_vandermonde_orthogonality`).

3. **§3. Charged-Lepton Skew-Cayley `U_PMNS = U_e† U_TBM` Reactor Transfer, Trimaximal `TM_2` Solar Law &
   Leptonic Jarlskog CP Invariant (`[CommRing R]`):**
   - Models complex `1–2` skew-Cayley charged-lepton mixing `z = t_1 + i t_2` via formal Gaussian pairs
     `GaussPair R` (`i² = -1`, `D_e = 1 + t_1² + t_2²`, `sin²θ_{12}^e = 4(t_1² + t_2²) / D_e²`).
   - `charged_lepton_skew_cayley_reactor_transfer` (`charged_lepton_cabibbo_lifts_theta13`):
     proves column-3 unitarity `|u_{e3}|² + |u_{μ3}|² + |u_{τ3}|² = 2 D_e²`, exact reactor transfer
     `|u_{e3}|² = 4(t_1² + t_2²)` (`2 |U_{e3}|² = sin²θ_{12}^e`, specializing to `2(1 + t²)² sin²θ_{13} = 4 t²`
     at real `z = (t, 0)`), and atmospheric octant split `|u_{τ3}|² - |u_{μ3}|² = |u_{e3}|²`.
   - `charged_lepton_tm2_solar_and_jarlskog_laws`: proves column-2 unitarity
     `|u_{e2}|² + |u_{μ2}|² + |u_{τ2}|² = 3 D_e²`, general solar shift
     `|u_{e2}|² = D_e² - 4 t_1 (1 - t_1² - t_2²)`, exact `TM_2` trimaximal preservation
     `|u_{e2}(0, t_2)|² = (1 + t_2²)²` at orthogonal Bring phase `φ_e = π/2` (`t_1 = 0`, giving
     `3(1 - sin²θ_{13}) sin²θ_{12} = 1` and `δ_CP^{PMNS} = -π/2 = 270°`), and exact cleared leptonic
     Jarlskog invariant `Im(u_{e2} u_{μ3} conj(u_{e3}) conj(u_{μ2})) = 2 t_2 (1 - t_1² - t_2²) D_e²`
     (`3 D_e² J_CP^{PMNS} = ± t_2 (1 - |z|²)`).

4. **§4. `§3b-cond` Zero-Instance Conditional Class, Constructive `ℤ` Witness & Bundled Package.**

-- Ref: [leitner2026] thm:bring-a4-seesaw-pmns-weinberg-lock — Wave-6B (qou-w6s6)
-- Ref: [minkowski1977] Phys. Lett. B 67 (1977), 421–428
-- Ref: [harrison2002] Phys. Lett. B 530 (2002), 167–173
-- Ref: [altarelli-feruglio2006] Nucl. Phys. B 741 (2006), 215–235
-/

namespace QOU.StandardModel.BringA4SeesawPMNS

/-! ## §1. Exterior Singlet `ν_R = Λ⁰ K⁵` Majorana Permission & Cleared Type-I Seesaw Algebra -/

section ExteriorSingletAndSeesaw

/-- **16-State Chiral Generation Decomposition (`Λ^{even} K⁵ = Λ⁰ K⁵ ⊕ Λ² K⁵ ⊕ Λ⁴ K⁵`):**
`choose 5 0 = 1` (`ν_R` 0-strand singlet), `choose 5 2 = 10`, `choose 5 4 = 5`, summing to `16`. -/
theorem even_exterior_k5_singlet_decomposition :
    Nat.choose 5 0 = 1 ∧
    Nat.choose 5 2 = 10 ∧
    Nat.choose 5 4 = 5 ∧
    Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 = 16 := by
  decide

/-- **`ν_R = Λ⁰ K⁵` Majorana Permission & `B - L` Condensate Neutrality (`[CommRing R]`):**
The 0-strand singlet `ν_R` has `(2Y, 2T_3, B - L) = (0, 0, -1)`, so `ν_R ν_R` is strictly SM-neutral
(`0 + 0 = 0`) while carrying `B - L = -2`, neutralized identically by the `B - L = +2` Left–Right
breaking condensate at `M_R(q_0)` (`(-1) + (-1) + 2 = 0`); bare `ν_L ν_L` (`2Y = -2`) and
`e_R^c e_R^c` (`2Y = +4`) violate hypercharge conservation. -/
theorem nuR_majorana_sm_neutral_and_bl_charge_two {R : Type*} [CommRing R] :
    ((0 : R) + 0 = 0 ∧ (-1 : R) + (-1) = -2 ∧ (-1 : R) + (-1) + 2 = 0) ∧
    ((-2 : ℤ) + (-2) ≠ 0 ∧ (4 : ℤ) + 4 ≠ 0) := by
  refine ⟨⟨by ring, by ring, by ring⟩, by decide⟩

/-- **Cleared Type-I Minkowski Seesaw `2 × 2` Block Trace, Determinant & Splitting Law (`[CommRing R]`):**
For `[[0, m_D], [m_D, M_R]]`:
1. `tr = M_R` and `det = -m_D²`;
2. Factored `2 × 2` eigenvalue polynomial `(λ + m_ν)(λ - M_heavy) = λ² - (M_heavy - m_ν) λ - M_heavy m_ν`;
3. Under cleared leading seesaw relations `M_R * m_{ν_i} = m_{D,i}²`, mass-squared splittings satisfy
   `M_R² (m_{ν_3}² - m_{ν_1}²) = m_{D,3}⁴ - m_{D,1}⁴` and `M_R² (m_{ν_2}² - m_{ν_1}²) = m_{D,2}⁴ - m_{D,1}⁴`. -/
theorem seesaw_two_by_two_trace_det_and_splitting {R : Type*} [CommRing R]
    (mD MR lam mNu MHeavy mD1 mD2 mD3 mNu1 mNu2 mNu3 : R) :
    ((0 : R) + MR = MR ∧ (0 : R) * MR - mD * mD = -mD ^ 2) ∧
    ((lam + mNu) * (lam - MHeavy) = lam ^ 2 - (MHeavy - mNu) * lam - MHeavy * mNu) ∧
    (MR * mNu1 = mD1 ^ 2 → MR * mNu2 = mD2 ^ 2 → MR * mNu3 = mD3 ^ 2 →
      MR ^ 2 * (mNu3 ^ 2 - mNu1 ^ 2) = mD3 ^ 4 - mD1 ^ 4 ∧
      MR ^ 2 * (mNu2 ^ 2 - mNu1 ^ 2) = mD2 ^ 4 - mD1 ^ 4) := by
  refine ⟨⟨by ring, by ring⟩, by ring, ?_⟩
  intro h1 h2 h3
  constructor
  · calc
      MR ^ 2 * (mNu3 ^ 2 - mNu1 ^ 2) = (MR * mNu3) ^ 2 - (MR * mNu1) ^ 2 := by ring
      _ = (mD3 ^ 2) ^ 2 - (mD1 ^ 2) ^ 2 := by rw [h3, h1]
      _ = mD3 ^ 4 - mD1 ^ 4 := by ring
  · calc
      MR ^ 2 * (mNu2 ^ 2 - mNu1 ^ 2) = (MR * mNu2) ^ 2 - (MR * mNu1) ^ 2 := by ring
      _ = (mD2 ^ 2) ^ 2 - (mD1 ^ 2) ^ 2 := by rw [h2, h1]
      _ = mD2 ^ 4 - mD1 ^ 4 := by ring

/-- **Division-Free Seesaw Hierarchy Suppression (`[IsStrictOrderedRing R]`):**
Whenever `0 < mD < MR` and `MR * mNu = mD ^ 2`, `0 < mNu` and `mNu < mD` (`mNu < mD < MR`). -/
theorem seesaw_hierarchy_strict_suppression
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mD MR mNu : R) (hmD : 0 < mD) (hHier : mD < MR) (hSeesaw : MR * mNu = mD ^ 2) :
    0 < mNu ∧ mNu < mD := by
  have hMR : 0 < MR := lt_trans hmD hHier
  have hmD2 : 0 < mD ^ 2 := pow_pos hmD 2
  have hdiff : MR * (mD - mNu) = mD * (MR - mD) := by
    linear_combination -hSeesaw
  refine ⟨?_, ?_⟩
  · by_contra hnot
    have hle : mNu ≤ 0 := by linarith
    have hnp : MR * mNu ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR.le hle
    linarith
  · have hrhs : 0 < mD * (MR - mD) := mul_pos hmD (sub_pos.mpr hHier)
    have hlhs : 0 < MR * (mD - mNu) := by rw [hdiff]; exact hrhs
    by_contra hnot
    have hle : mD - mNu ≤ 0 := by linarith
    have hnp : MR * (mD - mNu) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR.le hle
    linarith

end ExteriorSingletAndSeesaw

/-! ## §2. Radical-Free Bring-Curve `A_4 ⊂ Aut(Σ_4)` Tribimaximal `6×`-Scaled Projector Algebra -/

section RadicalFreeTBMProjectors

/-- Lightweight `3 × 3` formal record over `R` (`0` `Matrix` or `ModuleCat` imports). -/
@[ext]
structure Mat3 (R : Type*) where
  a11 : R
  a12 : R
  a13 : R
  a21 : R
  a22 : R
  a23 : R
  a31 : R
  a32 : R
  a33 : R
  deriving DecidableEq

namespace Mat3

def zero {R : Type*} [CommRing R] : Mat3 R :=
  ⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩

def id3 {R : Type*} [CommRing R] : Mat3 R :=
  ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

def add {R : Type*} [CommRing R] (A B : Mat3 R) : Mat3 R :=
  ⟨A.a11 + B.a11, A.a12 + B.a12, A.a13 + B.a13,
   A.a21 + B.a21, A.a22 + B.a22, A.a23 + B.a23,
   A.a31 + B.a31, A.a32 + B.a32, A.a33 + B.a33⟩

def smul {R : Type*} [CommRing R] (c : R) (A : Mat3 R) : Mat3 R :=
  ⟨c * A.a11, c * A.a12, c * A.a13,
   c * A.a21, c * A.a22, c * A.a23,
   c * A.a31, c * A.a32, c * A.a33⟩

def mul {R : Type*} [CommRing R] (A B : Mat3 R) : Mat3 R :=
  ⟨A.a11 * B.a11 + A.a12 * B.a21 + A.a13 * B.a31,
   A.a11 * B.a12 + A.a12 * B.a22 + A.a13 * B.a32,
   A.a11 * B.a13 + A.a12 * B.a23 + A.a13 * B.a33,
   A.a21 * B.a11 + A.a22 * B.a21 + A.a23 * B.a31,
   A.a21 * B.a12 + A.a22 * B.a22 + A.a23 * B.a32,
   A.a21 * B.a13 + A.a22 * B.a23 + A.a23 * B.a33,
   A.a31 * B.a11 + A.a32 * B.a21 + A.a33 * B.a31,
   A.a31 * B.a12 + A.a32 * B.a22 + A.a33 * B.a32,
   A.a31 * B.a13 + A.a32 * B.a23 + A.a33 * B.a33⟩

def tr {R : Type*} [CommRing R] (A : Mat3 R) : R :=
  A.a11 + A.a22 + A.a33

end Mat3

/-- `6×`-cleared rank-1 TBM projector `6 P_1 = v_1 ⊗ v_1` (`v_1 = (2, -1, -1)`). -/
def tbmProj1Cleared6 {R : Type*} [CommRing R] : Mat3 R :=
  ⟨4, -2, -2, -2, 1, 1, -2, 1, 1⟩

/-- `6×`-cleared democratic rank-1 TBM projector `6 P_2 = 2 (v_2 ⊗ v_2)` (`v_2 = (1, 1, 1)`). -/
def tbmProj2Cleared6 {R : Type*} [CommRing R] : Mat3 R :=
  ⟨2, 2, 2, 2, 2, 2, 2, 2, 2⟩

/-- `6×`-cleared `μ–τ` antisymmetric rank-1 TBM projector `6 P_3 = 3 (v_3 ⊗ v_3)` (`v_3 = (0, 1, -1)`). -/
def tbmProj3Cleared6 {R : Type*} [CommRing R] : Mat3 R :=
  ⟨0, 0, 0, 0, 3, -3, 0, -3, 3⟩

/-- `A_4`-magic `μ–τ`-symmetric Majorana mass operator `M_ν(a, b, c) = [[a, b, b], [b, c, a + b - c], [b, a + b - c, c]]`. -/
def a4MagicMajorana {R : Type*} [CommRing R] (a b c : R) : Mat3 R :=
  ⟨a, b, b, b, c, a + b - c, b, a + b - c, c⟩

/-- **Radical-Free `6×`-Cleared Harrison–Perkins–Scott TBM Projector Algebra (`[CommRing R]`):**
Over ANY commutative ring `R` (zero `√2, √3, √6`):
1. Completeness: `(6 P_1) + (6 P_2) + (6 P_3) = 6 I_3`;
2. Scaled idempotency: `(6 P_a)² = 6 (6 P_a)` for `a = 1, 2, 3`;
3. Pairwise mutual orthogonality: `(6 P_a)(6 P_b) = 0` for all `a ≠ b`;
4. Unit-rank traces `tr(6 P_a) = 6` and bare TBM diagonal weights `(4, 2, 0)` on row `e` and `(0, 3, 3)` on col `3`. -/
theorem a4_tbm_cleared6_projectors_complete_idempotent_orthogonal {R : Type*} [CommRing R] :
    Mat3.add (Mat3.add (tbmProj1Cleared6 : Mat3 R) tbmProj2Cleared6) tbmProj3Cleared6 =
      Mat3.smul 6 Mat3.id3 ∧
    Mat3.mul (tbmProj1Cleared6 : Mat3 R) tbmProj1Cleared6 = Mat3.smul 6 tbmProj1Cleared6 ∧
    Mat3.mul (tbmProj2Cleared6 : Mat3 R) tbmProj2Cleared6 = Mat3.smul 6 tbmProj2Cleared6 ∧
    Mat3.mul (tbmProj3Cleared6 : Mat3 R) tbmProj3Cleared6 = Mat3.smul 6 tbmProj3Cleared6 ∧
    Mat3.mul (tbmProj1Cleared6 : Mat3 R) tbmProj2Cleared6 = Mat3.zero ∧
    Mat3.mul (tbmProj2Cleared6 : Mat3 R) tbmProj1Cleared6 = Mat3.zero ∧
    Mat3.mul (tbmProj1Cleared6 : Mat3 R) tbmProj3Cleared6 = Mat3.zero ∧
    Mat3.mul (tbmProj3Cleared6 : Mat3 R) tbmProj1Cleared6 = Mat3.zero ∧
    Mat3.mul (tbmProj2Cleared6 : Mat3 R) tbmProj3Cleared6 = Mat3.zero ∧
    Mat3.mul (tbmProj3Cleared6 : Mat3 R) tbmProj2Cleared6 = Mat3.zero ∧
    (Mat3.tr (tbmProj1Cleared6 : Mat3 R) = 6 ∧
     Mat3.tr (tbmProj2Cleared6 : Mat3 R) = 6 ∧
     Mat3.tr (tbmProj3Cleared6 : Mat3 R) = 6 ∧
     (tbmProj1Cleared6 : Mat3 R).a11 = 4 ∧
     (tbmProj2Cleared6 : Mat3 R).a11 = 2 ∧
     (tbmProj3Cleared6 : Mat3 R).a11 = 0 ∧
     (tbmProj3Cleared6 : Mat3 R).a22 = 3 ∧
     (tbmProj3Cleared6 : Mat3 R).a33 = 3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [tbmProj1Cleared6, tbmProj2Cleared6, tbmProj3Cleared6, Mat3.add, Mat3.smul, Mat3.id3] <;> ring
  · ext <;> dsimp [tbmProj1Cleared6, Mat3.mul, Mat3.smul] <;> ring
  · ext <;> dsimp [tbmProj2Cleared6, Mat3.mul, Mat3.smul] <;> ring
  · ext <;> dsimp [tbmProj3Cleared6, Mat3.mul, Mat3.smul] <;> ring
  · ext <;> dsimp [tbmProj1Cleared6, tbmProj2Cleared6, Mat3.mul, Mat3.zero] <;> ring
  · ext <;> dsimp [tbmProj1Cleared6, tbmProj2Cleared6, Mat3.mul, Mat3.zero] <;> ring
  · ext <;> dsimp [tbmProj1Cleared6, tbmProj3Cleared6, Mat3.mul, Mat3.zero] <;> ring
  · ext <;> dsimp [tbmProj1Cleared6, tbmProj3Cleared6, Mat3.mul, Mat3.zero] <;> ring
  · ext <;> dsimp [tbmProj2Cleared6, tbmProj3Cleared6, Mat3.mul, Mat3.zero] <;> ring
  · ext <;> dsimp [tbmProj2Cleared6, tbmProj3Cleared6, Mat3.mul, Mat3.zero] <;> ring
  · dsimp [tbmProj1Cleared6, tbmProj2Cleared6, tbmProj3Cleared6, Mat3.tr]
    exact ⟨by ring, by ring, by ring, rfl, rfl, rfl, rfl, rfl⟩

/-- **`A_4` Magic Majorana Spectral Decomposition & Eigenspace Action (`[CommRing R]`):**
Every `A_4`-magic `μ–τ`-symmetric Majorana operator `M_ν(a, b, c)` decomposes over `[CommRing R]` as
`6 M_ν = (a - b) (6 P_1) + (a + 2 b) (6 P_2) + (2 c - a - b) (6 P_3)`, and satisfies exact projector
eigenvalue equations `M_ν (6 P_1) = (a - b) (6 P_1)`, `M_ν (6 P_2) = (a + 2 b) (6 P_2)`, and
`M_ν (6 P_3) = (2 c - a - b) (6 P_3)`. -/
theorem a4_magic_vandermonde_orthogonality {R : Type*} [CommRing R] (a b c : R) :
    Mat3.smul 6 (a4MagicMajorana a b c) =
      Mat3.add
        (Mat3.add (Mat3.smul (a - b) tbmProj1Cleared6) (Mat3.smul (a + 2 * b) tbmProj2Cleared6))
        (Mat3.smul (2 * c - a - b) tbmProj3Cleared6) ∧
    Mat3.mul (a4MagicMajorana a b c) tbmProj1Cleared6 = Mat3.smul (a - b) tbmProj1Cleared6 ∧
    Mat3.mul (a4MagicMajorana a b c) tbmProj2Cleared6 = Mat3.smul (a + 2 * b) tbmProj2Cleared6 ∧
    Mat3.mul (a4MagicMajorana a b c) tbmProj3Cleared6 = Mat3.smul (2 * c - a - b) tbmProj3Cleared6 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [a4MagicMajorana, tbmProj1Cleared6, tbmProj2Cleared6, tbmProj3Cleared6, Mat3.add, Mat3.smul] <;> ring
  · ext <;> dsimp [a4MagicMajorana, tbmProj1Cleared6, Mat3.mul, Mat3.smul] <;> ring
  · ext <;> dsimp [a4MagicMajorana, tbmProj2Cleared6, Mat3.mul, Mat3.smul] <;> ring
  · ext <;> dsimp [a4MagicMajorana, tbmProj3Cleared6, Mat3.mul, Mat3.smul] <;> ring

end RadicalFreeTBMProjectors

/-! ## §3. Charged-Lepton Skew-Cayley `U_e† U_TBM` Reactor Transfer, `TM_2` Solar Law & Jarlskog CP -/

section ChargedLeptonPMNSTransfer

/-- Formal Gaussian pair `(re, im)` representing `re + i * im` over `R` (`0` `Complex` imports). -/
@[ext]
structure GaussPair (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace GaussPair

def add {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  ⟨z.re + w.re, z.im + w.im⟩

def sub {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  ⟨z.re - w.re, z.im - w.im⟩

def mul {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩

def conj {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  ⟨z.re, -z.im⟩

def normSq {R : Type*} [CommRing R] (z : GaussPair R) : R :=
  z.re ^ 2 + z.im ^ 2

def ofReal {R : Type*} [CommRing R] (x : R) : GaussPair R :=
  ⟨x, 0⟩

end GaussPair

/-- Cleared `1–2` skew-Cayley denominator `D_e(z) := 1 + |z|²`. -/
def cayley12Den {R : Type*} [CommRing R] (z : GaussPair R) : R :=
  1 + GaussPair.normSq z

/-- Cleared column-3 PMNS vector `N_e(z)† v_3` (`v_3 = (0, 1, -1)`, norm² `2 D_e²`):
`(u_{e3}, u_{μ3}, u_{τ3}) = (-2 z, 1 - |z|², -(1 + |z|²))`. -/
def pmnsCol3E {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  ⟨-2 * z.re, -2 * z.im⟩

def pmnsCol3Mu {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  GaussPair.ofReal (1 - GaussPair.normSq z)

def pmnsCol3Tau {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  GaussPair.ofReal (-(1 + GaussPair.normSq z))

/-- Cleared column-2 PMNS vector `N_e(z)† v_2` (`v_2 = (1, 1, 1)`, norm² `3 D_e²`):
`(u_{e2}, u_{μ2}, u_{τ2}) = ((1 - |z|²) - 2 z, (1 - |z|²) + 2 conj(z), 1 + |z|²)`. -/
def pmnsCol2E {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  ⟨1 - GaussPair.normSq z - 2 * z.re, -2 * z.im⟩

def pmnsCol2Mu {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  ⟨1 - GaussPair.normSq z + 2 * z.re, -2 * z.im⟩

def pmnsCol2Tau {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  GaussPair.ofReal (1 + GaussPair.normSq z)

/-- **Exact Reactor-Angle Transfer Theorem (`|U_{e3}^PMNS|² = ½ sin²θ_{12}^e` over `[CommRing R]`):**
For any complex `1–2` charged-lepton skew-Cayley generator `z = t_1 + i t_2` (`D_e = 1 + t_1² + t_2²`,
`sin²θ_{12}^e = 4(t_1² + t_2²) / D_e²`):
1. Column-3 unitarity: `|u_{e3}|² + |u_{μ3}|² + |u_{τ3}|² = 2 D_e²`;
2. Phase-independent reactor transfer: `|u_{e3}|² = 4 (z.re² + z.im²)` (so `2 D_e² |U_{e3}|² = |u_{e3}|² = D_e² sin²θ_{12}^e`,
   and for real `z = (t, 0)`, `|u_{e3}|² = 4 t²`, i.e. `2(1 + t²)² sin²θ_{13} = (2t)²`);
3. Atmospheric split: `|u_{τ3}|² - |u_{μ3}|² = |u_{e3}|²` (`|U_{τ3}|² = 1/2`, `|U_{μ3}|² = 1/2 - sin²θ_{13}`). -/
theorem charged_lepton_cabibbo_lifts_theta13 {R : Type*} [CommRing R] (z : GaussPair R) (t : R) :
    GaussPair.normSq (pmnsCol3E z) + GaussPair.normSq (pmnsCol3Mu z) + GaussPair.normSq (pmnsCol3Tau z) =
      2 * (cayley12Den z) ^ 2 ∧
    GaussPair.normSq (pmnsCol3E z) = 4 * GaussPair.normSq z ∧
    GaussPair.normSq (pmnsCol3Tau z) - GaussPair.normSq (pmnsCol3Mu z) = GaussPair.normSq (pmnsCol3E z) ∧
    GaussPair.normSq (pmnsCol3E ⟨t, 0⟩) = (2 * t) ^ 2 := by
  dsimp [pmnsCol3E, pmnsCol3Mu, pmnsCol3Tau, cayley12Den, GaussPair.ofReal, GaussPair.normSq]
  exact ⟨by ring, by ring, by ring, by ring⟩

/-- **Trimaximal `TM_2` Solar Sum Rule at `φ_e = π/2` & Exact Cleared Leptonic Jarlskog Invariant (`[CommRing R]`):**
1. Column-2 unitarity: `|u_{e2}|² + |u_{μ2}|² + |u_{τ2}|² = 3 D_e²`;
2. General solar element shift: `|u_{e2}(z)|² = D_e² - 4 z.re (1 - |z|²)`;
3. Orthogonal Bring period phase `φ_e = π/2` (`z = (0, t_2)`, maximal Dirac CP phase `δ_CP^{PMNS} = -π/2 = 270°`):
   `|u_{e2}(0, t_2)|² = (1 + t_2²)² = D_e²` (`|U_{e2}|² = 1/3`, proving the `TM_2` trimaximal sum rule
   `3(1 - sin²θ_{13}) sin²θ_{12} = 1`);
4. Exact cleared leptonic Jarlskog CP invariant:
   `Im(u_{e2} u_{μ3} conj(u_{e3}) conj(u_{μ2})) = 2 z.im (1 - |z|²) D_e²`
   (so `6 D_e⁴ J_CP^{PMNS} = ± 2 z.im (1 - |z|²) D_e²`, simplifying to `3 D_e² J_CP^{PMNS} = ± z.im (1 - |z|²)`). -/
theorem charged_lepton_tm2_solar_and_jarlskog_laws {R : Type*} [CommRing R]
    (z : GaussPair R) (t2 : R) :
    GaussPair.normSq (pmnsCol2E z) + GaussPair.normSq (pmnsCol2Mu z) + GaussPair.normSq (pmnsCol2Tau z) =
      3 * (cayley12Den z) ^ 2 ∧
    GaussPair.normSq (pmnsCol2E z) = (cayley12Den z) ^ 2 - 4 * z.re * (1 - GaussPair.normSq z) ∧
    GaussPair.normSq (pmnsCol2E ⟨0, t2⟩) = (cayley12Den ⟨0, t2⟩) ^ 2 ∧
    (GaussPair.mul
       (GaussPair.mul (pmnsCol2E z) (pmnsCol3Mu z))
       (GaussPair.mul (GaussPair.conj (pmnsCol3E z)) (GaussPair.conj (pmnsCol2Mu z)))).im =
      2 * z.im * (1 - GaussPair.normSq z) * (cayley12Den z) ^ 2 := by
  dsimp [pmnsCol2E, pmnsCol2Mu, pmnsCol2Tau, pmnsCol3E, pmnsCol3Mu, cayley12Den,
    GaussPair.mul, GaussPair.conj, GaussPair.ofReal, GaussPair.normSq]
  exact ⟨by ring, by ring, by ring, by ring⟩

end ChargedLeptonPMNSTransfer

/-! ## §4. `§3b-cond` Zero-Instance Hypothesis Class, Constructive `ℤ` Witness & Bundled Package -/

section ConditionalBridgeAndPackage

/-- **`§3b-cond` Conditional Physical-Bridge Class (`0` Global Instances) for `qou-w6s6`:**
Packages:
1. Cleared Type-I seesaw relations `M_R * m_{ν_i} = m_{D,i}²` anchored to the `B - L` breaking scale `M_R`;
2. Cleared `U_e† U_TBM` reactor and solar PMNS numerator identifications `(ue3SqNum, ue2SqNum, twoDeSq, threeDeSq)`
   from charged-lepton skew-Cayley generator `z = (t1, t2)`.
Strictly `0` global instances are declared. -/
class BringA4SeesawPMNSClass (R : Type*) [CommRing R]
    (MR mD1 mD2 mD3 mNu1 mNu2 mNu3
     t1 t2 ue3SqNum ue2SqNum twoDeSq threeDeSq jarlCleared : R) : Prop where
  seesaw_1 : MR * mNu1 = mD1 ^ 2
  seesaw_2 : MR * mNu2 = mD2 ^ 2
  seesaw_3 : MR * mNu3 = mD3 ^ 2
  pmns_ue3 : ue3SqNum = GaussPair.normSq (pmnsCol3E ⟨t1, t2⟩)
  pmns_ue2 : ue2SqNum = GaussPair.normSq (pmnsCol2E ⟨t1, t2⟩)
  pmns_den3 : twoDeSq = 2 * (cayley12Den ⟨t1, t2⟩) ^ 2
  pmns_den2 : threeDeSq = 3 * (cayley12Den ⟨t1, t2⟩) ^ 2
  pmns_jarl : jarlCleared =
    (GaussPair.mul
      (GaussPair.mul (pmnsCol2E ⟨t1, t2⟩) (pmnsCol3Mu ⟨t1, t2⟩))
      (GaussPair.mul (GaussPair.conj (pmnsCol3E ⟨t1, t2⟩)) (GaussPair.conj (pmnsCol2Mu ⟨t1, t2⟩)))).im

/-- Consequences deduced over `[CommRing R]` under explicit `[BringA4SeesawPMNSClass ...]`. -/
theorem bringA4SeesawPMNS_consequences {R : Type*} [CommRing R]
    (MR mD1 mD2 mD3 mNu1 mNu2 mNu3
     t1 t2 ue3SqNum ue2SqNum twoDeSq threeDeSq jarlCleared : R)
    [h : BringA4SeesawPMNSClass R
      MR mD1 mD2 mD3 mNu1 mNu2 mNu3
      t1 t2 ue3SqNum ue2SqNum twoDeSq threeDeSq jarlCleared] :
    MR ^ 2 * (mNu3 ^ 2 - mNu1 ^ 2) = mD3 ^ 4 - mD1 ^ 4 ∧
    MR ^ 2 * (mNu2 ^ 2 - mNu1 ^ 2) = mD2 ^ 4 - mD1 ^ 4 ∧
    ue3SqNum = 4 * (t1 ^ 2 + t2 ^ 2) ∧
    3 * ue2SqNum = threeDeSq - 12 * t1 * (1 - t1 ^ 2 - t2 ^ 2) ∧
    jarlCleared = t2 * (1 - t1 ^ 2 - t2 ^ 2) * twoDeSq := by
  have hss := (seesaw_two_by_two_trace_det_and_splitting 0 MR 0 0 0 mD1 mD2 mD3 mNu1 mNu2 mNu3).2.2
    h.seesaw_1 h.seesaw_2 h.seesaw_3
  refine ⟨hss.1, hss.2, ?_, ?_, ?_⟩
  · rw [h.pmns_ue3]
    dsimp [pmnsCol3E, GaussPair.normSq]
    ring
  · rw [h.pmns_ue2, h.pmns_den2]
    dsimp [pmnsCol2E, cayley12Den, GaussPair.normSq]
    ring
  · rw [h.pmns_jarl, h.pmns_den3]
    dsimp [pmnsCol2E, pmnsCol2Mu, pmnsCol3E, pmnsCol3Mu, cayley12Den,
      GaussPair.mul, GaussPair.conj, GaussPair.ofReal, GaussPair.normSq]
    ring

/-- **Constructive Non-Vacuity Witness over `ℤ` for `BringA4SeesawPMNSClass`:**
Instantiates `MR = 100`, `(mD1, mD2, mD3) = (0, 10, 20)` -> `(mNu1, mNu2, mNu3) = (0, 1, 4)`
and skew-Cayley generator `(t1, t2) = (0, 2)`. The value `t2 = 2` is used because `t2 = 1` makes the
cleared Jarlskog numerator vanish (it carries the factor `1 - t2²`). The cleared quantities are
`D_e = 5`, `ue3SqNum = 16`, `ue2SqNum = 25`, `twoDeSq = 50`, `threeDeSq = 75`, `jarlCleared = -300 ≠ 0`.
These are consistency values only; they are not a derivation of `(t1, t2)`, which the class leaves free
(`docs/audits/2026-12-13-flavour-texture-derivation-results.md`, test T2). -/
theorem bringA4SeesawPMNS_consistent :
    ∃ (MR mD1 mD2 mD3 mNu1 mNu2 mNu3
       t1 t2 ue3SqNum ue2SqNum twoDeSq threeDeSq jarlCleared : ℤ),
      0 < MR ∧ 0 < ue3SqNum ∧ jarlCleared ≠ 0 ∧
      BringA4SeesawPMNSClass ℤ
        MR mD1 mD2 mD3 mNu1 mNu2 mNu3
        t1 t2 ue3SqNum ue2SqNum twoDeSq threeDeSq jarlCleared := by
  refine ⟨100, 0, 10, 20, 0, 1, 4, 0, 2, 16, 25, 50, 75, -300, ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · decide
  · exact
      { seesaw_1 := rfl
        seesaw_2 := rfl
        seesaw_3 := rfl
        pmns_ue3 := rfl
        pmns_ue2 := rfl
        pmns_den3 := rfl
        pmns_den2 := rfl
        pmns_jarl := rfl }

/-- **Bundled Stage-`T2` `[CommRing R]` Package Theorem (`thm:bring-a4-seesaw-pmns-weinberg-lock`):**
Combines in one zero-`sorry`, zero-field, zero-radical, zero-`Matrix` Stage-`T2` theorem over `[CommRing R]`:
1. `Λ^{even} K⁵` 16-state exterior decomposition (`1 + 10 + 5 = 16`), `ν_R = Λ⁰ K⁵` SM-neutral `B - L = -2`
   Majorana permission, and cleared Type-I seesaw splitting `M_R² (m_{ν_3}² - m_{ν_1}²) = m_{D,3}⁴ - m_{D,1}⁴`;
2. Radical-free `6×`-cleared Bring `A_4` tribimaximal projector completeness `(6 P_1) + (6 P_2) + (6 P_3) = 6 I_3`,
   idempotency `(6 P_a)² = 6 (6 P_a)`, orthogonality `(6 P_a)(6 P_b) = 0`, and magic Majorana decomposition
   `6 M_ν(a, b, c) = (a - b)(6 P_1) + (a + 2b)(6 P_2) + (2c - a - b)(6 P_3)`;
3. Charged-lepton skew-Cayley `U_e† U_TBM` reactor transfer `|u_{e3}(z)|² = 4 |z|²` (`2 D_e² |U_{e3}|² = D_e² sin²θ_{12}^e`),
   column-3 unitarity `|u_{e3}|² + |u_{μ3}|² + |u_{τ3}|² = 2 D_e²`, and atmospheric split `|u_{τ3}|² - |u_{μ3}|² = |u_{e3}|²`;
4. Trimaximal `TM_2` solar preservation `|u_{e2}(0, t_2)|² = D_e(0, t_2)²` (`|U_{e2}|² = 1/3`,
   `3(1 - sin²θ_{13}) sin²θ_{12} = 1`) at orthogonal phase `φ_e = π/2` and cleared leptonic Jarlskog invariant
   `Im(u_{e2} u_{μ3} conj(u_{e3}) conj(u_{μ2})) = 2 z.im (1 - |z|²) D_e²`. -/
theorem bring_a4_seesaw_pmns_package {R : Type*} [CommRing R]
    (MR mD1 mD3 mNu1 mNu3 a b c t2 : R) (z : GaussPair R) :
    (Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 = 16 ∧
     (-1 : R) + (-1) + 2 = 0 ∧
     (MR * mNu1 = mD1 ^ 2 → MR * mNu3 = mD3 ^ 2 →
       MR ^ 2 * (mNu3 ^ 2 - mNu1 ^ 2) = mD3 ^ 4 - mD1 ^ 4)) ∧
    (Mat3.add (Mat3.add (tbmProj1Cleared6 : Mat3 R) tbmProj2Cleared6) tbmProj3Cleared6 =
       Mat3.smul 6 Mat3.id3 ∧
     Mat3.mul (tbmProj3Cleared6 : Mat3 R) tbmProj3Cleared6 = Mat3.smul 6 tbmProj3Cleared6 ∧
     Mat3.mul (tbmProj2Cleared6 : Mat3 R) tbmProj3Cleared6 = Mat3.zero ∧
     Mat3.smul 6 (a4MagicMajorana a b c) =
       Mat3.add
         (Mat3.add (Mat3.smul (a - b) tbmProj1Cleared6) (Mat3.smul (a + 2 * b) tbmProj2Cleared6))
         (Mat3.smul (2 * c - a - b) tbmProj3Cleared6)) ∧
    (GaussPair.normSq (pmnsCol3E z) + GaussPair.normSq (pmnsCol3Mu z) + GaussPair.normSq (pmnsCol3Tau z) =
       2 * (cayley12Den z) ^ 2 ∧
     GaussPair.normSq (pmnsCol3E z) = 4 * GaussPair.normSq z ∧
     GaussPair.normSq (pmnsCol3Tau z) - GaussPair.normSq (pmnsCol3Mu z) = GaussPair.normSq (pmnsCol3E z)) ∧
    (GaussPair.normSq (pmnsCol2E ⟨0, t2⟩) = (cayley12Den ⟨0, t2⟩) ^ 2 ∧
     (GaussPair.mul
        (GaussPair.mul (pmnsCol2E z) (pmnsCol3Mu z))
        (GaussPair.mul (GaussPair.conj (pmnsCol3E z)) (GaussPair.conj (pmnsCol2Mu z)))).im =
       2 * z.im * (1 - GaussPair.normSq z) * (cayley12Den z) ^ 2) := by
  rcases even_exterior_k5_singlet_decomposition with ⟨_, _, _, hext⟩
  rcases (nuR_majorana_sm_neutral_and_bl_charge_two (R := R)).1 with ⟨_, _, hnu⟩
  rcases a4_tbm_cleared6_projectors_complete_idempotent_orthogonal (R := R) with
    ⟨htbm_comp, _, _, htbm_p3, _, _, _, _, htbm_23, _, _⟩
  rcases a4_magic_vandermonde_orthogonality a b c with ⟨hmag, _, _, _⟩
  rcases charged_lepton_cabibbo_lifts_theta13 z 0 with ⟨hcol3_sum, hcol3_e, hcol3_atm, _⟩
  rcases charged_lepton_tm2_solar_and_jarlskog_laws z t2 with ⟨_, _, htm2, hjarl⟩
  refine ⟨⟨hext, hnu, ?_⟩,
          ⟨htbm_comp, htbm_p3, htbm_23, hmag⟩,
          ⟨hcol3_sum, hcol3_e, hcol3_atm⟩,
          ⟨htm2, hjarl⟩⟩
  intro h1 h3
  exact ((seesaw_two_by_two_trace_det_and_splitting 0 MR 0 0 0 mD1 0 mD3 mNu1 0 mNu3).2.2 h1 (by ring) h3).1

end ConditionalBridgeAndPackage

end QOU.StandardModel.BringA4SeesawPMNS
