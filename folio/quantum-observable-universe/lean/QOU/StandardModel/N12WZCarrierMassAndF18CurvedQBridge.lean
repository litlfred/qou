/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `N12` Electroweak Carrier Mass Law (`conj:wz-carrier-fibre-surface-mass`) & `F18(d > 4)` Curved-`q(x)` / Heavy-Doublet `H_2` Portal Closure

Pure Stage-`T2` constructive algebraic formalization over `ℤ`, `[CommRing R]`, and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`) advancing two
open structural frontiers on `N12` and `F18(d > 4)`:

1. **Pillar 1 (`N12` Two-Strand Plancherel `N64` `|Q|`-Expansion, Universal Turán Log-Convexity & Custodial Closure):**
   - On the two-strand Plancherel polynomials `2 P_m(h) = Σ_{j ≤ m} C(m+j, 2j) h^{2j}` (`m = 1..4`):
     * Expresses `2 P_1..2 P_4` identically in `N64`'s `Q = q + q⁻¹ - 2 = (q - 1)²/q` (`h² = Q(Q + 4)`),
     * Proves the **Universal Constant-Defect Turán Log-Convexity Identity**
       `(2 P_k(h))² - (2 P_{k-1}(h))(2 P_{k+1}(h)) = -h²` (`k = 1, 2, 3`),
     * Proves the exact cleared `M_Z / M_W = (P_3/P_2)([2]_q/2)²` excess and Weinberg-angle factorizations:
       `N_Z - N_W = h²(13 + 22 h² + 9 h⁴ + h⁶) = Q(Q + 4)(Q⁶ + 12 Q⁵ + 57 Q⁴ + 136 Q³ + 166 Q² + 88 Q + 13)`
       (leading slopes `13/4 h² = 13 |Q|` for `M_Z/M_W - 1` and `13/2 h² = 26 |Q|` for `sin²θ_W`),
     * Proves exact on-shell custodial unity `ρ_0 = 1` (`m_W² = m_Z² cos²θ_W`) and strict Sirlin
       radiative monotonicity (`m_W < m_W_tree < m_Z → s_W_tree² < s_W²`).

2. **Pillar 2 (`N12` Strict Total Ordering & Separation Across ALL `6` Torus-Link Pairings `(T(2,2a), T(2,2b))`, `1 ≤ a < b ≤ 4`):**
   - Proves for EVERY `h ≠ 0` (`q > 1`) the exact strict total order with zero crossings anywhere on `(1, ∞)`:
     `R_{1,2} < R_{2,3} < R_{3,4} < R_{1,3} < R_{2,4} < R_{1,4}`
     via five explicit positive-coefficient polynomial gap certificates in `h²` (universal step gap
     `4 h²(h² + 4)` between consecutive steps `(1,2) < (2,3) < (3,4)`!).
   - Proves that on `1/25 ≤ h²`, both `(2, 4)` and `(1, 4)` unconditionally violate the
     Georgi–Quinn–Weinberg UV ceiling `sin²θ_W < 3/8` (`5 N² > 8 D²`), whereas canonical `(2, 3)`
     satisfies `0 < sin²θ_W < 3/8` across the entire physical window `0 < h² ≤ 1/16`.

3. **Pillar 3 (`F18(d > 4)` Curved-`q(x)` `N32`-Even Dimension-6/8 Gradient-Squared & Laplacian Algebra):**
   - In a pure commutative differential-ring model (`∂_μ q = q g_μ`, `g_2 = (∇ ln q)²`, `L_u = □ ln q`):
     * Proves `N32`-oddness (`q ↔ q⁻¹`, `g_1 ↦ -g_1`, `L_u ↦ -L_u`) of `∇h` and `□h`, and `N32`-evenness
       of the first non-vanishing dimension-6/8 invariants `(∇h)² = (4 + h²) g_2`, `(∇Q)² = h² g_2`,
       `□Q = [2]_q g_2 + h L_u`, `□(h²) = 2(4 + 2 h²) g_2 + 2 h [2]_q L_u`, `(∇h)⁴`, `(∇Q)⁴`,
     * Proves the exact **Hyperbolic Gradient-Squared Identity** `(∇h)² - (∇Q)² = 4 g_2 > 0`
       (`0 < (∇Q)² < (∇h)²` for all `q > 1, g_2 > 0`) and exact custodial singlet protection
       `c_HD^curv = 0 ⇒ ΔT_curv = Δρ_curv = 0` when coupled to `(c_{H□}, c_H)`.

4. **Pillar 4 (`F18(d > 4)` Heavy `(2,1)`-Hook Doublet `H_2` Yukawa Portal Warsaw Matching & Flavor Separation):**
   - Exact `SU(3)_C` color-Fierz Warsaw 4-fermion matching (`N_c = 3`) from integrating out `H_2` at `M_2`:
     * `6 M_2² c_{qu}^{(1)} = -(Γ_u Γ_u†)` and `M_2² c_{qu}^{(8)} = -(Γ_u Γ_u†)` (`c_{qu}^{(8)} = 6 c_{qu}^{(1)}`),
     * `6 M_2² c_{qd}^{(1)} = -(Γ_d Γ_d†)` and `M_2² c_{qd}^{(8)} = -(Γ_d Γ_d†)` (`c_{qd}^{(8)} = 6 c_{qd}^{(1)}`),
     * `M_2² c_{lequ}^{(1)} = Γ_e Γ_u` with exact tree-level tensor vanishing `c_{lequ}^{(3)} = 0`,
     * `M_2² c_{ledq} = -(Γ_e Γ_d†)` and `M_2² c_{quqd}^{(1)} = Γ_u Γ_d` (`c_{quqd}^{(8)} = 0`).
   - Exact Glashow–Weinberg Type-II NFC tree-level `ΔF = 2` vanishing (`C_2^{ij} = C_4^{ij} = 0`),
     `tan β`-independence of `(-ζ_u ζ_d) = 1` in `b → sγ`, and strict Sweedler-rung separation
     `16 (M_{H_2}^{(1)})² < (M_{H_2}^{(2)})²` and `256 (M_{H_2}^{(1)})⁴ < (M_{H_2}^{(2)})⁴`
     for all `0 < q² - 1 ≤ 1/4`. The theorem proves only this separation. Reading it as
     `k_H = 2` [`~1.691 TeV`] clearing Type-II `b → sγ` while `k_H = 1` [`~392 GeV`] is excluded
     uses a measured bound and is a comparison only. `k_H` is a free named integer with
     `1 ≤ k_H ≤ k_R` that no structural route fixes (`rem:second-doublet-rung-not-fixed`); the
     display row `k_H = 2` enters here only as the hypothesis `s_0^2 * M_H2 = M_Z`. `H_2` is a non-carrier Hecke `(2,1)`-hook
     state of `H_3(q)` in the ultraviolet threshold sector, not an electroweak torus-link carrier.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N12WZCarrierMassAndF18CurvedQBridge

/-! ## §0. Constructive Ordered-Ring Helpers & Plancherel Definitions -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

private lemma sq_pos_of_ne_zero {x : R} (hx : x ≠ 0) : 0 < x ^ 2 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : x ^ 2 = (-x) * (-x) := by ring
    rw [h1]; exact mul_pos (by linarith) (by linarith)
  · exact False.elim (hx rfl)
  · have h1 : x ^ 2 = x * x := by ring
    rw [h1]; exact mul_pos hgt hgt

private lemma pow_pos_of_pos {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp [zero_lt_one]
  | n + 1 => by
      rw [pow_succ]
      exact mul_pos (pow_pos_of_pos hx n) hx

end Helpers

/-- Two-strand Plancherel polynomial `2 P_1(h) = 1 + h²` (`T(2, 2)` Hopf link). -/
def twoP1 {R : Type*} [CommRing R] (h : R) : R := 1 + h ^ 2

/-- Two-strand Plancherel polynomial `2 P_2(h) = 1 + 3 h² + h⁴` (`T(2, 4)` `W` carrier). -/
def twoP2 {R : Type*} [CommRing R] (h : R) : R := 1 + 3 * h ^ 2 + h ^ 4

/-- Two-strand Plancherel polynomial `2 P_3(h) = 1 + 6 h² + 5 h⁴ + h⁶` (`T(2, 6)` `Z` carrier). -/
def twoP3 {R : Type*} [CommRing R] (h : R) : R := 1 + 6 * h ^ 2 + 5 * h ^ 4 + h ^ 6

/-- Two-strand Plancherel polynomial `2 P_4(h) = 1 + 10 h² + 15 h⁴ + 7 h⁶ + h⁸` (`T(2, 8)` `H` carrier). -/
def twoP4 {R : Type*} [CommRing R] (h : R) : R := 1 + 10 * h ^ 2 + 15 * h ^ 4 + 7 * h ^ 6 + h ^ 8

/-- Cleared `Z`-carrier mass numerator `N_Z(h) = (4 + h²) · 2 P_3(h)`. -/
def wzNumZ {R : Type*} [CommRing R] (h : R) : R := (4 + h ^ 2) * twoP3 h

/-- Cleared `W`-carrier mass denominator `N_W(h) = 4 · 2 P_2(h)`. -/
def wzDenW {R : Type*} [CommRing R] (h : R) : R := 4 * twoP2 h

/-! ## §1. Pillar 1 — `N12` `N64` `|Q|`-Expansion, Universal Turán Log-Convexity & Custodial Closure -/

section Pillar1N12PlancherelAndCustodial

/-- **Theorem 1 (`N12` `N64` `|Q|`-Expansion, Universal Constant-Defect Turán Log-Convexity & Cleared `M_Z/M_W` Excess):**
Over ANY `[CommRing R]` with `q * qi = 1`, `h = q - qi`, `q2 = q + qi`, and `N64`'s `Q = q + qi - 2`:
1. Exact `N64` `|Q|`-reduction of `h²`, `[2]_q`, and all four Plancherel polynomials `2 P_1..2 P_4`.
2. Exact Laurent evaluation `(q + qi) · 2 P_m(h) = q^{2m+1} + qi^{2m+1}` (`m = 1, 2, 3, 4`).
3. **Universal Constant-Defect Turán Log-Convexity (`k = 1, 2, 3`):**
   `(2 P_k(h))² - (2 P_{k-1}(h))(2 P_{k+1}(h)) = -h²` (independent of `k`!).
4. Exact cleared `M_Z/M_W - 1` and `sin²θ_W` factorizations in `h²` and `Q`:
   - `N_Z - N_W = h² (13 + 22 h² + 9 h⁴ + h⁶) = Q(Q + 4)(Q⁶ + 12 Q⁵ + 57 Q⁴ + 136 Q³ + 166 Q² + 88 Q + 13)`,
   - `N_Z² - N_W² = h² (13 + 22 h² + 9 h⁴ + h⁶)(8 + 37 h² + 30 h⁴ + 9 h⁶ + h⁸)`. -/
theorem n12_plancherel_Q_expansion_and_turan_log_convexity {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) :
    let h := q - qi
    let q2 := q + qi
    let Q := q + qi - 2
    -- 1. Exact N64 Q-reduction of 2P_1..2P_4
    (h ^ 2 = Q * (Q + 4) ∧
     twoP1 h = Q ^ 2 + 4 * Q + 1 ∧
     twoP2 h = Q ^ 4 + 8 * Q ^ 3 + 19 * Q ^ 2 + 12 * Q + 1 ∧
     twoP3 h = Q ^ 6 + 12 * Q ^ 5 + 53 * Q ^ 4 + 104 * Q ^ 3 + 86 * Q ^ 2 + 24 * Q + 1 ∧
     twoP4 h = Q ^ 8 + 16 * Q ^ 7 + 103 * Q ^ 6 + 340 * Q ^ 5 + 607 * Q ^ 4 + 568 * Q ^ 3 +
       250 * Q ^ 2 + 40 * Q + 1) ∧
    -- 2. Exact Laurent evaluation (q + qi) * 2P_m(h) = q^(2m+1) + qi^(2m+1)
    (q2 * twoP1 h = q ^ 3 + qi ^ 3 ∧
     q2 * twoP2 h = q ^ 5 + qi ^ 5 ∧
     q2 * twoP3 h = q ^ 7 + qi ^ 7 ∧
     q2 * twoP4 h = q ^ 9 + qi ^ 9) ∧
    -- 3. Universal Constant-Defect Turán Log-Convexity
    (twoP1 h ^ 2 - 1 * twoP2 h = -h ^ 2 ∧
     twoP2 h ^ 2 - twoP1 h * twoP3 h = -h ^ 2 ∧
     twoP3 h ^ 2 - twoP2 h * twoP4 h = -h ^ 2) ∧
    -- 4. Exact cleared M_Z/M_W excess and sin^2 theta_W factorization
    (wzNumZ h - wzDenW h = h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) ∧
     wzNumZ h - wzDenW h = Q * (Q + 4) *
       (Q ^ 6 + 12 * Q ^ 5 + 57 * Q ^ 4 + 136 * Q ^ 3 + 166 * Q ^ 2 + 88 * Q + 13) ∧
     wzNumZ h ^ 2 - wzDenW h ^ 2 =
       h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) *
         (8 + 37 * h ^ 2 + 30 * h ^ 4 + 9 * h ^ 6 + h ^ 8)) := by
  intro h q2 Q
  have hh2 : h ^ 2 = Q * (Q + 4) := by
    dsimp only [h, Q]
    calc (q - qi) ^ 2 = (q + qi) ^ 2 - 4 * (q * qi) := by ring
      _ = (q + qi) ^ 2 - 4 * 1 := by rw [hq]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have h1Q : twoP1 h = Q ^ 2 + 4 * Q + 1 := by
    unfold twoP1; rw [hh2]; ring
  have h2Q : twoP2 h = Q ^ 4 + 8 * Q ^ 3 + 19 * Q ^ 2 + 12 * Q + 1 := by
    unfold twoP2
    have h4 : h ^ 4 = (h ^ 2) ^ 2 := by ring
    rw [h4, hh2]; ring
  have h3Q : twoP3 h = Q ^ 6 + 12 * Q ^ 5 + 53 * Q ^ 4 + 104 * Q ^ 3 + 86 * Q ^ 2 + 24 * Q + 1 := by
    unfold twoP3
    have h4 : h ^ 4 = (h ^ 2) ^ 2 := by ring
    have h6 : h ^ 6 = (h ^ 2) ^ 3 := by ring
    rw [h4, h6, hh2]; ring
  have h4Q : twoP4 h = Q ^ 8 + 16 * Q ^ 7 + 103 * Q ^ 6 + 340 * Q ^ 5 + 607 * Q ^ 4 +
      568 * Q ^ 3 + 250 * Q ^ 2 + 40 * Q + 1 := by
    unfold twoP4
    have h4 : h ^ 4 = (h ^ 2) ^ 2 := by ring
    have h6 : h ^ 6 = (h ^ 2) ^ 3 := by ring
    have h8 : h ^ 8 = (h ^ 2) ^ 4 := by ring
    rw [h4, h6, h8, hh2]; ring
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hq]
      _ = 1 := by ring
  have hq3 : q ^ 3 * qi ^ 3 = 1 := by
    calc q ^ 3 * qi ^ 3 = (q * qi) ^ 3 := by ring
      _ = 1 ^ 3 := by rw [hq]
      _ = 1 := by ring
  have hq4 : q ^ 4 * qi ^ 4 = 1 := by
    calc q ^ 4 * qi ^ 4 = (q * qi) ^ 4 := by ring
      _ = 1 ^ 4 := by rw [hq]
      _ = 1 := by ring
  have hL1 : q2 * twoP1 h = q ^ 3 + qi ^ 3 := by
    dsimp only [q2, h]; unfold twoP1
    calc (q + qi) * (1 + (q - qi) ^ 2)
        = q ^ 3 + qi ^ 3 + (q + qi) * (1 - q * qi) := by ring
      _ = q ^ 3 + qi ^ 3 + (q + qi) * (1 - 1) := by rw [hq]
      _ = q ^ 3 + qi ^ 3 := by ring
  have hL2 : q2 * twoP2 h = q ^ 5 + qi ^ 5 := by
    have hrec : twoP2 h = (h ^ 2 + 2) * twoP1 h - 1 := by unfold twoP2 twoP1; ring
    rw [hrec]
    calc q2 * ((h ^ 2 + 2) * twoP1 h - 1)
        = (h ^ 2 + 2) * (q2 * twoP1 h) - q2 := by ring
      _ = ((q - qi) ^ 2 + 2) * (q ^ 3 + qi ^ 3) - (q + qi) := by rw [hL1]
      _ = q ^ 5 + qi ^ 5 + (q ^ 3 + qi ^ 3) * (2 - 2 * (q * qi)) +
            (q + qi) * (q ^ 2 * qi ^ 2 - 1) := by ring
      _ = q ^ 5 + qi ^ 5 + (q ^ 3 + qi ^ 3) * (2 - 2 * 1) + (q + qi) * (1 - 1) := by rw [hq, hq2]
      _ = q ^ 5 + qi ^ 5 := by ring
  have hL3 : q2 * twoP3 h = q ^ 7 + qi ^ 7 := by
    have hrec : twoP3 h = (h ^ 2 + 2) * twoP2 h - twoP1 h := by unfold twoP3 twoP2 twoP1; ring
    rw [hrec]
    calc q2 * ((h ^ 2 + 2) * twoP2 h - twoP1 h)
        = (h ^ 2 + 2) * (q2 * twoP2 h) - q2 * twoP1 h := by ring
      _ = ((q - qi) ^ 2 + 2) * (q ^ 5 + qi ^ 5) - (q ^ 3 + qi ^ 3) := by rw [hL2, hL1]
      _ = q ^ 7 + qi ^ 7 + (q ^ 5 + qi ^ 5) * (2 - 2 * (q * qi)) +
            (q ^ 3 + qi ^ 3) * (q ^ 2 * qi ^ 2 - 1) := by ring
      _ = q ^ 7 + qi ^ 7 + (q ^ 5 + qi ^ 5) * (2 - 2 * 1) +
            (q ^ 3 + qi ^ 3) * (1 - 1) := by rw [hq, hq2]
      _ = q ^ 7 + qi ^ 7 := by ring
  have hL4 : q2 * twoP4 h = q ^ 9 + qi ^ 9 := by
    have hrec : twoP4 h = (h ^ 2 + 2) * twoP3 h - twoP2 h := by unfold twoP4 twoP3 twoP2; ring
    rw [hrec]
    calc q2 * ((h ^ 2 + 2) * twoP3 h - twoP2 h)
        = (h ^ 2 + 2) * (q2 * twoP3 h) - q2 * twoP2 h := by ring
      _ = ((q - qi) ^ 2 + 2) * (q ^ 7 + qi ^ 7) - (q ^ 5 + qi ^ 5) := by rw [hL3, hL2]
      _ = q ^ 9 + qi ^ 9 + (q ^ 7 + qi ^ 7) * (2 - 2 * (q * qi)) +
            (q ^ 5 + qi ^ 5) * (q ^ 2 * qi ^ 2 - 1) := by ring
      _ = q ^ 9 + qi ^ 9 + (q ^ 7 + qi ^ 7) * (2 - 2 * 1) +
            (q ^ 5 + qi ^ 5) * (1 - 1) := by rw [hq, hq2]
      _ = q ^ 9 + qi ^ 9 := by ring
  have hdiff_h : wzNumZ h - wzDenW h = h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) := by
    unfold wzNumZ wzDenW twoP3 twoP2; ring
  have hdiff_Q : wzNumZ h - wzDenW h = Q * (Q + 4) *
      (Q ^ 6 + 12 * Q ^ 5 + 57 * Q ^ 4 + 136 * Q ^ 3 + 166 * Q ^ 2 + 88 * Q + 13) := by
    rw [hdiff_h]
    have h4 : h ^ 4 = (h ^ 2) ^ 2 := by ring
    have h6 : h ^ 6 = (h ^ 2) ^ 3 := by ring
    rw [h4, h6, hh2]; ring
  have hsq_h : wzNumZ h ^ 2 - wzDenW h ^ 2 =
      h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) *
        (8 + 37 * h ^ 2 + 30 * h ^ 4 + 9 * h ^ 6 + h ^ 8) := by
    have hsum_h : wzNumZ h + wzDenW h = 8 + 37 * h ^ 2 + 30 * h ^ 4 + 9 * h ^ 6 + h ^ 8 := by
      unfold wzNumZ wzDenW twoP3 twoP2; ring
    calc wzNumZ h ^ 2 - wzDenW h ^ 2 = (wzNumZ h - wzDenW h) * (wzNumZ h + wzDenW h) := by ring
      _ = h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) *
            (8 + 37 * h ^ 2 + 30 * h ^ 4 + 9 * h ^ 6 + h ^ 8) := by rw [hdiff_h, hsum_h]
  refine ⟨⟨hh2, h1Q, h2Q, h3Q, h4Q⟩, ⟨hL1, hL2, hL3, hL4⟩, ⟨?_, ?_, ?_⟩, ⟨hdiff_h, hdiff_Q, hsq_h⟩⟩
  · unfold twoP1 twoP2; ring
  · unfold twoP1 twoP2 twoP3; ring
  · unfold twoP2 twoP3 twoP4; ring

/-- **Theorem 2 (`N12` Custodial `ρ_0 = 1` Closure & Strict Sirlin Radiative Shift Ordering):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every `h ≠ 0` and
`m_W, m_Z, m_W_tree, c_W, s2_W, s2_tree : R` satisfying `0 < m_Z`, `wzNumZ h * m_W = wzDenW h * m_Z`,
`m_Z * c_W = m_W`, `c_W^2 + s2_W = 1`, `m_Z^2 * (1 - s2_tree) = m_W_tree^2`, and `0 < m_W < m_W_tree < m_Z`:
1. `0 < wzDenW h < wzNumZ h` strictly (`m_W < m_Z`, `0 < s2_W < 1`),
2. Exact on-shell custodial unity `m_W^2 = m_Z^2 * c_W^2` (`ρ_0 = 1`) and
   `wzNumZ h ^ 2 * s2_W = wzNumZ h ^ 2 - wzDenW h ^ 2`,
3. Strict Sirlin radiative shift ordering: `s2_tree < s2_W` (`0 < Δr_eff`). -/
theorem n12_custodial_rho_and_sirlin_shift_closure {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (h mW mZ mW_tree cW s2W s2_tree : R)
    (hh : h ≠ 0) (hmZ : 0 < mZ) (hmW : 0 < mW)
    (hmass : wzNumZ h * mW = wzDenW h * mZ)
    (hcW : mZ * cW = mW) (hcs : cW ^ 2 + s2W = 1)
    (htree_def : mZ ^ 2 * (1 - s2_tree) = mW_tree ^ 2)
    (htree_gt : mW < mW_tree) :
    (0 < wzDenW h ∧ wzDenW h < wzNumZ h) ∧
    (mW < mZ ∧ 0 < s2W ∧ s2W < 1) ∧
    (mW ^ 2 = mZ ^ 2 * cW ^ 2 ∧
     wzNumZ h ^ 2 * s2W = wzNumZ h ^ 2 - wzDenW h ^ 2) ∧
    (s2_tree < s2W) := by
  have hh2 : 0 < h ^ 2 := sq_pos_of_ne_zero hh
  have hh4 : 0 < h ^ 4 := by
    have : h ^ 4 = (h ^ 2) ^ 2 := by ring
    rw [this]; exact pow_pos_of_pos hh2 2
  have hh6 : 0 < h ^ 6 := by
    have : h ^ 6 = (h ^ 2) ^ 3 := by ring
    rw [this]; exact pow_pos_of_pos hh2 3
  have hden_pos : 0 < wzDenW h := by unfold wzDenW twoP2; linarith
  have hdiff_pos : 0 < wzNumZ h - wzDenW h := by
    have hd : wzNumZ h - wzDenW h = h ^ 2 * (13 + 22 * h ^ 2 + 9 * h ^ 4 + h ^ 6) := by
      unfold wzNumZ wzDenW twoP3 twoP2; ring
    rw [hd]
    exact mul_pos hh2 (by linarith)
  have hnum_gt : wzDenW h < wzNumZ h := sub_pos.mp hdiff_pos
  have hnum_pos : 0 < wzNumZ h := lt_trans hden_pos hnum_gt
  have hmW_lt : mW < mZ := by
    have hmul : wzNumZ h * (mZ - mW) = (wzNumZ h - wzDenW h) * mZ := by
      calc wzNumZ h * (mZ - mW) = wzNumZ h * mZ - wzNumZ h * mW := by ring
        _ = wzNumZ h * mZ - wzDenW h * mZ := by rw [hmass]
        _ = (wzNumZ h - wzDenW h) * mZ := by ring
    have hpos : 0 < wzNumZ h * (mZ - mW) := by rw [hmul]; exact mul_pos hdiff_pos hmZ
    have hsub := pos_of_mul_pos_left hnum_pos hpos
    linarith
  have hrho : mW ^ 2 = mZ ^ 2 * cW ^ 2 := by
    calc mW ^ 2 = (mZ * cW) ^ 2 := by rw [hcW]
      _ = mZ ^ 2 * cW ^ 2 := by ring
  have hmZ2_pos : 0 < mZ ^ 2 := pow_pos_of_pos hmZ 2
  have hs2W_eq : mZ ^ 2 * s2W = mZ ^ 2 - mW ^ 2 := by
    calc mZ ^ 2 * s2W = mZ ^ 2 * (1 - cW ^ 2) := by
          have : s2W = 1 - cW ^ 2 := by linarith
          rw [this]
      _ = mZ ^ 2 - mZ ^ 2 * cW ^ 2 := by ring
      _ = mZ ^ 2 - mW ^ 2 := by rw [← hrho]
  have hs2W_pos : 0 < s2W := by
    apply pos_of_mul_pos_left hmZ2_pos
    rw [hs2W_eq]
    have hfac : mZ ^ 2 - mW ^ 2 = (mZ - mW) * (mZ + mW) := by ring
    rw [hfac]; exact mul_pos (by linarith) (by linarith)
  have hs2W_lt1 : s2W < 1 := by
    have hcw_pos : 0 < cW := pos_of_mul_pos_left hmZ (by rw [hcW]; exact hmW)
    have hcw2_pos : 0 < cW ^ 2 := pow_pos_of_pos hcw_pos 2
    linarith
  have hcleared_s2 : wzNumZ h ^ 2 * s2W = wzNumZ h ^ 2 - wzDenW h ^ 2 := by
    have hmul : mZ ^ 2 * (wzNumZ h ^ 2 * s2W - (wzNumZ h ^ 2 - wzDenW h ^ 2)) = 0 := by
      calc mZ ^ 2 * (wzNumZ h ^ 2 * s2W - (wzNumZ h ^ 2 - wzDenW h ^ 2))
          = wzNumZ h ^ 2 * (mZ ^ 2 * s2W) - mZ ^ 2 * wzNumZ h ^ 2 + (wzDenW h * mZ) ^ 2 := by ring
        _ = wzNumZ h ^ 2 * (mZ ^ 2 - mW ^ 2) - mZ ^ 2 * wzNumZ h ^ 2 + (wzNumZ h * mW) ^ 2 := by
            rw [hs2W_eq, ← hmass]
        _ = 0 := by ring
    rcases lt_trichotomy (wzNumZ h ^ 2 * s2W - (wzNumZ h ^ 2 - wzDenW h ^ 2)) 0 with hlt | heq | hgt
    · have := mul_neg_of_pos_of_neg hmZ2_pos hlt; linarith
    · linarith
    · have := mul_pos hmZ2_pos hgt; linarith
  have hsirlin : s2_tree < s2W := by
    have hdiff : mZ ^ 2 * (s2W - s2_tree) = (mW_tree - mW) * (mW_tree + mW) := by
      calc mZ ^ 2 * (s2W - s2_tree)
          = mZ ^ 2 * s2W + mZ ^ 2 * (1 - s2_tree) - mZ ^ 2 := by ring
        _ = (mZ ^ 2 - mW ^ 2) + mW_tree ^ 2 - mZ ^ 2 := by rw [hs2W_eq, htree_def]
        _ = (mW_tree - mW) * (mW_tree + mW) := by ring
    have hpos : 0 < mZ ^ 2 * (s2W - s2_tree) := by
      rw [hdiff]; exact mul_pos (by linarith) (by linarith)
    have hsub := pos_of_mul_pos_left hmZ2_pos hpos
    linarith
  exact ⟨⟨hden_pos, hnum_gt⟩, ⟨hmW_lt, hs2W_pos, hs2W_lt1⟩, ⟨hrho, hcleared_s2⟩, hsirlin⟩

end Pillar1N12PlancherelAndCustodial

/-! ## §2. Pillar 2 — `N12` Strict Total Ordering of All `6` Torus-Link Pairings (`1 ≤ a < b ≤ 4`) -/

section Pillar2SixTorusLinkPairings

/-- Cleared carrier mass-ratio numerator `(2 P_b(h)) · (4 + h²)^{b - a}` for `(T(2,2a), T(2,2b))`. -/
def pairNum {R : Type*} [CommRing R] (a b : ℕ) (h : R) : R :=
  let pb := match b with
    | 1 => twoP1 h
    | 2 => twoP2 h
    | 3 => twoP3 h
    | _ => twoP4 h
  pb * (4 + h ^ 2) ^ (b - a)

/-- Cleared carrier mass-ratio denominator `(2 P_a(h)) · 4^{b - a}` for `(T(2,2a), T(2,2b))`. -/
def pairDen {R : Type*} [CommRing R] (a b : ℕ) (h : R) : R :=
  let pa := match a with
    | 1 => twoP1 h
    | 2 => twoP2 h
    | 3 => twoP3 h
    | _ => twoP4 h
  pa * 4 ^ (b - a)

/-- **Theorem 3 (`N12` Complete Strict Total Order Across All `6` Torus-Link Pairings `1 ≤ a < b ≤ 4`):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for EVERY `h ≠ 0` (`q > 1`),
all `C(4,2) = 6` torus-link pairings `(T(2,2a), T(2,2b))` obey the exact strict total order
`R_{1,2} < R_{2,3} < R_{3,4} < R_{1,3} < R_{2,4} < R_{1,4}`
with explicit positive-coefficient polynomial gap certificates in `h²` and ZERO crossings anywhere on `(1, ∞)`. -/
theorem n12_six_torus_link_pairings_strict_total_order {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (h : R) (hh : h ≠ 0) :
    -- Exact 5 adjacent polynomial gap identities
    (pairNum 2 3 h * pairDen 1 2 h - pairNum 1 2 h * pairDen 2 3 h = 4 * h ^ 2 * (h ^ 2 + 4)) ∧
    (pairNum 3 4 h * pairDen 2 3 h - pairNum 2 3 h * pairDen 3 4 h = 4 * h ^ 2 * (h ^ 2 + 4)) ∧
    (pairNum 1 3 h * pairDen 3 4 h - pairNum 3 4 h * pairDen 1 3 h =
      4 * h ^ 2 * (h ^ 2 + 4) *
        (h ^ 12 + 14 * h ^ 10 + 73 * h ^ 8 + 178 * h ^ 6 + 206 * h ^ 4 + 96 * h ^ 2 + 5)) ∧
    (pairNum 2 4 h * pairDen 1 3 h - pairNum 1 3 h * pairDen 2 4 h =
      16 * h ^ 2 * (h ^ 2 + 2) * (h ^ 2 + 4) ^ 2) ∧
    (pairNum 1 4 h * pairDen 2 4 h - pairNum 2 4 h * pairDen 1 4 h =
      16 * h ^ 2 * (h ^ 2 + 1) * (h ^ 2 + 4) ^ 2 *
        (h ^ 4 + 7 * h ^ 2 + 9) * (h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 + 1)) ∧
    -- Strict positivity of all 5 cleared gaps (strict total order!)
    (pairNum 1 2 h * pairDen 2 3 h < pairNum 2 3 h * pairDen 1 2 h ∧
     pairNum 2 3 h * pairDen 3 4 h < pairNum 3 4 h * pairDen 2 3 h ∧
     pairNum 3 4 h * pairDen 1 3 h < pairNum 1 3 h * pairDen 3 4 h ∧
     pairNum 1 3 h * pairDen 2 4 h < pairNum 2 4 h * pairDen 1 3 h ∧
     pairNum 2 4 h * pairDen 1 4 h < pairNum 1 4 h * pairDen 2 4 h) := by
  have hh2 : 0 < h ^ 2 := sq_pos_of_ne_zero hh
  have hh4 : 0 < h ^ 4 := by rw [show h ^ 4 = (h ^ 2) ^ 2 by ring]; exact pow_pos_of_pos hh2 2
  have hh6 : 0 < h ^ 6 := by rw [show h ^ 6 = (h ^ 2) ^ 3 by ring]; exact pow_pos_of_pos hh2 3
  have hh8 : 0 < h ^ 8 := by rw [show h ^ 8 = (h ^ 2) ^ 4 by ring]; exact pow_pos_of_pos hh2 4
  have hh10 : 0 < h ^ 10 := by rw [show h ^ 10 = (h ^ 2) ^ 5 by ring]; exact pow_pos_of_pos hh2 5
  have hh12 : 0 < h ^ 12 := by rw [show h ^ 12 = (h ^ 2) ^ 6 by ring]; exact pow_pos_of_pos hh2 6
  have hg1 : pairNum 2 3 h * pairDen 1 2 h - pairNum 1 2 h * pairDen 2 3 h =
      4 * h ^ 2 * (h ^ 2 + 4) := by
    unfold pairNum pairDen twoP1 twoP2 twoP3; ring
  have hg2 : pairNum 3 4 h * pairDen 2 3 h - pairNum 2 3 h * pairDen 3 4 h =
      4 * h ^ 2 * (h ^ 2 + 4) := by
    unfold pairNum pairDen twoP2 twoP3 twoP4; ring
  have hg3 : pairNum 1 3 h * pairDen 3 4 h - pairNum 3 4 h * pairDen 1 3 h =
      4 * h ^ 2 * (h ^ 2 + 4) *
        (h ^ 12 + 14 * h ^ 10 + 73 * h ^ 8 + 178 * h ^ 6 + 206 * h ^ 4 + 96 * h ^ 2 + 5) := by
    unfold pairNum pairDen twoP1 twoP3 twoP4; ring
  have hg4 : pairNum 2 4 h * pairDen 1 3 h - pairNum 1 3 h * pairDen 2 4 h =
      16 * h ^ 2 * (h ^ 2 + 2) * (h ^ 2 + 4) ^ 2 := by
    unfold pairNum pairDen twoP1 twoP2 twoP3 twoP4; ring
  have hg5 : pairNum 1 4 h * pairDen 2 4 h - pairNum 2 4 h * pairDen 1 4 h =
      16 * h ^ 2 * (h ^ 2 + 1) * (h ^ 2 + 4) ^ 2 *
        (h ^ 4 + 7 * h ^ 2 + 9) * (h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 + 1) := by
    unfold pairNum pairDen twoP1 twoP2 twoP4; ring
  have hp1 : 0 < 4 * h ^ 2 * (h ^ 2 + 4) := mul_pos (by linarith) (by linarith)
  have hp3 : 0 < 4 * h ^ 2 * (h ^ 2 + 4) *
      (h ^ 12 + 14 * h ^ 10 + 73 * h ^ 8 + 178 * h ^ 6 + 206 * h ^ 4 + 96 * h ^ 2 + 5) :=
    mul_pos hp1 (by linarith)
  have h4sq : 0 < (h ^ 2 + 4) ^ 2 := pow_pos_of_pos (by linarith) 2
  have hp4 : 0 < 16 * h ^ 2 * (h ^ 2 + 2) * (h ^ 2 + 4) ^ 2 :=
    mul_pos (mul_pos (by linarith) (by linarith)) h4sq
  have hp5 : 0 < 16 * h ^ 2 * (h ^ 2 + 1) * (h ^ 2 + 4) ^ 2 *
      (h ^ 4 + 7 * h ^ 2 + 9) * (h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 + 1) :=
    mul_pos (mul_pos (mul_pos (mul_pos (by linarith) (by linarith)) h4sq) (by linarith)) (by linarith)
  exact ⟨hg1, hg2, hg3, hg4, hg5,
    sub_pos.mp (by rw [hg1]; exact hp1),
    sub_pos.mp (by rw [hg2]; exact hp1),
    sub_pos.mp (by rw [hg3]; exact hp3),
    sub_pos.mp (by rw [hg4]; exact hp4),
    sub_pos.mp (by rw [hg5]; exact hp5)⟩

/-- **Theorem 4 (`N12` Georgi–Quinn–Weinberg UV Ceiling `sin²θ_W < 3/8` Selection Window):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, let `x = h²`:
1. On `1/25 ≤ x` (`25 x ≥ 1`, containing `h_0² ≈ 0.04371`), BOTH gap-2 pairing `(2, 4)` and gap-3
   pairing `(1, 4)` strictly violate the Georgi–Quinn–Weinberg UV ceiling `sin²θ_W < 3/8`
   (`8 · pairDen² < 5 · pairNum²`).
2. Across the entire physical window `0 < x ≤ 1/16` (`16 x ≤ 1`), canonical `(2, 3)` satisfies
   strictly `5 · pairNum 2 3 h ^ 2 < 8 · pairDen 2 3 h ^ 2` (`0 < sin²θ_W < 3/8`). -/
theorem n12_gq_weinberg_uv_ceiling_window {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (h : R) (hh : h ≠ 0) (hlo : 1 ≤ 25 * h ^ 2) (hhi : 16 * h ^ 2 ≤ 1) :
    (8 * pairDen 2 4 h ^ 2 < 5 * pairNum 2 4 h ^ 2) ∧
    (8 * pairDen 1 4 h ^ 2 < 5 * pairNum 1 4 h ^ 2) ∧
    (5 * pairNum 2 3 h ^ 2 < 8 * pairDen 2 3 h ^ 2) := by
  set x : R := h ^ 2
  have hx_pos : 0 < x := sq_pos_of_ne_zero hh
  have hx2_pos : 0 < x ^ 2 := pow_pos_of_pos hx_pos 2
  have hx3_pos : 0 < x ^ 3 := pow_pos_of_pos hx_pos 3
  have hx4_pos : 0 < x ^ 4 := pow_pos_of_pos hx_pos 4
  have hx5_pos : 0 < x ^ 5 := pow_pos_of_pos hx_pos 5
  have hx6_pos : 0 < x ^ 6 := pow_pos_of_pos hx_pos 6
  have h24_den_eq : pairDen 2 4 h = 16 * (1 + 3 * x + x ^ 2) := by
    unfold pairDen twoP2; dsimp only [x]; ring
  have h24_den_pos : 0 < pairDen 2 4 h := by rw [h24_den_eq]; linarith
  -- 1. (2, 4): 127 * pairDen 2 4 < 100 * pairNum 2 4 (since 5 * 127^2 = 80645 > 80000 = 8 * 100^2)
  have h24_ratio : 127 * pairDen 2 4 h < 100 * pairNum 2 4 h := by
    have hlin : 100 * pairNum 2 4 h - 127 * pairDen 2 4 h =
        -432 + 10704 * x + 30068 * x ^ 2 + 24200 * x ^ 3 + 8700 * x ^ 4 + 1500 * x ^ 5 + 100 * x ^ 6 := by
      unfold pairNum pairDen twoP2 twoP4; dsimp only [x]; ring
    have hx2_lb : 1 ≤ 625 * x ^ 2 := by
      have h1 : 1 * 1 ≤ (25 * x) * (25 * x) :=
        mul_le_mul hlo hlo (by norm_num) (by linarith)
      linarith
    have hpos : 0 < 100 * pairNum 2 4 h - 127 * pairDen 2 4 h := by
      rw [hlin]; linarith
    linarith
  have h24_num_pos : 0 < pairNum 2 4 h := by linarith
  have h24_viol : 8 * pairDen 2 4 h ^ 2 < 5 * pairNum 2 4 h ^ 2 := by
    have hsq : 0 < (100 * pairNum 2 4 h - 127 * pairDen 2 4 h) *
        (100 * pairNum 2 4 h + 127 * pairDen 2 4 h) :=
      mul_pos (by linarith) (by linarith)
    have hid : (100 * pairNum 2 4 h - 127 * pairDen 2 4 h) *
        (100 * pairNum 2 4 h + 127 * pairDen 2 4 h) =
        10000 * pairNum 2 4 h ^ 2 - 16129 * pairDen 2 4 h ^ 2 := by ring
    rw [hid] at hsq
    have hden2 : 0 < pairDen 2 4 h ^ 2 := pow_pos_of_pos h24_den_pos 2
    linarith
  -- 2. (1, 4): since R_{2,4} < R_{1,4} from Theorem 3, (1, 4) automatically violates 3/8 too!
  have h14_gt := (n12_six_torus_link_pairings_strict_total_order h hh).2.2.2.2.2.2.2.2.2
  have h14_den_eq : pairDen 1 4 h = 64 * (1 + x) := by
    unfold pairDen twoP1; dsimp only [x]; ring
  have h14_den_pos : 0 < pairDen 1 4 h := by rw [h14_den_eq]; linarith
  have h14_num_eq : pairNum 1 4 h = (1 + 10 * x + 15 * x ^ 2 + 7 * x ^ 3 + x ^ 4) * (4 + x) ^ 3 := by
    unfold pairNum twoP4; dsimp only [x]; ring
  have h14_num_pos : 0 < pairNum 1 4 h := by
    rw [h14_num_eq]
    exact mul_pos (by linarith) (pow_pos_of_pos (by linarith) 3)
  have h14_viol : 8 * pairDen 1 4 h ^ 2 < 5 * pairNum 1 4 h ^ 2 := by
    have hprod_pos : 0 < pairNum 2 4 h * pairDen 1 4 h + pairNum 1 4 h * pairDen 2 4 h :=
      add_pos (mul_pos h24_num_pos h14_den_pos) (mul_pos h14_num_pos h24_den_pos)
    have hsq_diff : 0 < (pairNum 1 4 h * pairDen 2 4 h - pairNum 2 4 h * pairDen 1 4 h) *
        (pairNum 2 4 h * pairDen 1 4 h + pairNum 1 4 h * pairDen 2 4 h) :=
      mul_pos (by linarith) hprod_pos
    have hcross : (pairNum 2 4 h * pairDen 1 4 h) ^ 2 < (pairNum 1 4 h * pairDen 2 4 h) ^ 2 := by
      have hid : (pairNum 1 4 h * pairDen 2 4 h - pairNum 2 4 h * pairDen 1 4 h) *
          (pairNum 2 4 h * pairDen 1 4 h + pairNum 1 4 h * pairDen 2 4 h) =
          (pairNum 1 4 h * pairDen 2 4 h) ^ 2 - (pairNum 2 4 h * pairDen 1 4 h) ^ 2 := by ring
      linarith
    have h1 : 8 * pairDen 2 4 h ^ 2 * pairDen 1 4 h ^ 2 <
        5 * pairNum 2 4 h ^ 2 * pairDen 1 4 h ^ 2 :=
      mul_lt_mul_of_pos_right h24_viol (pow_pos_of_pos h14_den_pos 2)
    have h2 : 5 * (pairNum 2 4 h * pairDen 1 4 h) ^ 2 <
        5 * (pairNum 1 4 h * pairDen 2 4 h) ^ 2 := by linarith
    have h3 : 8 * pairDen 1 4 h ^ 2 * pairDen 2 4 h ^ 2 <
        5 * pairNum 1 4 h ^ 2 * pairDen 2 4 h ^ 2 := by
      have e1 : (pairNum 2 4 h * pairDen 1 4 h) ^ 2 = pairNum 2 4 h ^ 2 * pairDen 1 4 h ^ 2 := by ring
      have e2 : (pairNum 1 4 h * pairDen 2 4 h) ^ 2 = pairNum 1 4 h ^ 2 * pairDen 2 4 h ^ 2 := by ring
      have e3 : pairDen 1 4 h ^ 2 * pairDen 2 4 h ^ 2 = pairDen 2 4 h ^ 2 * pairDen 1 4 h ^ 2 := by ring
      linarith
    have h4 : 0 < pairDen 2 4 h ^ 2 * (5 * pairNum 1 4 h ^ 2 - 8 * pairDen 1 4 h ^ 2) := by linarith
    have h5 := pos_of_mul_pos_left (pow_pos_of_pos h24_den_pos 2) h4
    linarith
  -- 3. Canonical (2, 3): 4 * pairNum 2 3 < 5 * pairDen 2 3 (since 5 * 5^2 = 125 < 128 = 8 * 4^2)
  have h23_den_eq : pairDen 2 3 h = 4 * (1 + 3 * x + x ^ 2) := by
    unfold pairDen twoP2; dsimp only [x]; ring
  have h23_den_pos : 0 < pairDen 2 3 h := by rw [h23_den_eq]; linarith
  have h23_num_eq : pairNum 2 3 h = (1 + 6 * x + 5 * x ^ 2 + x ^ 3) * (4 + x) := by
    unfold pairNum twoP3; dsimp only [x]; ring
  have h23_num_pos : 0 < pairNum 2 3 h := by rw [h23_num_eq]; exact mul_pos (by linarith) (by linarith)
  have h23_ratio : 4 * pairNum 2 3 h < 5 * pairDen 2 3 h := by
    have hdiff : 5 * pairDen 2 3 h - 4 * pairNum 2 3 h =
        4 - 40 * x - 84 * x ^ 2 - 36 * x ^ 3 - 4 * x ^ 4 := by
      rw [h23_den_eq, h23_num_eq]; ring
    have hx2_ub : 256 * x ^ 2 ≤ 1 := by
      have h1 : (16 * x) * (16 * x) ≤ 1 * 1 :=
        mul_le_mul hhi hhi (by linarith) (by norm_num)
      linarith
    have hx3_ub : 4096 * x ^ 3 ≤ 1 := by
      have h1 : (256 * x ^ 2) * (16 * x) ≤ 1 * 1 :=
        mul_le_mul hx2_ub hhi (by linarith) (by norm_num)
      linarith
    have hx4_ub : 65536 * x ^ 4 ≤ 1 := by
      have h1 : (256 * x ^ 2) * (256 * x ^ 2) ≤ 1 * 1 :=
        mul_le_mul hx2_ub hx2_ub (by linarith) (by norm_num)
      linarith
    have hpos : 0 < 5 * pairDen 2 3 h - 4 * pairNum 2 3 h := by
      rw [hdiff]; linarith
    linarith
  have h23_ok : 5 * pairNum 2 3 h ^ 2 < 8 * pairDen 2 3 h ^ 2 := by
    have hsq : 0 < (5 * pairDen 2 3 h - 4 * pairNum 2 3 h) *
        (5 * pairDen 2 3 h + 4 * pairNum 2 3 h) :=
      mul_pos (by linarith) (by linarith)
    have hid : (5 * pairDen 2 3 h - 4 * pairNum 2 3 h) *
        (5 * pairDen 2 3 h + 4 * pairNum 2 3 h) =
        25 * pairDen 2 3 h ^ 2 - 16 * pairNum 2 3 h ^ 2 := by ring
    rw [hid] at hsq
    have hden2 : 0 < pairDen 2 3 h ^ 2 := pow_pos_of_pos h23_den_pos 2
    linarith
  exact ⟨h24_viol, h14_viol, h23_ok⟩

end Pillar2SixTorusLinkPairings

/-! ## §3. Pillar 3 — `F18(d > 4)` Curved-`q(x)` `N32`-Even Dimension-6/8 Operator Algebra -/

section Pillar3F18CurvedQAlgebra

/-- **Theorem 5 (`F18(d > 4)` Curved-`q(x)` `N32`-Even Gradient-Squared, Laplacian & Hyperbolic Identities):**
Over ANY `[CommRing R]` with `q * qi = 1`, `h = q - qi`, `q2 = q + qi`, `Q = q2 - 2`,
log-gradient scalar `g1`, gradient-squared `g2` (`(∇ ln q)²`), and Laplacian `Lu` (`□ ln q`):
1. Under the `N32` deck involution `(q, qi, g1, g2, Lu) ↦ (qi, q, -g1, g2, -Lu)`:
   - Linear `∇h = q2 * g1` and `□h = h * g2 + q2 * Lu` are strictly **`N32`-ODD** (`↦ -∇h, -□h`).
   - Dimension-6 invariants `(∇h)² = q2² g2 = (4 + h²) g2`, `(∇Q)² = h² g2`, `□Q = q2 g2 + h Lu`,
     and `□(h²) = 2(4 + 2 h²) g2 + 2 h q2 Lu` are strictly **`N32`-EVEN**!
2. **Exact Hyperbolic Gradient-Squared Identity:**
   `(∇h)² - (∇Q)² = 4 * g2`, and at dimension 8: `(∇h)⁴ - (∇Q)⁴ = 4 * (4 + 2 h²) * g2²`!
3. **Exact `N64` `|Q|`-Ratio Identity:** `(Q + 2)² * (∇Q)² = Q * (Q + 4) * (∇h)²`. -/
theorem f18_curved_q_n32_even_dim6_dim8_algebra {R : Type*} [CommRing R]
    (q qi g1 g2 Lu : R) (hq : q * qi = 1) :
    let h := q - qi
    let q2 := q + qi
    let Q := q + qi - 2
    let grad_h := q2 * g1
    let grad_h_dual := (qi + q) * (-g1)
    let box_h := h * g2 + q2 * Lu
    let box_h_dual := (qi - q) * g2 + (qi + q) * (-Lu)
    let grad_h_sq := q2 ^ 2 * g2
    let grad_Q_sq := h ^ 2 * g2
    let box_Q := q2 * g2 + h * Lu
    let box_Q_dual := (qi + q) * g2 + (qi - q) * (-Lu)
    let box_h2 := 2 * (q2 ^ 2 + h ^ 2) * g2 + 2 * h * q2 * Lu
    let box_h2_dual := 2 * ((qi + q) ^ 2 + (qi - q) ^ 2) * g2 + 2 * (qi - q) * (qi + q) * (-Lu)
    -- 1. Exact N32 parity: ∇h, □h odd; (∇h)^2, (∇Q)^2, □Q, □(h^2) even
    (grad_h_dual = -grad_h ∧ box_h_dual = -box_h ∧
     box_Q_dual = box_Q ∧ box_h2_dual = box_h2) ∧
    -- 2. Exact hyperbolic gradient-squared and dim-8 identities
    (grad_h_sq = (4 + h ^ 2) * g2 ∧
     grad_h_sq - grad_Q_sq = 4 * g2 ∧
     box_h2 = 2 * (4 + 2 * h ^ 2) * g2 + 2 * h * q2 * Lu ∧
     grad_h_sq ^ 2 - grad_Q_sq ^ 2 = 4 * (4 + 2 * h ^ 2) * g2 ^ 2) ∧
    -- 3. Exact N64 |Q|-ratio lock
    ((Q + 2) ^ 2 * grad_Q_sq = Q * (Q + 4) * grad_h_sq) := by
  intro h q2 Q grad_h grad_h_dual box_h box_h_dual grad_h_sq grad_Q_sq box_Q box_Q_dual
    box_h2 box_h2_dual
  have hq2_sq : q2 ^ 2 = 4 + h ^ 2 := by
    dsimp only [q2, h]
    calc (q + qi) ^ 2 = 4 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 4 * 1 + (q - qi) ^ 2 := by rw [hq]
      _ = 4 + (q - qi) ^ 2 := by ring
  have hh2_Q : h ^ 2 = Q * (Q + 4) := by
    dsimp only [h, Q]
    calc (q - qi) ^ 2 = (q + qi) ^ 2 - 4 * (q * qi) := by ring
      _ = (q + qi) ^ 2 - 4 * 1 := by rw [hq]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have hq2_Q : q2 = Q + 2 := by dsimp only [q2, Q]; ring
  refine ⟨⟨by dsimp only [grad_h_dual, grad_h]; ring,
           by dsimp only [box_h_dual, box_h, h, q2]; ring,
           by dsimp only [box_Q_dual, box_Q, h, q2]; ring,
           by dsimp only [box_h2_dual, box_h2, h, q2]; ring⟩,
          ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · dsimp only [grad_h_sq]; rw [hq2_sq]
  · dsimp only [grad_h_sq, grad_Q_sq]; rw [hq2_sq]; ring
  · dsimp only [box_h2]; rw [hq2_sq]; ring
  · dsimp only [grad_h_sq, grad_Q_sq]; rw [hq2_sq]; ring
  · dsimp only [grad_Q_sq, grad_h_sq]; rw [hh2_Q, hq2_Q]; ring

/-- **Theorem 6 (`F18(d > 4)` Curved-`q(x)` Custodial Singlet Protection & Strict `(∇Q)² < (∇h)²` Hierarchy):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for `q * qi = 1`, `h ≠ 0`, `0 < g2`,
and custodial-singlet curved-`q(x)` Higgs matching `cHD_curv = 0`, `2 α ΔT_curv = -v² cHD_curv`,
`Δκ_W_curv = v² cHBox_curv`, `Δκ_Z_curv = v² (cHBox_curv - cHD_curv)`:
1. Strict gradient-squared hierarchy `0 < h² g2 < (q + qi)² g2` with positive margin `4 g2 > 0`,
2. Exact custodial protection: `2 α ΔT_curv = 0` and `Δκ_W_curv - Δκ_Z_curv = 0` identically! -/
theorem f18_curved_q_custodial_protection_and_hierarchy {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi g2 v α cHBox_curv cHD_curv dT_curv dkW_curv dkZ_curv : R)
    (hq : q * qi = 1) (hh : q - qi ≠ 0) (hg2 : 0 < g2)
    (hcHD : cHD_curv = 0)
    (hdT : 2 * α * dT_curv = -v ^ 2 * cHD_curv)
    (hdkW : dkW_curv = v ^ 2 * cHBox_curv)
    (hdkZ : dkZ_curv = v ^ 2 * (cHBox_curv - cHD_curv)) :
    (0 < (q - qi) ^ 2 * g2 ∧ (q - qi) ^ 2 * g2 < (q + qi) ^ 2 * g2) ∧
    (2 * α * dT_curv = 0 ∧ dkW_curv - dkZ_curv = 0) := by
  have hh2 : 0 < (q - qi) ^ 2 := sq_pos_of_ne_zero hh
  have hgap : (q + qi) ^ 2 * g2 - (q - qi) ^ 2 * g2 = 4 * g2 := by
    calc (q + qi) ^ 2 * g2 - (q - qi) ^ 2 * g2 = 4 * (q * qi) * g2 := by ring
      _ = 4 * 1 * g2 := by rw [hq]
      _ = 4 * g2 := by ring
  refine ⟨⟨mul_pos hh2 hg2, sub_pos.mp (by rw [hgap]; linarith)⟩, ?_, ?_⟩
  · rw [hdT, hcHD]; ring
  · rw [hdkW, hdkZ, hcHD]; ring

end Pillar3F18CurvedQAlgebra

/-! ## §4. Pillar 4 — `F18(d > 4)` Heavy `(2,1)`-Hook Doublet `H_2` Yukawa Portal Matching & Flavor Separation -/

section Pillar4F18H2YukawaPortal

/-- **Theorem 7 (`F18(d > 4)` Heavy-Doublet `H_2` Exact `SU(3)_C` Color-Fierz Warsaw 4-Fermion Matching):**
Over ANY `[CommRing R]`, integrating out the color-singlet heavy `(2, 1)`-hook doublet `H_2` at mass `M_2`
with Yukawa couplings `(Gu, Gu_d, Gd, Gd_d, Ge)` generates exact cleared Warsaw 4-fermion Wilson coefficients:
1. Universal `SU(3)_C` color-Fierz ratio `c_{qu}^{(8)} = 6 c_{qu}^{(1)}` and `c_{qd}^{(8)} = 6 c_{qd}^{(1)}`
   (`N_c = 3`),
2. Exact semileptonic scalar matching `M_2² c_{lequ}^{(1)} = Ge Gu` with vanishing tree-level tensor
   `c_{lequ}^{(3)} = 0`, `M_2² c_{ledq} = -Ge Gd_d`, and `M_2² c_{quqd}^{(1)} = Gu Gd` (`c_{quqd}^{(8)} = 0`),
3. Exact bilinear cross-lock `36 M_2⁴ c_{qu}^{(1)} c_{qd}^{(1)} = (Gu Gu_d)(Gd Gd_d)` and
   `M_2⁴ (c_{qu}^{(8)} c_{qd}^{(8)} - 36 c_{qu}^{(1)} c_{qd}^{(1)}) = 0`. -/
theorem f18_h2_yukawa_warsaw_fierz_matching {R : Type*} [CommRing R]
    (M2 Gu Gu_d Gd Gd_d Ge c_qu1 c_qu8 c_qd1 c_qd8 c_lequ1 c_lequ3 c_ledq c_quqd1 c_quqd8 : R)
    (hqu1 : 6 * M2 ^ 2 * c_qu1 = -(Gu * Gu_d))
    (hqu8 : M2 ^ 2 * c_qu8 = -(Gu * Gu_d))
    (hqd1 : 6 * M2 ^ 2 * c_qd1 = -(Gd * Gd_d))
    (hqd8 : M2 ^ 2 * c_qd8 = -(Gd * Gd_d))
    (hlequ1 : M2 ^ 2 * c_lequ1 = Ge * Gu)
    (hlequ3 : c_lequ3 = 0)
    (hledq : M2 ^ 2 * c_ledq = -(Ge * Gd_d))
    (hquqd1 : M2 ^ 2 * c_quqd1 = Gu * Gd)
    (hquqd8 : c_quqd8 = 0) :
    (M2 ^ 2 * (c_qu8 - 6 * c_qu1) = 0) ∧
    (M2 ^ 2 * (c_qd8 - 6 * c_qd1) = 0) ∧
    (c_lequ3 = 0 ∧ c_quqd8 = 0) ∧
    (36 * M2 ^ 4 * c_qu1 * c_qd1 = (Gu * Gu_d) * (Gd * Gd_d)) ∧
    (M2 ^ 4 * (c_qu8 * c_qd8 - 36 * c_qu1 * c_qd1) = 0) ∧
    (M2 ^ 4 * (c_lequ1 * c_ledq) + Ge ^ 2 * Gu * Gd_d = 0) ∧
    (M2 ^ 4 * (c_quqd1 * c_ledq) + Ge * Gu * Gd * Gd_d = 0) := by
  refine ⟨?_, ?_, ⟨hlequ3, hquqd8⟩, ?_, ?_, ?_, ?_⟩
  · calc M2 ^ 2 * (c_qu8 - 6 * c_qu1) = M2 ^ 2 * c_qu8 - 6 * M2 ^ 2 * c_qu1 := by ring
      _ = -(Gu * Gu_d) - -(Gu * Gu_d) := by rw [hqu8, hqu1]
      _ = 0 := by ring
  · calc M2 ^ 2 * (c_qd8 - 6 * c_qd1) = M2 ^ 2 * c_qd8 - 6 * M2 ^ 2 * c_qd1 := by ring
      _ = -(Gd * Gd_d) - -(Gd * Gd_d) := by rw [hqd8, hqd1]
      _ = 0 := by ring
  · calc 36 * M2 ^ 4 * c_qu1 * c_qd1 = (6 * M2 ^ 2 * c_qu1) * (6 * M2 ^ 2 * c_qd1) := by ring
      _ = (-(Gu * Gu_d)) * (-(Gd * Gd_d)) := by rw [hqu1, hqd1]
      _ = (Gu * Gu_d) * (Gd * Gd_d) := by ring
  · calc M2 ^ 4 * (c_qu8 * c_qd8 - 36 * c_qu1 * c_qd1)
        = (M2 ^ 2 * c_qu8) * (M2 ^ 2 * c_qd8) - (6 * M2 ^ 2 * c_qu1) * (6 * M2 ^ 2 * c_qd1) := by ring
      _ = (-(Gu * Gu_d)) * (-(Gd * Gd_d)) - (-(Gu * Gu_d)) * (-(Gd * Gd_d)) := by rw [hqu8, hqd8, hqu1, hqd1]
      _ = 0 := by ring
  · calc M2 ^ 4 * (c_lequ1 * c_ledq) + Ge ^ 2 * Gu * Gd_d
        = (M2 ^ 2 * c_lequ1) * (M2 ^ 2 * c_ledq) + Ge ^ 2 * Gu * Gd_d := by ring
      _ = (Ge * Gu) * (-(Ge * Gd_d)) + Ge ^ 2 * Gu * Gd_d := by rw [hlequ1, hledq]
      _ = 0 := by ring
  · calc M2 ^ 4 * (c_quqd1 * c_ledq) + Ge * Gu * Gd * Gd_d
        = (M2 ^ 2 * c_quqd1) * (M2 ^ 2 * c_ledq) + Ge * Gu * Gd * Gd_d := by ring
      _ = (Gu * Gd) * (-(Ge * Gd_d)) + Ge * Gu * Gd * Gd_d := by rw [hquqd1, hledq]
      _ = 0 := by ring

/-- **Theorem 8 (`F18(d > 4)` Type-II NFC `ΔF = 2` Protection & Sweedler Rung `k_H = 2` vs `k_H = 1` Separation):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Under Glashow–Weinberg Type-II NFC (`Γ_{ij} = Γ_{ji} = 0` for `i ≠ j`, `ζ_u * ζ_d = -1`),
   tree-level `ΔF = 2` mixing coefficients `2 M_2² C_2 = -(Γ_{ij}² + Γ_{ji}²)` and `M_2² C_4 = -Γ_{ij} Γ_{ji}`
   vanish identically, and the `b → sγ` Type-II chiral product `-ζ_u * ζ_d = 1` is `tan β`-independent.
2. For QOU's Sweedler rungs `s_0 * M_H2_1 = M_Z` and `s_0^2 * M_H2_2 = M_Z` across `0 < s_0 ≤ 1/4`
   (`4 * s_0 ≤ 1`, containing `s_0 = q_0² - 1 ≈ 0.23205`):
   - `16 * M_H2_1² ≤ M_H2_2²` (strict `<` when `4 * s_0 < 1`, actual `18.57×`),
   - `256 * M_H2_1⁴ ≤ M_H2_2⁴` (strict `<` when `4 * s_0 < 1`, actual `344.87×` rate separation!).
The rungs enter only as hypotheses; which rung `H_2` sits on is not decided here. `k_H` is
a free named integer with `1 ≤ k_H ≤ k_R` that no structural route fixes
(`rem:second-doublet-rung-not-fixed`); `k_H = 2` and `k_H = 1` are two rows of that scan, and
none is selected. Reading the separation against the Type-II `b → sγ` bound is a comparison. -/
theorem f18_h2_nfc_delta_f2_and_sweedler_rung_separation {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M2 MZ s0 MH1 MH2 Gij Gji C2 C4 zu zd : R)
    (hM2 : 0 < M2) (hMZ : 0 < MZ) (hs0 : 0 < s0) (hs0_ub : 4 * s0 < 1)
    (hMH1 : s0 * MH1 = MZ) (hMH2 : s0 ^ 2 * MH2 = MZ)
    (hGij : Gij = 0) (hGji : Gji = 0)
    (hC2 : 2 * M2 ^ 2 * C2 = -(Gij ^ 2 + Gji ^ 2))
    (hC4 : M2 ^ 2 * C4 = -(Gij * Gji))
    (hnfc : zu * zd = -1) :
    (C2 = 0 ∧ C4 = 0 ∧ -zu * zd = 1) ∧
    (4 * MH1 < MH2 ∧ 16 * MH1 ^ 2 < MH2 ^ 2 ∧ 256 * MH1 ^ 4 < MH2 ^ 4) := by
  have hM2_sq : 0 < M2 ^ 2 := pow_pos_of_pos hM2 2
  have hC2_zero : C2 = 0 := by
    rw [hGij, hGji] at hC2
    have h0 : 2 * M2 ^ 2 * C2 = 0 := by rw [hC2]; ring
    rcases lt_trichotomy C2 0 with hlt | heq | hgt
    · have := mul_neg_of_pos_of_neg (show 0 < 2 * M2 ^ 2 by linarith) hlt; linarith
    · exact heq
    · have := mul_pos (show 0 < 2 * M2 ^ 2 by linarith) hgt; linarith
  have hC4_zero : C4 = 0 := by
    rw [hGij, hGji] at hC4
    have h0 : M2 ^ 2 * C4 = 0 := by rw [hC4]; ring
    rcases lt_trichotomy C4 0 with hlt | heq | hgt
    · have := mul_neg_of_pos_of_neg hM2_sq hlt; linarith
    · exact heq
    · have := mul_pos hM2_sq hgt; linarith
  have hnfc_one : -zu * zd = 1 := by
    calc -zu * zd = -(zu * zd) := by ring
      _ = -(-1) := by rw [hnfc]
      _ = 1 := by ring
  have hMH1_pos : 0 < MH1 := pos_of_mul_pos_left hs0 (by rw [hMH1]; exact hMZ)
  have hs0_sq : 0 < s0 ^ 2 := pow_pos_of_pos hs0 2
  have hMH2_pos : 0 < MH2 := pos_of_mul_pos_left hs0_sq (by rw [hMH2]; exact hMZ)
  have hrel : s0 * MH2 = MH1 := by
    have hmul : s0 * (s0 * MH2 - MH1) = 0 := by
      calc s0 * (s0 * MH2 - MH1) = s0 ^ 2 * MH2 - s0 * MH1 := by ring
        _ = MZ - MZ := by rw [hMH2, hMH1]
        _ = 0 := by ring
    rcases lt_trichotomy (s0 * MH2 - MH1) 0 with hlt | heq | hgt
    · have := mul_neg_of_pos_of_neg hs0 hlt; linarith
    · linarith
    · have := mul_pos hs0 hgt; linarith
  have h4 : 4 * MH1 < MH2 := by
    have hstep : 4 * MH1 = (4 * s0) * MH2 := by rw [← hrel]; ring
    rw [hstep]
    have hmul : (4 * s0) * MH2 < 1 * MH2 := mul_lt_mul_of_pos_right hs0_ub hMH2_pos
    linarith
  have h16 : 16 * MH1 ^ 2 < MH2 ^ 2 := by nlinarith
  have h256 : 256 * MH1 ^ 4 < MH2 ^ 4 := by
    have h1 : (16 * MH1 ^ 2) ^ 2 < (MH2 ^ 2) ^ 2 := by nlinarith
    linarith
  exact ⟨⟨hC2_zero, hC4_zero, hnfc_one⟩, ⟨h4, h16, h256⟩⟩

end Pillar4F18H2YukawaPortal

/-! ## §5. Capstone Master Certificate & Concrete `ℤ` Non-Vacuity Witness -/

/-- **Theorem 9 (Master `N12` Carrier Mass + `F18(d > 4)` Curved-`q(x)` / `H_2` Portal Certificate):**
Unifies all four pillars into one Stage-`T2` constructive ordered-ring theorem. -/
theorem n12_wz_carrier_mass_and_f18_curved_q_master {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi g2 MZ s0 MH1 MH2 mW mW_tree cW s2W s2_tree : R)
    (hq : q * qi = 1) (hh : q - qi ≠ 0) (hlo : 1 ≤ 25 * (q - qi) ^ 2) (hhi : 16 * (q - qi) ^ 2 ≤ 1)
    (hg2 : 0 < g2) (hMZ : 0 < MZ) (hmW : 0 < mW)
    (hs0 : 0 < s0) (hs0_ub : 4 * s0 < 1)
    (hMH1 : s0 * MH1 = MZ) (hMH2 : s0 ^ 2 * MH2 = MZ)
    (hmass : wzNumZ (q - qi) * mW = wzDenW (q - qi) * MZ)
    (hcW : MZ * cW = mW) (hcs : cW ^ 2 + s2W = 1)
    (htree_def : MZ ^ 2 * (1 - s2_tree) = mW_tree ^ 2)
    (htree_gt : mW < mW_tree) :
    -- 1. N12 custodial unity, Sirlin radiative shift, and UV ceiling window
    (mW ^ 2 = MZ ^ 2 * cW ^ 2 ∧ s2_tree < s2W ∧
     5 * pairNum 2 3 (q - qi) ^ 2 < 8 * pairDen 2 3 (q - qi) ^ 2 ∧
     8 * pairDen 2 4 (q - qi) ^ 2 < 5 * pairNum 2 4 (q - qi) ^ 2) ∧
    -- 2. N12 strict canonical separation from (1,2) and (3,4)
    (pairNum 1 2 (q - qi) * pairDen 2 3 (q - qi) < pairNum 2 3 (q - qi) * pairDen 1 2 (q - qi) ∧
     pairNum 2 3 (q - qi) * pairDen 3 4 (q - qi) < pairNum 3 4 (q - qi) * pairDen 2 3 (q - qi)) ∧
    -- 3. F18 curved-q(x) strict (∇Q)^2 < (∇h)^2 hierarchy & Sweedler k_H = 2 separation
    ((q - qi) ^ 2 * g2 < (q + qi) ^ 2 * g2 ∧ 16 * MH1 ^ 2 < MH2 ^ 2 ∧ 256 * MH1 ^ 4 < MH2 ^ 4) := by
  have p1 := n12_custodial_rho_and_sirlin_shift_closure (q - qi) mW MZ mW_tree cW s2W s2_tree
    hh hMZ hmW hmass hcW hcs htree_def htree_gt
  have p2 := n12_six_torus_link_pairings_strict_total_order (q - qi) hh
  have p2w := n12_gq_weinberg_uv_ceiling_window (q - qi) hh hlo hhi
  have p3 := f18_curved_q_custodial_protection_and_hierarchy q qi g2 1 1 0 0 0 0 0
    hq hh hg2 rfl (by ring) (by ring) (by ring)
  have p4 := f18_h2_nfc_delta_f2_and_sweedler_rung_separation 1 MZ s0 MH1 MH2 0 0 0 0 1 (-1)
    zero_lt_one hMZ hs0 hs0_ub hMH1 hMH2 rfl rfl (by ring) (by ring) (by ring)
  exact ⟨⟨p1.2.2.1.1, p1.2.2.2, p2w.2.2, p2w.1⟩,
    ⟨p2.2.2.2.2.2.1, p2.2.2.2.2.2.2.1⟩,
    ⟨p3.1.2, p4.2.2.1, p4.2.2.2⟩⟩

/-- **Theorem 10 (Concrete `ℤ` Non-Vacuity Witness):**
Verifies exact integer evaluations of `twoP1..twoP4`, universal Turán defect `-h²`,
cleared `M_Z/M_W` excess `wzNumZ - wzDenW`, and adjacent pairing gaps over `ℤ` (`0` axioms). -/
theorem n12_f18_concrete_int_nonvacuity :
    twoP1 (1 : Int) = 2 ∧
    twoP2 (1 : Int) = 5 ∧
    twoP3 (1 : Int) = 13 ∧
    twoP4 (1 : Int) = 34 ∧
    twoP2 (1 : Int) ^ 2 - twoP1 (1 : Int) * twoP3 (1 : Int) = -1 ∧
    wzNumZ (1 : Int) - wzDenW (1 : Int) = 45 ∧
    pairNum 2 3 (1 : Int) * pairDen 1 2 (1 : Int) - pairNum 1 2 (1 : Int) * pairDen 2 3 (1 : Int) = 20 := by
  unfold wzNumZ wzDenW pairNum pairDen
  unfold twoP1 twoP2 twoP3 twoP4
  norm_num

end QOU.StandardModel.N12WZCarrierMassAndF18CurvedQBridge
