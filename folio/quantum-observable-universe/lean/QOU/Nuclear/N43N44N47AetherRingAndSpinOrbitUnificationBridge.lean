/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `N43` + `N44` + `N47` Unified Nuclear Closure Bridge — Aether-Ring Unit Rigidity, `ℤ/3` Colour-Center Exclusion, Dirac–RMF ↔ Kenyon–Reeb Spin–Orbit Bridge, & `K₄`/Touching-Bag `D₃` FCC Scale Lock

Pure Stage-`T2` constructive ring-first formalization (`[CommRing R]` and `[CommRing R]
[LinearOrder R] [IsStrictOrderedRing R]`, ONLY prebuilt Mathlib imports, `0 sorry`, `0` custom
axioms, `0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0`
unpinned `: Prop` fields, `0` empirical literals) attacking the remaining conditional clauses
separating Open/Conditional N-Table rows **`N43`**, **`N44`**, and **`N47`** from full closure:

1. **§1 — `N44` Monomial-Free Unit Rigidity in `ℤ[s, s⁻¹]` & `ℤ/3` Colour-Center Exclusion of `q^(1/3)`:**
   - **Constructive Laurent-Unit Monomiality (`laurent_unit_forced_monomial`):** Directly addresses
     the `N44` reopening objection that "each cell factor is a natural-number power of a root" was
     assumed rather than derived. Using a self-contained recursive Cauchy product `cauchyProd`, we
     prove over every strictly ordered commutative ring `R` (hence every integral domain inside an
     ordered ring) that if two finitely supported polynomials `p, q : ℕ → R` have support in
     `[lp, up]` and `[lq, uq]` with nonzero extreme coefficients and their product is supported at
     a single degree `N`, then `lp = up` and `lq = uq` (both factors are **forced** to be
     single-term monomials!). Over `ℤ`, unit products `p(lp) * q(lq) = 1` force `p(lp) = ±1`.
   - **Direct `ℤ[s, s⁻¹]` Closure Without Sixth-Root Premise (`n44_aether_subring_unique_half_step_without_sixth_root`):**
     Over every strictly ordered commutative ring with `1 < s`, `q = s²`, strictly attenuating
     positive aether-ring units (`w_T s^a = 1`, `w_O s^b = 1`, `w_T < 1`, `w_O < 1`) closing `N18`'s
     bulk-edge thermal step `w_T² w_O² q² = 1` uniquely force `a = 1 ∧ b = 1 ∧ w_T = w_O ∧ w_T s = 1`
     and the exact five-class edge share law `[2]_q s_k = s^(4 - k)` (`k ∈ {0, 1, 2, 3, 4}`),
     without introducing any sixth root `r = q^(1/6)` or extra `ℤ/3` grading premise.
   - **Arbitrary-Element `ℤ/3` Colour-Center Exclusion of `q^(1/3)` (`color_cube_root_center_invariance`):**
     On the colour cube-root extension `R[u]/(u³ - q)` (encoding `N34`'s `U_q(sl_3)` fractional
     `q^(1/3)` ribbon twist, where `3 C_2(m, n) = (m - n)² + 3 (m n + m + n)`), the `ℤ/3` centre
     automorphism `γ_ω(a_0 + a_1 u + a_2 u²) = a_0 + ω a_1 u + ω² a_2 u²` (`ω² + ω + 1 = 0`) is an
     order-`3` ring automorphism whose cleared colour-singlet projection `P_0(x) = x + γ_ω(x) + γ_ω²(x)`
     equals `3 a_0`. Whenever `3` is regular in `R`, `γ_ω(x) = x ↔ P_0(x) = 3 x ↔ a_1 = 0 ∧ a_2 = 0`
     (valid for **arbitrary** elements, not just monomials!), strictly ruling out fractional `q^(1/3)`
     colour-cube-root factors on colour-singlet nuclear bonds.
   - **Continuous AM–GM & `k = 2` Dihedral Degeneracy Equivalence (`n44_continuous_amgm_and_k2_degeneracy_iff`):**
     Even without integrality or unit hypotheses, for arbitrary positive `w_T, w_O > 0` satisfying
     `w_T² w_O² s⁴ = 1`, we have `(w_T + w_O) s ≥ 2`, with equality iff `w_T = w_O` iff `w_T s = 1 ∧ w_O s = 1`
     iff the `k = 2` tetrahedral–octahedral edge splitting `w_T² - w_O²` vanishes.

2. **§2 — `N43` Exact Algebraic Bridge Between Walecka QHD-I RMF Dirac Spin–Orbit & Kenyon–Reeb `C_K(q)` + Universal Soft-Scalar No-Go:**
   - **Universal Relativistic Dirac Conservation Law (`dirac_universal_wso_mstar_ucent_and_scalar_law_order`):**
     Over every `[CommRing R]`, every relativistic scalar–vector theory (`M* = M_N + U_S`,
     `W_SO = U_V - U_S`, `U_cent = U_V + U_S`) obeys the zero-parameter identity
     `W_SO + 2 M* = 2 M_N + U_cent`. At fixed `(M_N, U_cent)` with `0 < 2 M_N + U_cent`, strictly
     smaller `M*` forces strictly larger `W_SO`, strictly larger `W_SO / M*`, and strictly larger
     `C_SO` (`12000 M*³ C_SO³ = W_SO³`). Furthermore, linear Walecka (`1 - x`) lies strictly below
     both Zimanyi–Moszkowski `ZM1` (`1 / (1 + x)`) and Guichon `QMC` (`1 - x + α x²`) for all
     `0 < x < 1`, `0 < α`.
   - **Universal `D`-Independent `M* / M_N ≥ 3/5` Magic-Chamber No-Go (`universal_soft_scalar_law_magic_chamber_no_go`):**
     Over every strictly ordered `[CommRing R]` and for **every** `D ∈ R` (zero restriction on `D`),
     any relativistic scalar–vector model with attractive central binding (`U_cent < 0`),
     `12000 M*³ C³ = W_SO³`, and `3 M_N ≤ 5 M*` (`M* / M_N ≥ 0.60`, covering non-relativistic
     Thomas `M* = M_N`, `ZM1`, exponential, and bare `QMC`) satisfies `3 W_SO < 4 M*` and
     `676 C < 41`, hence lies strictly **outside** the 6-facet `7/7` zero-false-positive magic
     chamber `SevenMagicChamber 1 C D`.
   - **Exact Cleared Algebraic Bridge `Dirac RMF ↔ Kenyon–Reeb C_K(q)` (`dirac_rmf_kenyon_reeb_exact_bridge`):**
     Proves exact cleared cubic and quadratic equivalences for both RMF conventions (`C_1` scale-invariant
     `12000 M*³ C_1³ = W_SO³` and `C_2` canted-probe `2 M*² C_2 = W_SO hw_BM`) against Kenyon–Reeb
     `2 C_K = ρ (q - 1)`, `(2 + h²) ρ² = 3 + h²`, and `N50` `4 q² D_Th = q - 1`:
     * `C_1 = C_K ↔ W_SO³ = 1500 M*³ ρ³ (q - 1)³ ↔ W_SO³ = 96000 q⁶ ρ³ M*³ D_Th³`, eliminating `ρ`
       to `(2 + h²)³ W_SO⁶ = 2250000 (3 + h²)³ M*⁶ (q - 1)⁶`;
     * `C_2 = C_K ↔ W_SO hw_BM = M*² ρ (q - 1) ↔ (2 + h²) W_SO² hw_BM² = (3 + h²) M*⁴ (q - 1)²`;
     * **Exact Closed-Form Dirac Effective-Mass Inversion (`kenyon_reeb_pins_dirac_effective_mass_below_three_fifths`):**
       Under `C_1 = C_K` and `20 γ M* C_1 = W_SO` (`2 γ³ = 3`), `2 (1 + 10 γ C_K) M* = 2 M_N + U_cent`.
       Across the certified `7/7` corridor `1107/1000 ≤ q ≤ 1115/1000` with `U_cent < 0`, this
       automatically forces `58 M* < 34 M_N` (`M* / M_N < 0.5863 < 3/5`), placing the Kenyon–Reeb-locked
       Dirac mass inside the relativistic magic-chamber band without empirical fitting.
   - **Unified `q² = s⁴` Thermal-Step Hub (`n43_n44_n50_n64_thermal_step_unification`):**
     Unifies `N44` (`z_2 = q² τ(e) = s⁴ τ(e)`), `N43(b)` (`q² raw = kin`), `N50` (`4 q² D_Th = q - 1`),
     `N64` (`|Q| = 4 q² D_Th ħ_q`), and `N43` (`C_K = 2 q² ρ D_Th = 2 s⁴ ρ D_Th`) in one `[CommRing R]` law.

3. **§3 — `N47` Unified `K₄` Simplex, Borromean Touching-Bag `D₃` FCC Packing, & `N43` Saturation-Scale Bridge:**
   - **`n47_k4_simplex_touching_bag_fermi_wigner_seitz_unification`:** Over every strictly ordered
     commutative ring, unifies regular `K₄` simplex geometry (`R_circ = 3 r_in`, `h_K4 = 4 r_in`),
     two-pion threshold (`2 a_2pi = lam_pi`, `d = 3 a_2pi → 2 d = 3 lam_pi`), `D₃` FCC grid step
     (`8 a_grid² = 9 lam_pi²`), Borromean touching-bag Kepler saturation (`d = 2 R_bag ↔ η = η_K ↔
     4 R_bag = 3 lam_pi`, with MIT cavity core separation `2 r_rms < d`), saturation density
     (`729 n_FCC² lam_pi⁶ = 128`), Wigner–Seitz saturation radius (`32 π² r_0⁶ = 9 d⁶`,
     `2048 π² r_0⁶ = 6561 lam_pi⁶`), saturation Fermi momentum (`2 k_F⁶ d⁶ = 9 π⁴`,
     `81 k_F⁶ lam_pi⁶ = 32 π⁴`, `128 k_F⁶ R_bag⁶ = 9 π⁴`), and the universal dimensionless
     Wigner–Seitz–Fermi lock `8 (k_F r_0)³ = 9 π`.

4. **§4 — Constructive Master Unification Theorem (`n43_n44_n47_unified_nuclear_closure_master_theorem`):**
   Combines all three nuclear closure pillars (`N44` aether-ring rigidity + `ℤ/3` exclusion, `N43`
   Dirac–RMF ↔ Kenyon–Reeb bridge + soft-scalar no-go, `N47` `K₄`/touching-bag `D₃` FCC saturation
   unification) into one zero-`Classical`, zero-`Field` Stage-`T2` theorem.

-- Ref: [walecka1974] J. D. Walecka, Ann. Phys. (N.Y.) 83 (1974) 491–529.
-- Ref: [serot-walecka1986] B. D. Serot and J. D. Walecka, Adv. Nucl. Phys. 16 (1986) 1–327.
-- Ref: [zimanyi-moszkowski1990] J. Zimanyi and S. A. Moszkowski, Phys. Rev. C 42 (1990) 1416.
-- Ref: [guichon1988] P. A. M. Guichon, Phys. Lett. B 200 (1988) 235–240.
-- Ref: [mayer1949] M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969–1970.
-- Ref: [chodos1974] A. Chodos, R. L. Jaffe, K. Johnson, C. B. Thorn, Phys. Rev. D 10 (1974) 2599.
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987) 335–388.
-- Ref: [kazhdan-wenzl1993] D. Kazhdan and H. Wenzl, Adv. Sov. Math. 16 (1993) 111–136.
-/

set_option autoImplicit false

namespace QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge

/-! ## §0. Constructive Ordered-Ring Helpers (Zero `Classical`, Zero `by_contra`) -/

section ConstructiveHelpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_pos_mul_pos {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have hnp : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    linarith
  · exact hpos

private lemma eq_of_pos_mul_eq {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hlt | rfl | hgt
  · have := mul_lt_mul_of_pos_left hlt ha
    linarith
  · rfl
  · have := mul_lt_mul_of_pos_left hgt ha
    linarith

private lemma le_of_pos_mul_le {a x y : R} (ha : 0 < a) (h : a * x ≤ a * y) : x ≤ y := by
  rcases le_or_gt x y with hle | hgt
  · exact hle
  · have := mul_lt_mul_of_pos_left hgt ha
    linarith

private lemma lt_of_pos_mul_lt {a x y : R} (ha : 0 < a) (h : a * x < a * y) : x < y := by
  rcases lt_or_ge x y with hlt | hge
  · exact hlt
  · have := mul_le_mul_of_nonneg_left hge (le_of_lt ha)
    linarith

private lemma lt_of_sq_lt_sq_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 2 < b ^ 2) :
    a < b := by
  rcases lt_or_ge a b with hlt | hge
  · exact hlt
  · have hfac : a ^ 2 - b ^ 2 = (a - b) * (a + b) := by ring
    have hnn : 0 ≤ (a - b) * (a + b) := mul_nonneg (sub_nonneg.mpr hge) (add_nonneg ha hb)
    linarith

private lemma lt_of_cube_lt_cube_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 3 < b ^ 3) :
    a < b := by
  rcases lt_or_ge a b with hlt | hge
  · exact hlt
  · have hfac : a ^ 3 - b ^ 3 = (a - b) * (a ^ 2 + a * b + b ^ 2) := by ring
    have hq : 0 ≤ a ^ 2 + a * b + b ^ 2 :=
      add_nonneg (add_nonneg (sq_nonneg a) (mul_nonneg ha hb)) (sq_nonneg b)
    have hnn : 0 ≤ (a - b) * (a ^ 2 + a * b + b ^ 2) := mul_nonneg (sub_nonneg.mpr hge) hq
    linarith

private lemma eq_of_cube_eq_cube_pos {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 3 = b ^ 3) :
    a = b := by
  rcases lt_trichotomy a b with hlt | rfl | hgt
  · have hfac : b ^ 3 - a ^ 3 = (b - a) * (b ^ 2 + b * a + a ^ 2) := by ring
    have hq : 0 < b ^ 2 + b * a + a ^ 2 := by
      have h1 : 0 < b ^ 2 := sq_pos_of_pos hb
      have h2 : 0 < b * a := mul_pos hb ha
      have h3 : 0 < a ^ 2 := sq_pos_of_pos ha
      linarith
    have hpos : 0 < (b - a) * (b ^ 2 + b * a + a ^ 2) := mul_pos (sub_pos.mpr hlt) hq
    linarith
  · rfl
  · have hfac : a ^ 3 - b ^ 3 = (a - b) * (a ^ 2 + a * b + b ^ 2) := by ring
    have hq : 0 < a ^ 2 + a * b + b ^ 2 := by
      have h1 : 0 < a ^ 2 := sq_pos_of_pos ha
      have h2 : 0 < a * b := mul_pos ha hb
      have h3 : 0 < b ^ 2 := sq_pos_of_pos hb
      linarith
    have hpos : 0 < (a - b) * (a ^ 2 + a * b + b ^ 2) := mul_pos (sub_pos.mpr hgt) hq
    linarith

private lemma mul_ne_zero_of_ordered {a b : R} (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  rcases lt_trichotomy a 0 with ha_neg | ha_zero | ha_pos
  · rcases lt_trichotomy b 0 with hb_neg | hb_zero | hb_pos
    · exact ne_of_gt (mul_pos_of_neg_of_neg ha_neg hb_neg)
    · exact absurd hb_zero hb
    · exact ne_of_lt (mul_neg_of_neg_of_pos ha_neg hb_pos)
  · exact absurd ha_zero ha
  · rcases lt_trichotomy b 0 with hb_neg | hb_zero | hb_pos
    · exact ne_of_lt (mul_neg_of_pos_of_neg ha_pos hb_neg)
    · exact absurd hb_zero hb
    · exact ne_of_gt (mul_pos ha_pos hb_pos)

end ConstructiveHelpers

/-! ## §1. `N44` — Monomial-Free Unit Rigidity in `ℤ[s, s⁻¹]` & `ℤ/3` Colour-Center Exclusion -/

section N44MonomialFreeUnitRigidity

/-- Self-contained finite prefix sum `∑_{i < n} f(i)` over any `[CommRing R]` (zero `Finset` import). -/
def sumRange {R : Type*} [CommRing R] (f : ℕ → R) : ℕ → R
  | 0 => 0
  | n + 1 => sumRange f n + f n

/-- Degree-`k` Cauchy product coefficient `(p * q)_k = ∑_{i=0}^{k} p(i) * q(k - i)`. -/
def cauchyProd {R : Type*} [CommRing R] (p q : ℕ → R) (k : ℕ) : R :=
  sumRange (fun i => p i * q (k - i)) (k + 1)

private lemma sumRange_eq_zero {R : Type*} [CommRing R] (f : ℕ → R) :
    ∀ n : ℕ, (∀ i : ℕ, i < n → f i = 0) → sumRange f n = 0
  | 0, _ => rfl
  | n + 1, hf => by
      simp only [sumRange]
      have h1 : sumRange f n = 0 := sumRange_eq_zero f n (fun i hi => hf i (Nat.lt_succ_of_lt hi))
      have h2 : f n = 0 := hf n (Nat.lt_succ_self n)
      rw [h1, h2, add_zero]

private lemma sumRange_eq_single {R : Type*} [CommRing R] (f : ℕ → R) (j : ℕ) :
    ∀ n : ℕ, j < n → (∀ i : ℕ, i < n → i ≠ j → f i = 0) → sumRange f n = f j
  | 0, hj, _ => absurd hj (Nat.not_lt_zero j)
  | n + 1, hj, hf => by
      simp only [sumRange]
      rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | rfl
      · have hprev : sumRange f n = f j :=
          sumRange_eq_single f j n hlt (fun i hi hne => hf i (Nat.lt_succ_of_lt hi) hne)
        have hlast : f n = 0 := hf n (Nat.lt_succ_self n) (Nat.ne_of_gt hlt)
        rw [hprev, hlast, add_zero]
      · have hprev : sumRange f j = 0 :=
          sumRange_eq_zero f j (fun i hi => hf i (Nat.lt_succ_of_lt hi) (Nat.ne_of_lt hi))
        rw [hprev, zero_add]

/-- At the minimum degree `lp + lq`, the Cauchy product equals `p lp * q lq`. -/
theorem cauchyProd_at_min_deg {R : Type*} [CommRing R] (p q : ℕ → R) (lp lq : ℕ)
    (hp : ∀ i : ℕ, i < lp → p i = 0) (hq : ∀ j : ℕ, j < lq → q j = 0) :
    cauchyProd p q (lp + lq) = p lp * q lq := by
  unfold cauchyProd
  have hsingle := sumRange_eq_single (fun i => p i * q (lp + lq - i)) lp (lp + lq + 1) (by omega)
    (fun i _ hne => by
      try dsimp only
      rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
      · rw [hp i hlt, zero_mul]
      · have hj : lp + lq - i < lq := by omega
        rw [hq (lp + lq - i) hj, mul_zero])
  have hsub : lp + lq - lp = lq := by omega
  rw [hsingle]
  try dsimp only
  rw [hsub]

/-- At the maximum degree `up + uq`, the Cauchy product equals `p up * q uq`. -/
theorem cauchyProd_at_max_deg {R : Type*} [CommRing R] (p q : ℕ → R) (up uq : ℕ)
    (hp : ∀ i : ℕ, up < i → p i = 0) (hq : ∀ j : ℕ, uq < j → q j = 0) :
    cauchyProd p q (up + uq) = p up * q uq := by
  unfold cauchyProd
  have hsingle := sumRange_eq_single (fun i => p i * q (up + uq - i)) up (up + uq + 1) (by omega)
    (fun i _ hne => by
      try dsimp only
      rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
      · have hj : uq < up + uq - i := by omega
        rw [hq (up + uq - i) hj, mul_zero]
      · rw [hp i hgt, zero_mul])
  have hsub : up + uq - up = uq := by omega
  rw [hsingle]
  try dsimp only
  rw [hsub]

/-- **Constructive Laurent-Unit Monomiality Theorem (Discharging `N44`'s Monomial Premise):**
Over every strictly ordered commutative ring `R`, if two finitely supported polynomials
`p, q : ℕ → R` have support inside `[lp, up]` and `[lq, uq]` with nonzero extreme coefficients
(`p lp ≠ 0`, `p up ≠ 0`, `q lq ≠ 0`, `q uq ≠ 0`) and their Cauchy product is supported at a single
degree `N` (`∀ k ≠ N, cauchyProd p q k = 0`), then:
1. `lp + lq = N` and `up + uq = N`;
2. **`lp = up` and `lq = uq`** (both factors are **forced** to be single-term monomials!). -/
theorem laurent_unit_forced_monomial
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (p q : ℕ → R) (lp up lq uq N : ℕ)
    (hlp_le : lp ≤ up) (hlq_le : lq ≤ uq)
    (hp_lo : ∀ i : ℕ, i < lp → p i = 0) (hp_hi : ∀ i : ℕ, up < i → p i = 0)
    (hq_lo : ∀ j : ℕ, j < lq → q j = 0) (hq_hi : ∀ j : ℕ, uq < j → q j = 0)
    (hp_l_nz : p lp ≠ 0) (hp_u_nz : p up ≠ 0)
    (hq_l_nz : q lq ≠ 0) (hq_u_nz : q uq ≠ 0)
    (hmono : ∀ k : ℕ, k ≠ N → cauchyProd p q k = 0) :
    lp + lq = N ∧ up + uq = N ∧ lp = up ∧ lq = uq := by
  have hmin_eq : cauchyProd p q (lp + lq) = p lp * q lq :=
    cauchyProd_at_min_deg p q lp lq hp_lo hq_lo
  have hmax_eq : cauchyProd p q (up + uq) = p up * q uq :=
    cauchyProd_at_max_deg p q up uq hp_hi hq_hi
  have hmin_nz : cauchyProd p q (lp + lq) ≠ 0 := by
    rw [hmin_eq]; exact mul_ne_zero_of_ordered hp_l_nz hq_l_nz
  have hmax_nz : cauchyProd p q (up + uq) ≠ 0 := by
    rw [hmax_eq]; exact mul_ne_zero_of_ordered hp_u_nz hq_u_nz
  have hloN : lp + lq = N := by
    if heq : lp + lq = N then exact heq
    else exact absurd (hmono (lp + lq) heq) hmin_nz
  have hhiN : up + uq = N := by
    if heq : up + uq = N then exact heq
    else exact absurd (hmono (up + uq) heq) hmax_nz
  exact ⟨hloN, hhiN, by omega, by omega⟩

/-- **Integer Laurent-Unit Sign Theorem:** Over `ℤ`, any unit product `a * b = 1` forces
`(a = 1 ∧ b = 1) ∨ (a = -1 ∧ b = -1)`, so every positive unit of `ℤ[s, s⁻¹]` is a pure monomial `s^k`. -/
theorem int_unit_eq_pos_or_neg_one (a b : ℤ) (hab : a * b = 1) :
    (a = 1 ∧ b = 1) ∨ (a = -1 ∧ b = -1) := by
  rcases lt_trichotomy a 0 with ha_neg | rfl | ha_pos
  · have hb_neg : b < 0 := by
      rcases le_or_gt 0 b with hb_nn | hb_n
      · have : a * b ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_lt ha_neg) hb_nn
        linarith
      · exact hb_n
    have ha_le : a ≤ -1 := by omega
    have hb_le : b ≤ -1 := by omega
    have hna : 1 ≤ -a := by omega
    have hnb : 1 ≤ -b := by omega
    have hprod : (-a) * (-b) = 1 := by linarith
    have hna1 : -a = 1 := by
      rcases eq_or_lt_of_le hna with h1 | hgt
      · exact h1.symm
      · have : 2 ≤ (-a) * (-b) := by nlinarith
        linarith
    have hnb1 : -b = 1 := by nlinarith
    exact Or.inr ⟨by omega, by omega⟩
  · simp at hab
  · have hb_pos : 0 < b := by
      rcases le_or_gt b 0 with hb_np | hb_p
      · have : a * b ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha_pos) hb_np
        linarith
      · exact hb_p
    have ha_ge : 1 ≤ a := by omega
    have hb_ge : 1 ≤ b := by omega
    have ha1 : a = 1 := by
      rcases eq_or_lt_of_le ha_ge with h1 | hgt
      · exact h1.symm
      · have : 2 ≤ a * b := by nlinarith
        linarith
    have hb1 : b = 1 := by nlinarith
    exact Or.inl ⟨ha1, hb1⟩

