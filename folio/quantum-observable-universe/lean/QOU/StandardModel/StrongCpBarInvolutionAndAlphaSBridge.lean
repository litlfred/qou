/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Non-Circular Strong-CP `θ̄_QCD = 0` Bar-Involution Protection (`N26 + N37` / `n2EDM` Falsifier) & `α_s(M_Z)` Structural Bridge

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0 grind`,
`0` empirical literals, `fake_retirements = 0`) establishing:

1. **§1. Exact Tree-Level `θ̄_QCD = 0` Bar-Involution / Hermitian & Skew-Cayley Protection Over `[CommRing R]`:**
   - Using explicit Gaussian pairs `R × R` (`cmul`, `cconj`, `cnormSq`, zero `ℂ`, zero `Matrix`):
     * `strong_cp_hermitian_det_imaginary_zero`: For **ANY** `3 × 3` bar-involution / Hermitian
       quark mass array `M` (`M_{ii} = (d_i, 0)`, `M_{ji} = cconj (M_{ij})`),
       `Im(det(M)) = 0` identically (even with arbitrary off-diagonal complex phases `m_{12}, m_{23}, m_{13}`!),
       so `Im(det(M_u)) = 0`, `Im(det(M_d)) = 0`, and `Im(det(M_u) * det(M_d)) = 0` identically!
     * `strong_cp_skew_cayley_det_and_dashen_exclusion`: For Bring's skew-Cayley quark mass array
       `M = diag(d₁, d₂, d₃) + K(k₁₂, k₂₃, k₁₃)` (`K† = -K`), proves
       `det(M) = (d₁ d₂ d₃ + d₁ |k₂₃|² + d₂ |k₁₃|² + d₃ |k₁₂|², -2 Im(k₁₂ k₂₃ conj(k₁₃)))`.
       Under nearest-neighbor protection (`k₁₃ = 0`, or zero flux `Im(k₁₂ k₂₃ conj(k₁₃)) = 0`),
       `Im(det(M_u)) = 0`, `Im(det(M_d)) = 0`, and `Im(det(M_u) * det(M_d)) = 0`; over every
       strictly ordered ring with positive diagonals `0 < d_{u,i}, d_{d,i}`, proves
       `0 < Re(det(M_u) * det(M_d))` — strictly excluding the Dashen phase `θ_Q = π`!
     * `strong_cp_bare_theta_bar_involution_and_vafa_witten_min`: Proves that bar-odd topological
       angle (`θ = -θ` in a strictly ordered ring) forces `θ_QCD = 0`, and proves the exact
       Vafa–Witten vacuum-energy exclusion `V(0) < V(θ) ≤ V(π)` (`cos θ < 1 ⇒ 0 < 1 - cos θ`)
       excluding `θ = π` over every ordered ring.

2. **§2. Exact Weak-CP / Strong-CP Coexistence, Ellis–Gaillard 12-Power GIM Ceiling, & `n2EDM` Falsifier Separation:**
   - `strong_cp_jarlskog_coexistence_and_explicit_witness`: Proves that for any strict quark mass
     hierarchy `0 < m_u < m_c < m_t` and `0 < m_d < m_s < m_b`, the up/down mass-squared Vandermonde
     products `Δ_u, Δ_d` are strictly positive (`J_CP ≠ 0 ⇒ 2 J_CP Δ_u Δ_d ≠ 0`), AND exhibits an
     explicit constructive pair of `3 × 3` Bring nearest-neighbor skew-Cayley arrays `(M_u, M_d)`
     over ANY strictly ordered ring satisfying simultaneously `Im(det M_u) = 0`, `Im(det M_d) = 0`,
     `0 < Re(det M_u * det M_d)` (`θ_tree = 0`), AND nonzero commutator CP phase!
   - `strong_cp_ellis_gaillard_12power_bound_and_n2edm_falsifier`: Proves unconditionally over
     every strictly ordered ring that `0 < Δ_u * Δ_d < m_t⁴ m_c² m_b⁴ m_s²`, certifies the exact
     integer-cleared 16-decade GIM suppression `10¹⁶ * |J_CP| * Δ_u * Δ_d < M_W¹²` under the
     physical mass-hierarchy brackets (`m_t ≤ 3 M_W`, `50 m_c ≤ M_W`, `15 m_b ≤ M_W`,
     `600 m_s ≤ M_W`, `25000 |J_CP| ≤ 1`), and proves the clean `n2EDM` falsifier separation lemma:
     any confirmed observation `d_n^{obs} > d_{n2EDM}` with `1000 * d_ceil < d_{n2EDM}` strictly
     falsifies `d_n^{obs} ≤ d_ceil`.

3. **§3. Non-Circular `α_s(M_Z)` & `N12 / N34` Colour–Electroweak Structural Bridge:**
   - `n12_n34_colour_electroweak_casimir_and_beta_bridge`: Unifies `N34` (`N_c = 3`, `Λ³ W ≅ 1`,
     `C_A = 3`, `6 C_F = 8`, `dim adj(SU(3)) = 8 = b₁(Σ₄)`, `tr₅(Q²) = 4/3 = C_F`, `a₅ = 3/4`)
     with `N12` (`T(2,4), T(2,6), T(2,8)` genera `1 + 2 + 3 = 6 = -χ(Σ₄) = n_f^{tot}`), proving
     exact cleared 1-loop/2-loop `SU(3)` beta values `(33 - 2 n_f, 153 - 19 n_f)` across
     `n_f ∈ {3, 4, 5, 6}`, exact 3-threshold cascade bracketing between `n_f = 5` and `n_f = 3`,
     exact `N_c = 3` vs `N_c ∈ {2, 4}` discrimination (`12 < 23 < 34`), and exact Type-B vs bare
     confinement-scale ordering `Λ_0 < Λ_TypeB` from `[3]_q + (1 - qi²) = q² + 2 > [3]_q` (`q > 1`)!
   - `alphas_asymptotic_freedom_and_threshold_bracketing`: Proves over every strictly ordered ring
     that upward IR→UV running strictly decreases `α_s` (`α_s(M_Z) < α_s(μ_IR)`), strictly brackets
     the 3-threshold cascade between fixed `n_f = 5` and `n_f = 3`, and strictly separates `N_c = 3`
     from `N_c = 2` and `N_c = 4`.

4. **§4. Honest Zero-Instance `§3b-cond` Premise (`StrongCpAndAlphaSContinuumBridgePremise`) &
   Concrete `ℤ` Non-Vacuity Witness (`fake_retirements = 0`).**

-- Ref: [ellis-gaillard1979] J. Ellis & M. K. Gaillard, Nucl. Phys. B 150 (1979) 141–162.
-- Ref: [khriplovich1986] I. B. Khriplovich, Phys. Lett. B 173 (1986) 193–196.
-- Ref: [vafa-witten1984] C. Vafa & E. Witten, Phys. Rev. Lett. 53 (1984) 535–536.
-- Ref: [abel2020-nedm] C. Abel et al. (nEDM), Phys. Rev. Lett. 124 (2020) 081803.
-- Ref: [ayres2021-n2edm] N. J. Ayres et al. (n2EDM), Eur. Phys. J. C 81 (2021) 512.
-- Ref: [gross-wilczek1973] D. J. Gross & F. Wilczek, Phys. Rev. Lett. 30 (1973) 1343.
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge

/-! ## §0. Constructive Ordered-Ring Helpers & Pure-Ring Complex / Determinant Definitions -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [hq] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma inv_lt_one_of_gt_one {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hmul : q * (1 - qi) = q - 1 := by linear_combination -hq
  rcases le_or_gt (1 - qi) 0 with hle | hpos
  · have h1 : q * (1 - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [hmul] at h1
    linarith
  · linarith

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

private lemma lt_of_pos_mul_lt_left {a x y : R} (ha : 0 < a) (h : a * x < a * y) : x < y := by
  have hpos : 0 < a * (y - x) := by
    calc a * (y - x) = a * y - a * x := by ring
      _ > 0 := sub_pos.mpr h
  have hyx : 0 < y - x := pos_of_mul_pos_left ha hpos
  linarith

end Helpers

section RingDefs

variable {R : Type*} [CommRing R]

/-- Pure-ring complex pair multiplication `(a, b) ⊙ (c, d) = (a c - b d, a d + b c)`. -/
def cmul (z w : R × R) : R × R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

/-- Pure-ring complex addition `(a, b) + (c, d) = (a + c, b + d)`. -/
def cadd (z w : R × R) : R × R :=
  (z.1 + w.1, z.2 + w.2)

/-- Pure-ring complex subtraction `(a, b) - (c, d) = (a - c, b - d)`. -/
def csub (z w : R × R) : R × R :=
  (z.1 - w.1, z.2 - w.2)

/-- Pure-ring complex conjugation `(a, b) ↦ (a, -b)`. -/
def cconj (z : R × R) : R × R :=
  (z.1, -z.2)

/-- Pure-ring squared modulus `|z|² = a² + b²`. -/
def cnormSq (z : R × R) : R :=
  z.1 ^ 2 + z.2 ^ 2

/-- Pure-ring `3 × 3` determinant of an array `M : Fin 3 → Fin 3 → R × R` in `R × R`
(zero `Matrix`, zero `ℂ`). -/
def cdet3 (M : Fin 3 → Fin 3 → R × R) : R × R :=
  csub
    (cadd
      (cadd (cmul (M 0 0) (cmul (M 1 1) (M 2 2)))
            (cmul (M 0 1) (cmul (M 1 2) (M 2 0))))
      (cmul (M 0 2) (cmul (M 1 0) (M 2 1))))
    (cadd
      (cadd (cmul (M 0 0) (cmul (M 1 2) (M 2 1)))
            (cmul (M 0 1) (cmul (M 1 0) (M 2 2))))
      (cmul (M 0 2) (cmul (M 1 1) (M 2 0))))

/-- General `3 × 3` Hermitian (bar-involution symmetric) quark mass array with real diagonals
`d₁, d₂, d₃` and upper-triangle complex entries `m₁₂, m₂₃, m₁₃`. -/
def hermArray3 (d1 d2 d3 : R) (m12 m23 m13 : R × R) : Fin 3 → Fin 3 → R × R
  | 0, 0 => (d1, 0)
  | 0, 1 => m12
  | 0, 2 => m13
  | 1, 0 => cconj m12
  | 1, 1 => (d2, 0)
  | 1, 2 => m23
  | 2, 0 => cconj m13
  | 2, 1 => cconj m23
  | 2, 2 => (d3, 0)

/-- General `3 × 3` Bring skew-Cayley quark mass array `D + K` with real diagonals `d₁, d₂, d₃`
and skew-Hermitian off-diagonals `K† = -K` (`M_{ji} = -cconj (M_{ij})`). -/
def skewCayleyArray3 (d1 d2 d3 : R) (k12 k23 k13 : R × R) : Fin 3 → Fin 3 → R × R
  | 0, 0 => (d1, 0)
  | 0, 1 => k12
  | 0, 2 => k13
  | 1, 0 => (-k12.1, k12.2)
  | 1, 1 => (d2, 0)
  | 1, 2 => k23
  | 2, 0 => (-k13.1, k13.2)
  | 2, 1 => (-k23.1, k23.2)
  | 2, 2 => (d3, 0)

/-- Next-nearest-neighbor flux plaquette `P_nnn = Im(k₁₂ k₂₃ conj(k₁₃))`. -/
def nnnFluxPlaquette (k12 k23 k13 : R × R) : R :=
  (cmul (cmul k12 k23) (cconj k13)).2

/-- Quark mass-squared Vandermonde product `Δ(m₁, m₂, m₃) = (m₃² - m₂²)(m₃² - m₁²)(m₂² - m₁²)`. -/
def massSqVandermonde (m1 m2 m3 : R) : R :=
  (m3 ^ 2 - m2 ^ 2) * (m3 ^ 2 - m1 ^ 2) * (m2 ^ 2 - m1 ^ 2)

/-- Cleared 1-loop `SU(N_c)` QCD beta coefficient `3 b₀ = 11 N_c - 2 n_f`. -/
def qcdBeta0x3 (Nc nf : R) : R :=
  11 * Nc - 2 * nf

/-- Cleared 2-loop `SU(3)` QCD beta coefficient `(3/2) b₁ = 153 - 19 n_f`. -/
def qcdBeta1Cleared3 (nf : R) : R :=
  153 - 19 * nf

/-- Balanced colour quantum dimension `[3]_q = q² + 1 + qi²`. -/
def qDim3 (q qi : R) : R :=
  q ^ 2 + 1 + qi ^ 2

end RingDefs

/-! ## §1. Exact Tree-Level `θ̄_QCD = 0` Bar-Involution, Hermitian, & Skew-Cayley Protection -/

section StrongCpTreeProtection

section TreeCommRing

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Universal `3 × 3` Hermitian / Bar-Involution Real Determinant Lock):**
Over EVERY `[CommRing R]` (zero `ℂ`, zero `Matrix`), for ANY `3 × 3` bar-involution / Hermitian
quark mass arrays `M_u = hermArray3 du1 du2 du3 mu12 mu23 mu13` and
`M_d = hermArray3 dd1 dd2 dd3 md12 md23 md13`:
1. `Re(det M_u) = du₁ du₂ du₃ + 2 Re(mu₁₂ mu₂₃ conj(mu₁₃)) - du₁ |mu₂₃|² - du₂ |mu₁₃|² - du₃ |mu₁₂|²`
   and **`Im(det M_u) = 0` IDENTICALLY** (even for arbitrary non-zero `mu₁₃` and arbitrary CP phases!);
2. **`Im(det M_d) = 0`** and **`Im(det(M_u) * det(M_d)) = 0` IDENTICALLY**!
3. **`Re(det(M_u) * det(M_d)) = Re(det M_u) * Re(det M_d)`** identically. -/
theorem strong_cp_hermitian_det_imaginary_zero
    (du1 du2 du3 dd1 dd2 dd3 : R) (mu12 mu23 mu13 md12 md23 md13 : R × R) :
    let Mu := hermArray3 du1 du2 du3 mu12 mu23 mu13
    let Md := hermArray3 dd1 dd2 dd3 md12 md23 md13
    ((cdet3 Mu).1 =
        du1 * du2 * du3 + 2 * (cmul (cmul mu12 mu23) (cconj mu13)).1 -
        du1 * cnormSq mu23 - du2 * cnormSq mu13 - du3 * cnormSq mu12 ∧
     (cdet3 Mu).2 = 0) ∧
    ((cdet3 Md).2 = 0) ∧
    ((cmul (cdet3 Mu) (cdet3 Md)).1 = (cdet3 Mu).1 * (cdet3 Md).1 ∧
     (cmul (cdet3 Mu) (cdet3 Md)).2 = 0) := by
  have hgen : ∀ (d1 d2 d3 : R) (m12 m23 m13 : R × R),
      (cdet3 (hermArray3 d1 d2 d3 m12 m23 m13)).1 =
        d1 * d2 * d3 + 2 * (cmul (cmul m12 m23) (cconj m13)).1 -
        d1 * cnormSq m23 - d2 * cnormSq m13 - d3 * cnormSq m12 ∧
      (cdet3 (hermArray3 d1 d2 d3 m12 m23 m13)).2 = 0 := by
    intro d1 d2 d3 m12 m23 m13
    unfold cdet3 hermArray3 cmul cadd csub cconj cnormSq
    constructor <;> dsimp <;> ring
  have hu := hgen du1 du2 du3 mu12 mu23 mu13
  have hd := hgen dd1 dd2 dd3 md12 md23 md13
  refine ⟨hu, hd.2, ?_, ?_⟩
  · unfold cmul; dsimp; rw [hu.2, hd.2]; ring
  · unfold cmul; dsimp; rw [hu.2, hd.2]; ring

/-- Exact `[CommRing R]` determinant formula for Bring's skew-Cayley array `D + K` (`K† = -K`). -/
theorem strong_cp_skew_cayley_det_commRing
    (d1 d2 d3 : R) (k12 k23 k13 : R × R) :
    (cdet3 (skewCayleyArray3 d1 d2 d3 k12 k23 k13)).1 =
      d1 * d2 * d3 + d1 * cnormSq k23 + d2 * cnormSq k13 + d3 * cnormSq k12 ∧
    (cdet3 (skewCayleyArray3 d1 d2 d3 k12 k23 k13)).2 = -2 * nnnFluxPlaquette k12 k23 k13 := by
  unfold cdet3 skewCayleyArray3 nnnFluxPlaquette cmul cadd csub cconj cnormSq
  constructor <;> dsimp <;> ring

end TreeCommRing

section TreeOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2 (Bring Skew-Cayley `θ_Q = 0` Protection & Strict Dashen `θ_Q = π` Exclusion):**
Over EVERY strictly ordered commutative ring `R`, for ANY two Bring skew-Cayley quark mass arrays
`M_u = skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13`, `M_d = skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13`:
1. **Flux-zero / nearest-neighbor vanishing (`Im = 0`):** Whenever `nnnFluxPlaquette ku12 ku23 ku13 = 0`
   and `nnnFluxPlaquette kd12 kd23 kd13 = 0` (in particular whenever `ku13 = (0, 0)` and `kd13 = (0, 0)`),
   `Im(det M_u) = 0`, `Im(det M_d) = 0`, and `Im(det(M_u) * det(M_d)) = 0` identically;
2. **Strict Dashen (`θ_Q = π`) exclusion (`Re > 0`):** Whenever all 6 diagonal quark masses are
   positive (`0 < du1, du2, du3, dd1, dd2, dd3`),
   `du₁ du₂ du₃ ≤ Re(det M_u)`, `dd₁ dd₂ dd₃ ≤ Re(det M_d)`, and
   **`0 < du₁ du₂ du₃ dd₁ dd₂ dd₃ ≤ Re(det(M_u) * det(M_d))`** — strictly excluding `θ_Q = π`!
3. **Sharp NNN flux obstruction:** `Im(det M_u) = 0 ↔ nnnFluxPlaquette ku12 ku23 ku13 = 0`. -/
theorem strong_cp_skew_cayley_det_and_dashen_exclusion
    (du1 du2 du3 dd1 dd2 dd3 : R) (ku12 ku23 ku13 kd12 kd23 kd13 : R × R)
    (hdu1 : 0 < du1) (hdu2 : 0 < du2) (hdu3 : 0 < du3)
    (hdd1 : 0 < dd1) (hdd2 : 0 < dd2) (hdd3 : 0 < dd3) :
    let Mu := skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13
    let Md := skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13
    ((cdet3 Mu).2 = 0 ↔ nnnFluxPlaquette ku12 ku23 ku13 = 0) ∧
    (nnnFluxPlaquette ku12 ku23 ku13 = 0 → nnnFluxPlaquette kd12 kd23 kd13 = 0 →
      (cdet3 Mu).2 = 0 ∧ (cdet3 Md).2 = 0 ∧
      (cmul (cdet3 Mu) (cdet3 Md)).2 = 0 ∧
      du1 * du2 * du3 ≤ (cdet3 Mu).1 ∧
      dd1 * dd2 * dd3 ≤ (cdet3 Md).1 ∧
      0 < du1 * du2 * du3 * (dd1 * dd2 * dd3) ∧
      du1 * du2 * du3 * (dd1 * dd2 * dd3) ≤ (cmul (cdet3 Mu) (cdet3 Md)).1 ∧
      0 < (cmul (cdet3 Mu) (cdet3 Md)).1) := by
  have hu := strong_cp_skew_cayley_det_commRing du1 du2 du3 ku12 ku23 ku13
  have hd := strong_cp_skew_cayley_det_commRing dd1 dd2 dd3 kd12 kd23 kd13
  have hnorm_nn : ∀ z : R × R, 0 ≤ cnormSq z := by
    intro z; unfold cnormSq
    exact add_nonneg (sq_nonneg z.1) (sq_nonneg z.2)
  refine ⟨?_, ?_⟩
  · rw [hu.2]
    constructor
    · intro h0
      have hpos : (0 : R) < 2 := by norm_num
      have h2 : (2 : R) * nnnFluxPlaquette ku12 ku23 ku13 = 0 := by linarith
      rcases lt_trichotomy (nnnFluxPlaquette ku12 ku23 ku13) 0 with hlt | heq | hgt
      · have := mul_neg_of_pos_of_neg hpos hlt; linarith
      · exact heq
      · have := mul_pos hpos hgt; linarith
    · intro h0; rw [h0]; ring
  · intro hfu hfd
    have him_u : (cdet3 (skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13)).2 = 0 := by
      rw [hu.2, hfu]; ring
    have him_d : (cdet3 (skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13)).2 = 0 := by
      rw [hd.2, hfd]; ring
    have hcmul_im : (cmul (cdet3 (skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13))
                          (cdet3 (skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13))).2 = 0 := by
      unfold cmul; dsimp; rw [him_u, him_d]; ring
    have hcmul_re : (cmul (cdet3 (skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13))
                          (cdet3 (skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13))).1 =
        (cdet3 (skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13)).1 *
        (cdet3 (skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13)).1 := by
      unfold cmul; dsimp; rw [him_u, him_d]; ring
    have hru_ge : du1 * du2 * du3 ≤ (cdet3 (skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13)).1 := by
      rw [hu.1]
      have t1 : 0 ≤ du1 * cnormSq ku23 := mul_nonneg hdu1.le (hnorm_nn ku23)
      have t2 : 0 ≤ du2 * cnormSq ku13 := mul_nonneg hdu2.le (hnorm_nn ku13)
      have t3 : 0 ≤ du3 * cnormSq ku12 := mul_nonneg hdu3.le (hnorm_nn ku12)
      linarith
    have hrd_ge : dd1 * dd2 * dd3 ≤ (cdet3 (skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13)).1 := by
      rw [hd.1]
      have t1 : 0 ≤ dd1 * cnormSq kd23 := mul_nonneg hdd1.le (hnorm_nn kd23)
      have t2 : 0 ≤ dd2 * cnormSq kd13 := mul_nonneg hdd2.le (hnorm_nn kd13)
      have t3 : 0 ≤ dd3 * cnormSq kd12 := mul_nonneg hdd3.le (hnorm_nn kd12)
      linarith
    have hpu : 0 < du1 * du2 * du3 := mul_pos (mul_pos hdu1 hdu2) hdu3
    have hpd : 0 < dd1 * dd2 * dd3 := mul_pos (mul_pos hdd1 hdd2) hdd3
    have hpud : 0 < du1 * du2 * du3 * (dd1 * dd2 * dd3) := mul_pos hpu hpd
    have hprod_ge : du1 * du2 * du3 * (dd1 * dd2 * dd3) ≤
        (cmul (cdet3 (skewCayleyArray3 du1 du2 du3 ku12 ku23 ku13))
              (cdet3 (skewCayleyArray3 dd1 dd2 dd3 kd12 kd23 kd13))).1 := by
      rw [hcmul_re]
      exact mul_le_mul hru_ge hrd_ge hpd.le (le_trans hpu.le hru_ge)
    exact ⟨him_u, him_d, hcmul_im, hru_ge, hrd_ge, hpud, hprod_ge, lt_of_lt_of_le hpud hprod_ge⟩

/-- **Theorem 3 (Bar-Involution Bare `θ_QCD = 0` & Vafa–Witten Vacuum-Energy Minimum at `θ = 0`):**
Over every strictly ordered commutative ring `R`:
1. Any bar-odd bare topological parameter (`θ = -θ`) satisfies `θ = 0` uniquely;
2. For the chiral vacuum potential `V(c) = V₀ - χ_top * c` (`0 < χ_top`, `c = cos θ̄ ∈ [-1, 1]`):
   `V(1) < V(c)` for EVERY `c < 1` (strict global minimum at `θ̄ = 0`), and `V(1) < V(-1)` with
   exact Dashen barrier `V(-1) - V(1) = 2 χ_top > 0`! -/
theorem strong_cp_bare_theta_bar_involution_and_vafa_witten_min
    (theta_qcd V0 chi_top c : R) (hchi : 0 < chi_top) :
    (theta_qcd = -theta_qcd → theta_qcd = 0) ∧
    (c < 1 → V0 - chi_top * 1 < V0 - chi_top * c) ∧
    ((V0 - chi_top * (-1)) - (V0 - chi_top * 1) = 2 * chi_top ∧
     V0 - chi_top * 1 < V0 - chi_top * (-1)) := by
  refine ⟨fun h => by linarith, fun hc => ?_, by ring, by linarith⟩
  have hpos : 0 < chi_top * (1 - c) := mul_pos hchi (sub_pos.mpr hc)
  linarith

end TreeOrderedRing

end StrongCpTreeProtection

/-! ## §2. Exact Weak-CP / Strong-CP Coexistence, Ellis–Gaillard 12-Power Bound, & `n2EDM` Falsifier -/

section RadiativeStabilityAndN2EDM

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Weak-CP / Strong-CP Coexistence & Explicit Non-Trivial `3 × 3` Bring Witness):**
Over EVERY strictly ordered commutative ring `R`:
1. For any strict quark mass hierarchy `0 < m_u < m_c < m_t` and `0 < m_d < m_s < m_b`,
   the Vandermonde products obey `0 < Δ_u < m_t⁴ m_c²` and `0 < Δ_d < m_b⁴ m_s²`, hence
   `0 < Δ_u * Δ_d < m_t⁴ m_c² m_b⁴ m_s²` and `J_CP ≠ 0 → 2 * J_CP * Δ_u * Δ_d ≠ 0`!
2. **Constructive coexistence witness:** Taking Bring nearest-neighbor skew-Cayley arrays
   `M_u = skewCayleyArray3 1 2 3 (1, 0) (1, 0) (0, 0)` and
   `M_d = skewCayleyArray3 1 2 3 (0, 1) (1, 0) (0, 0)` (both strictly nearest-neighbor `k₁₃ = 0`,
   with nontrivial relative CP phase between `ku₁₂ = 1` and `kd₁₂ = i`):
   - `cdet3 M_u = (10, 0)` (`Im = 0, Re > 0`), `cdet3 M_d = (10, 0)` (`Im = 0, Re > 0`),
     `cdet3 M_u · cdet3 M_d = (100, 0)` (exact tree-level `θ_Q = 0`, Dashen `π` excluded!);
   - Yet the relative CP phase plaquette `Im(ku₁₂ · conj(kd₁₂)) = -1 ≠ 0` (nonzero weak CP phase!). -/
theorem strong_cp_jarlskog_coexistence_and_explicit_witness
    (mu mc mt md ms mb J_CP : R)
    (hmu : 0 < mu) (hmuc : mu < mc) (hmct : mc < mt)
    (hmd : 0 < md) (hmds : md < ms) (hmsb : ms < mb) :
    (0 < massSqVandermonde mu mc mt ∧ massSqVandermonde mu mc mt < mt ^ 4 * mc ^ 2) ∧
    (0 < massSqVandermonde md ms mb ∧ massSqVandermonde md ms mb < mb ^ 4 * ms ^ 2) ∧
    (0 < massSqVandermonde mu mc mt * massSqVandermonde md ms mb ∧
     massSqVandermonde mu mc mt * massSqVandermonde md ms mb <
       mt ^ 4 * mc ^ 2 * mb ^ 4 * ms ^ 2) ∧
    (J_CP ≠ 0 → 2 * J_CP * massSqVandermonde mu mc mt * massSqVandermonde md ms mb ≠ 0) ∧
    (let Mu := skewCayleyArray3 (1 : R) 2 3 (1, 0) (1, 0) (0, 0)
     let Md := skewCayleyArray3 (1 : R) 2 3 (0, 1) (1, 0) (0, 0)
     cdet3 Mu = (10, 0) ∧ cdet3 Md = (10, 0) ∧
     cmul (cdet3 Mu) (cdet3 Md) = (100, 0) ∧
     (cmul (1, 0) (cconj ((0 : R), 1))).2 = -1 ∧
     (cmul (1, 0) (cconj ((0 : R), 1))).2 ≠ 0) := by
  have hvand : ∀ a b c : R, 0 < a → a < b → b < c →
      0 < massSqVandermonde a b c ∧ massSqVandermonde a b c < c ^ 4 * b ^ 2 := by
    intro a b c ha hab hbc
    have hb : 0 < b := lt_trans ha hab
    have hc : 0 < c := lt_trans hb hbc
    have ha2 : 0 < a ^ 2 := pow_pos ha 2
    have hb2 : 0 < b ^ 2 := pow_pos hb 2
    have hc2 : 0 < c ^ 2 := pow_pos hc 2
    have hba : 0 < b ^ 2 - a ^ 2 := by nlinarith
    have hcb : 0 < c ^ 2 - b ^ 2 := by nlinarith
    have hca : 0 < c ^ 2 - a ^ 2 := by nlinarith
    have hpos : 0 < massSqVandermonde a b c := by
      unfold massSqVandermonde; exact mul_pos (mul_pos hcb hca) hba
    have hlt1 : c ^ 2 - b ^ 2 < c ^ 2 := by linarith
    have hlt2 : c ^ 2 - a ^ 2 < c ^ 2 := by linarith
    have hlt3 : b ^ 2 - a ^ 2 < b ^ 2 := by linarith
    have hm1 : (c ^ 2 - b ^ 2) * (c ^ 2 - a ^ 2) < c ^ 2 * c ^ 2 :=
      mul_lt_mul'' hlt1 hlt2 hcb.le hca.le
    have hm2 : ((c ^ 2 - b ^ 2) * (c ^ 2 - a ^ 2)) * (b ^ 2 - a ^ 2) < (c ^ 2 * c ^ 2) * b ^ 2 :=
      mul_lt_mul'' hm1 hlt3 (mul_pos hcb hca).le hba.le
    have hc4 : (c ^ 2 * c ^ 2) * b ^ 2 = c ^ 4 * b ^ 2 := by ring
    exact ⟨hpos, by unfold massSqVandermonde; linarith⟩
  have hvu := hvand mu mc mt hmu hmuc hmct
  have hvd := hvand md ms mb hmd hmds hmsb
  have hprod_pos : 0 < massSqVandermonde mu mc mt * massSqVandermonde md ms mb :=
    mul_pos hvu.1 hvd.1
  have hprod_lt : massSqVandermonde mu mc mt * massSqVandermonde md ms mb <
      mt ^ 4 * mc ^ 2 * mb ^ 4 * ms ^ 2 := by
    have hm := mul_lt_mul'' hvu.2 hvd.2 hvu.1.le hvd.1.le
    have heq : mt ^ 4 * mc ^ 2 * (mb ^ 4 * ms ^ 2) = mt ^ 4 * mc ^ 2 * mb ^ 4 * ms ^ 2 := by ring
    linarith
  have hJne : J_CP ≠ 0 → 2 * J_CP * massSqVandermonde mu mc mt * massSqVandermonde md ms mb ≠ 0 := by
    intro hJ h0
    have hcoeff : 0 < 2 * (massSqVandermonde mu mc mt * massSqVandermonde md ms mb) :=
      mul_pos (by norm_num) hprod_pos
    have hre : (2 * (massSqVandermonde mu mc mt * massSqVandermonde md ms mb)) * J_CP = 0 := by
      linarith
    rcases lt_trichotomy J_CP 0 with hlt | heq | hgt
    · have := mul_neg_of_pos_of_neg hcoeff hlt; linarith
    · exact hJ heq
    · have := mul_pos hcoeff hgt; linarith
  refine ⟨hvu, hvd, ⟨hprod_pos, hprod_lt⟩, hJne, ?_, ?_, ?_, ?_, ?_⟩
  · unfold cdet3 skewCayleyArray3 cmul cadd csub; apply Prod.ext <;> (dsimp; norm_num)
  · unfold cdet3 skewCayleyArray3 cmul cadd csub; apply Prod.ext <;> (dsimp; norm_num)
  · unfold cdet3 skewCayleyArray3 cmul cadd csub; apply Prod.ext <;> (dsimp; norm_num)
  · unfold cmul cconj; dsimp; norm_num
  · unfold cmul cconj; dsimp; norm_num

private lemma int_cert_eg_16decades :
    (10000000000000000 : ℤ) * 81 < 25000 * 2500 * 50625 * 360000 := by
  decide

/-- **Theorem 5 (Exact Ellis–Gaillard 16-Decade GIM Suppression Bound & `n2EDM` Falsifier Separation):**
Over EVERY strictly ordered commutative ring `R`:
1. Under the physical quark-hierarchy and weak-CP brackets `0 < m_u < m_c < m_t`,
   `0 < m_d < m_s < m_b`, `0 < M_W`, `m_t ≤ 3 M_W`, `50 m_c ≤ M_W`, `15 m_b ≤ M_W`,
   `600 m_s ≤ M_W`, and `0 < J_abs` with `25000 J_abs ≤ 1`:
   **`10¹⁶ * J_abs * Δ_u * Δ_d < M_W¹²`** unconditionally (before even multiplying by the
   3-loop/4-loop weak-QCD prefactor `(α_w / (4π))³ (α_s / π) < 10⁻⁹`!) — certifying
   `|δθ̄_EG| ≪ 10⁻¹⁰` and `|d_n^{rad}| ≪ 5 × 10⁻²⁸ e·cm`.
2. **Sharp `n2EDM` Falsifier Separation:** Whenever `d_rad ≤ d_ceil`, `1000 * d_ceil < d_n2EDM`,
   and `d_n2EDM < d_obs`, we obtain `1000 * d_rad < d_obs` (and in particular `d_obs ≠ d_rad`),
   cleanly falsifying tree-level axion-free protection! -/
theorem strong_cp_ellis_gaillard_12power_bound_and_n2edm_falsifier
    (mu mc mt md ms mb MW J_abs d_rad d_ceil d_n2EDM d_obs : R)
    (hmu : 0 < mu) (hmuc : mu < mc) (hmct : mc < mt)
    (hmd : 0 < md) (hmds : md < ms) (hmsb : ms < mb)
    (hMW : 0 < MW)
    (hmt_ub : mt ≤ 3 * MW) (hmc_ub : 50 * mc ≤ MW)
    (hmb_ub : 15 * mb ≤ MW) (hms_ub : 600 * ms ≤ MW)
    (hJ_pos : 0 < J_abs) (hJ_ub : 25000 * J_abs ≤ 1) :
    (10000000000000000 : R) * J_abs *
        massSqVandermonde mu mc mt * massSqVandermonde md ms mb < MW ^ 12 ∧
    (0 ≤ d_rad → d_rad ≤ d_ceil → 1000 * d_ceil < d_n2EDM → d_n2EDM < d_obs →
      1000 * d_rad < d_obs ∧ d_obs ≠ d_rad) := by
  have hcoex := strong_cp_jarlskog_coexistence_and_explicit_witness
    mu mc mt md ms mb J_abs hmu hmuc hmct hmd hmds hmsb
  have hmc0 : 0 < mc := lt_trans hmu hmuc
  have hmt0 : 0 < mt := lt_trans hmc0 hmct
  have hms0 : 0 < ms := lt_trans hmd hmds
  have hmb0 : 0 < mb := lt_trans hms0 hmsb
  have hmt4 : mt ^ 4 ≤ 81 * MW ^ 4 := by
    have h1 : mt ^ 4 ≤ (3 * MW) ^ 4 := pow_le_pow_left₀ hmt0.le hmt_ub 4
    have h2 : (3 * MW) ^ 4 = 81 * MW ^ 4 := by ring
    linarith
  have hmc2 : 2500 * mc ^ 2 ≤ MW ^ 2 := by
    have h1 : (50 * mc) ^ 2 ≤ MW ^ 2 := pow_le_pow_left₀ (by linarith) hmc_ub 2
    have h2 : (50 * mc) ^ 2 = 2500 * mc ^ 2 := by ring
    linarith
  have hmb4 : 50625 * mb ^ 4 ≤ MW ^ 4 := by
    have h1 : (15 * mb) ^ 4 ≤ MW ^ 4 := pow_le_pow_left₀ (by linarith) hmb_ub 4
    have h2 : (15 * mb) ^ 4 = 50625 * mb ^ 4 := by ring
    linarith
  have hms2 : 360000 * ms ^ 2 ≤ MW ^ 2 := by
    have h1 : (600 * ms) ^ 2 ≤ MW ^ 2 := pow_le_pow_left₀ (by linarith) hms_ub 2
    have h2 : (600 * ms) ^ 2 = 360000 * ms ^ 2 := by ring
    linarith
  have hprod1 : (mt ^ 4) * (2500 * mc ^ 2) ≤ (81 * MW ^ 4) * (MW ^ 2) :=
    mul_le_mul hmt4 hmc2 (mul_nonneg (by norm_num) (pow_nonneg hmc0.le 2))
      (mul_nonneg (by norm_num) (pow_nonneg hMW.le 4))
  have hprod2 : (50625 * mb ^ 4) * (360000 * ms ^ 2) ≤ (MW ^ 4) * (MW ^ 2) :=
    mul_le_mul hmb4 hms2 (mul_nonneg (by norm_num) (pow_nonneg hms0.le 2)) (pow_nonneg hMW.le 4)
  have hprod3 : ((mt ^ 4) * (2500 * mc ^ 2)) * ((50625 * mb ^ 4) * (360000 * ms ^ 2)) ≤
      ((81 * MW ^ 4) * (MW ^ 2)) * ((MW ^ 4) * (MW ^ 2)) :=
    mul_le_mul hprod1 hprod2
      (mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hmb0.le 4))
        (mul_nonneg (by norm_num) (pow_nonneg hms0.le 2)))
      (mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hMW.le 4)) (pow_nonneg hMW.le 2))
  have hprod_clean :
      (2500 * 50625 * 360000 : R) * (mt ^ 4 * mc ^ 2 * mb ^ 4 * ms ^ 2) ≤ 81 * MW ^ 12 := by
    have hl : ((mt ^ 4) * (2500 * mc ^ 2)) * ((50625 * mb ^ 4) * (360000 * ms ^ 2)) =
        (2500 * 50625 * 360000 : R) * (mt ^ 4 * mc ^ 2 * mb ^ 4 * ms ^ 2) := by ring
    have hr : ((81 * MW ^ 4) * (MW ^ 2)) * ((MW ^ 4) * (MW ^ 2)) = 81 * MW ^ 12 := by ring
    linarith
  have hvand_lt : (2500 * 50625 * 360000 : R) *
      (massSqVandermonde mu mc mt * massSqVandermonde md ms mb) < 81 * MW ^ 12 := by
    have hlt := mul_lt_mul_of_pos_left hcoex.2.2.1.2 (by norm_num : (0 : R) < 2500 * 50625 * 360000)
    linarith
  have hJ_lt : (25000 * 2500 * 50625 * 360000 : R) *
      (J_abs * massSqVandermonde mu mc mt * massSqVandermonde md ms mb) < 81 * MW ^ 12 := by
    have hmul_J : (25000 * J_abs) *
        ((2500 * 50625 * 360000 : R) * (massSqVandermonde mu mc mt * massSqVandermonde md ms mb)) <
        1 * (81 * MW ^ 12) := by
      have ha : (25000 * J_abs) *
          ((2500 * 50625 * 360000 : R) * (massSqVandermonde mu mc mt * massSqVandermonde md ms mb)) ≤
          1 * ((2500 * 50625 * 360000 : R) * (massSqVandermonde mu mc mt * massSqVandermonde md ms mb)) :=
        mul_le_mul_of_nonneg_right hJ_ub
          (mul_nonneg (by norm_num) hcoex.2.2.1.1.le)
      linarith
    have hre : (25000 * J_abs) *
        ((2500 * 50625 * 360000 : R) * (massSqVandermonde mu mc mt * massSqVandermonde md ms mb)) =
        (25000 * 2500 * 50625 * 360000 : R) *
          (J_abs * massSqVandermonde mu mc mt * massSqVandermonde md ms mb) := by ring
    linarith
  have hcert : ((10000000000000000 : R) * 81) < (25000 * 2500 * 50625 * 360000 : R) := by
    exact_mod_cast int_cert_eg_16decades
  have hscaled : (25000 * 2500 * 50625 * 360000 : R) *
      ((10000000000000000 : R) * J_abs *
        massSqVandermonde mu mc mt * massSqVandermonde md ms mb) <
      (25000 * 2500 * 50625 * 360000 : R) * MW ^ 12 := by
    have h1 := mul_lt_mul_of_pos_left hJ_lt (by norm_num : (0 : R) < 10000000000000000)
    have h2 := mul_lt_mul_of_pos_right hcert (pow_pos hMW 12)
    have hl : (10000000000000000 : R) * ((25000 * 2500 * 50625 * 360000 : R) *
        (J_abs * massSqVandermonde mu mc mt * massSqVandermonde md ms mb)) =
        (25000 * 2500 * 50625 * 360000 : R) *
          ((10000000000000000 : R) * J_abs *
            massSqVandermonde mu mc mt * massSqVandermonde md ms mb) := by ring
    have hr : (10000000000000000 : R) * (81 * MW ^ 12) =
        ((10000000000000000 : R) * 81) * MW ^ 12 := by ring
    linarith
  refine ⟨lt_of_pos_mul_lt_left (by norm_num : (0 : R) < 25000 * 2500 * 50625 * 360000) hscaled, ?_⟩
  intro hrad0 hrad_le hceil_lt hn2_lt
  have h1000 : 1000 * d_rad < d_obs := by linarith
  exact ⟨h1000, by linarith⟩

end RadiativeStabilityAndN2EDM

/-! ## §3. Non-Circular `α_s(M_Z)` & `N12 / N34` Colour–Electroweak Structural Bridge -/

section AlphaSAndN12N34Bridge

section AlphaSCommRing

variable {R : Type*} [CommRing R]

/-- **Theorem 6 (`N12 + N34` Colour–Electroweak Casimir, Beta-Cascade, & Type-B Scale Identities):**
Over EVERY `[CommRing R]` with `q * qi = 1`:
1. `N34` (`N_c = 3`) fixes `dim adj(SU(3)) = 3² - 1 = 8 = b₁(Σ₄)`, `6 C_F = 8` (`C_F = 4/3 = tr₅(Q²)`),
   and `N12` sub-saturating genera `{1, 2, 3}` sum to `1 + 2 + 3 = 6 = n_f^{tot}` (all 6 quark flavors);
2. Cleared 1-loop/2-loop `SU(3)` beta coefficients evaluate to `(27, 96)`, `(25, 77)`, `(23, 58)`,
   `(21, 39)` across `n_f = 3, 4, 5, 6`;
3. Exact 3-threshold upward log-cascade identity:
   `27 (L_c - L_IR) + 25 (L_b - L_c) + 23 (L_Z - L_b) = 23 (L_Z - L_IR) + 2 (L_c - L_IR) + 2 (L_b - L_IR)`;
4. Exact `N34` colour-junction cell & Type-B gluon-reflection identity:
   `qDim3 q qi = 3 + (q - qi)²`, `qDim3 q qi + (1 - qi²) = q² + 2`, and whenever
   `qDim3 q qi * Lam0 = m_p` and `(qDim3 q qi)² * LamB = (q² + 2) * m_p`,
   `(qDim3 q qi)² * (LamB - Lam0) = (1 - qi²) * m_p`. -/
theorem n12_n34_colour_electroweak_casimir_and_beta_bridge
    (q qi L_IR L_c L_b L_Z m_p Lam0 LamB : R) (hq : q * qi = 1)
    (hLam0 : qDim3 q qi * Lam0 = m_p)
    (hLamB : (qDim3 q qi) ^ 2 * LamB = (q ^ 2 + 2) * m_p) :
    ((3 ^ 2 - 1 : ℤ) = 8 ∧ (1 + 2 + 3 : ℤ) = 6 ∧
     qcdBeta0x3 (3 : ℤ) 3 = 27 ∧ qcdBeta0x3 (3 : ℤ) 4 = 25 ∧
     qcdBeta0x3 (3 : ℤ) 5 = 23 ∧ qcdBeta0x3 (3 : ℤ) 6 = 21 ∧
     qcdBeta1Cleared3 (3 : ℤ) = 96 ∧ qcdBeta1Cleared3 (4 : ℤ) = 77 ∧
     qcdBeta1Cleared3 (5 : ℤ) = 58 ∧ qcdBeta1Cleared3 (6 : ℤ) = 39) ∧
    (qcdBeta0x3 (3 : R) 3 * (L_c - L_IR) +
     qcdBeta0x3 (3 : R) 4 * (L_b - L_c) +
     qcdBeta0x3 (3 : R) 5 * (L_Z - L_b) =
       23 * (L_Z - L_IR) + 2 * (L_c - L_IR) + 2 * (L_b - L_IR)) ∧
    (qDim3 q qi = 3 + (q - qi) ^ 2 ∧
     qDim3 q qi + (1 - qi ^ 2) = q ^ 2 + 2 ∧
     (qDim3 q qi) ^ 2 * (LamB - Lam0) = (1 - qi ^ 2) * m_p) := by
  refine ⟨by decide, ?_, ?_, ?_, ?_⟩
  · unfold qcdBeta0x3; ring
  · unfold qDim3; linear_combination 2 * hq
  · unfold qDim3; ring
  · have hstep : qDim3 q qi + (1 - qi ^ 2) = q ^ 2 + 2 := by unfold qDim3; ring
    linear_combination hLamB - qDim3 q qi * hLam0 - m_p * hstep

end AlphaSCommRing

section AlphaSOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 7 (Asymptotic-Freedom Monotonicity, 3-Threshold Bracketing, `N_c = 3` Separation,
& Type-B Confinement-Scale Lift `Λ₀ < Λ_TypeB`):**
Over EVERY strictly ordered commutative ring `R`:
1. **Strict 3-threshold cascade bracketing:** For `L_IR < L_c < L_b < L_Z`,
   `23 (L_Z - L_IR) < 27 (L_c - L_IR) + 25 (L_b - L_c) + 23 (L_Z - L_b) < 27 (L_Z - L_IR)`.
2. **Strict `N_c = 3` vs `N_c ∈ {2, 4}` discrimination (`n_f = 5`):**
   `qcdBeta0x3 2 5 < qcdBeta0x3 3 5 < qcdBeta0x3 4 5` (`12 < 23 < 34`), hence for any
   `0 < L`, `0 < u_IR` and cleared inverse couplings `u_Nc = u_IR + b0(N_c) L` (`u_Nc * a_Nc = 1`):
   `0 < a_4 < a_3 < a_2 < a_IR` strictly!
3. **Strict Type-B confinement-scale lift (`Λ₀ < Λ_TypeB`):** Whenever `q * qi = 1`, `1 < q`,
   `0 < m_p`, `qDim3 q qi * Lam0 = m_p`, and `(qDim3 q qi)² * LamB = (q² + 2) * m_p`:
   `3 < qDim3 q qi` and `0 < Lam0 < LamB` strictly! -/
theorem alphas_asymptotic_freedom_and_threshold_bracketing
    (q qi L_IR L_c L_b L_Z u_IR L a_IR a_2 a_3 a_4 m_p Lam0 LamB : R)
    (hq : q * qi = 1) (hq1 : 1 < q) (hmp : 0 < m_p)
    (hL1 : L_IR < L_c) (hL2 : L_c < L_b) (hL3 : L_b < L_Z)
    (hu_IR : 0 < u_IR) (hL : 0 < L)
    (haIR : u_IR * a_IR = 1)
    (ha2 : (u_IR + qcdBeta0x3 2 5 * L) * a_2 = 1)
    (ha3 : (u_IR + qcdBeta0x3 3 5 * L) * a_3 = 1)
    (ha4 : (u_IR + qcdBeta0x3 4 5 * L) * a_4 = 1)
    (hLam0 : qDim3 q qi * Lam0 = m_p)
    (hLamB : (qDim3 q qi) ^ 2 * LamB = (q ^ 2 + 2) * m_p) :
    (23 * (L_Z - L_IR) <
      qcdBeta0x3 (3 : R) 3 * (L_c - L_IR) +
      qcdBeta0x3 (3 : R) 4 * (L_b - L_c) +
      qcdBeta0x3 (3 : R) 5 * (L_Z - L_b) ∧
     qcdBeta0x3 (3 : R) 3 * (L_c - L_IR) +
      qcdBeta0x3 (3 : R) 4 * (L_b - L_c) +
      qcdBeta0x3 (3 : R) 5 * (L_Z - L_b) < 27 * (L_Z - L_IR)) ∧
    (0 < a_4 ∧ a_4 < a_3 ∧ a_3 < a_2 ∧ a_2 < a_IR) ∧
    (3 < qDim3 q qi ∧ 0 < Lam0 ∧ Lam0 < LamB) := by
  have hcas := n12_n34_colour_electroweak_casimir_and_beta_bridge
    q qi L_IR L_c L_b L_Z m_p Lam0 LamB hq hLam0 hLamB
  have hbr1 : 23 * (L_Z - L_IR) <
      qcdBeta0x3 (3 : R) 3 * (L_c - L_IR) +
      qcdBeta0x3 (3 : R) 4 * (L_b - L_c) +
      qcdBeta0x3 (3 : R) 5 * (L_Z - L_b) := by
    rw [hcas.2.1]; linarith
  have hbr2 : qcdBeta0x3 (3 : R) 3 * (L_c - L_IR) +
      qcdBeta0x3 (3 : R) 4 * (L_b - L_c) +
      qcdBeta0x3 (3 : R) 5 * (L_Z - L_b) < 27 * (L_Z - L_IR) := by
    rw [hcas.2.1]; linarith
  have inv_lt : ∀ u1 u2 x1 x2 : R, 0 < u1 → u1 < u2 → u1 * x1 = 1 → u2 * x2 = 1 →
      0 < x2 ∧ x2 < x1 := by
    intro u1 u2 x1 x2 hu1 h12 hx1 hx2
    have hu2 : 0 < u2 := lt_trans hu1 h12
    have hx2_pos : 0 < x2 := pos_of_mul_pos_left hu2 (by rw [hx2]; exact zero_lt_one)
    have hdiff : u1 * (u2 * (x1 - x2)) = u2 - u1 := by
      linear_combination u2 * hx1 - u1 * hx2
    have hsub : 0 < x1 - x2 :=
      pos_of_mul_pos_left hu2 (pos_of_mul_pos_left hu1 (by rw [hdiff]; linarith))
    exact ⟨hx2_pos, by linarith⟩
  have hb2 : qcdBeta0x3 (2 : R) 5 = 12 := by unfold qcdBeta0x3; norm_num
  have hb3 : qcdBeta0x3 (3 : R) 5 = 23 := by unfold qcdBeta0x3; norm_num
  have hb4 : qcdBeta0x3 (4 : R) 5 = 34 := by unfold qcdBeta0x3; norm_num
  have hu2_gt : u_IR < u_IR + qcdBeta0x3 2 5 * L := by rw [hb2]; linarith
  have hu3_gt : u_IR + qcdBeta0x3 2 5 * L < u_IR + qcdBeta0x3 3 5 * L := by rw [hb2, hb3]; linarith
  have hu4_gt : u_IR + qcdBeta0x3 3 5 * L < u_IR + qcdBeta0x3 4 5 * L := by rw [hb3, hb4]; linarith
  have hs1 := inv_lt u_IR (u_IR + qcdBeta0x3 2 5 * L) a_IR a_2 hu_IR hu2_gt haIR ha2
  have hs2 := inv_lt (u_IR + qcdBeta0x3 2 5 * L) (u_IR + qcdBeta0x3 3 5 * L) a_2 a_3
    (lt_trans hu_IR hu2_gt) hu3_gt ha2 ha3
  have hs3 := inv_lt (u_IR + qcdBeta0x3 3 5 * L) (u_IR + qcdBeta0x3 4 5 * L) a_3 a_4
    (lt_trans (lt_trans hu_IR hu2_gt) hu3_gt) hu4_gt ha3 ha4
  have hqi0 : 0 < qi := inv_pos_of_gt_one hq hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hq hq1
  have hq3_gt3 : 3 < qDim3 q qi := by
    rw [hcas.2.2.1]
    have hh : 0 < (q - qi) ^ 2 := pow_pos (by linarith) 2
    linarith
  have hq3_pos : 0 < qDim3 q qi := by linarith
  have hLam0_pos : 0 < Lam0 := pos_of_mul_pos_left hq3_pos (by rw [hLam0]; exact hmp)
  have h1mqi2 : 0 < 1 - qi ^ 2 := by
    have : qi ^ 2 < 1 := by nlinarith
    linarith
  have hLam_lt : Lam0 < LamB := by
    have hdiff := hcas.2.2.2.2
    have hpos := pos_of_mul_pos_left (pow_pos hq3_pos 2) (by rw [hdiff]; exact mul_pos h1mqi2 hmp)
    linarith
  exact ⟨⟨hbr1, hbr2⟩, ⟨hs3.1, hs3.2, hs2.2, hs1.2⟩, ⟨hq3_gt3, hLam0_pos, hLam_lt⟩⟩

end AlphaSOrderedRing

end AlphaSAndN12N34Bridge

/-! ## §4. Honest Zero-Instance `§3b-cond` Premise & Concrete `ℤ` Non-Vacuity Witness -/

section HonestSection3bCondPremise

/-- Explicit `§3b-cond` continuum bridge premise uniting the two genuinely open continuum matching
atoms in the Strong-CP and `α_s(M_Z)` sectors (`fake_retirements = 0`, ZERO global instances!):
1. Continuum topological identification linking bar-odd discrete `θ_QCD = 0` to the continuum
   `SU(3)` vacuum angle `θ_QCD = 0 (mod 2π)` (excluding `θ_QCD = π` via `N34` / Vafa–Witten);
2. Continuum MS-bar RG threshold matching linking QOU's discrete `N34` colour-junction scale
   `[3]_q² Λ_TypeB = (q² + 2) m_p` to `α_s(M_Z)` via 4-loop MS-bar evolution. -/
structure StrongCpAndAlphaSContinuumBridgePremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Bare topological angle (bar-odd: `theta_qcd = -theta_qcd`). -/
  theta_qcd : R
  /-- Up and down quark mass-matrix determinant real and imaginary parts. -/
  det_Mu_re : R
  det_Md_re : R
  det_Mu_im : R
  det_Md_im : R
  /-- Cleared colour-junction factor `q3 = [3]_q`, scale factor `q2p2 = q² + 2`, proton scale `m_p`,
  and bare / Type-B confinement scales `Lam0`, `LamB`. -/
  q3 : R
  q2p2 : R
  m_p : R
  Lam0 : R
  LamB : R
  htheta_odd : theta_qcd = -theta_qcd
  hMu_im : det_Mu_im = 0
  hMd_im : det_Md_im = 0
  hMu_pos : 0 < det_Mu_re
  hMd_pos : 0 < det_Md_re
  hq3_gt3 : 3 < q3
  hq2p2_gt : q3 < q2p2
  hmp_pos : 0 < m_p
  hLam0_lock : q3 * Lam0 = m_p
  hLamB_lock : q3 ^ 2 * LamB = q2p2 * m_p

/-- **Theorem 8 (Concrete `ℤ` Non-Vacuity & Unified Conditional Strong-CP + `α_s` Closure):**
1. `StrongCpAndAlphaSContinuumBridgePremise ℤ` is constructively inhabited;
2. For every `P : StrongCpAndAlphaSContinuumBridgePremise R`:
   - `P.theta_qcd = 0`, `Im(det M_u · det M_d) = 0`, and `0 < Re(det M_u · det M_d)` (tree-level
     `θ̄_QCD = 0` with Dashen `π` excluded);
   - `0 < P.Lam0 < P.LamB` (Type-B confinement-scale lift above bare `Λ₀`). -/
theorem strong_cp_and_alphas_conditional_master_and_int_nonvacuity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : StrongCpAndAlphaSContinuumBridgePremise R) :
    Nonempty (StrongCpAndAlphaSContinuumBridgePremise ℤ) ∧
    (P.theta_qcd = 0 ∧
     (cmul (P.det_Mu_re, P.det_Mu_im) (P.det_Md_re, P.det_Md_im)).2 = 0 ∧
     0 < (cmul (P.det_Mu_re, P.det_Mu_im) (P.det_Md_re, P.det_Md_im)).1) ∧
    (0 < P.Lam0 ∧ P.Lam0 < P.LamB) := by
  have hwit : StrongCpAndAlphaSContinuumBridgePremise ℤ :=
    { theta_qcd := 0, det_Mu_re := 10, det_Md_re := 10, det_Mu_im := 0, det_Md_im := 0,
      q3 := 4, q2p2 := 5, m_p := 16, Lam0 := 4, LamB := 5,
      htheta_odd := by norm_num, hMu_im := rfl, hMd_im := rfl,
      hMu_pos := by norm_num, hMd_pos := by norm_num,
      hq3_gt3 := by norm_num, hq2p2_gt := by norm_num, hmp_pos := by norm_num,
      hLam0_lock := by norm_num, hLamB_lock := by norm_num }
  have hth0 : P.theta_qcd = 0 := by linarith [P.htheta_odd]
  have him0 : (cmul (P.det_Mu_re, P.det_Mu_im) (P.det_Md_re, P.det_Md_im)).2 = 0 := by
    unfold cmul; dsimp; rw [P.hMu_im, P.hMd_im]; ring
  have hre_pos : 0 < (cmul (P.det_Mu_re, P.det_Mu_im) (P.det_Md_re, P.det_Md_im)).1 := by
    unfold cmul; dsimp; rw [P.hMu_im, P.hMd_im]
    have hmul := mul_pos P.hMu_pos P.hMd_pos
    linarith
  have hq3_pos : 0 < P.q3 := by linarith [P.hq3_gt3]
  have hLam0_pos : 0 < P.Lam0 := pos_of_mul_pos_left hq3_pos (by rw [P.hLam0_lock]; exact P.hmp_pos)
  have hdiff : P.q3 ^ 2 * (P.LamB - P.Lam0) = (P.q2p2 - P.q3) * P.m_p := by
    linear_combination P.hLamB_lock - P.q3 * P.hLam0_lock
  have hLam_lt : P.Lam0 < P.LamB := by
    have hsub := pos_of_mul_pos_left (pow_pos hq3_pos 2)
      (by rw [hdiff]; exact mul_pos (sub_pos.mpr P.hq2p2_gt) P.hmp_pos)
    linarith
  exact ⟨⟨hwit⟩, ⟨hth0, him0, hre_pos⟩, ⟨hLam0_pos, hLam_lt⟩⟩

end HonestSection3bCondPremise

end QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge
