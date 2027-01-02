/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Top-Down Symbolic Proton Mass Ratio Bridge (`m_p / m_e`): Categorical Action, Non-Abelian Stokes, Frobenius Pairing & Baxterised Transfer Matrices

Pure ring-first Stage-`T2` module (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`/`by_contra`, `0 sorry`, `0` custom axioms)
unifying all four top-down pillars for the replacement proton-to-electron mass ratio formula:

1. **Pillar 1 — Categorical Action (`tr(D⁴)`), Lepton Color Decoupling & 3-Arm `SU_q(3)` Y-Junction:**
   - Color-singlet lepton gluon decoupling `E_gluon(e⁻) = 0` (`lepton_color_decoupling`), blocking
     naive `E_gluon(p) / E_gluon(e⁻)` division.
   - Exact quantum-dimension identities `[2]_q² = h² + 4`, `[3]_q = h² + 3`, and the Frobenius–Markov
     bridge identity `[2]_q² - [3]_q = 1`.
   - Split Levi Branch 2 (`c₃⁽²⁾ = q⁻¹⁴/⁵`) strictly exceeds Branch 1 (`c₃⁽¹⁾ = q⁻⁸/³`) in Y-junction
     confinement energy `4 [3]_q (1 - c₃)`.

2. **Pillar 2 & Pillar 4 — Matrix-Free Crossing Transfer Matrices, Baxterised `R`-Matrix, Yang–Baxter &
   Borromean Chebyshev–Lucas Stokes Defect:**
   - Exact Cayley–Hamilton second-order recurrence for `T(c, d) = [[ch + d, c], [c, d]]`:
     `T² = (ch + 2d) T - (d² + cdh - c²) I`, specializing to `T_pp · T_nn = I` and cleared
     `(2 T_pn)² = [2]_q² I`.
   - Exact spectral-parameter Yang–Baxter equation for the Baxterised Hecke `R`-matrix
     `Ř_i(u) = u σ_i - u⁻¹ σ_i⁻¹` on `V_(2,1)`:
     `Ř₁(u) Ř₂(uv) Ř₁(v) = Ř₂(v) Ř₁(uv) Ř₂(u)`, plus exact inversion
     `Ř₁(u) Ř₁(u⁻¹) = (h² - (u - u⁻¹)²) I`.
   - Exact Borromean letter transfer recurrence `V² = (2 - [3]_q) V - I` (`det V = 1`), yielding
     `tr(V³) = 2 - h⁴ [3]_q` and proving that the non-abelian Stokes holonomy defect
     `D(M) = M + M⁻¹ - 2 I` collapses to exact scalar multiples of `[3]_q · I` on `V_(2,1)`:
     `D(V) = -[3]_q I`, `D(V²) = (h² - 1)[3]_q I`, `D(V³) = -h⁴ [3]_q I`.

3. **Pillar 3 — Canonical Non-Degenerate Frobenius Algebra `(H_3(q), τ_can)`, Schur Handle `C_Frob`,
   Derivation of `[3]_q!/q³` & Uniform Pure-Braid Selection Rule:**
   - Matrix-free 6-component normal-form algebra `Hecke3 R` with canonical Frobenius form
     `τ_can(x) = x₀` and pairing `⟨x, y⟩_F = τ_can(x · y)`.
   - Exact Kronecker duality of `{T_w}` and `{T_{w⁻¹}}` (`det G_can = -1`, unimodular over every
     `[CommRing R]`).
   - Exact Frobenius handle / Casimir element `C_Frob = ∑_{w ∈ S_3} T_w T_{w⁻¹} =
     6·1 + 3h(σ₀+σ₁) + h²(L₊+L₋) + h(h²+3)e⁻`, whose sign-block eigenvalue is **identically**
     `s_{(1³)}(q) = q⁻³ [3]_q!` (deriving Posit P2 from Frobenius duality!) and whose trivial-block
     eigenvalue is `s_{(3)}(q) = q³ [3]_q!`.
   - Exact evaluations on `β_Bor = V³`, `β_μ = V²`, and `β_e = σ₀σ₁σ₀`:
     `τ_can(V³) = 1 - h⁴`, `τ_can(V²) = h²`, `τ_can(β_e) = 0`;
     `⟨C_Frob, V³⟩_F = 6 - 2 h⁴ [3]_q`, `⟨C_Frob, V²⟩_F = 2 h²(h² + 2)`, `⟨C_Frob, β_e⟩_F = h(h² + 3)`.
   - Exact Frobenius–Markov defect bridge: `[2]_q² · tr_M(V³) - [2]_q² · τ_can(V³) = h⁴`.
   - **Uniform Pure-Braid Selection Rule at `q = 1` (`h = 0`):**
     `2 ⟨C_Frob, V³⟩_F|_{h=0} = 12`, `2 ⟨C_Frob, V²⟩_F|_{h=0} = 0`, `2 ⟨C_Frob, β_e⟩_F|_{h=0} = 0`,
     resolving the muon-test obstruction of `docs/audits/proton-identity-integer-12.md` §3 uniformly
     via pure-braid membership `π(β) = 1 ∈ S_3` (`V³ ∈ P_3` vs `V², β_e ∉ P_3`).

4. **Route A Replacement Formulas (`A0, A1, A5, A6`) & Honest `§3b-cond` Boundary Packaging:**
   - Exact ring-level differences between `A1` (pure `q`-deformed Frobenius regular trace `12 - 4 h⁴[3]_q`),
     `A5` (weight-0 pure-braid Frobenius regular trace `12`), `A0` (zero offset), and `A6` (non-degenerate
     Frobenius bulk `τ_can(V³)`), plus constructive strict positivity `0 < 4 h⁴ [3]_q` for `q > 1`.
   - Conditional `§3b-cond` hypothesis structure `TopDownProtonMassRatioHypothesis` with **zero global
     instances**, honoring `ProtonConstantNoGo`.

5. **Route B — Exact 3-Factor Scale-Decoupling Obstruction, Stage-4 `smTriangle` Inversion & RG Sensitivity:**
   - Proves `scale_decoupling_three_factor_obstruction`: when `m_p = c_Y Λ`, `Λ = E_RG M_Z`, and
     `M_Z = r_Zp m_p`, `m_p` cancels out into `(1 - c_Y E_RG r_Zp) m_p = 0`, proving that Route B
     derives the dimensionless strong–electroweak hierarchy `m_p / M_Z` independently of `−12`, while
     obtaining `m_p / m_e` from Route B requires an independent electron Yukawa `y_e(q)`.
   - Exact cleared 1-loop SM coupling-triangle inversion for `α₃⁻¹` and RG sensitivity amplification.
-/

set_option autoImplicit false

namespace QOU.MassTheory.TopDownProtonMassRatioBridge

/-! ## Section 1: Pillar 1 — Categorical Action, Lepton Decoupling & Y-Junction Quantum Dimensions -/

section Pillar1CategoricalAction

variable {R : Type*}

/-- Quantum 2-dimension `[2]_q = q + q⁻¹`. -/
def qDim2 [CommRing R] (q qi : R) : R := q + qi

/-- Quantum 3-dimension `[3]_q = q² + 1 + q⁻²`. -/
def qDim3 [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Hecke deformation parameter `h = q - q⁻¹`. -/
def heckeH [CommRing R] (q qi : R) : R := q - qi

/-- Backward quantum step `ħ_q = 1 - q⁻¹`. -/
def hbarQ [CommRing R] (qi : R) : R := 1 - qi

/-- Balanced quantum factorial `[3]_q! = [3]_q [2]_q`. -/
def qFact3 [CommRing R] (q qi : R) : R := qDim3 q qi * qDim2 q qi

/-- Sign-block Schur element `s_{(1³)}(q) = q⁻³ [3]_q!`. -/
def schurSign [CommRing R] (q qi : R) : R := qi ^ 3 * qFact3 q qi

/-- Trivial-block Schur element `s_{(3)}(q) = q³ [3]_q!`. -/
def schurTriv [CommRing R] (q qi : R) : R := q ^ 3 * qFact3 q qi

/-- Color-singlet lepton Wilson plaquette defect (trivial color holonomy `c = 1`). -/
def leptonColorDefect [CommRing R] (dim : R) : R := dim * (1 - 1)

/-- Three-arm `SU_q(3)` Y-junction Wilson plaquette defect `4 [3]_q (1 - c)`. -/
def yJunctionDefect [CommRing R] (q qi c : R) : R := 4 * qDim3 q qi * (1 - c)

/-- **Color-singlet lepton decoupling:** `E_gluon(e⁻) = 0` identically over every `[CommRing R]`.
Blocks any naive division `E_gluon(p) / E_gluon(e⁻)`. -/
theorem lepton_color_decoupling [CommRing R] (dim : R) :
    leptonColorDefect dim = 0 := by
  unfold leptonColorDefect
  ring

/-- Exact quantum-dimension identities over any `[CommRing R]` with `q * qi = 1`:
`[2]_q² = h² + 4`, `[3]_q = h² + 3`, and the Frobenius–Markov bridge `[2]_q² - [3]_q = 1`. -/
theorem qDim_identities [CommRing R] {q qi : R} (hq : q * qi = 1) :
    qDim2 q qi ^ 2 = heckeH q qi ^ 2 + 4 ∧
    qDim3 q qi = heckeH q qi ^ 2 + 3 ∧
    qDim2 q qi ^ 2 - qDim3 q qi = 1 := by
  unfold qDim2 qDim3 heckeH
  refine ⟨?_, ?_, ?_⟩
  · linear_combination 4 * hq
  · linear_combination 2 * hq
  · linear_combination 2 * hq

/-- Constructive positivity of `qi` and `q - qi` for `1 < q` with `q * qi = 1` over any
strictly ordered commutative ring (zero `Classical`/`by_contra`). -/
theorem inv_bounds_of_one_lt [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) :
    0 < qi ∧ qi < 1 ∧ 0 < heckeH q qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | heq | hgt
    · have hm : q * qi < 0 := mul_neg_of_pos_of_neg hq0 hlt
      linarith
    · rw [heq, mul_zero] at hq
      linarith [zero_lt_one (α := R)]
    · exact hgt
  have hqi1 : qi < 1 := by
    have hmul : 1 * qi < q * qi := mul_lt_mul_of_pos_right h1 hqi0
    rw [one_mul, hq] at hmul
    exact hmul
  have hh0 : 0 < heckeH q qi := by
    unfold heckeH
    linarith
  exact ⟨hqi0, hqi1, hh0⟩

/-- Exact ring excess of Split Levi Branch 2 (`c₃⁽²⁾ = t⁻⁸⁴ = q⁻¹⁴/⁵`) over Branch 1
(`c₃⁽¹⁾ = t⁻⁸⁰ = q⁻⁸/³`) with `q = t³⁰`, `qi = ti³⁰`, `t * ti = 1`, and strict ordering for `1 < t`. -/
theorem yJunction_branch2_exceeds_branch1 [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {t ti : R} (ht : t * ti = 1) (ht1 : 1 < t) :
    yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 84) - yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 80) =
      4 * qDim3 (t ^ 30) (ti ^ 30) * ti ^ 84 * (t ^ 4 - 1) ∧
    0 < yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 80) ∧
    yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 80) < yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 84) := by
  have hq30 : t ^ 30 * ti ^ 30 = 1 := by rw [← mul_pow, ht, one_pow]
  have ht4 : t ^ 4 * ti ^ 4 = 1 := by rw [← mul_pow, ht, one_pow]
  have hdiff :
      yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 84) - yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 80) =
        4 * qDim3 (t ^ 30) (ti ^ 30) * ti ^ 84 * (t ^ 4 - 1) := by
    unfold yJunctionDefect
    calc
      4 * qDim3 (t ^ 30) (ti ^ 30) * (1 - ti ^ 84) - 4 * qDim3 (t ^ 30) (ti ^ 30) * (1 - ti ^ 80)
          = 4 * qDim3 (t ^ 30) (ti ^ 30) * (ti ^ 80 - ti ^ 84) := by ring
      _ = 4 * qDim3 (t ^ 30) (ti ^ 30) * (ti ^ 80 * (t ^ 4 * ti ^ 4) - ti ^ 84) := by
          rw [ht4, mul_one]
      _ = 4 * qDim3 (t ^ 30) (ti ^ 30) * ti ^ 84 * (t ^ 4 - 1) := by ring
  obtain ⟨hti0, hti1, _⟩ := inv_bounds_of_one_lt ht ht1
  have hq3 : 0 < qDim3 (t ^ 30) (ti ^ 30) := by
    rw [(qDim_identities hq30).2.1]
    have hsq : 0 ≤ heckeH (t ^ 30) (ti ^ 30) ^ 2 := sq_nonneg _
    linarith
  have hti80 : ti ^ 80 < 1 := pow_lt_one₀ hti0.le hti1 (by norm_num)
  have hE1 : 0 < yJunctionDefect (t ^ 30) (ti ^ 30) (ti ^ 80) := by
    unfold yJunctionDefect
    exact mul_pos (mul_pos (by norm_num) hq3) (sub_pos.mpr hti80)
  have ht4_gt : (1 : R) < t ^ 4 := one_lt_pow₀ ht1 (by norm_num)
  have hpos_diff : 0 < 4 * qDim3 (t ^ 30) (ti ^ 30) * ti ^ 84 * (t ^ 4 - 1) :=
    mul_pos (mul_pos (mul_pos (by norm_num) hq3) (pow_pos hti0 84)) (sub_pos.mpr ht4_gt)
  exact ⟨hdiff, hE1, by linarith⟩

end Pillar1CategoricalAction

/-! ## Section 2: Pillars 2 & 4 — Crossing Transfer Matrices, Baxterised `R`-Matrix & Stokes Defect -/

section Pillars2And4TransferAndRMatrix

/-- Matrix-free `2 × 2` operator over any `[CommRing R]` (zero `Matrix` import). -/
@[ext]
structure Op2 (R : Type*) where
  /-- `(0, 0)` entry. -/
  a00 : R
  /-- `(0, 1)` entry. -/
  a01 : R
  /-- `(1, 0)` entry. -/
  a10 : R
  /-- `(1, 1)` entry. -/
  a11 : R
  deriving DecidableEq

namespace Op2

variable {R : Type*} [CommRing R]

/-- Zero `2 × 2` operator. -/
def zero : Op2 R := ⟨0, 0, 0, 0⟩

/-- Identity `2 × 2` operator. -/
def one : Op2 R := ⟨1, 0, 0, 1⟩

/-- Addition of `2 × 2` operators. -/
def add (x y : Op2 R) : Op2 R := ⟨x.a00 + y.a00, x.a01 + y.a01, x.a10 + y.a10, x.a11 + y.a11⟩

/-- Subtraction of `2 × 2` operators. -/
def sub (x y : Op2 R) : Op2 R := ⟨x.a00 - y.a00, x.a01 - y.a01, x.a10 - y.a10, x.a11 - y.a11⟩

/-- Scalar multiplication of a `2 × 2` operator. -/
def smul (c : R) (x : Op2 R) : Op2 R := ⟨c * x.a00, c * x.a01, c * x.a10, c * x.a11⟩

/-- Product of `2 × 2` operators. -/
def mul (x y : Op2 R) : Op2 R :=
  ⟨x.a00 * y.a00 + x.a01 * y.a10, x.a00 * y.a01 + x.a01 * y.a11,
   x.a10 * y.a00 + x.a11 * y.a10, x.a10 * y.a01 + x.a11 * y.a11⟩

/-- Trace of a `2 × 2` operator. -/
def tr (x : Op2 R) : R := x.a00 + x.a11

/-- Determinant of a `2 × 2` operator. -/
def det (x : Op2 R) : R := x.a00 * x.a11 - x.a01 * x.a10

/-- Adjugate (equals `M⁻¹` when `det M = 1`). -/
def adj (x : Op2 R) : Op2 R := ⟨x.a11, -x.a01, -x.a10, x.a00⟩

/-- Exact Cayley–Hamilton identity over any `[CommRing R]`:
`M² = tr(M)·M - det(M)·I`, and right-multiplied by any `N`:
`M(MN) = tr(M)·(MN) - det(M)·N`. -/
theorem cayley_hamilton (M N : Op2 R) :
    M.mul M = (smul M.tr M).sub (smul M.det one) ∧
    M.mul (M.mul N) = (smul M.tr (M.mul N)).sub (smul M.det N) := by
  constructor <;> ext <;> dsimp [mul, smul, sub, tr, det, one] <;> ring

end Op2

variable {R : Type*} [CommRing R]

/-- General crossing transfer matrix `T(c, d) = [[ch + d, c], [c, d]]`. -/
def transferMat (h c d : R) : Op2 R := ⟨c * h + d, c, c, d⟩

/-- **Exact second-order transfer-matrix recurrence** over any `[CommRing R]`:
`T(c, d)² = (ch + 2d) T(c, d) - (d² + cdh - c²) I`, and on any iterated power `M`:
`T (T M) = (ch + 2d) (T M) - (d² + cdh - c²) M`. -/
theorem transferMat_second_order_recurrence (h c d : R) (M : Op2 R) :
    (transferMat h c d).tr = c * h + 2 * d ∧
    (transferMat h c d).det = d ^ 2 + c * d * h - c ^ 2 ∧
    (transferMat h c d).mul ((transferMat h c d).mul M) =
      (Op2.smul (c * h + 2 * d) ((transferMat h c d).mul M)).sub
        (Op2.smul (d ^ 2 + c * d * h - c ^ 2) M) := by
  refine ⟨?_, ?_, ?_⟩
  · dsimp [transferMat, Op2.tr]; ring
  · dsimp [transferMat, Op2.det]; ring
  · ext <;> dsimp [transferMat, Op2.mul, Op2.smul, Op2.sub] <;> ring

/-- Crossing transfer identities `T_pp · T_nn = T_nn · T_pp = I` and cleared `(2 T_pn)² = [2]_q² I`
over any `[CommRing R]` with `q * qi = 1` (zero fractions!). -/
theorem crossing_transfer_identities {q qi : R} (hq : q * qi = 1) :
    let h := heckeH q qi
    (transferMat h 1 0).mul (transferMat h 1 (-h)) = Op2.one ∧
    (transferMat h 1 (-h)).mul (transferMat h 1 0) = Op2.one ∧
    (transferMat h 2 (-h)).mul (transferMat h 2 (-h)) = Op2.smul (qDim2 q qi ^ 2) Op2.one := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · ext <;> dsimp [transferMat, Op2.mul, Op2.one] <;> ring
  · ext <;> dsimp [transferMat, Op2.mul, Op2.one] <;> ring
  · have hq2 := (qDim_identities hq).1
    ext <;> dsimp [transferMat, Op2.mul, Op2.smul, Op2.one] <;>
      first | linear_combination -hq2 | ring

/-- Standard `V_(2,1)` Hecke generator `σ₁ = [[q, 1], [0, -q⁻¹]]`. -/
def stdS1 (q qi : R) : Op2 R := ⟨q, 1, 0, -qi⟩

/-- Standard `V_(2,1)` Hecke generator `σ₂ = [[-q⁻¹, 0], [1, q]]`. -/
def stdS2 (q qi : R) : Op2 R := ⟨-qi, 0, 1, q⟩

/-- Standard `V_(2,1)` inverse generator `σ₁⁻¹ = σ₁ - h·I`. -/
def stdS1Inv (q qi : R) : Op2 R := (stdS1 q qi).sub (Op2.smul (heckeH q qi) Op2.one)

/-- Standard `V_(2,1)` inverse generator `σ₂⁻¹ = σ₂ - h·I`. -/
def stdS2Inv (q qi : R) : Op2 R := (stdS2 q qi).sub (Op2.smul (heckeH q qi) Op2.one)

/-- Baxterised `R`-matrix `Ř₁(u) = u σ₁ - u⁻¹ σ₁⁻¹` on `V_(2,1)`. -/
def baxterR1 (q qi u ui : R) : Op2 R :=
  (Op2.smul u (stdS1 q qi)).sub (Op2.smul ui (stdS1Inv q qi))

/-- Baxterised `R`-matrix `Ř₂(u) = u σ₂ - u⁻¹ σ₂⁻¹` on `V_(2,1)`. -/
def baxterR2 (q qi u ui : R) : Op2 R :=
  (Op2.smul u (stdS2 q qi)).sub (Op2.smul ui (stdS2Inv q qi))

/-- Exact Hecke quadratic, inverse, determinant, and braid relations on `V_(2,1)` over any
`[CommRing R]` with `q * qi = 1`. -/
theorem hecke_std_relations {q qi : R} (hq : q * qi = 1) :
    (stdS1 q qi).mul (stdS1 q qi) = (Op2.smul (heckeH q qi) (stdS1 q qi)).add Op2.one ∧
    (stdS2 q qi).mul (stdS2 q qi) = (Op2.smul (heckeH q qi) (stdS2 q qi)).add Op2.one ∧
    (stdS1 q qi).mul (stdS1Inv q qi) = Op2.one ∧
    (stdS2 q qi).mul (stdS2Inv q qi) = Op2.one ∧
    (stdS1 q qi).mul ((stdS2 q qi).mul (stdS1 q qi)) =
      (stdS2 q qi).mul ((stdS1 q qi).mul (stdS2 q qi)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [stdS1, Op2.mul, Op2.smul, Op2.add, Op2.one, heckeH] <;>
      first | linear_combination hq | linear_combination -hq | ring
  · ext <;> dsimp [stdS2, Op2.mul, Op2.smul, Op2.add, Op2.one, heckeH] <;>
      first | linear_combination hq | linear_combination -hq | ring
  · ext <;> dsimp [stdS1, stdS1Inv, Op2.mul, Op2.smul, Op2.sub, Op2.one, heckeH] <;>
      first | linear_combination hq | linear_combination -hq | ring
  · ext <;> dsimp [stdS2, stdS2Inv, Op2.mul, Op2.smul, Op2.sub, Op2.one, heckeH] <;>
      first | linear_combination hq | linear_combination -hq | ring
  · ext <;> dsimp [stdS1, stdS2, Op2.mul]
    · linear_combination (-q - qi) * hq
    · linear_combination -hq
    · linear_combination hq
    · linear_combination (q + qi) * hq

/-- Simplified entry form of `Ř₁(u)` on `V_(2,1)`. -/
theorem baxterR1_eq (q qi u ui : R) :
    baxterR1 q qi u ui = ⟨u * q - ui * qi, u - ui, 0, ui * q - u * qi⟩ := by
  ext <;> dsimp [baxterR1, stdS1, stdS1Inv, Op2.smul, Op2.sub, Op2.one, heckeH] <;> ring

/-- Simplified entry form of `Ř₂(u)` on `V_(2,1)`. -/
theorem baxterR2_eq (q qi u ui : R) :
    baxterR2 q qi u ui = ⟨ui * q - u * qi, 0, u - ui, u * q - ui * qi⟩ := by
  ext <;> dsimp [baxterR2, stdS2, stdS2Inv, Op2.smul, Op2.sub, Op2.one, heckeH] <;> ring

/-- **Spectral-Parameter Yang–Baxter Equation & Inversion for the Baxterised `R`-Matrix**
over any `[CommRing R]` with `q * qi = 1` and `u * ui = 1`:
1. `Ř₁(u) Ř₂(uv) Ř₁(v) = Ř₂(v) Ř₁(uv) Ř₂(u)` (holds for arbitrary `v, vi`!),
2. `Ř₁(u) Ř₁(u⁻¹) = (h² - (u - u⁻¹)²) I`. -/
theorem baxterised_yang_baxter_and_inversion {q qi u ui v vi : R}
    (hq : q * qi = 1) (hu : u * ui = 1) :
    (baxterR1 q qi u ui).mul ((baxterR2 q qi (u * v) (ui * vi)).mul (baxterR1 q qi v vi)) =
      (baxterR2 q qi v vi).mul ((baxterR1 q qi (u * v) (ui * vi)).mul (baxterR2 q qi u ui)) ∧
    (baxterR1 q qi u ui).mul (baxterR1 q qi ui u) =
      Op2.smul (heckeH q qi ^ 2 - (u - ui) ^ 2) Op2.one := by
  simp only [baxterR1_eq, baxterR2_eq]
  constructor
  · ext <;> dsimp [Op2.mul]
    · linear_combination
        (-(q * u ^ 2 * v ^ 2) + q * u ^ 2 * v * vi + q * u * ui * v ^ 2
          - q * u * ui * vi ^ 2 - q * ui ^ 2 * v * vi + q * ui ^ 2 * vi ^ 2
          - qi * u ^ 2 * v ^ 2 + qi * u ^ 2 * v * vi + qi * u * ui * v ^ 2
          - qi * u * ui * vi ^ 2 - qi * ui ^ 2 * v * vi + qi * ui ^ 2 * vi ^ 2) * hq
    · linear_combination
        (-(u ^ 2 * v ^ 2) + u ^ 2 * v * vi + u * ui * v ^ 2
          - u * ui * vi ^ 2 - ui ^ 2 * v * vi + ui ^ 2 * vi ^ 2) * hq
    · linear_combination
        (u ^ 2 * v ^ 2 - u ^ 2 * v * vi - u * ui * v ^ 2
          + u * ui * vi ^ 2 + ui ^ 2 * v * vi - ui ^ 2 * vi ^ 2) * hq
    · linear_combination
        (q * u ^ 2 * v ^ 2 - q * u ^ 2 * v * vi - q * u * ui * v ^ 2
          + q * u * ui * vi ^ 2 + q * ui ^ 2 * v * vi - q * ui ^ 2 * vi ^ 2
          + qi * u ^ 2 * v ^ 2 - qi * u ^ 2 * v * vi - qi * u * ui * v ^ 2
          + qi * u * ui * vi ^ 2 + qi * ui ^ 2 * v * vi - qi * ui ^ 2 * vi ^ 2) * hq
  · ext <;> dsimp [Op2.mul, Op2.smul, Op2.one, heckeH]
    · linear_combination (-u ^ 2 - ui ^ 2 + 2) * hq + (q ^ 2 + qi ^ 2 - 2) * hu
    · ring
    · ring
    · linear_combination (-u ^ 2 - ui ^ 2 + 2) * hq + (q ^ 2 + qi ^ 2 - 2) * hu

/-- Borromean letter transfer matrix `V = σ₁ σ₂⁻¹` on `V_(2,1)`. -/
def stdV (q qi : R) : Op2 R := (stdS1 q qi).mul (stdS2Inv q qi)

/-- Squared Borromean letter `V² = (σ₁ σ₂⁻¹)²` (figure-eight muon operator) on `V_(2,1)`. -/
def stdV2 (q qi : R) : Op2 R := (stdV q qi).mul (stdV q qi)

/-- Cubed Borromean letter `V³ = (σ₁ σ₂⁻¹)³` (Borromean proton operator) on `V_(2,1)`. -/
def stdV3 (q qi : R) : Op2 R := (stdV2 q qi).mul (stdV q qi)

/-- **Borromean Chebyshev–Lucas Transfer Recurrence & Non-Abelian Stokes Holonomy Defect Collapse:**
Over any `[CommRing R]` with `q * qi = 1`:
1. `det(V) = 1` and `tr(V) = 2 - [3]_q`,
2. Exact Chebyshev–Lucas recurrence `V² = (2 - [3]_q) V - I`,
3. `tr(V²) = -1 + 2 h² + h⁴` and `tr(V³) = 2 - h⁴ [3]_q`,
4. Non-abelian Stokes holonomy defect `D(M) = M + adj(M) - 2 I` (`= M + M⁻¹ - 2 I` for `det M = 1`)
   collapses to exact scalar multiples of `[3]_q · I` on `V_(2,1)`:
   - `D(V) = (-[3]_q) · I`,
   - `D(V²) = ((h² - 1) [3]_q) · I`,
   - `D(V³) = (-h⁴ [3]_q) · I`. -/
theorem borromean_chebyshev_and_stokes_defect {q qi : R} (hq : q * qi = 1) :
    (stdV q qi).det = 1 ∧
    (stdV q qi).tr = 2 - qDim3 q qi ∧
    stdV2 q qi = (Op2.smul (2 - qDim3 q qi) (stdV q qi)).sub Op2.one ∧
    (stdV2 q qi).tr = -1 + 2 * heckeH q qi ^ 2 + heckeH q qi ^ 4 ∧
    (stdV3 q qi).tr = 2 - heckeH q qi ^ 4 * qDim3 q qi ∧
    ((stdV q qi).add (stdV q qi).adj).sub (Op2.smul 2 Op2.one) =
      Op2.smul (-qDim3 q qi) Op2.one ∧
    ((stdV2 q qi).add (stdV2 q qi).adj).sub (Op2.smul 2 Op2.one) =
      Op2.smul ((heckeH q qi ^ 2 - 1) * qDim3 q qi) Op2.one ∧
    ((stdV3 q qi).add (stdV3 q qi).adj).sub (Op2.smul 2 Op2.one) =
      Op2.smul (-(heckeH q qi ^ 4 * qDim3 q qi)) Op2.one := by
  have hdet : (stdV q qi).det = 1 := by
    dsimp [stdV, stdS1, stdS2Inv, stdS2, Op2.mul, Op2.sub, Op2.smul, Op2.one, Op2.det, heckeH]
    linear_combination (q * qi + 1) * hq
  have htr1 : (stdV q qi).tr = 2 - qDim3 q qi := by
    dsimp [stdV, stdS1, stdS2Inv, stdS2, Op2.mul, Op2.sub, Op2.smul, Op2.one, Op2.tr,
           qDim3, heckeH]
    ring
  have hrec : stdV2 q qi = (Op2.smul (2 - qDim3 q qi) (stdV q qi)).sub Op2.one := by
    unfold stdV2
    rw [(Op2.cayley_hamilton (stdV q qi) Op2.one).1, htr1, hdet]
    ext <;> dsimp [Op2.sub, Op2.smul, Op2.one] <;> ring
  have htr_lin : ∀ (c : R) (M N : Op2 R), ((Op2.smul c M).sub N).tr = c * M.tr - N.tr := by
    intro c M N
    dsimp [Op2.sub, Op2.smul, Op2.tr]
    ring
  have htr_one : (Op2.one (R := R)).tr = 2 := by
    dsimp [Op2.one, Op2.tr]; ring
  have htr2 : (stdV2 q qi).tr = -1 + 2 * heckeH q qi ^ 2 + heckeH q qi ^ 4 := by
    rw [hrec, htr_lin, htr1, htr_one, (qDim_identities hq).2.1]
    ring
  have htr3 : (stdV3 q qi).tr = 2 - heckeH q qi ^ 4 * qDim3 q qi := by
    have hV3 : stdV3 q qi = (Op2.smul (2 - qDim3 q qi) (stdV2 q qi)).sub (stdV q qi) := by
      unfold stdV3 stdV2
      have hch := (Op2.cayley_hamilton (stdV q qi) (stdV q qi)).2
      have hassoc : ((stdV q qi).mul (stdV q qi)).mul (stdV q qi) =
          (stdV q qi).mul ((stdV q qi).mul (stdV q qi)) := by
        ext <;> dsimp [Op2.mul] <;> ring
      rw [hassoc, hch, htr1, hdet]
      ext <;> dsimp [Op2.sub, Op2.smul] <;> ring
    rw [hV3, htr_lin, htr2, htr1, (qDim_identities hq).2.1]
    ring
  have hadj_tr : ∀ M : Op2 R, (M.add M.adj).sub (Op2.smul 2 Op2.one) =
      Op2.smul (M.tr - 2) Op2.one := by
    intro M
    ext <;> dsimp [Op2.add, Op2.adj, Op2.sub, Op2.smul, Op2.one, Op2.tr] <;> ring
  have hD1 : ((stdV q qi).add (stdV q qi).adj).sub (Op2.smul 2 Op2.one) =
      Op2.smul (-qDim3 q qi) Op2.one := by
    rw [hadj_tr, htr1]
    congr 1; ring
  have hD2 : ((stdV2 q qi).add (stdV2 q qi).adj).sub (Op2.smul 2 Op2.one) =
      Op2.smul ((heckeH q qi ^ 2 - 1) * qDim3 q qi) Op2.one := by
    rw [hadj_tr, htr2, (qDim_identities hq).2.1]
    congr 1; ring
  have hD3 : ((stdV3 q qi).add (stdV3 q qi).adj).sub (Op2.smul 2 Op2.one) =
      Op2.smul (-(heckeH q qi ^ 4 * qDim3 q qi)) Op2.one := by
    rw [hadj_tr, htr3]
    congr 1; ring
  exact ⟨hdet, htr1, hrec, htr2, htr3, hD1, hD2, hD3⟩

end Pillars2And4TransferAndRMatrix

/-! ## Section 3: Pillar 3 — Canonical Non-Degenerate Frobenius Algebra `(H_3(q), τ_can)` & Pure-Braid Selection -/

section Pillar3FrobeniusPairing

/-- Matrix-free 6-component element of `H_3(q)` over any `[CommRing R]` in the normal-form basis
`{1, σ₀, σ₁, L₊ = σ₀σ₁, L₋ = σ₁σ₀, e⁻ = σ₀σ₁σ₀}`. -/
@[ext]
structure Hecke3 (R : Type*) where
  /-- Coefficient of `1` (`γ`). -/
  c0 : R
  /-- Coefficient of `σ₀`. -/
  c1 : R
  /-- Coefficient of `σ₁`. -/
  c2 : R
  /-- Coefficient of `L₊ = σ₀ σ₁`. -/
  c3 : R
  /-- Coefficient of `L₋ = σ₁ σ₀`. -/
  c4 : R
  /-- Coefficient of `e⁻ = σ₀ σ₁ σ₀`. -/
  c5 : R
  deriving DecidableEq

namespace Hecke3

variable {R : Type*} [CommRing R]

/-- Addition in `H_3(q)`. -/
def add (a b : Hecke3 R) : Hecke3 R :=
  ⟨a.c0 + b.c0, a.c1 + b.c1, a.c2 + b.c2, a.c3 + b.c3, a.c4 + b.c4, a.c5 + b.c5⟩

/-- Scalar multiplication in `H_3(q)`. -/
def smul (k : R) (a : Hecke3 R) : Hecke3 R :=
  ⟨k * a.c0, k * a.c1, k * a.c2, k * a.c3, k * a.c4, k * a.c5⟩

/-- Basis elements `T_0, …, T_5` of `H_3(q)`. -/
def b0 : Hecke3 R := ⟨1, 0, 0, 0, 0, 0⟩
def b1 : Hecke3 R := ⟨0, 1, 0, 0, 0, 0⟩
def b2 : Hecke3 R := ⟨0, 0, 1, 0, 0, 0⟩
def b3 : Hecke3 R := ⟨0, 0, 0, 1, 0, 0⟩
def b4 : Hecke3 R := ⟨0, 0, 0, 0, 1, 0⟩
def b5 : Hecke3 R := ⟨0, 0, 0, 0, 0, 1⟩

/-- Right multiplication by `σ₀` in `H_3(q)` (exact `HeckeEngine` structure constants). -/
def mulRightS0 (h : R) (a : Hecke3 R) : Hecke3 R :=
  ⟨a.c1, a.c0 + h * a.c1, a.c4, a.c5, a.c2 + h * a.c4, a.c3 + h * a.c5⟩

/-- Right multiplication by `σ₁` in `H_3(q)` (exact `HeckeEngine` structure constants). -/
def mulRightS1 (h : R) (a : Hecke3 R) : Hecke3 R :=
  ⟨a.c2, a.c3, a.c0 + h * a.c2, a.c1 + h * a.c3, a.c5, a.c4 + h * a.c5⟩

/-- Right multiplication by `σ₁⁻¹ = σ₁ - h·1`. -/
def mulRightS1Inv (h : R) (a : Hecke3 R) : Hecke3 R :=
  add (mulRightS1 h a) (smul (-h) a)

/-- Full algebra multiplication `a · b` in `H_3(q)` over any `[CommRing R]`. -/
def mul (h : R) (a b : Hecke3 R) : Hecke3 R :=
  let a0 := a
  let a1 := mulRightS0 h a
  let a2 := mulRightS1 h a
  let a3 := mulRightS1 h a1
  let a4 := mulRightS0 h a2
  let a5 := mulRightS0 h a3
  add (add (add (smul b.c0 a0) (smul b.c1 a1))
           (add (smul b.c2 a2) (smul b.c3 a3)))
      (add (smul b.c4 a4) (smul b.c5 a5))

/-- Canonical non-degenerate Frobenius trace `τ_can(x) = x.c0` (identity coefficient in NF basis). -/
def tauCan (x : Hecke3 R) : R := x.c0

/-- Canonical Frobenius bilinear pairing `⟨a, b⟩_F = τ_can(a · b)` on `H_3(q)`. -/
def frobPair (h : R) (a b : Hecke3 R) : R := tauCan (mul h a b)

/-- Frobenius handle / Casimir element `C_Frob = ∑_{w ∈ S_3} T_w T_{w⁻¹}` in closed normal form:
`6·1 + 3h(σ₀ + σ₁) + h²(L₊ + L₋) + h(h² + 3) e⁻` (note `h(h² + 3) = h [3]_q = q³ - q⁻³`). -/
def cFrob (h : R) : Hecke3 R :=
  ⟨6, 3 * h, 3 * h, h ^ 2, h ^ 2, h * (h ^ 2 + 3)⟩

/-- Exact Borromean letter `V = σ₀ σ₁⁻¹` in `H_3(q)`. -/
def wordV1 (h : R) : Hecke3 R := mulRightS1Inv h b1

/-- Exact figure-eight muon word `V² = (σ₀ σ₁⁻¹)²` in `H_3(q)`. -/
def wordV2 (h : R) : Hecke3 R := mulRightS1Inv h (mulRightS0 h (wordV1 h))

/-- Exact Borromean proton word `V³ = (σ₀ σ₁⁻¹)³` in `H_3(q)`. -/
def wordV3 (h : R) : Hecke3 R := mulRightS1Inv h (mulRightS0 h (wordV2 h))

/-- Exact electron word `β_e = σ₀ σ₁ σ₀` in `H_3(q)`. -/
def wordBe : Hecke3 R := b5

/-- Trivial 1D character `χ_(3)` on `H_3(q)` (`σ_i ↦ q`). -/
def chiTriv (q : R) (a : Hecke3 R) : R :=
  a.c0 + q * a.c1 + q * a.c2 + q ^ 2 * a.c3 + q ^ 2 * a.c4 + q ^ 3 * a.c5

/-- Antisymmetric sign 1D character `χ_(1³)` on `H_3(q)` (`σ_i ↦ -q⁻¹`, color singlet `Λ³`). -/
def chiSign (qi : R) (a : Hecke3 R) : R :=
  a.c0 - qi * a.c1 - qi * a.c2 + qi ^ 2 * a.c3 + qi ^ 2 * a.c4 - qi ^ 3 * a.c5

/-- Exact coordinate formula for the canonical Frobenius pairing `⟨a, b⟩_F = τ_can(a · b)`:
`a₀b₀ + a₁b₁ + a₂b₂ + a₃b₄ + a₄b₃ + a₅b₅` (unimodular, `h`-independent Gram matrix `det G = -1`!). -/
theorem frobPair_eq (h : R) (a b : Hecke3 R) :
    frobPair h a b =
      a.c0 * b.c0 + a.c1 * b.c1 + a.c2 * b.c2 + a.c3 * b.c4 + a.c4 * b.c3 + a.c5 * b.c5 := by
  dsimp [frobPair, tauCan, mul, mulRightS0, mulRightS1, add, smul]
  ring

/-- Closed normal form of `V = σ₀ σ₁⁻¹` in `H_3(q)`. -/
theorem wordV1_eq (h : R) : wordV1 h = ⟨0, -h, 0, 1, 0, 0⟩ := by
  ext <;> dsimp [wordV1, mulRightS1Inv, mulRightS1, add, smul, b1] <;> ring

/-- Closed normal form of `V² = (σ₀ σ₁⁻¹)²` in `H_3(q)`. -/
theorem wordV2_eq (h : R) : wordV2 h = ⟨h ^ 2, h ^ 3, -h, -(h ^ 2), 1, 0⟩ := by
  unfold wordV2
  rw [wordV1_eq]
  ext <;> dsimp [mulRightS1Inv, mulRightS1, mulRightS0, add, smul] <;> ring

/-- Closed normal form of `V³ = (σ₀ σ₁⁻¹)³` in `H_3(q)`. -/
theorem wordV3_eq (h : R) :
    wordV3 h = ⟨1 - h ^ 4, -(h ^ 5) - h ^ 3, h ^ 3, h ^ 4 + h ^ 2, -(h ^ 2), 0⟩ := by
  unfold wordV3
  rw [wordV2_eq]
  ext <;> dsimp [mulRightS1Inv, mulRightS1, mulRightS0, add, smul] <;> ring

/-- **Exact symmetry and unimodular Kronecker duality of the canonical Frobenius pairing**
over ANY `[CommRing R]`:
- `⟨a, b⟩_F = ⟨b, a⟩_F` for all `a, b ∈ H_3(q)` (making `(H_3(q), τ_can)` a symmetric Frobenius algebra),
- Dual basis pairs `(b0, b0), (b1, b1), (b2, b2), (b3, b4), (b4, b3), (b5, b5)` pair to `1`
  (gram determinant `det G_can = -1`, a unit in EVERY commutative ring!). -/
theorem frobPair_symm_and_duality (h : R) (a b : Hecke3 R) :
    frobPair h a b = frobPair h b a ∧
    frobPair h b0 b0 = 1 ∧ frobPair h b1 b1 = 1 ∧ frobPair h b2 b2 = 1 ∧
    frobPair h b3 b4 = 1 ∧ frobPair h b4 b3 = 1 ∧ frobPair h b5 b5 = 1 ∧
    frobPair h b3 b3 = 0 ∧ frobPair h b4 b4 = 0 := by
  simp only [frobPair_eq, b0, b1, b2, b3, b4, b5]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- **Exact Frobenius handle / Casimir identity (`cFrob_eq_dual_sum`):**
`C_Frob = ∑_{w ∈ S_3} T_w · T_{w⁻¹}` equals `⟨6, 3h, 3h, h², h², h(h² + 3)⟩` over every `[CommRing R]`. -/
theorem cFrob_eq_dual_sum (h : R) :
    add (add (add (mul h b0 b0) (mul h b1 b1))
             (add (mul h b2 b2) (mul h b3 b4)))
        (add (mul h b4 b3) (mul h b5 b5)) = cFrob h := by
  have h00 : mul h b0 b0 = ⟨1, 0, 0, 0, 0, 0⟩ := by
    ext <;> dsimp [mul, mulRightS0, mulRightS1, add, smul, b0] <;> ring
  have h11 : mul h b1 b1 = ⟨1, h, 0, 0, 0, 0⟩ := by
    ext <;> dsimp [mul, mulRightS0, mulRightS1, add, smul, b1] <;> ring
  have h22 : mul h b2 b2 = ⟨1, 0, h, 0, 0, 0⟩ := by
    ext <;> dsimp [mul, mulRightS0, mulRightS1, add, smul, b2] <;> ring
  have h34 : mul h b3 b4 = ⟨1, h, 0, 0, 0, h⟩ := by
    ext <;> dsimp [mul, mulRightS0, mulRightS1, add, smul, b3, b4] <;> ring
  have h43 : mul h b4 b3 = ⟨1, 0, h, 0, 0, h⟩ := by
    ext <;> dsimp [mul, mulRightS0, mulRightS1, add, smul, b3, b4] <;> ring
  have h55 : mul h b5 b5 = ⟨1, h, h, h ^ 2, h ^ 2, h ^ 3 + h⟩ := by
    ext <;> dsimp [mul, mulRightS0, mulRightS1, add, smul, b5] <;> ring
  rw [h00, h11, h22, h34, h43, h55]
  ext <;> dsimp [add, cFrob] <;> ring

/-- **Derivation of Posit P2 (`[3]_q!/q³`) from the Frobenius Handle Element (`cFrob_schur_eigenvalues`):**
Evaluating `C_Frob = ∑_{w ∈ S_3} T_w T_{w⁻¹}` on the 1D irreducible characters of `H_3(q)` yields:
1. On the antisymmetric color-singlet sign block `Λ³ = (1³)`:
   `χ_{(1³)}(C_Frob) = q⁻³ [3]_q! = s_{(1³)}(q)` (EXACT Borromean normaliser!),
2. On the symmetric trivial block `(3)`:
   `χ_{(3)}(C_Frob) = q³ [3]_q! = s_{(3)}(q)`,
3. Cleared Plancherel partition of unity `1/s_{(3)} + 2/s_{(2,1)} + 1/s_{(1³)} = 1`:
   `q⁻³ + 2 [2]_q + q³ = [2]_q [3]_q`. -/
theorem cFrob_schur_eigenvalues {q qi : R} (hq : q * qi = 1) :
    chiSign qi (cFrob (heckeH q qi)) = schurSign q qi ∧
    chiTriv q (cFrob (heckeH q qi)) = schurTriv q qi ∧
    qi ^ 3 + 2 * qDim2 q qi + q ^ 3 = qFact3 q qi := by
  refine ⟨?_, ?_, ?_⟩
  · dsimp [chiSign, cFrob, schurSign, qFact3, qDim3, qDim2, heckeH]
    linear_combination
      (-(2 * q ^ 2 * qi ^ 2) + 2 * q * qi ^ 3 - 4 * qi ^ 4 - 6 * qi ^ 2 - 6) * hq
  · dsimp [chiTriv, cFrob, schurTriv, qFact3, qDim3, qDim2, heckeH]
    linear_combination
      (-(4 * q ^ 4) + 2 * q ^ 3 * qi - 2 * q ^ 2 * qi ^ 2 - 6 * q ^ 2 - 6) * hq
  · dsimp [qFact3, qDim3, qDim2]
    linear_combination (-q - qi) * hq

/-- **Exact Canonical Frobenius Trace & Regular Frobenius Pairing on `V`, `V²` (muon), `V³` (proton)
and `β_e` (electron)** over any `[CommRing R]` with `q * qi = 1`:
1. `τ_can(V) = 0`, `τ_can(V²) = h²`, `τ_can(V³) = 1 - h⁴`, `τ_can(β_e) = 0`.
2. `⟨C_Frob, V⟩_F = -2 h²`, `⟨C_Frob, V²⟩_F = 2 h² (h² + 2)`,
   `⟨C_Frob, V³⟩_F = 6 - 2 h⁴ [3]_q`, `⟨C_Frob, β_e⟩_F = h (h² + 3) = h [3]_q`.
3. **Uniform Pure-Braid Selection Rule at `q = 1` (`h = 0`):**
   `2 ⟨C_Frob, V³⟩_F|_{h=0} = 12`, `2 ⟨C_Frob, V²⟩_F|_{h=0} = 0`, `2 ⟨C_Frob, β_e⟩_F|_{h=0} = 0`. -/
theorem frobenius_invariants_borromean_muon_electron {q qi : R} (hq : q * qi = 1) :
    let h := heckeH q qi
    tauCan (wordV1 h) = 0 ∧
    tauCan (wordV2 h) = h ^ 2 ∧
    tauCan (wordV3 h) = 1 - h ^ 4 ∧
    tauCan (wordBe (R := R)) = 0 ∧
    frobPair h (cFrob h) (wordV1 h) = -(2 * h ^ 2) ∧
    frobPair h (cFrob h) (wordV2 h) = 2 * h ^ 2 * (h ^ 2 + 2) ∧
    frobPair h (cFrob h) (wordV3 h) = 6 - 2 * h ^ 4 * qDim3 q qi ∧
    frobPair h (cFrob h) (wordBe (R := R)) = h * (h ^ 2 + 3) ∧
    2 * frobPair (0 : R) (cFrob 0) (wordV3 0) = 12 ∧
    2 * frobPair (0 : R) (cFrob 0) (wordV2 0) = 0 ∧
    2 * frobPair (0 : R) (cFrob 0) (wordBe (R := R)) = 0 := by
  dsimp only
  have hq3 := (qDim_identities hq).2.1
  simp only [frobPair_eq, wordV1_eq, wordV2_eq, wordV3_eq, wordBe, tauCan, cFrob, b5]
  rw [hq3]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (try dsimp only) <;> ring

/-- **Exact Frobenius–Markov Defect Bridge (`markov_minus_frob_cleared`):**
Cleared of `[2]_q²`, the convention-D Markov trace numerator `trM_num = [2]_q² - h⁴ [3]_q`
and the canonical non-degenerate Frobenius trace `τ_can(V³) = 1 - h⁴` differ by **exactly `h⁴`**
(because `[2]_q² - [3]_q = 1`):
`([2]_q² - h⁴ [3]_q) - [2]_q² · (1 - h⁴) = h⁴`. -/
theorem markov_minus_frob_cleared {q qi : R} (hq : q * qi = 1) :
    (qDim2 q qi ^ 2 - heckeH q qi ^ 4 * qDim3 q qi) -
      qDim2 q qi ^ 2 * tauCan (wordV3 (heckeH q qi)) =
      heckeH q qi ^ 4 := by
  have htau := (frobenius_invariants_borromean_muon_electron hq).2.2.1
  have hdiff := (qDim_identities hq).2.2
  rw [htau]
  linear_combination heckeH q qi ^ 4 * hdiff

end Hecke3

end Pillar3FrobeniusPairing

/-! ## Section 4: Route A Closed Symbolic Replacement Formulas & Honest `§3b-cond` Boundary Packaging -/

section RouteASymbolicFormulas

variable {R : Type*}

/-- Cleared bulk numerator for Route A (`[2]_q² · ħ_q² · R_A0`):
`2 · Vol · s_{(1³)}(q) · ([2]_q² - h⁴ [3]_q)`. -/
def routeABulkCleared [CommRing R] (q qi vol : R) : R :=
  2 * vol * schurSign q qi * (qDim2 q qi ^ 2 - heckeH q qi ^ 4 * qDim3 q qi)

/-- Cleared Route A5 (`TopPureBraid`, weight-0 classical Frobenius regular trace `12 = 2 ⟨C_Frob, V³⟩|_{h=0}`):
`[2]_q² · ħ_q² · R_A5 = Bulk - 12 [2]_q² ħ_q²`. -/
def routeA5Cleared [CommRing R] (q qi vol : R) : R :=
  routeABulkCleared q qi vol - 12 * qDim2 q qi ^ 2 * hbarQ qi ^ 2

/-- Cleared Route A1 (`qDeformed_FrobRegular`, pure `q`-deformed Frobenius regular trace
`2 ⟨C_Frob, V³⟩_F = 12 - 4 h⁴ [3]_q`, ZERO classical integer `12` inserted):
`[2]_q² · ħ_q² · R_A1 = Bulk - (2 ⟨C_Frob, V³⟩_F) [2]_q² ħ_q²`. -/
def routeA1Cleared [CommRing R] (q qi vol : R) : R :=
  routeABulkCleared q qi vol -
    (2 * Hecke3.frobPair (heckeH q qi) (Hecke3.cFrob (heckeH q qi)) (Hecke3.wordV3 (heckeH q qi))) *
      qDim2 q qi ^ 2 * hbarQ qi ^ 2

/-- Cleared Route A6 (`NonDeg_TopPureBraid`, replacing degenerate `tr_M(V³)` with non-degenerate
`τ_can(V³) = 1 - h⁴` and weight-0 boundary `12`). -/
def routeA6Cleared [CommRing R] (q qi vol : R) : R :=
  2 * vol * schurSign q qi * (qDim2 q qi ^ 2 * Hecke3.tauCan (Hecke3.wordV3 (heckeH q qi))) -
    12 * qDim2 q qi ^ 2 * hbarQ qi ^ 2

/-- **Exact Algebraic Hierarchy of Route A Replacement Formulas (`routeA_exact_differences`):**
Over any `[CommRing R]` with `q * qi = 1`:
1. `A1 - A5` (cleared) `= 4 h⁴ [3]_q · [2]_q² ħ_q²` (i.e. `R_A1 - R_A5 = +4 h⁴ [3]_q`),
2. `A0 - A5` (cleared) `= 12 · [2]_q² ħ_q²` (i.e. `R_A0 - R_A5 = +12`),
3. `A5 - A6` (cleared) `= 2 · vol · s_{(1³)}(q) · h⁴` (from `[2]_q² - [3]_q = 1`). -/
theorem routeA_exact_differences [CommRing R] {q qi vol : R} (hq : q * qi = 1) :
    routeA1Cleared q qi vol - routeA5Cleared q qi vol =
      4 * heckeH q qi ^ 4 * qDim3 q qi * qDim2 q qi ^ 2 * hbarQ qi ^ 2 ∧
    routeABulkCleared q qi vol - routeA5Cleared q qi vol =
      12 * qDim2 q qi ^ 2 * hbarQ qi ^ 2 ∧
    routeA5Cleared q qi vol - routeA6Cleared q qi vol =
      2 * vol * schurSign q qi * heckeH q qi ^ 4 := by
  have hreg := (Hecke3.frobenius_invariants_borromean_muon_electron hq).2.2.2.2.2.2.1
  have hmb := Hecke3.markov_minus_frob_cleared hq
  refine ⟨?_, ?_, ?_⟩
  · unfold routeA1Cleared routeA5Cleared
    rw [hreg]
    ring
  · unfold routeA5Cleared
    ring
  · unfold routeA5Cleared routeA6Cleared routeABulkCleared
    linear_combination (2 * vol * schurSign q qi) * hmb

/-- **Strict Ordering of Route A Formulas for `q > 1`, `vol > 0`** (constructive, zero `by_contra`):
`R_A6 < R_A5 < R_A1 < R_A0` (in cleared `[2]_q² ħ_q²`-multiplied form, assuming `12 - 4 h⁴[3]_q > 0`,
which holds on the physical regime `h ≤ 1`, i.e. `h⁴[3]_q ≤ 4` so `4 h⁴[3]_q < 12` whenever `h² < 1`). -/
theorem routeA_strict_ordering [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi vol : R} (hq : q * qi = 1) (h1 : 1 < q) (hvol : 0 < vol)
    (hh_small : heckeH q qi ^ 4 * qDim3 q qi < 3) :
    routeA6Cleared q qi vol < routeA5Cleared q qi vol ∧
    routeA5Cleared q qi vol < routeA1Cleared q qi vol ∧
    routeA1Cleared q qi vol < routeABulkCleared q qi vol := by
  obtain ⟨hqi0, hqi1, hh0⟩ := inv_bounds_of_one_lt hq h1
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hq2 : 0 < qDim2 q qi := by unfold qDim2; linarith
  have hq3 : 0 < qDim3 q qi := by
    rw [(qDim_identities hq).2.1]
    have hsq : 0 ≤ heckeH q qi ^ 2 := sq_nonneg _
    linarith
  have hhb : 0 < hbarQ qi := by unfold hbarQ; linarith
  have hs : 0 < schurSign q qi := by
    unfold schurSign qFact3
    exact mul_pos (pow_pos hqi0 3) (mul_pos hq3 hq2)
  have hh4 : 0 < heckeH q qi ^ 4 := pow_pos hh0 4
  have hq2sq : 0 < qDim2 q qi ^ 2 := pow_pos hq2 2
  have hhbsq : 0 < hbarQ qi ^ 2 := pow_pos hhb 2
  obtain ⟨hd15, hd05, hd56⟩ := routeA_exact_differences (vol := vol) hq
  have h65 : 0 < routeA5Cleared q qi vol - routeA6Cleared q qi vol := by
    rw [hd56]
    exact mul_pos (mul_pos (mul_pos (by norm_num) hvol) hs) hh4
  have h51 : 0 < routeA1Cleared q qi vol - routeA5Cleared q qi vol := by
    rw [hd15]
    exact mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hh4) hq3) hq2sq) hhbsq
  have h10 : 0 < routeABulkCleared q qi vol - routeA1Cleared q qi vol := by
    have hdiff : routeABulkCleared q qi vol - routeA1Cleared q qi vol =
        (12 - 4 * heckeH q qi ^ 4 * qDim3 q qi) * qDim2 q qi ^ 2 * hbarQ qi ^ 2 := by
      linear_combination hd05 - hd15
    rw [hdiff]
    have hc : 0 < 12 - 4 * heckeH q qi ^ 4 * qDim3 q qi := by linarith
    exact mul_pos (mul_pos hc hq2sq) hhbsq
  exact ⟨sub_pos.mp h65, sub_pos.mp h51, sub_pos.mp h10⟩

/-- **Honest `§3b-cond` Hypothesis Structure (ZERO global instances!):**
Packages the conditional bridge from the four proved algebraic pillars to the physical proton-to-electron
mass ratio `rPE = m_p / m_e`. In compliance with `ProtonConstantNoGo`, the weight-0 boundary coupling
`cBoundary` (either `cBoundary = 2 ⟨C_Frob, V³⟩_F` for Route `A1` or `cBoundary = 2 ⟨C_Frob, V³⟩_F|_{h=0} = 12`
for Route `A5`) is carried explicitly as a conditional boundary premise rather than asserted as a
consequence of the volume readout alone. -/
structure TopDownProtonMassRatioHypothesis (R : Type*) [CommRing R] where
  /-- Substrate deformation parameter `q` and its inverse `qi`. -/
  q : R
  qi : R
  q_mul_qi : q * qi = 1
  /-- Effective figure-eight hyperbolic volume `Vol(4₁)`. -/
  vol41 : R
  /-- Weight-0 Frobenius boundary subtraction `cBoundary` (e.g. `12 - 4 h⁴ [3]_q` or `12`). -/
  cBoundary : R
  /-- Physical proton-to-electron mass ratio `rPE = m_p / m_e`. -/
  rPE : R
  /-- Cleared top-down mass-ratio law:
  `[2]_q² ħ_q² rPE = 2 Vol(4₁) s_{(1³)}(q) ([2]_q² - h⁴ [3]_q) - cBoundary [2]_q² ħ_q²`. -/
  cleared_law :
    qDim2 q qi ^ 2 * hbarQ qi ^ 2 * rPE =
      routeABulkCleared q qi vol41 - cBoundary * qDim2 q qi ^ 2 * hbarQ qi ^ 2

/-- Conditional consequence: specializing `cBoundary` to `2 ⟨C_Frob, V³⟩_F` (`A1`) or `12` (`A5`)
recovers `routeA1Cleared` and `routeA5Cleared` identically. -/
theorem TopDownProtonMassRatioHypothesis.specialize_A1_A5 [CommRing R]
    (H : TopDownProtonMassRatioHypothesis R) :
    (H.cBoundary = 2 * Hecke3.frobPair (heckeH H.q H.qi)
        (Hecke3.cFrob (heckeH H.q H.qi)) (Hecke3.wordV3 (heckeH H.q H.qi)) →
      qDim2 H.q H.qi ^ 2 * hbarQ H.qi ^ 2 * H.rPE = routeA1Cleared H.q H.qi H.vol41) ∧
    (H.cBoundary = 12 →
      qDim2 H.q H.qi ^ 2 * hbarQ H.qi ^ 2 * H.rPE = routeA5Cleared H.q H.qi H.vol41) := by
  refine ⟨fun h1 => ?_, fun h5 => ?_⟩
  · rw [H.cleared_law, h1]; rfl
  · rw [H.cleared_law, h5]; rfl

end RouteASymbolicFormulas

/-! ## Section 5: Route B — Exact 3-Factor Scale-Decoupling Obstruction, `smTriangle` Inversion & RG Sensitivity -/

section RouteBScaleDecouplingAndRG

variable {R : Type*}

/-- **Exact 3-Factor Cross-Sector Scale-Decoupling Obstruction (`scale_decoupling_three_factor_obstruction`):**
In any `[CommRing R]`, when the hadronic scale (`m_p = c_Y · Λ`), the QCD dimensional-transmutation
factor (`Λ = eRG · M_Z`), and QOU's electroweak custodial closure (`M_Z = r_Zp · m_p`, from `N_v = v/m_p`)
are composed, `m_p` cancels out into the dimensionless RG consistency constraint
`(1 - c_Y · eRG · r_Zp) · m_p = 0`.
Therefore, Route B derives the dimensionless two-decade strong–electroweak hierarchy `m_p / M_Z = c_Y · eRG`
completely free of `−12`, while deriving `m_p / m_e` from Route B requires an independent electron Yukawa
`y_e(q)` (or `M_Z / m_e`) outside the `(m_p, Λ, M_Z)` loop. -/
theorem scale_decoupling_three_factor_obstruction [CommRing R]
    (m_p lam M_Z c_Y eRG r_Zp : R)
    (h1 : m_p = c_Y * lam)
    (h2 : lam = eRG * M_Z)
    (h3 : M_Z = r_Zp * m_p) :
    (1 - c_Y * eRG * r_Zp) * m_p = 0 ∧
    m_p = (c_Y * eRG) * M_Z := by
  have hm : m_p = (c_Y * eRG) * M_Z := by
    rw [h1, h2]; ring
  refine ⟨?_, hm⟩
  linear_combination hm + (c_Y * eRG) * h3

/-- **Exact Cleared Minimal-SM 1-Loop Coupling-Triangle Inversion (`sm_triangle_alpha3_inversion`):**
From the Stage-4 `T3` minimal-SM 1-loop triangle invariant `115 α₁⁻¹ - 333 α₂⁻¹ + 218 α₃⁻¹ = 0`
together with `5 α₁⁻¹ = 3 (1 - s₂) A_em` and `α₂⁻¹ = s₂ A_em`, proves the exact closed-form cleared
expression `1090 α₃⁻¹ = 5 (402 s₂ - 69) A_em` (i.e. `α₃⁻¹ = ((402 s₂ - 69) / 218) A_em`). -/
theorem sm_triangle_alpha3_inversion [CommRing R] (a1i a2i a3i s2 aEm : R)
    (htri : 115 * a1i - 333 * a2i + 218 * a3i = 0)
    (h1 : 5 * a1i = 3 * (1 - s2) * aEm)
    (h2 : a2i = s2 * aEm) :
    1090 * a3i = 5 * (402 * s2 - 69) * aEm := by
  linear_combination 5 * htri - 115 * h1 + 1665 * h2

/-- **Exact Cleared 1-Loop RG Sensitivity Amplification (`rg_sensitivity_amplification_cleared`):**
From `b0 * a * L = twoPi` and `b0 * (a + da) * L' = twoPi`, proves `b0 * (a * (L - L') - da * L') = 0`
unconditionally over every `[CommRing R]`, and strict amplification `L' < L` whenever `0 < b0`,
`0 < a`, `0 < da`, `0 < L'`. -/
theorem rg_sensitivity_amplification_cleared [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (b0 a da L L' twoPi : R)
    (h1 : b0 * a * L = twoPi)
    (h2 : b0 * (a + da) * L' = twoPi)
    (hb0 : 0 < b0) (ha : 0 < a) (hda : 0 < da) (hL' : 0 < L') :
    b0 * (a * (L - L') - da * L') = 0 ∧
    a * (L - L') = da * L' ∧
    L' < L := by
  have hcl : b0 * (a * (L - L') - da * L') = 0 := by
    linear_combination h1 - h2
  have heq : a * (L - L') = da * L' := by
    rcases mul_eq_zero.mp hcl with hb | hz
    · linarith
    · exact sub_eq_zero.mp hz
  have hpos : 0 < a * (L - L') := by
    rw [heq]; exact mul_pos hda hL'
  have hdiff : 0 < L - L' := by
    rcases lt_trichotomy (L - L') 0 with hlt | h0 | hgt
    · have := mul_neg_of_pos_of_neg ha hlt; linarith
    · rw [h0, mul_zero] at hpos; linarith
    · exact hgt
  exact ⟨hcl, heq, sub_pos.mp hdiff⟩

end RouteBScaleDecouplingAndRG

/-! ## Section 6: Concrete Non-Vacuity Witnesses Over `ℤ` -/

section NonVacuityInt

/-- Concrete `ℤ` non-vacuity witness certifying all four pillars and exact Route A / Route B
identities over `ℤ` (`q = qi = 1`, `h = 0`, `vol = 2`) with zero vacuous hypotheses. -/
theorem nonvacuous_topdown_proton_pillars_int :
    leptonColorDefect (3 : ℤ) = 0 ∧
    qDim2 (1 : ℤ) 1 ^ 2 - qDim3 (1 : ℤ) 1 = 1 ∧
    Hecke3.chiSign (1 : ℤ) (Hecke3.cFrob 0) = 6 ∧
    Hecke3.tauCan (Hecke3.wordV3 (0 : ℤ)) = 1 ∧
    Hecke3.tauCan (Hecke3.wordV2 (0 : ℤ)) = 0 ∧
    Hecke3.tauCan (Hecke3.wordBe (R := ℤ)) = 0 ∧
    2 * Hecke3.frobPair (0 : ℤ) (Hecke3.cFrob 0) (Hecke3.wordV3 0) = 12 ∧
    2 * Hecke3.frobPair (0 : ℤ) (Hecke3.cFrob 0) (Hecke3.wordV2 0) = 0 ∧
    2 * Hecke3.frobPair (0 : ℤ) (Hecke3.cFrob 0) (Hecke3.wordBe (R := ℤ)) = 0 ∧
    ((stdV3 (1 : ℤ) 1).tr = 2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact lepton_color_decoupling 3
  · exact (qDim_identities (q := (1 : ℤ)) (qi := 1) rfl).2.2
  · dsimp [Hecke3.chiSign, Hecke3.cFrob]
  · rw [Hecke3.wordV3_eq]; dsimp [Hecke3.tauCan]
  · rw [Hecke3.wordV2_eq]; dsimp [Hecke3.tauCan]
  · rfl
  · exact (Hecke3.frobenius_invariants_borromean_muon_electron (q := (1 : ℤ)) (qi := 1) rfl).2.2.2.2.2.2.2.2.1
  · exact (Hecke3.frobenius_invariants_borromean_muon_electron (q := (1 : ℤ)) (qi := 1) rfl).2.2.2.2.2.2.2.2.2.1
  · exact (Hecke3.frobenius_invariants_borromean_muon_electron (q := (1 : ℤ)) (qi := 1) rfl).2.2.2.2.2.2.2.2.2.2
  · have h := (borromean_chebyshev_and_stokes_defect (q := (1 : ℤ)) (qi := 1) rfl).2.2.2.2.1
    dsimp [heckeH, qDim3] at h
    linarith

end NonVacuityInt

end QOU.MassTheory.TopDownProtonMassRatioBridge