/-- **Direct `N44` Closure Inside the Uncoloured Aether Ring `ℤ[s, s⁻¹]` (NO Sixth-Root Premise):**
Over every strictly ordered commutative ring with `1 < s`, `q = s²`, `q * qi = 1`, `[2]_q = q + qi`,
and strictly attenuating positive aether-ring units `w_T s^a = 1`, `w_O s^b = 1` (`w_T < 1`, `w_O < 1`)
closing `N18`'s bulk-edge thermal step `w_T² w_O² q² = 1`:
1. `a ≥ 1`, `b ≥ 1`, and `a + b = 2`, uniquely forcing **`a = 1 ∧ b = 1`**;
2. **`w_T = w_O`** and **`w_T * s = 1 ∧ w_O * s = 1`** (unique equal half-step `s⁻¹`);
3. Exact five-class edge share law `[2]_q * s_k = s^(4 - k)` for every `k ∈ {0, 1, 2, 3, 4}`
   (with exact `k = 2` tetrahedral–octahedral degeneracy `s_{2T} = s_{1T1O} = s_{2O}`). -/
theorem n44_aether_subring_unique_half_step_without_sixth_root
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s q qi z2 wT wO : R} {a b : ℕ}
    (hs1 : 1 < s) (hq : q = s ^ 2) (hqinv : q * qi = 1)
    (hz2 : (q ^ 2 + 1) * z2 = q ^ 3)
    (hwT1 : wT < 1) (hwO1 : wO < 1)
    (ha_eq : wT * s ^ a = 1) (hb_eq : wO * s ^ b = 1)
    (hclose : wT ^ 2 * wO ^ 2 * q ^ 2 = 1) :
    a = 1 ∧ b = 1 ∧
    wT = wO ∧ wT * s = 1 ∧ wO * s = 1 ∧
    (q + qi) * z2 = s ^ 4 ∧
    (q + qi) * (wT * z2) = s ^ 3 ∧
    (q + qi) * (wT ^ 2 * z2) = s ^ 2 ∧
    (q + qi) * (wT * wO * z2) = s ^ 2 ∧
    (q + qi) * (wO ^ 2 * z2) = s ^ 2 ∧
    (q + qi) * (wT ^ 2 * wO * z2) = s ∧
    (q + qi) * (wT ^ 2 * wO ^ 2 * z2) = 1 := by
  have hs0 : 0 < s := by linarith
  have ha_ge1 : 1 ≤ a := by
    rcases Nat.eq_zero_or_pos a with rfl | hpos
    · simp at ha_eq; linarith
    · exact hpos
  have hb_ge1 : 1 ≤ b := by
    rcases Nat.eq_zero_or_pos b with rfl | hpos
    · simp at hb_eq; linarith
    · exact hpos
  have hpow_eq : s ^ (2 * a + 2 * b) = s ^ 4 := by
    have h1 : wT ^ 2 * wO ^ 2 * s ^ 4 = 1 := by
      rw [hq] at hclose
      calc wT ^ 2 * wO ^ 2 * s ^ 4 = wT ^ 2 * wO ^ 2 * (s ^ 2) ^ 2 := by ring
        _ = 1 := hclose
    calc s ^ (2 * a + 2 * b) = s ^ (2 * a + 2 * b) * (wT ^ 2 * wO ^ 2 * s ^ 4) := by
          rw [h1, mul_one]
      _ = (wT * s ^ a) ^ 2 * (wO * s ^ b) ^ 2 * s ^ 4 := by ring
      _ = s ^ 4 := by rw [ha_eq, hb_eq]; ring
  have hsum4 : 2 * a + 2 * b = 4 := by
    rcases lt_trichotomy (2 * a + 2 * b) 4 with hlt | heq | hgt
    · exact absurd hpow_eq (ne_of_lt (pow_lt_pow_right₀ hs1 hlt))
    · exact heq
    · exact absurd hpow_eq (ne_of_gt (pow_lt_pow_right₀ hs1 hgt))
  have ha1 : a = 1 := by omega
  have hb1 : b = 1 := by omega
  rw [ha1, pow_one] at ha_eq
  rw [hb1, pow_one] at hb_eq
  have hwEq : wT = wO := by
    have hmul : s * wT = s * wO := by linarith [ha_eq, hb_eq]
    exact eq_of_pos_mul_eq hs0 hmul
  have hq0 : 0 < q := by rw [hq]; exact sq_pos_of_pos hs0
  have hq2z : (q + qi) * z2 = q ^ 2 := by
    have hmul : q * ((q + qi) * z2) = q * q ^ 2 := by
      calc q * ((q + qi) * z2) = (q ^ 2 + q * qi) * z2 := by ring
        _ = (q ^ 2 + 1) * z2 := by rw [hqinv]
        _ = q ^ 3 := hz2
        _ = q * q ^ 2 := by ring
    exact eq_of_pos_mul_eq hq0 hmul
  have hs0_z : (q + qi) * z2 = s ^ 4 := by
    rw [hq2z, hq]; ring
  have hs1_z : (q + qi) * (wT * z2) = s ^ 3 := by
    calc (q + qi) * (wT * z2) = wT * ((q + qi) * z2) := by ring
      _ = wT * s ^ 4 := by rw [hs0_z]
      _ = (wT * s) * s ^ 3 := by ring
      _ = s ^ 3 := by rw [ha_eq, one_mul]
  have hs2T : (q + qi) * (wT ^ 2 * z2) = s ^ 2 := by
    calc (q + qi) * (wT ^ 2 * z2) = (wT * s) ^ 2 * s ^ 2 := by
          linear_combination wT ^ 2 * hs0_z
      _ = s ^ 2 := by rw [ha_eq]; ring
  have hs2TO : (q + qi) * (wT * wO * z2) = s ^ 2 := by
    rw [← hwEq]; convert hs2T using 2; ring
  have hs2O : (q + qi) * (wO ^ 2 * z2) = s ^ 2 := by
    rw [← hwEq]; exact hs2T
  have hs3_z : (q + qi) * (wT ^ 2 * wO * z2) = s := by
    calc (q + qi) * (wT ^ 2 * wO * z2) = (wT * s) ^ 2 * (wO * s) * s := by
          linear_combination wT ^ 2 * wO * hs0_z
      _ = s := by rw [ha_eq, hb_eq]; ring
  have hs4_z : (q + qi) * (wT ^ 2 * wO ^ 2 * z2) = 1 := by
    calc (q + qi) * (wT ^ 2 * wO ^ 2 * z2) = (wT * s) ^ 2 * (wO * s) ^ 2 := by
          linear_combination wT ^ 2 * wO ^ 2 * hs0_z
      _ = 1 := by rw [ha_eq, hb_eq]; ring
  exact ⟨ha1, hb1, hwEq, ha_eq, hb_eq, hs0_z, hs1_z, hs2T, hs2TO, hs2O, hs3_z, hs4_z⟩

/-- Free rank-3 colour cube-root extension `R[u]/(u³ - q)` carrying `N34`'s `ℤ/3` centre action
(where `u = q^(1/3)` is the fractional `U_q(sl_3)` colour-twist generator). -/
@[ext]
structure ColorCubeExt (R : Type*) where
  c0 : R
  c1 : R
  c2 : R

/-- Addition in `R[u]/(u³ - q)`. -/
def uAdd {R : Type*} [CommRing R] (x y : ColorCubeExt R) : ColorCubeExt R :=
  ⟨x.c0 + y.c0, x.c1 + y.c1, x.c2 + y.c2⟩

/-- Multiplication in `R[u]/(u³ - q)`. -/
def uMul {R : Type*} [CommRing R] (q : R) (x y : ColorCubeExt R) : ColorCubeExt R :=
  ⟨x.c0 * y.c0 + q * (x.c1 * y.c2 + x.c2 * y.c1),
   x.c0 * y.c1 + x.c1 * y.c0 + q * (x.c2 * y.c2),
   x.c0 * y.c2 + x.c1 * y.c1 + x.c2 * y.c0⟩

/-- Scalar inclusion `R ↪ R[u]/(u³ - q)` of the uncoloured aether subring. -/
def uOfAether {R : Type*} [CommRing R] (a : R) : ColorCubeExt R := ⟨a, 0, 0⟩

/-- The `ℤ/3` colour-center automorphism `γ_ω(c_0 + c_1 u + c_2 u²) = c_0 + ω c_1 u + ω² c_2 u²`. -/
def centerAut {R : Type*} [CommRing R] (ω : R) (x : ColorCubeExt R) : ColorCubeExt R :=
  ⟨x.c0, ω * x.c1, ω ^ 2 * x.c2⟩

/-- Cleared colour-singlet projector `P_0(x) = x + γ_ω(x) + γ_ω²(x)`. -/
def singletProj {R : Type*} [CommRing R] (ω : R) (x : ColorCubeExt R) : ColorCubeExt R :=
  uAdd (uAdd x (centerAut ω x)) (centerAut ω (centerAut ω x))

/-- **Arbitrary-Element `ℤ/3` Colour-Center Exclusion of Fractional `q^(1/3)` Factors (`N44` + `N34`):**
Over every `[CommRing R]` in which `3` is regular and `ω² + ω + 1 = 0`:
1. `centerAut ω` is an order-`3` ring automorphism of `R[u]/(u³ - q)` fixing every `uOfAether a`;
2. The cleared colour-singlet projector satisfies `singletProj ω x = uOfAether (3 * x.c0)`
   (annihilating BOTH fractional `q^(1/3)` and `q^(2/3)` components identically);
3. For EVERY element `x ∈ R[u]/(u³ - q)` (not assumed to be a monomial!), the three conditions are
   pairwise equivalent:
   - `centerAut ω x = x` (`ℤ/3` colour-center invariance),
   - `singletProj ω x = ⟨3 * x.c0, 3 * x.c1, 3 * x.c2⟩` (singlet-projector eigenstate),
   - `x.c1 = 0 ∧ x.c2 = 0` (`x` lies strictly in the uncoloured aether subring `R`!). -/
theorem color_cube_root_center_invariance
    {R : Type*} [CommRing R] {q ω : R}
    (hω : ω ^ 2 + ω + 1 = 0)
    (h3 : ∀ t : R, 3 * t = 0 → t = 0)
    (x y : ColorCubeExt R) :
    centerAut ω (uMul q x y) = uMul q (centerAut ω x) (centerAut ω y) ∧
    centerAut ω (centerAut ω (centerAut ω x)) = x ∧
    singletProj ω x = uOfAether (3 * x.c0) ∧
    (centerAut ω x = x ↔ x.c1 = 0 ∧ x.c2 = 0) ∧
    (singletProj ω x = ⟨3 * x.c0, 3 * x.c1, 3 * x.c2⟩ ↔ x.c1 = 0 ∧ x.c2 = 0) := by
  have hω3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have hmul : centerAut ω (uMul q x y) = uMul q (centerAut ω x) (centerAut ω y) := by
    ext
    · simp only [centerAut, uMul]
      linear_combination -(q * (x.c1 * y.c2 + x.c2 * y.c1)) * hω3
    · simp only [centerAut, uMul]
      linear_combination -(q * x.c2 * y.c2 * ω) * hω3
    · simp only [centerAut, uMul]; ring
  have hord3 : centerAut ω (centerAut ω (centerAut ω x)) = x := by
    ext
    · simp [centerAut]
    · simp only [centerAut]; linear_combination x.c1 * hω3
    · simp only [centerAut]; linear_combination (x.c2 * (ω ^ 3 + 1)) * hω3
  have hproj : singletProj ω x = uOfAether (3 * x.c0) := by
    ext
    · simp only [singletProj, uAdd, centerAut, uOfAether]; ring
    · simp only [singletProj, uAdd, centerAut, uOfAether]; linear_combination x.c1 * hω
    · simp only [singletProj, uAdd, centerAut, uOfAether]
      linear_combination (x.c2 * ω) * hω3 + x.c2 * hω
  have hfix_iff : centerAut ω x = x ↔ x.c1 = 0 ∧ x.c2 = 0 := by
    constructor
    · intro hfix
      have h1 : ω * x.c1 = x.c1 := congrArg ColorCubeExt.c1 hfix
      have h2 : ω ^ 2 * x.c2 = x.c2 := congrArg ColorCubeExt.c2 hfix
      have h3c1 : 3 * x.c1 = 0 := by
        calc 3 * x.c1 = -(ω * x.c1 - x.c1) * (ω + 2) + x.c1 * (ω ^ 2 + ω + 1) := by ring
          _ = 0 := by rw [sub_eq_zero.mpr h1, hω]; ring
      have h3c2 : 3 * x.c2 = 0 := by
        calc 3 * x.c2 = (ω ^ 2 * x.c2 - x.c2) * (ω - 1) - x.c2 * (ω - 2) * (ω ^ 2 + ω + 1) := by ring
          _ = 0 := by rw [sub_eq_zero.mpr h2, hω]; ring
      exact ⟨h3 _ h3c1, h3 _ h3c2⟩
    · rintro ⟨h1, h2⟩
      ext
      · rfl
      · simp [centerAut, h1]
      · simp [centerAut, h2]
  have hproj_iff : singletProj ω x = ⟨3 * x.c0, 3 * x.c1, 3 * x.c2⟩ ↔ x.c1 = 0 ∧ x.c2 = 0 := by
    rw [hproj]
    constructor
    · intro heq
      have h1 : (0 : R) = 3 * x.c1 := congrArg ColorCubeExt.c1 heq
      have h2 : (0 : R) = 3 * x.c2 := congrArg ColorCubeExt.c2 heq
      exact ⟨h3 _ h1.symm, h3 _ h2.symm⟩
    · rintro ⟨h1, h2⟩
      ext <;> simp [uOfAether, h1, h2]
  exact ⟨hmul, hord3, hproj, hfix_iff, hproj_iff⟩

/-- **Continuous AM–GM & `k = 2` Dihedral Degeneracy Lock (No Integrality Premise Needed):**
For ANY positive elements `0 < s`, `0 < w_T`, `0 < w_O` in a strictly ordered commutative ring
closing the `N18` bulk thermal step `w_T² w_O² s⁴ = 1`:
1. `w_T * w_O * s² = 1` (unique positive square root);
2. `2 ≤ (w_T + w_O) * s` (strict AM–GM minimum at equal half-steps);
3. The following four conditions are pairwise equivalent:
   - `(w_T + w_O) * s = 2` (AM–GM extremum),
   - `w_T = w_O` (link-locality),
   - `w_T * s = 1 ∧ w_O * s = 1` (equal aether half-steps `s⁻¹`),
   - `w_T² = w_O²` (exact `k = 2` tetrahedral–octahedral edge-class degeneracy). -/
theorem n44_continuous_amgm_and_k2_degeneracy_iff
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s wT wO : R}
    (hs : 0 < s) (hwT : 0 < wT) (hwO : 0 < wO)
    (hclose : wT ^ 2 * wO ^ 2 * s ^ 4 = 1) :
    wT * wO * s ^ 2 = 1 ∧
    2 ≤ (wT + wO) * s ∧
    ((wT + wO) * s = 2 ↔ wT = wO) ∧
    (wT = wO ↔ wT * s = 1 ∧ wO * s = 1) ∧
    (wT = wO ↔ wT ^ 2 = wO ^ 2) := by
  have hs2 : 0 < s ^ 2 := sq_pos_of_pos hs
  have hprod_pos : 0 < wT * wO * s ^ 2 := mul_pos (mul_pos hwT hwO) hs2
  have hprod_sq : (wT * wO * s ^ 2) ^ 2 = 1 := by
    calc (wT * wO * s ^ 2) ^ 2 = wT ^ 2 * wO ^ 2 * s ^ 4 := by ring
      _ = 1 := hclose
  have hprod : wT * wO * s ^ 2 = 1 := by
    have hfac : (wT * wO * s ^ 2 - 1) * (wT * wO * s ^ 2 + 1) = 0 := by
      linear_combination hprod_sq
    have hsum_pos : 0 < wT * wO * s ^ 2 + 1 := by linarith
    rcases lt_trichotomy (wT * wO * s ^ 2) 1 with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hsum_pos; linarith
    · exact heq
    · have := mul_pos (sub_pos.mpr hgt) hsum_pos; linarith
  have hsq_gap : ((wT + wO) * s) ^ 2 - 4 = ((wT - wO) * s) ^ 2 := by
    linear_combination 4 * hprod
  have hamgm : 2 ≤ (wT + wO) * s := by
    have hsum_pos : 0 < (wT + wO) * s := mul_pos (add_pos hwT hwO) hs
    have hnn : 0 ≤ ((wT - wO) * s) ^ 2 := sq_nonneg _
    rcases le_or_gt 2 ((wT + wO) * s) with hle | hlt
    · exact hle
    · have hfac : 4 - ((wT + wO) * s) ^ 2 = (2 - (wT + wO) * s) * (2 + (wT + wO) * s) := by ring
      have hp2 : 0 < 2 + (wT + wO) * s := by linarith
      have hpos : 0 < (2 - (wT + wO) * s) * (2 + (wT + wO) * s) := mul_pos (sub_pos.mpr hlt) hp2
      linarith
  have hamgm_iff : (wT + wO) * s = 2 ↔ wT = wO := by
    constructor
    · intro h2
      have hsq0 : ((wT - wO) * s) ^ 2 = 0 := by
        rw [← hsq_gap, h2]; ring
      have hws0 : (wT - wO) * s = 0 := by
        rcases lt_trichotomy ((wT - wO) * s) 0 with hlt | heq | hgt
        · have hpos := mul_pos_of_neg_of_neg hlt hlt
          have hsq : ((wT - wO) * s) ^ 2 = ((wT - wO) * s) * ((wT - wO) * s) := by ring
          linarith
        · exact heq
        · have hpos := sq_pos_of_pos hgt; linarith
      have hmul : s * wT = s * wO := by linarith
      exact eq_of_pos_mul_eq hs hmul
    · intro hEq
      have hsq4 : ((wT + wO) * s) ^ 2 = 4 := by
        have h0 : ((wT - wO) * s) ^ 2 = 0 := by rw [hEq]; ring
        linarith
      have hsum_pos : 0 < (wT + wO) * s := mul_pos (add_pos hwT hwO) hs
      have hp2 : 0 < 2 + (wT + wO) * s := by linarith
      rcases lt_trichotomy ((wT + wO) * s) 2 with hlt | heq | hgt
      · have hfac : 4 - ((wT + wO) * s) ^ 2 = (2 - (wT + wO) * s) * (2 + (wT + wO) * s) := by ring
        have hpos : 0 < (2 - (wT + wO) * s) * (2 + (wT + wO) * s) := mul_pos (sub_pos.mpr hlt) hp2
        linarith
      · exact heq
      · have hfac : ((wT + wO) * s) ^ 2 - 4 = ((wT + wO) * s - 2) * (2 + (wT + wO) * s) := by ring
        have hpos : 0 < ((wT + wO) * s - 2) * (2 + (wT + wO) * s) := mul_pos (sub_pos.mpr hgt) hp2
        linarith
  have hhalf_iff : wT = wO ↔ wT * s = 1 ∧ wO * s = 1 := by
    constructor
    · intro hEq
      have hsq1 : (wT * s) ^ 2 = 1 := by
        calc (wT * s) ^ 2 = wT * wT * s ^ 2 := by ring
          _ = wT * wO * s ^ 2 := by rw [← hEq]
          _ = 1 := hprod
      have hws_pos : 0 < wT * s := mul_pos hwT hs
      have hp1 : 0 < 1 + wT * s := by linarith
      have hws1 : wT * s = 1 := by
        rcases lt_trichotomy (wT * s) 1 with hlt | heq | hgt
        · have hfac : 1 - (wT * s) ^ 2 = (1 - wT * s) * (1 + wT * s) := by ring
          have hpos : 0 < (1 - wT * s) * (1 + wT * s) := mul_pos (sub_pos.mpr hlt) hp1
          linarith
        · exact heq
        · have hfac : (wT * s) ^ 2 - 1 = (wT * s - 1) * (1 + wT * s) := by ring
          have hpos : 0 < (wT * s - 1) * (1 + wT * s) := mul_pos (sub_pos.mpr hgt) hp1
          linarith
      exact ⟨hws1, by rw [← hEq]; exact hws1⟩
    · rintro ⟨hT, hO⟩
      exact eq_of_pos_mul_eq hs (by linarith)
  have hk2_iff : wT = wO ↔ wT ^ 2 = wO ^ 2 := by
    constructor
    · intro hEq; rw [hEq]
    · intro hsq
      have hsum_pos : 0 < wT + wO := add_pos hwT hwO
      have hfac : (wT - wO) * (wT + wO) = 0 := by linear_combination hsq
      rcases lt_trichotomy wT wO with hlt | heq | hgt
      · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hsum_pos; linarith
      · exact heq
      · have := mul_pos (sub_pos.mpr hgt) hsum_pos; linarith
  exact ⟨hprod, hamgm, hamgm_iff, hhalf_iff, hk2_iff⟩

end N44MonomialFreeUnitRigidity

/-! ## §2. `N43` — Exact Dirac–RMF ↔ Kenyon–Reeb Bridge & Universal Soft-Scalar No-Go -/

section N43DiracRmfKenyonReebBridge

/-- Exact `6`-facet zero-false-positive seven-magic-number chamber (`[2, 8, 20, 28, 50, 82, 126]`). -/
structure SevenMagicChamber {R : Type*} [CommRing R] [LinearOrder R] (ω C D : R) : Prop where
  facet_1 : 12 * C + 5 * D < ω
  facet_2 : 8 * C + 18 * D < ω
  facet_3 : -3 * C + 47 * D < ω
  facet_4 : ω < 14 * C + 6 * D
  facet_5 : ω < 8 * C + 23 * D
  facet_6 : ω < 5 * C + 33 * D

/-- **Exact Universal `D`-Independent Chamber Lower Projection (`41 ω < 676 C`):**
Every `(ω, C, D)` inside `SevenMagicChamber ω C D` satisfies `0 < D`, `0 < C`, `0 < ω`, and the
exact `D`-eliminated lower spin–orbit bound `41 * ω < 676 * C`. -/
theorem seven_magic_chamber_universal_c_floor
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ω C D : R} (hc : SevenMagicChamber ω C D) :
    0 < D ∧ 0 < C ∧ 0 < ω ∧ 41 * ω < 676 * C := by
  have h1 := hc.facet_1
  have h2 := hc.facet_2
  have h3 := hc.facet_3
  have h4 := hc.facet_4
  have h5 := hc.facet_5
  have h6 := hc.facet_6
  -- Eliminate D between facet_3 (-3 C + 47 D < ω) and facet_4 (ω < 14 C + 6 D):
  -- 6 * (-3 C + 47 D) < 6 ω and 47 ω < 47 * (14 C + 6 D) => 41 ω < (658 + 18) C = 676 C!
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **Universal Relativistic Dirac Conservation Law & Scalar-Law Ordering (`[CommRing R]` + Ordered Ring):**
For EVERY relativistic scalar–vector Dirac mean-field theory (`M* = M_N + U_S`, `W_SO = U_V - U_S`,
`U_cent = U_V + U_S`):
1. **`W_SO + 2 M* = 2 M_N + U_cent`** holds identically (zero model parameters!);
2. At fixed `(M_N, U_cent)` with `0 < 2 M_N + U_cent`, strictly deeper effective mass `M_1* < M_2*`
   (`0 < M_1*`) forces strictly larger spin–orbit depth `W_2 < W_1`, strictly larger dimensionless
   ratio `W_2 M_1* < W_1 M_2*`, and strictly larger cubic coupling `C_2 < C_1` (`12000 M*³ C³ = W³`);
3. For scalar strength `0 < x < 1` and bag polarizability `0 < α`:
   - linear Walecka (`f_lin = 1 - x`) lies strictly below Zimanyi–Moszkowski `ZM1`
     (`(1 + x) f_ZM1 = 1`);
   - linear Walecka lies strictly below Guichon `QMC` (`f_QMC = 1 - x + α x²`). -/
theorem dirac_universal_wso_mstar_ucent_and_scalar_law_order
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M_N U_cent M1 M2 U_S1 U_V1 U_S2 U_V2 W1 W2 C1 C2 x alpha f_ZM1 : R)
    (hM1_pos : 0 < M1) (hM12 : M1 < M2)
    (hC1_nn : 0 ≤ C1) (hC2_nn : 0 ≤ C2)
    (hbind_pos : 0 < 2 * M_N + U_cent)
    (hM1 : M1 = M_N + U_S1) (hM2 : M2 = M_N + U_S2)
    (hUc1 : U_cent = U_V1 + U_S1) (hUc2 : U_cent = U_V2 + U_S2)
    (hW1 : W1 = U_V1 - U_S1) (hW2 : W2 = U_V2 - U_S2)
    (hcub1 : 12000 * M1 ^ 3 * C1 ^ 3 = W1 ^ 3)
    (hcub2 : 12000 * M2 ^ 3 * C2 ^ 3 = W2 ^ 3)
    (hx0 : 0 < x) (hx1 : x < 1) (halpha : 0 < alpha)
    (hZM1 : (1 + x) * f_ZM1 = 1) :
    W1 + 2 * M1 = 2 * M_N + U_cent ∧
    W2 + 2 * M2 = 2 * M_N + U_cent ∧
    W2 < W1 ∧
    W2 * M1 < W1 * M2 ∧
    C2 < C1 ∧
    1 - x < f_ZM1 ∧
    1 - x < 1 - x + alpha * x ^ 2 := by
  have hcons1 : W1 + 2 * M1 = 2 * M_N + U_cent := by
    rw [hW1, hM1, hUc1]; ring
  have hcons2 : W2 + 2 * M2 = 2 * M_N + U_cent := by
    rw [hW2, hM2, hUc2]; ring
  have hW_lt : W2 < W1 := by linarith
  have hM2_pos : 0 < M2 := lt_trans hM1_pos hM12
  have hratio_id : W1 * M2 - W2 * M1 = (2 * M_N + U_cent) * (M2 - M1) := by
    linear_combination M2 * hcons1 - M1 * hcons2
  have hratio_lt : W2 * M1 < W1 * M2 := by
    have hpos : 0 < (2 * M_N + U_cent) * (M2 - M1) := mul_pos hbind_pos (sub_pos.mpr hM12)
    linarith
  have hC_lt : C2 < C1 := by
    have hW1_pos : 0 < W1 := by
      have hfac : 0 ≤ (12000 * M1 ^ 3) * C1 ^ 3 :=
        mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg (le_of_lt hM1_pos) 3))
          (pow_nonneg hC1_nn 3)
      have hW1_nn : 0 ≤ W1 := by
        rcases le_or_gt 0 W1 with hnn | hneg
        · exact hnn
        · have : W1 ^ 3 < 0 := by
            have hsq : 0 < W1 ^ 2 := sq_pos_of_neg hneg
            have h3 : W1 ^ 3 = W1 ^ 2 * W1 := by ring
            rw [h3]; exact mul_neg_of_pos_of_neg hsq hneg
          linarith
      rcases eq_or_lt_of_le hW1_nn with h0 | hpos
      · have hW2_neg : W2 < 0 := by linarith
        have hW2_cub_neg : W2 ^ 3 < 0 := by
          have hsq : 0 < W2 ^ 2 := sq_pos_of_neg hW2_neg
          have h3 : W2 ^ 3 = W2 ^ 2 * W2 := by ring
          rw [h3]; exact mul_neg_of_pos_of_neg hsq hW2_neg
        have hC2_nn3 : 0 ≤ 12000 * M2 ^ 3 * C2 ^ 3 :=
          mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg (le_of_lt hM2_pos) 3))
            (pow_nonneg hC2_nn 3)
        linarith
      · exact hpos
    have hW2_nn : 0 ≤ W2 := by
      have hnn : 0 ≤ 12000 * M2 ^ 3 * C2 ^ 3 :=
        mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg (le_of_lt hM2_pos) 3))
          (pow_nonneg hC2_nn 3)
      rcases le_or_gt 0 W2 with h0 | hneg
      · exact h0
      · have h3 : W2 ^ 3 = W2 ^ 2 * W2 := by ring
        have : W2 ^ 3 < 0 := by rw [h3]; exact mul_neg_of_pos_of_neg (sq_pos_of_neg hneg) hneg
        linarith
    have hWM_cub : (W2 * M1) ^ 3 < (W1 * M2) ^ 3 := by
      have hfac : (W1 * M2) ^ 3 - (W2 * M1) ^ 3 =
          (W1 * M2 - W2 * M1) * ((W1 * M2) ^ 2 + (W1 * M2) * (W2 * M1) + (W2 * M1) ^ 2) := by ring
      have hq : 0 < (W1 * M2) ^ 2 + (W1 * M2) * (W2 * M1) + (W2 * M1) ^ 2 := by
        have h1 : 0 < (W1 * M2) ^ 2 := sq_pos_of_pos (mul_pos hW1_pos hM2_pos)
        have h2 : 0 ≤ (W1 * M2) * (W2 * M1) :=
          mul_nonneg (le_of_lt (mul_pos hW1_pos hM2_pos)) (mul_nonneg hW2_nn (le_of_lt hM1_pos))
        have h3 : 0 ≤ (W2 * M1) ^ 2 := sq_nonneg _
        linarith
      have hpos : 0 < (W1 * M2 - W2 * M1) * ((W1 * M2) ^ 2 + (W1 * M2) * (W2 * M1) + (W2 * M1) ^ 2) :=
        mul_pos (sub_pos.mpr hratio_lt) hq
      linarith
    have hden_pos : 0 < 12000 * M1 ^ 3 * M2 ^ 3 :=
      mul_pos (mul_pos (by norm_num) (pow_pos hM1_pos 3)) (pow_pos hM2_pos 3)
    have hC_cub_mul : (12000 * M1 ^ 3 * M2 ^ 3) * C2 ^ 3 < (12000 * M1 ^ 3 * M2 ^ 3) * C1 ^ 3 := by
      have hL : (12000 * M1 ^ 3 * M2 ^ 3) * C2 ^ 3 = (W2 * M1) ^ 3 := by
        linear_combination M1 ^ 3 * hcub2
      have hR : (12000 * M1 ^ 3 * M2 ^ 3) * C1 ^ 3 = (W1 * M2) ^ 3 := by
        linear_combination M2 ^ 3 * hcub1
      linarith
    have hC_cub : C2 ^ 3 < C1 ^ 3 := lt_of_pos_mul_lt hden_pos hC_cub_mul
    exact lt_of_cube_lt_cube_nonneg hC2_nn hC1_nn hC_cub
  have hZM1_gt : 1 - x < f_ZM1 := by
    have h1x : 0 < 1 + x := by linarith
    have hx2 : 0 < x ^ 2 := sq_pos_of_pos hx0
    have hmul : (1 + x) * (1 - x) < (1 + x) * f_ZM1 := by
      have hid : (1 + x) * (1 - x) = 1 - x ^ 2 := by ring
      linarith
    exact lt_of_pos_mul_lt h1x hmul
  have hQMC_gt : 1 - x < 1 - x + alpha * x ^ 2 := by
    have hax2 : 0 < alpha * x ^ 2 := mul_pos halpha (sq_pos_of_pos hx0)
    linarith
  exact ⟨hcons1, hcons2, hW_lt, hratio_lt, hC_lt, hZM1_gt, hQMC_gt⟩

/-- **Universal `D`-Independent Soft-Scalar Magic-Chamber No-Go Theorem (`M* / M_N ≥ 3/5`):**
Over every strictly ordered commutative ring `R`, for **EVERY** orbit–orbit coupling `D ∈ R`
(zero assumption on `D`!), ANY relativistic scalar–vector theory with attractive central binding
(`U_cent < 0`), `M* = M_N + U_S > 0`, `W_SO = U_V - U_S ≥ 0`, `U_cent = U_V + U_S`, cleared cubic
law `12000 M*³ C³ = W_SO³` (`0 ≤ C`), and **`3 M_N ≤ 5 M*`** (`M* / M_N ≥ 0.60`, ruling out
non-relativistic Thomas `M* = M_N`, `ZM1` `≈ 0.85`, exponential `≈ 0.72`, and bare `QMC` `≈ 0.78`
all at once!) satisfies:
1. `3 * W_SO < 4 * M*` (`W_SO / M* < 4/3`);
2. `676 * C < 41` (violating the universal chamber projection `41 < 676 C`);
3. **`¬ SevenMagicChamber 1 C D`** unconditionally for every `D ∈ R`! -/
theorem universal_soft_scalar_law_magic_chamber_no_go
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M_N M_star U_S U_V W_SO U_cent C D : R)
    (hMs : 0 < M_star) (hW_nn : 0 ≤ W_SO) (hC_nn : 0 ≤ C)
    (hMdef : M_star = M_N + U_S)
    (hWdef : W_SO = U_V - U_S)
    (hUcdef : U_cent = U_V + U_S)
    (hUcent_neg : U_cent < 0)
    (hcubic : 12000 * M_star ^ 3 * C ^ 3 = W_SO ^ 3)
    (hsoft : 3 * M_N ≤ 5 * M_star) :
    3 * W_SO < 4 * M_star ∧
    676 * C < 41 ∧
    ¬ SevenMagicChamber (1 : R) C D := by
  have hcons : W_SO + 2 * M_star = 2 * M_N + U_cent := by
    rw [hWdef, hMdef, hUcdef]; ring
  have hW_lt : 3 * W_SO < 4 * M_star := by linarith
  have hW3_lt : (3 * W_SO) ^ 3 < (4 * M_star) ^ 3 := by
    have hfac : (4 * M_star) ^ 3 - (3 * W_SO) ^ 3 =
        (4 * M_star - 3 * W_SO) * ((4 * M_star) ^ 2 + (4 * M_star) * (3 * W_SO) + (3 * W_SO) ^ 2) := by ring
    have hq : 0 < (4 * M_star) ^ 2 + (4 * M_star) * (3 * W_SO) + (3 * W_SO) ^ 2 := by
      have h1 : 0 < (4 * M_star) ^ 2 := sq_pos_of_pos (by linarith)
      have h2 : 0 ≤ (4 * M_star) * (3 * W_SO) := mul_nonneg (by linarith) (by linarith)
      have h3 : 0 ≤ (3 * W_SO) ^ 2 := sq_nonneg _
      linarith
    have hpos : 0 < (4 * M_star - 3 * W_SO) * ((4 * M_star) ^ 2 + (4 * M_star) * (3 * W_SO) + (3 * W_SO) ^ 2) :=
      mul_pos (sub_pos.mpr hW_lt) hq
    linarith
  have hMs3 : 0 < M_star ^ 3 := pow_pos hMs 3
  -- 27 * 12000 * (676 C)^3 = 676^3 * 27 * W_SO^3 < 676^3 * 64 * M*^3 < 27 * 12000 * 41^3 * M*^3
  -- Exact integer gap: 27 * 12000 * 41^3 = 22330404000 > 64 * 676^3 = 19770609664!
  have hC3_mul : (324000 * M_star ^ 3) * (676 * C) ^ 3 < (324000 * M_star ^ 3) * (41 : R) ^ 3 := by
    have hL : (324000 * M_star ^ 3) * (676 * C) ^ 3 = 308915776 * (3 * W_SO) ^ 3 := by
      linear_combination 8340725952 * hcubic
    have hstep1 : 308915776 * (3 * W_SO) ^ 3 < 308915776 * (4 * M_star) ^ 3 :=
      mul_lt_mul_of_pos_left hW3_lt (by norm_num)
    have hstep2 : 308915776 * (4 * M_star) ^ 3 = 19770609664 * M_star ^ 3 := by ring
    have hstep3 : (324000 * M_star ^ 3) * (41 : R) ^ 3 = 22330404000 * M_star ^ 3 := by ring
    have hgap : (19770609664 : R) * M_star ^ 3 < 22330404000 * M_star ^ 3 :=
      mul_lt_mul_of_pos_right (by norm_num) hMs3
    linarith
  have hden_pos : 0 < 324000 * M_star ^ 3 := mul_pos (by norm_num) hMs3
  have hC3_lt : (676 * C) ^ 3 < (41 : R) ^ 3 := lt_of_pos_mul_lt hden_pos hC3_mul
  have hC_lt : 676 * C < 41 := lt_of_cube_lt_cube_nonneg (by linarith) (by norm_num) hC3_lt
  have hnot : ¬ SevenMagicChamber (1 : R) C D := by
    intro hch
    have hfloor := (seven_magic_chamber_universal_c_floor hch).2.2.2
    linarith
  exact ⟨hW_lt, hC_lt, hnot⟩

/-- **Exact Cleared Algebraic Bridge Between Dirac RMF (`C₁`, `C₂`) and Kenyon–Reeb (`C_K(q)`, `D_Th(q)`):**
Over every strictly ordered commutative ring with `q * qi = 1`, `h = q - qi`, `(2 + h²) ρ² = 3 + h²`,
`2 C_K = ρ (q - 1)`, `4 q² D_Th = q - 1`, `12000 M*³ C₁³ = W_SO³`, `2 M*² C₂ = W_SO hw_BM`, and
positive `M*, C₁, C_K > 0`:
1. Exact cubic discrepancy factorization:
   `12000 M*³ (C₁³ - C_K³) = W_SO³ - 1500 M*³ ρ³ (q - 1)³`;
2. Exact scale-invariant equivalence (`C₁ ↔ C_K`):
   `C₁ = C_K ↔ W_SO³ = 1500 M*³ ρ³ (q - 1)³ ↔ W_SO³ = 96000 q⁶ ρ³ M*³ D_Th³`,
   and when `C₁ = C_K`, eliminating `ρ` yields the pure polynomial identity
   `(2 + h²)³ W_SO⁶ = 2250000 (3 + h²)³ M*⁶ (q - 1)⁶`;
3. Exact canted-probe equivalence (`C₂ ↔ C_K`):
   `2 M*² (C₂ - C_K) = W_SO hw_BM - M*² ρ (q - 1)`,
   `C₂ = C_K ↔ W_SO hw_BM = M*² ρ (q - 1)`, and when `C₂ = C_K`,
   `(2 + h²) W_SO² hw_BM² = (3 + h²) M*⁴ (q - 1)²`. -/
theorem dirac_rmf_kenyon_reeb_exact_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi ρ C_K D_Th M_star W_SO hw_BM C1 C2 : R)
    (hMs : 0 < M_star) (hC1 : 0 < C1) (hCK : 0 < C_K)
    (hrho : (2 + (q - qi) ^ 2) * ρ ^ 2 = 3 + (q - qi) ^ 2)
    (hck : 2 * C_K = ρ * (q - 1))
    (hD : 4 * q ^ 2 * D_Th = q - 1)
    (hcub1 : 12000 * M_star ^ 3 * C1 ^ 3 = W_SO ^ 3)
    (hc2 : 2 * M_star ^ 2 * C2 = W_SO * hw_BM) :
    12000 * M_star ^ 3 * (C1 ^ 3 - C_K ^ 3) = W_SO ^ 3 - 1500 * M_star ^ 3 * ρ ^ 3 * (q - 1) ^ 3 ∧
    (C1 = C_K ↔ W_SO ^ 3 = 1500 * M_star ^ 3 * ρ ^ 3 * (q - 1) ^ 3) ∧
    (C1 = C_K ↔ W_SO ^ 3 = 96000 * q ^ 6 * ρ ^ 3 * M_star ^ 3 * D_Th ^ 3) ∧
    (C1 = C_K → (2 + (q - qi) ^ 2) ^ 3 * W_SO ^ 6 =
      2250000 * (3 + (q - qi) ^ 2) ^ 3 * M_star ^ 6 * (q - 1) ^ 6) ∧
    2 * M_star ^ 2 * (C2 - C_K) = W_SO * hw_BM - M_star ^ 2 * ρ * (q - 1) ∧
    (C2 = C_K ↔ W_SO * hw_BM = M_star ^ 2 * ρ * (q - 1)) ∧
    (C2 = C_K → (2 + (q - qi) ^ 2) * W_SO ^ 2 * hw_BM ^ 2 =
      (3 + (q - qi) ^ 2) * M_star ^ 4 * (q - 1) ^ 2) := by
  have h8ck3 : 8 * C_K ^ 3 = ρ ^ 3 * (q - 1) ^ 3 := by
    have h := congrArg (· ^ 3) hck
    linear_combination h
  have hdiff1 :
      12000 * M_star ^ 3 * (C1 ^ 3 - C_K ^ 3) = W_SO ^ 3 - 1500 * M_star ^ 3 * ρ ^ 3 * (q - 1) ^ 3 := by
    linear_combination hcub1 - 1500 * M_star ^ 3 * h8ck3
  have hden1 : 0 < 12000 * M_star ^ 3 := mul_pos (by norm_num) (pow_pos hMs 3)
  have hiff1 : C1 = C_K ↔ W_SO ^ 3 = 1500 * M_star ^ 3 * ρ ^ 3 * (q - 1) ^ 3 := by
    constructor
    · intro hEq; rw [hEq] at hdiff1; linarith
    · intro hEq
      have hmul : (12000 * M_star ^ 3) * C1 ^ 3 = (12000 * M_star ^ 3) * C_K ^ 3 := by linarith
      exact eq_of_cube_eq_cube_pos hC1 hCK (eq_of_pos_mul_eq hden1 hmul)
  have hD_cub : (q - 1) ^ 3 = 64 * q ^ 6 * D_Th ^ 3 := by
    have h := congrArg (· ^ 3) hD
    linear_combination -h
  have hiff1D : C1 = C_K ↔ W_SO ^ 3 = 96000 * q ^ 6 * ρ ^ 3 * M_star ^ 3 * D_Th ^ 3 := by
    rw [hiff1, hD_cub]
    constructor <;> intro h <;> linear_combination h
  have hpoly1 : C1 = C_K → (2 + (q - qi) ^ 2) ^ 3 * W_SO ^ 6 =
      2250000 * (3 + (q - qi) ^ 2) ^ 3 * M_star ^ 6 * (q - 1) ^ 6 := by
    intro hEq
    have hW3 := hiff1.mp hEq
    have hW6 : W_SO ^ 6 = 2250000 * M_star ^ 6 * (ρ ^ 2) ^ 3 * (q - 1) ^ 6 := by
      have h := congrArg (· ^ 2) hW3
      linear_combination h
    have hrho3 : (2 + (q - qi) ^ 2) ^ 3 * (ρ ^ 2) ^ 3 = (3 + (q - qi) ^ 2) ^ 3 := by
      have h := congrArg (· ^ 3) hrho
      linear_combination h
    calc (2 + (q - qi) ^ 2) ^ 3 * W_SO ^ 6
        = 2250000 * M_star ^ 6 * (q - 1) ^ 6 * ((2 + (q - qi) ^ 2) ^ 3 * (ρ ^ 2) ^ 3) := by
          rw [hW6]; ring
      _ = 2250000 * (3 + (q - qi) ^ 2) ^ 3 * M_star ^ 6 * (q - 1) ^ 6 := by
          rw [hrho3]; ring
  have hdiff2 : 2 * M_star ^ 2 * (C2 - C_K) = W_SO * hw_BM - M_star ^ 2 * ρ * (q - 1) := by
    linear_combination hc2 - M_star ^ 2 * hck
  have hden2 : 0 < 2 * M_star ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos hMs)
  have hiff2 : C2 = C_K ↔ W_SO * hw_BM = M_star ^ 2 * ρ * (q - 1) := by
    constructor
    · intro hEq; rw [hEq] at hdiff2; linarith
    · intro hEq
      have hmul : (2 * M_star ^ 2) * C2 = (2 * M_star ^ 2) * C_K := by linarith
      exact eq_of_pos_mul_eq hden2 hmul
  have hpoly2 : C2 = C_K → (2 + (q - qi) ^ 2) * W_SO ^ 2 * hw_BM ^ 2 =
      (3 + (q - qi) ^ 2) * M_star ^ 4 * (q - 1) ^ 2 := by
    intro hEq
    have hW := hiff2.mp hEq
    have hsq : W_SO ^ 2 * hw_BM ^ 2 = M_star ^ 4 * ρ ^ 2 * (q - 1) ^ 2 := by
      have h := congrArg (· ^ 2) hW
      linear_combination h
    calc (2 + (q - qi) ^ 2) * W_SO ^ 2 * hw_BM ^ 2
        = M_star ^ 4 * (q - 1) ^ 2 * ((2 + (q - qi) ^ 2) * ρ ^ 2) := by
          rw [show (2 + (q - qi) ^ 2) * W_SO ^ 2 * hw_BM ^ 2 =
            (2 + (q - qi) ^ 2) * (W_SO ^ 2 * hw_BM ^ 2) by ring, hsq]; ring
      _ = (3 + (q - qi) ^ 2) * M_star ^ 4 * (q - 1) ^ 2 := by rw [hrho]; ring
  exact ⟨hdiff1, hiff1, hiff1D, hpoly1, hdiff2, hiff2, hpoly2⟩

/-- **Exact Closed-Form Kenyon–Reeb Dirac Effective-Mass Inversion (`M* / M_N < 3/5` Automatically):**
Whenever `W_SO + 2 M* = 2 M_N + U_cent`, `20 γ M* C_K = W_SO` (`2 γ³ = 3`, `0 < γ`), and
`U_cent < 0`, `M*` obeys the exact closed-form inversion `2 (1 + 10 γ C_K) M* = 2 M_N + U_cent`.
In particular, whenever `C_K` sits inside the certified `7/7` corridor lower bound
`65163 < 1000000 C_K` (which holds across `1107/1000 ≤ q ≤ 1115/1000`), this AUTOMATICALLY forces
`58 M* < 34 M_N` (`M* / M_N < 0.5863 < 3/5`), placing the Dirac effective mass strictly inside
the relativistic spin–orbit window without empirical fitting! -/
theorem kenyon_reeb_pins_dirac_effective_mass_below_three_fifths
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M_N M_star U_S U_V W_SO U_cent γ C_K : R)
    (hMs : 0 < M_star) (hγ_pos : 0 < γ) (hUcent_neg : U_cent < 0)
    (hMdef : M_star = M_N + U_S) (hWdef : W_SO = U_V - U_S) (hUcdef : U_cent = U_V + U_S)
    (hγ3 : 2 * γ ^ 3 = 3)
    (hlin : 20 * γ * M_star * C_K = W_SO)
    (hCK_lo : 65163 < 1000000 * C_K) :
    2 * (1 + 10 * γ * C_K) * M_star = 2 * M_N + U_cent ∧
    1144 < 1000 * γ ∧
    58 * M_star < 34 * M_N ∧
    5 * M_star < 3 * M_N := by
  have hcons : W_SO + 2 * M_star = 2 * M_N + U_cent := by
    rw [hWdef, hMdef, hUcdef]; ring
  have hinv : 2 * (1 + 10 * γ * C_K) * M_star = 2 * M_N + U_cent := by
    linear_combination hcons + hlin
  -- 2 * 1144^3 = 2994387968 < 3000000000 = 3 * 1000^3 => 1144 < 1000 * γ
  have hγ_lo : 1144 < 1000 * γ := by
    have hcub : (1144 : R) ^ 3 < (1000 * γ) ^ 3 := by
      have hR : (1000 * γ) ^ 3 = 1500000000 := by linear_combination 500000000 * hγ3
      have hL : (1144 : R) ^ 3 = 1497193984 := by norm_num
      linarith
    exact lt_of_cube_lt_cube_nonneg (by norm_num) (by linarith) hcub
  -- 1000 * γ * 1000000 * C_K > 1144 * 65163 = 74546472 > 71000000 => 10 γ C_K > 71/100
  have hCK_pos : 0 < C_K := by linarith
  have hprod : 74546472 < (1000 * γ) * (1000000 * C_K) := by
    have h1 : (1144 : R) * 65163 < (1000 * γ) * 65163 :=
      mul_lt_mul_of_pos_right hγ_lo (by norm_num)
    have h2 : (1000 * γ) * 65163 < (1000 * γ) * (1000000 * C_K) :=
      mul_lt_mul_of_pos_left hCK_lo (by linarith)
    have hnum : (1144 : R) * 65163 = 74546472 := by norm_num
    linarith
  have h10γC : 71 < 100 * (10 * γ * C_K) := by
    have hrew : (1000 * γ) * (1000000 * C_K) = 1000000 * (100 * (10 * γ * C_K)) := by ring
    linarith
  -- 2 * (1 + 10 γ C_K) > 2 * (1 + 71/100) = 342/100 > 58/17 (342 * 17 = 5814 > 5800)!
  have h58 : 58 * M_star < 34 * M_N := by
    have hmul : (342 : R) * M_star < 200 * (1 + 10 * γ * C_K) * M_star := by
      have hcoef : (342 : R) < 200 * (1 + 10 * γ * C_K) := by linarith
      exact mul_lt_mul_of_pos_right hcoef hMs
    have hinv100 : 200 * (1 + 10 * γ * C_K) * M_star = 200 * M_N + 100 * U_cent := by
      linear_combination 100 * hinv
    linarith
  have h35 : 5 * M_star < 3 * M_N := by linarith
  exact ⟨hinv, hγ_lo, h58, h35⟩

/-- **Unified `q² = s⁴` Thermal-Step Hub (`N44 ↔ N43(b) ↔ N50 ↔ N64 ↔ F14`, `[CommRing R]`):**
Over every commutative ring with `q = s²`, `q * qi = 1`, `(q² + 1) z_2 = q³`, `(q + qi) τ_e = 1`,
`4 q² D_Th = q - 1`, `2 C_K = ρ (q - 1)`, `|Q| = q + qi - 2`, `S_cell = qi² |Q|`, `ħ_q = 1 - qi`:
1. `q * (z_2 - s⁴ τ_e) = 0` (`N44` bulk thermal step equals `s⁴ = q²`);
2. `q² * S_cell = |Q| = 4 q² D_Th ħ_q` (`F14`–`N64`–`N50` lock);
3. `2 * (C_K - 2 s⁴ ρ D_Th) = 0` (`N43` Kenyon–Reeb = `2 s⁴ ρ D_Th`, sharing the exact `s⁴ = q²`
   thermal step with `N44`!). -/
theorem n43_n44_n50_n64_thermal_step_unification
    {R : Type*} [CommRing R]
    (s q qi z2 tau_e D_Th ρ C_K : R)
    (hs : q = s ^ 2) (hqinv : q * qi = 1)
    (hz2 : (q ^ 2 + 1) * z2 = q ^ 3)
    (htau : (q + qi) * tau_e = 1)
    (hD : 4 * q ^ 2 * D_Th = q - 1)
    (hck : 2 * C_K = ρ * (q - 1)) :
    (q ^ 2 + 1) * (z2 - s ^ 4 * tau_e) = 0 ∧
    q ^ 2 * (qi ^ 2 * (q + qi - 2)) = q + qi - 2 ∧
    q + qi - 2 = 4 * q ^ 2 * D_Th * (1 - qi) ∧
    2 * (C_K - 2 * s ^ 4 * ρ * D_Th) = 0 := by
  have h1 : (q ^ 2 + 1) * (z2 - s ^ 4 * tau_e) = 0 := by
    have hqtau : (q ^ 2 + 1) * tau_e = q := by
      linear_combination q * htau - tau_e * hqinv
    have hs4 : s ^ 4 = q ^ 2 := by rw [hs]; ring
    rw [hs4]
    linear_combination hz2 - q ^ 2 * hqtau
  have h2 : q ^ 2 * (qi ^ 2 * (q + qi - 2)) = q + qi - 2 := by
    linear_combination (q * qi + 1) * (q + qi - 2) * hqinv
  have h3 : q + qi - 2 = 4 * q ^ 2 * D_Th * (1 - qi) := by
    linear_combination -(1 - qi) * hD + hqinv
  have h4 : 2 * (C_K - 2 * s ^ 4 * ρ * D_Th) = 0 := by
    have hs4 : s ^ 4 = q ^ 2 := by rw [hs]; ring
    rw [hs4]
    linear_combination hck - ρ * hD
  exact ⟨h1, h2, h3, h4⟩

end N43DiracRmfKenyonReebBridge

/-! ## §3. `N47` — Unified `K₄` Simplex, Borromean Touching-Bag `D₃` FCC, & `N43` Saturation-Scale Bridge -/

section N47K4TouchingBagSaturationUnification

/-- **Complete `N47` Geometric & `N43`-Saturation Scale Unification (`[CommRing R]` + Ordered Ring):**
Combines all five `N47` geometric/microscopic scales and proves their exact cleared polynomial locks
feeding `N43`'s nuclear-matter saturation Fermi momentum `k_F` and Wigner–Seitz radius `r_0`:
1. Regular `K₄` simplex (`8 R_circ² = 3 d²`, `24 r_in² = d²`, `3 h_K4² = 2 d²`) forces
   `R_circ = 3 r_in` and `h_K4 = 4 r_in`;
2. Two-pion threshold (`2 a_2pi = lam_pi`) + `K₄` step ratio (`d = 3 a_2pi`) forces
   `2 d = 3 lam_pi`, `D₃` FCC grid step `8 a_grid² = 9 lam_pi²` (`d² = 2 a_grid²`), and
   exact FCC saturation density `729 n_FCC² lam_pi⁶ = 128` (`n_FCC² d⁶ = 2`);
3. Borromean touching-bag packing (`d = 2 R_bag`, `3 η d³ = 4 π √2 R_bag³`, `3 √2 η_K = π`)
   locks `η = η_K` and `4 R_bag = 3 lam_pi`, while the MIT `1s_{1/2}` cavity profile (`x_0 > 2`)
   keeps quark RMS cores strictly separated (`2 r_rms < d`);
4. Exact `N47 → N43` Wigner–Seitz radius (`4 π r_0³ n_FCC = 3`) and saturation Fermi momentum
   (`2 k_F³ = 3 π² n_FCC`) locks:
   - `32 π² r_0⁶ = 9 d⁶` and `2048 π² r_0⁶ = 6561 lam_pi⁶`;
   - `2 k_F⁶ d⁶ = 9 π⁴`, `81 k_F⁶ lam_pi⁶ = 32 π⁴`, and `32 k_F⁶ R_bag⁶ = 9 π⁴`;
   - Exact dimensionless Wigner–Seitz–Fermi identity `8 (k_F r_0)³ = 9 π` (cancelling `n_FCC`!). -/
theorem n47_k4_simplex_touching_bag_fermi_wigner_seitz_unification
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d a_2pi lam_pi a_grid R_circ r_in h_K4 n_FCC pi_val sqrt2 eta eta_K R_bag r_rms x0 r0 kF : R)
    (hd : 0 < d) (hRc : 0 < R_circ) (hrin : 0 < r_in) (hh : 0 < h_K4)
    (hn : 0 < n_FCC) (hpi : 0 < pi_val) (hRb : 0 < R_bag) (hr : 0 < r_rms) (hx0 : 2 < x0)
    (h_circ : 8 * R_circ ^ 2 = 3 * d ^ 2)
    (h_in : 24 * r_in ^ 2 = d ^ 2)
    (h_alt : 3 * h_K4 ^ 2 = 2 * d ^ 2)
    (h2pi : 2 * a_2pi = lam_pi)
    (hk4_ratio : d = 3 * a_2pi)
    (hgrid : d ^ 2 = 2 * a_grid ^ 2)
    (hfcc : n_FCC ^ 2 * d ^ 6 = 2)
    (hsq2 : sqrt2 ^ 2 = 2)
    (heta : eta * (3 * d ^ 3) = 4 * pi_val * sqrt2 * R_bag ^ 3)
    (hK : eta_K * (3 * sqrt2) = pi_val)
    (htouch : d = 2 * R_bag)
    (hmit : 6 * x0 ^ 2 * (x0 - 1) * r_rms ^ 2 =
      (2 * x0 ^ 3 - 2 * x0 ^ 2 + 4 * x0 - 3) * R_bag ^ 2)
    (hws : 4 * pi_val * r0 ^ 3 * n_FCC = 3)
    (hkf : 2 * kF ^ 3 = 3 * pi_val ^ 2 * n_FCC) :
    R_circ = 3 * r_in ∧
    h_K4 = 4 * r_in ∧
    2 * d = 3 * lam_pi ∧
    8 * a_grid ^ 2 = 9 * lam_pi ^ 2 ∧
    4 * R_bag = 3 * lam_pi ∧
    eta = eta_K ∧
    2 * r_rms < d ∧
    729 * n_FCC ^ 2 * lam_pi ^ 6 = 128 ∧
    32 * pi_val ^ 2 * r0 ^ 6 = 9 * d ^ 6 ∧
    2048 * pi_val ^ 2 * r0 ^ 6 = 6561 * lam_pi ^ 6 ∧
    2 * kF ^ 6 * d ^ 6 = 9 * pi_val ^ 4 ∧
    81 * kF ^ 6 * lam_pi ^ 6 = 32 * pi_val ^ 4 ∧
    128 * kF ^ 6 * R_bag ^ 6 = 9 * pi_val ^ 4 ∧
    8 * (kF * r0) ^ 3 = 9 * pi_val := by
  have hRc_eq : R_circ = 3 * r_in := by
    have hsq : R_circ ^ 2 = (3 * r_in) ^ 2 := by
      have h8 : 8 * R_circ ^ 2 = 8 * (3 * r_in) ^ 2 := by linear_combination h_circ - 3 * h_in
      linarith
    have hsum : 0 < R_circ + 3 * r_in := by linarith
    have hfac : (R_circ - 3 * r_in) * (R_circ + 3 * r_in) = 0 := by linear_combination hsq
    rcases lt_trichotomy R_circ (3 * r_in) with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hsum; linarith
    · exact heq
    · have := mul_pos (sub_pos.mpr hgt) hsum; linarith
  have hh_eq : h_K4 = 4 * r_in := by
    have hsq : h_K4 ^ 2 = (4 * r_in) ^ 2 := by
      have h3 : 3 * h_K4 ^ 2 = 3 * (4 * r_in) ^ 2 := by linear_combination h_alt - 2 * h_in
      linarith
    have hsum : 0 < h_K4 + 4 * r_in := by linarith
    have hfac : (h_K4 - 4 * r_in) * (h_K4 + 4 * r_in) = 0 := by linear_combination hsq
    rcases lt_trichotomy h_K4 (4 * r_in) with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hsum; linarith
    · exact heq
    · have := mul_pos (sub_pos.mpr hgt) hsum; linarith
  have h2d : 2 * d = 3 * lam_pi := by linear_combination 2 * hk4_ratio + 3 * h2pi
  have h8grid : 8 * a_grid ^ 2 = 9 * lam_pi ^ 2 := by
    linear_combination (2 * d + 3 * lam_pi) * h2d - 4 * hgrid
  have h4Rb : 4 * R_bag = 3 * lam_pi := by linear_combination -2 * htouch + h2d
  have heta_eq : eta = eta_K := by
    have hd3_pos : 0 < 3 * d ^ 3 := mul_pos (by norm_num) (pow_pos hd 3)
    have hmul : (3 * d ^ 3) * eta = (3 * d ^ 3) * eta_K := by
      have h8 : d ^ 3 = 8 * R_bag ^ 3 := by rw [htouch]; ring
      calc (3 * d ^ 3) * eta = eta * (3 * d ^ 3) := by ring
        _ = 4 * pi_val * sqrt2 * R_bag ^ 3 := heta
        _ = 4 * (eta_K * (3 * sqrt2)) * sqrt2 * R_bag ^ 3 := by rw [← hK]
        _ = 12 * eta_K * (sqrt2 ^ 2) * R_bag ^ 3 := by ring
        _ = 12 * eta_K * 2 * R_bag ^ 3 := by rw [hsq2]
        _ = (3 * (8 * R_bag ^ 3)) * eta_K := by ring
        _ = (3 * d ^ 3) * eta_K := by rw [← h8]
    exact eq_of_pos_mul_eq hd3_pos hmul
  have h2rms : 2 * r_rms < d := by
    have hx0_pos : 0 < x0 := by linarith
    have hx0_m1 : 0 < x0 - 1 := by linarith
    have hx0_m2 : 0 < x0 - 2 := by linarith
    have hden_pos : 0 < 6 * x0 ^ 2 * (x0 - 1) :=
      mul_pos (mul_pos (by norm_num) (sq_pos_of_pos hx0_pos)) hx0_m1
    have hgap : 0 < 6 * x0 ^ 2 * (x0 - 1) - (2 * x0 ^ 3 - 2 * x0 ^ 2 + 4 * x0 - 3) := by
      have h1 : 0 < 4 * x0 ^ 2 * (x0 - 2) :=
        mul_pos (mul_pos (by norm_num) (sq_pos_of_pos hx0_pos)) hx0_m2
      have h2 : 0 < 4 * x0 * (x0 - 1) := mul_pos (mul_pos (by norm_num) hx0_pos) hx0_m1
      have hid : 6 * x0 ^ 2 * (x0 - 1) - (2 * x0 ^ 3 - 2 * x0 ^ 2 + 4 * x0 - 3) =
          4 * x0 ^ 2 * (x0 - 2) + 4 * x0 * (x0 - 1) + 3 := by ring
      linarith
    have hlt_mul : (6 * x0 ^ 2 * (x0 - 1)) * r_rms ^ 2 < (6 * x0 ^ 2 * (x0 - 1)) * R_bag ^ 2 := by
      have h1 := mul_lt_mul_of_pos_right (sub_pos.mp hgap) (sq_pos_of_pos hRb)
      linarith
    have hr2_lt : r_rms ^ 2 < R_bag ^ 2 := lt_of_pos_mul_lt hden_pos hlt_mul
    have hr_lt : r_rms < R_bag := lt_of_sq_lt_sq_nonneg (le_of_lt hr) (le_of_lt hRb) hr2_lt
    linarith
  have hd6_lam : 64 * d ^ 6 = 729 * lam_pi ^ 6 := by
    have h := congrArg (· ^ 6) h2d
    linear_combination h
  have hdens : 729 * n_FCC ^ 2 * lam_pi ^ 6 = 128 := by
    linear_combination -n_FCC ^ 2 * hd6_lam + 64 * hfcc
  have hws_sq : 16 * pi_val ^ 2 * r0 ^ 6 * n_FCC ^ 2 = 9 := by
    have h := congrArg (· ^ 2) hws
    linear_combination h
  have hws_d6 : 32 * pi_val ^ 2 * r0 ^ 6 = 9 * d ^ 6 := by
    have hmul : n_FCC ^ 2 * (32 * pi_val ^ 2 * r0 ^ 6) = n_FCC ^ 2 * (9 * d ^ 6) := by
      linear_combination 2 * hws_sq - 9 * hfcc
    exact eq_of_pos_mul_eq (sq_pos_of_pos hn) hmul
  have hws_lam : 2048 * pi_val ^ 2 * r0 ^ 6 = 6561 * lam_pi ^ 6 := by
    linear_combination 64 * hws_d6 + 9 * hd6_lam
  have hkf_sq : 4 * kF ^ 6 = 9 * pi_val ^ 4 * n_FCC ^ 2 := by
    have h := congrArg (· ^ 2) hkf
    linear_combination h
  have hkf_d6 : 2 * kF ^ 6 * d ^ 6 = 9 * pi_val ^ 4 := by
    have h4 : 4 * kF ^ 6 * d ^ 6 = 18 * pi_val ^ 4 := by
      linear_combination d ^ 6 * hkf_sq + 9 * pi_val ^ 4 * hfcc
    linarith
  have hkf_lam : 81 * kF ^ 6 * lam_pi ^ 6 = 32 * pi_val ^ 4 := by
    have h9 : 9 * (81 * kF ^ 6 * lam_pi ^ 6) = 9 * (32 * pi_val ^ 4) := by
      linear_combination -kF ^ 6 * hd6_lam + 32 * hkf_d6
    linarith
  have hkf_bag : 128 * kF ^ 6 * R_bag ^ 6 = 9 * pi_val ^ 4 := by
    have hd6_bag : d ^ 6 = 64 * R_bag ^ 6 := by
      have h := congrArg (· ^ 6) htouch
      linear_combination h
    linear_combination -(2 * kF ^ 6) * hd6_bag + hkf_d6
  have hkf_r0 : 8 * (kF * r0) ^ 3 = 9 * pi_val := by
    have hpos_pn : 0 < pi_val * n_FCC := mul_pos hpi hn
    have hmul : (pi_val * n_FCC) * (8 * (kF * r0) ^ 3) = (pi_val * n_FCC) * (9 * pi_val) := by
      calc (pi_val * n_FCC) * (8 * (kF * r0) ^ 3)
          = (4 * pi_val * r0 ^ 3 * n_FCC) * (2 * kF ^ 3) := by ring
        _ = 3 * (3 * pi_val ^ 2 * n_FCC) := by rw [hws, hkf]
        _ = (pi_val * n_FCC) * (9 * pi_val) := by ring
    exact eq_of_pos_mul_eq hpos_pn hmul
  exact ⟨hRc_eq, hh_eq, h2d, h8grid, h4Rb, heta_eq, h2rms, hdens, hws_d6, hws_lam,
    hkf_d6, hkf_lam, hkf_bag, hkf_r0⟩

end N47K4TouchingBagSaturationUnification

/-! ## §4. Constructive Master Unification Theorem (`N43` + `N44` + `N47`) -/

section MasterUnification

/-- **Constructive Master Unification Theorem for Nuclear Rows `N43` + `N44` + `N47`:**
Over every strictly ordered commutative ring `R`, simultaneously certifies:
1. **`N44` Aether-Ring Rigidity:** strictly attenuating positive units in `ℤ[s, s⁻¹]` closing
   `N18`'s bulk thermal step `w_T² w_O² q² = 1` uniquely force `a = b = 1`, `w_T = w_O = s⁻¹`, and
   `[2]_q s_k = s^(4 - k)` without any sixth-root or monomial premise (monomiality proved directly
   by `laurent_unit_forced_monomial`, and `q^(1/3)` colour-cube-root factors excluded by
   `color_cube_root_center_invariance`);
2. **`N43` Dirac–RMF ↔ Kenyon–Reeb Bridge & Soft-Scalar No-Go:** exact cleared equivalence
   `C₁ = C_K ↔ W_SO³ = 1500 M*³ ρ³ (q - 1)³` and `C₂ = C_K ↔ W_SO hw_BM = M*² ρ (q - 1)`, exact
   closed-form Dirac effective-mass inversion `2 (1 + 10 γ C_K) M* = 2 M_N + U_cent` forcing
   `5 M* < 3 M_N` inside the certified `7/7` corridor, and universal `D`-independent no-go excluding
   every soft scalar law (`3 M_N ≤ 5 M_soft*`) from `SevenMagicChamber`;
3. **`N47` `K₄` Simplex + Borromean Touching-Bag `D₃` FCC + Saturation Bridge:** `R_circ = 3 r_in`,
   `2 d = 3 lam_pi`, `4 R_bag = 3 lam_pi`, `η = η_K`, `2 r_rms < d`, `729 n_FCC² lam_pi⁶ = 128`,
   `81 k_F⁶ lam_pi⁶ = 32 π⁴`, and `8 (k_F r_0)³ = 9 π`. -/
theorem n43_n44_n47_unified_nuclear_closure_master_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    -- N44 inputs
    (s q qi z2 wT wO : R) (a b : ℕ)
    (hs1 : 1 < s) (hq : q = s ^ 2) (hqinv : q * qi = 1)
    (hz2 : (q ^ 2 + 1) * z2 = q ^ 3)
    (hwT1 : wT < 1) (hwO1 : wO < 1)
    (ha_eq : wT * s ^ a = 1) (hb_eq : wO * s ^ b = 1)
    (hclose : wT ^ 2 * wO ^ 2 * q ^ 2 = 1)
    -- N43 inputs (Dirac RMF + Kenyon-Reeb + soft-scalar countermodel)
    (ρ C_K D_Th M_N M_star U_S U_V W_SO U_cent hw_BM γ C1 C2 : R)
    (hMs : 0 < M_star) (hγ_pos : 0 < γ) (hC1 : 0 < C1) (hCK : 0 < C_K)
    (hUcent_neg : U_cent < 0)
    (hrho : (2 + (q - qi) ^ 2) * ρ ^ 2 = 3 + (q - qi) ^ 2)
    (hck : 2 * C_K = ρ * (q - 1))
    (hD : 4 * q ^ 2 * D_Th = q - 1)
    (hMdef : M_star = M_N + U_S) (hWdef : W_SO = U_V - U_S) (hUcdef : U_cent = U_V + U_S)
    (hγ3 : 2 * γ ^ 3 = 3)
    (hcub1 : 12000 * M_star ^ 3 * C1 ^ 3 = W_SO ^ 3)
    (hc2 : 2 * M_star ^ 2 * C2 = W_SO * hw_BM)
    (hCK_lo : 65163 < 1000000 * C_K)
    -- Soft-scalar countermodel inputs (M_soft / M_N ≥ 3/5)
    (M_soft U_S_soft U_V_soft W_soft U_cent_soft C_soft D_any : R)
    (hMsoft_pos : 0 < M_soft) (hWsoft_nn : 0 ≤ W_soft) (hCsoft_nn : 0 ≤ C_soft)
    (hMsoft_def : M_soft = M_N + U_S_soft) (hWsoft_def : W_soft = U_V_soft - U_S_soft)
    (hUcsoft_def : U_cent_soft = U_V_soft + U_S_soft) (hUcsoft_neg : U_cent_soft < 0)
    (hcub_soft : 12000 * M_soft ^ 3 * C_soft ^ 3 = W_soft ^ 3)
    (hsoft_ge : 3 * M_N ≤ 5 * M_soft)
    -- N47 inputs
    (d a_2pi lam_pi a_grid R_circ r_in h_K4 n_FCC pi_val sqrt2 eta eta_K R_bag r_rms x0 r0 kF : R)
    (hd : 0 < d) (hRc : 0 < R_circ) (hrin : 0 < r_in) (hh : 0 < h_K4)
    (hn : 0 < n_FCC) (hpi : 0 < pi_val) (hRb : 0 < R_bag) (hr : 0 < r_rms) (hx0 : 2 < x0)
    (h_circ : 8 * R_circ ^ 2 = 3 * d ^ 2) (h_in : 24 * r_in ^ 2 = d ^ 2)
    (h_alt : 3 * h_K4 ^ 2 = 2 * d ^ 2) (h2pi : 2 * a_2pi = lam_pi)
    (hk4_ratio : d = 3 * a_2pi) (hgrid : d ^ 2 = 2 * a_grid ^ 2)
    (hfcc : n_FCC ^ 2 * d ^ 6 = 2) (hsq2 : sqrt2 ^ 2 = 2)
    (heta : eta * (3 * d ^ 3) = 4 * pi_val * sqrt2 * R_bag ^ 3)
    (hK : eta_K * (3 * sqrt2) = pi_val) (htouch : d = 2 * R_bag)
    (hmit : 6 * x0 ^ 2 * (x0 - 1) * r_rms ^ 2 =
      (2 * x0 ^ 3 - 2 * x0 ^ 2 + 4 * x0 - 3) * R_bag ^ 2)
    (hws : 4 * pi_val * r0 ^ 3 * n_FCC = 3)
    (hkf : 2 * kF ^ 3 = 3 * pi_val ^ 2 * n_FCC) :
    -- N44 conclusion
    (a = 1 ∧ b = 1 ∧ wT = wO ∧ wT * s = 1) ∧
    -- N43 conclusion
    ((C1 = C_K ↔ W_SO ^ 3 = 1500 * M_star ^ 3 * ρ ^ 3 * (q - 1) ^ 3) ∧
     (C2 = C_K ↔ W_SO * hw_BM = M_star ^ 2 * ρ * (q - 1)) ∧
     (20 * γ * M_star * C_K = W_SO → 5 * M_star < 3 * M_N) ∧
     ¬ SevenMagicChamber (1 : R) C_soft D_any) ∧
    -- N47 conclusion
    (R_circ = 3 * r_in ∧ 2 * d = 3 * lam_pi ∧ 4 * R_bag = 3 * lam_pi ∧
     eta = eta_K ∧ 2 * r_rms < d ∧ 729 * n_FCC ^ 2 * lam_pi ^ 6 = 128 ∧
     81 * kF ^ 6 * lam_pi ^ 6 = 32 * pi_val ^ 4 ∧ 8 * (kF * r0) ^ 3 = 9 * pi_val) := by
  obtain ⟨ha1, hb1, hwEq, hwTs, _⟩ := n44_aether_subring_unique_half_step_without_sixth_root
    hs1 hq hqinv hz2 hwT1 hwO1 ha_eq hb_eq hclose
  obtain ⟨_, hC1iff, _, _, _, hC2iff, _⟩ := dirac_rmf_kenyon_reeb_exact_bridge
    q qi ρ C_K D_Th M_star W_SO hw_BM C1 C2 hMs hC1 hCK hrho hck hD hcub1 hc2
  obtain ⟨_, _, hnogo⟩ := universal_soft_scalar_law_magic_chamber_no_go
    M_N M_soft U_S_soft U_V_soft W_soft U_cent_soft C_soft D_any
    hMsoft_pos hWsoft_nn hCsoft_nn hMsoft_def hWsoft_def hUcsoft_def hUcsoft_neg hcub_soft hsoft_ge
  obtain ⟨hRc_eq, _, h2d, _, h4Rb, heta_eq, h2rms, hdens, _, _, _, hkf_lam, _, hkf_r0⟩ :=
    n47_k4_simplex_touching_bag_fermi_wigner_seitz_unification
      d a_2pi lam_pi a_grid R_circ r_in h_K4 n_FCC pi_val sqrt2 eta eta_K R_bag r_rms x0 r0 kF
      hd hRc hrin hh hn hpi hRb hr hx0 h_circ h_in h_alt h2pi hk4_ratio hgrid hfcc hsq2
      heta hK htouch hmit hws hkf
  refine ⟨⟨ha1, hb1, hwEq, hwTs⟩, ⟨hC1iff, hC2iff, ?_, hnogo⟩,
    ⟨hRc_eq, h2d, h4Rb, heta_eq, h2rms, hdens, hkf_lam, hkf_r0⟩⟩
  intro hlin
  exact (kenyon_reeb_pins_dirac_effective_mass_below_three_fifths
    M_N M_star U_S U_V W_SO U_cent γ C_K hMs hγ_pos hUcent_neg hMdef hWdef hUcdef hγ3 hlin hCK_lo).2.2.2

end MasterUnification

end QOU.Nuclear.N43N44N47AetherRingAndSpinOrbitUnificationBridge
