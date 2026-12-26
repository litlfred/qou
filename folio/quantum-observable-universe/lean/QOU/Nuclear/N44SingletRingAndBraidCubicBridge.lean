import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# N44 Colour-Singlet `ℤ/3`-Triality Integrality & Simplicial-Braid Positive Boguta–Bodmer Cubic Bridge

Pure Stage-`T2` (exact integer arithmetic + ordered commutative rings, zero `sorry`, zero custom
axioms, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`) formal bridge backing
`computations/nuclear/n44_singlet_ring_and_braid_cubic_probe.py`:

1. **Part A — `N44` Final Conditional Premise (`U_q(sl_3)` Triality Integrality & Unique Split):**
   - **Pure `ℤ` Theorem (`su3_casimir_divisible_by_3_iff_triality_zero`):** For every irreducible
     `U_q(sl_3)` representation `V(m, n)`, the exact Casimir numerator
     `3 C_2(m, n) = m^2 + m n + n^2 + 3 m + 3 n` satisfies
     `m^2 + m n + n^2 + 3 m + 3 n = (m - n)^2 + 3 (m n + m + n)`, so
     `3 ∣ (m^2 + m n + n^2 + 3 m + 3 n) ↔ 3 ∣ (m - n)`! Hence the ribbon twist
     `θ_{V(m,n)} = q^{C_2(m,n)}` has integer `q`-power if and only if the `ℤ/3` colour triality
     `(m - n) mod 3` vanishes (`1 = V(0,0)`, `8 = V(1,1)`, `10 = V(3,0)`), while every colour-charged
     sector (`3 = V(1,0)`, `3̄ = V(0,1)`, `6 = V(2,0)`) has `3 C_2 ≡ 1 (mod 3)`.
   - **Ring-First Galois Fixed-Subring Theorem (`colour_triality_fixed_subring_eq_aether_ring`):**
     Over every `[CommRing R]` in which `3` is regular and `ω^2 + ω + 1 = 0`, an element
     `a_0 + a_1 r + a_2 r^2` of the colour-extended ring `R[r]/(r^3 - s)` is fixed by the
     `ℤ/3` triality automorphism `γ_ω(r) = ω r` if and only if `a_1 = 0 ∧ a_2 = 0`.
   - **Pure `ℤ` Uniqueness Theorem (`n44_unique_colour_singlet_cell_split`):** Among all positive
     sixth-root factor splits `(a, b)` with `a + b = 6` (`w_T = r^{-a}`, `w_O = r^{-b}`,
     `w_T^2 w_O^2 = r^{-12} = s^{-4} = q^{-2}`), zero colour triality (`3 ∣ a ∧ 3 ∣ b`) uniquely
     forces `a = 3 ∧ b = 3` (`w_T = w_O = s^{-1}`, `s_k = s^{4 - k} / [2]_q`).

2. **Part B — Microscopic `N44` Simplicial Cell-Gluing Origin of Positive Boguta–Bodmer `b > 0`:**
   - **Positive Cubic & Quartic Sign Theorem (`n44_simplicial_gluing_positive_cubic_and_curvature`):**
     Attenuating the attractive 2-body scalar coupling by the `N44` thermal-step gluing factor
     `q^{-α Φ / Φ_0}` (`β = α ln q > 0`, canonically `α = 2` from `s_0 / s_4 = q^2`) multiplies
     the scalar potential by `exp(+β Φ / Φ_0)`, producing:
     1. Strictly positive cubic `b_N44 > 0` (opposite sign to bare `O(4)` Mexican-Hat `b_MH < 0`);
     2. Strictly positive quartic `c_N44 > 0` (vacuum-stable, zero Lee–Wick collapse);
     3. Strictly positive excess restoring curvature at saturation:
        `(2 + β) (Φ_0 U'' - U') = β (3 + β) U' > 0`, i.e. `U' < Φ_0 U''`, softening `K_∞`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.N44SingletRingAndBraidCubicBridge

/-! ## Part A: `N44` Colour-Singlet `ℤ/3`-Triality Integrality & Unique Split -/

/-- Exact `U_q(sl_3)` Casimir numerator `3 C_2(m, n) = m^2 + m n + n^2 + 3 m + 3 n`. -/
def su3CasimirNum (m n : ℤ) : ℤ := m ^ 2 + m * n + n ^ 2 + 3 * m + 3 * n

/-- **Pure `ℤ` Theorem — `U_q(sl_3)` Ribbon-Twist Integrality iff Zero Colour Triality:**
For every pair of Dynkin labels `(m, n) ∈ ℤ × ℤ`:
1. `3 C_2(m, n) = (m - n)^2 + 3 (m n + m + n)` identically;
2. `3 ∣ su3CasimirNum m n ↔ 3 ∣ (m - n)` (ribbon twist `q^{C_2}` lies in `ℤ[q, q^{-1}]`
   if and only if colour triality `(m - n) mod 3` vanishes);
3. For every colour-charged irrep (`¬ 3 ∣ (m - n)`), `su3CasimirNum m n % 3 = 1`. -/
theorem su3_casimir_divisible_by_3_iff_triality_zero (m n : ℤ) :
    su3CasimirNum m n = (m - n) ^ 2 + 3 * (m * n + m + n) ∧
    (3 ∣ su3CasimirNum m n ↔ 3 ∣ (m - n)) ∧
    (¬ 3 ∣ (m - n) → su3CasimirNum m n % 3 = 1) := by
  have hid : su3CasimirNum m n = (m - n) ^ 2 + 3 * (m * n + m + n) := by
    unfold su3CasimirNum
    ring
  have hmod : su3CasimirNum m n % 3 = (m - n) ^ 2 % 3 := by
    rw [hid]
    omega
  set q : ℤ := (m - n) / 3
  have hiff : 3 ∣ su3CasimirNum m n ↔ 3 ∣ (m - n) := by
    constructor
    · intro hdiv
      have h0 : su3CasimirNum m n % 3 = 0 := Int.emod_eq_zero_of_dvd hdiv
      have hsq0 : (m - n) ^ 2 % 3 = 0 := by omega
      have hcases : (m - n) % 3 = 0 ∨ (m - n) % 3 = 1 ∨ (m - n) % 3 = 2 := by omega
      rcases hcases with h | h | h
      · exact Int.dvd_of_emod_eq_zero h
      · exfalso
        have hq : m - n = 3 * q + 1 := by omega
        have hsq : (m - n) ^ 2 = 3 * (3 * q ^ 2 + 2 * q) + 1 := by rw [hq]; ring
        omega
      · exfalso
        have hq : m - n = 3 * q + 2 := by omega
        have hsq : (m - n) ^ 2 = 3 * (3 * q ^ 2 + 4 * q + 1) + 1 := by rw [hq]; ring
        omega
    · intro hdiv
      have h0 : (m - n) % 3 = 0 := Int.emod_eq_zero_of_dvd hdiv
      have hq : m - n = 3 * q := by omega
      have hsq : (m - n) ^ 2 = 3 * (3 * q ^ 2) := by rw [hq]; ring
      apply Int.dvd_of_emod_eq_zero
      omega
  have hcharged : ¬ 3 ∣ (m - n) → su3CasimirNum m n % 3 = 1 := by
    intro hndiv
    have hne : (m - n) % 3 ≠ 0 := fun h => hndiv (Int.dvd_of_emod_eq_zero h)
    have hcases : (m - n) % 3 = 1 ∨ (m - n) % 3 = 2 := by omega
    rcases hcases with h | h
    · have hq : m - n = 3 * q + 1 := by omega
      have hsq : (m - n) ^ 2 = 3 * (3 * q ^ 2 + 2 * q) + 1 := by rw [hq]; ring
      omega
    · have hq : m - n = 3 * q + 2 := by omega
      have hsq : (m - n) ^ 2 = 3 * (3 * q ^ 2 + 4 * q + 1) + 1 := by rw [hq]; ring
      omega
  exact ⟨hid, hiff, hcharged⟩

/-- **Ring-First Galois Fixed-Subring Theorem for `N44`:**
Over every commutative ring `R` in which `3` is regular (`∀ x, 3 * x = 0 → x = 0`) and
`ω^2 + ω + 1 = 0`, an element `(a_0, a_1, a_2)` of `R[r]/(r^3 - s)` is fixed by the
`ℤ/3` colour-triality automorphism `γ_ω(r) = ω r` (`a_1 * ω = a_1 ∧ a_2 * ω^2 = a_2`)
if and only if `a_1 = 0 ∧ a_2 = 0` (the element lies in the uncoloured aether ring `R`). -/
theorem colour_triality_fixed_subring_eq_aether_ring
    {R : Type*} [CommRing R]
    (h3 : ∀ x : R, 3 * x = 0 → x = 0)
    (ω a1 a2 : R)
    (hω : ω ^ 2 + ω + 1 = 0) :
    (a1 * ω = a1 ∧ a2 * ω ^ 2 = a2) ↔ (a1 = 0 ∧ a2 = 0) := by
  constructor
  · rintro ⟨h1, h2⟩
    have ha1_3 : 3 * a1 = 0 := by
      calc
        3 * a1 = -(a1 * ω - a1) * (ω + 2) + a1 * (ω ^ 2 + ω + 1) := by ring
        _ = -(0 : R) * (ω + 2) + a1 * 0 := by rw [sub_eq_zero.mpr h1, hω]
        _ = 0 := by ring
    have ha2_3 : 3 * a2 = 0 := by
      calc
        3 * a2 = (a2 * ω ^ 2 - a2) * (ω - 1) - a2 * (ω - 2) * (ω ^ 2 + ω + 1) := by ring
        _ = (0 : R) * (ω - 1) - a2 * (ω - 2) * 0 := by rw [sub_eq_zero.mpr h2, hω]
        _ = 0 := by ring
    exact ⟨h3 a1 ha1_3, h3 a2 ha2_3⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨by ring, by ring⟩

/-- **Pure `ℤ` Theorem — Unique Positive Colour-Singlet Cell-Factor Split for `N44`:**
Among all positive sixth-root splits `(a, b) ∈ ℤ × ℤ` with `1 ≤ a`, `1 ≤ b`, `a + b = 6`
(`w_T = r^{-a}`, `w_O = r^{-b}`, `w_T^2 w_O^2 = r^{-12} = s^{-4} = q^{-2}`), zero colour
triality (`3 ∣ a ∧ 3 ∣ b`) uniquely forces `a = 3 ∧ b = 3` (`w_T = w_O = s^{-1}`). -/
theorem n44_unique_colour_singlet_cell_split
    (a b : ℤ)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hsum : a + b = 6)
    (h3a : 3 ∣ a) (h3b : 3 ∣ b) :
    a = 3 ∧ b = 3 := by
  rcases h3a with ⟨ka, rfl⟩
  rcases h3b with ⟨kb, rfl⟩
  omega

/-- For any positive unequal split `(a, b)` with `a + b = 6` and `a ≠ 3`, `a` is non-zero
modulo `3` (strict colour-triality violation), forcing `w_T ≠ w_O` for `q > 1`. -/
theorem n44_unequal_split_carries_nonzero_triality
    (a b : ℤ)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hsum : a + b = 6) (hne : a ≠ 3) :
    ¬ 3 ∣ a ∧ ¬ 3 ∣ b := by
  constructor
  · rintro ⟨k, rfl⟩; omega
  · rintro ⟨k, rfl⟩; omega

/-! ## Part B: Microscopic `N44` Simplicial Cell-Gluing Origin of Positive Boguta–Bodmer `b > 0` -/

/-- **Microscopic `N44` Thermal-Step Gluing Positive Cubic, Vacuum Stability & Curvature Law:**
For the `N44` simplicial cell-gluing scalar potential `U_N44(Φ) = (1/2) A_0 Φ^2 exp(β Φ / Φ_0)`
with `β = α ln q > 0` (`A_0 > 0`, `M_N > 0`, `0 < y_0 < 1`, `Φ_0 > 0`, `U_0 > 0`):
1. Taylor cubic coefficient `b_N44` (`2 M_N^2 (1 - y_0) b_N44 = 3 A_0 β`) satisfies `0 < b_N44`,
   strictly opposite in sign to any bare `O(4)` Mexican-Hat cubic `b_MH < 0` (`b_MH < 0 < b_N44`);
2. Taylor quartic coefficient `c_N44` (`M_N^2 (1 - y_0)^2 c_N44 = A_0 β^2`) satisfies `0 < c_N44`
   (100% vacuum-stable, zero Lee–Wick collapse);
3. Exact saturation curvature excess `(2 + β) (Φ_0 U'' - U') = β (3 + β) U'` proves `U' < Φ_0 U''`
   strictly (stiffened scalar restoring curvature softening nuclear incompressibility `K_∞`). -/
theorem n44_simplicial_gluing_positive_cubic_and_curvature
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A0 beta M_N y0 Phi0 U0 U_p U_pp b_N44 c_N44 b_MH : R)
    (hA0 : 0 < A0) (hbeta : 0 < beta) (hMN : 0 < M_N)
    (hy1 : y0 < 1) (hPhi0 : 0 < Phi0) (hU0 : 0 < U0)
    (hbMH : b_MH < 0)
    (hb_def : 2 * M_N ^ 2 * (1 - y0) * b_N44 = 3 * A0 * beta)
    (hc_def : M_N ^ 2 * (1 - y0) ^ 2 * c_N44 = A0 * beta ^ 2)
    (hUp : Phi0 * U_p = (2 + beta) * U0)
    (hUpp : Phi0 ^ 2 * U_pp = (2 + 4 * beta + beta ^ 2) * U0) :
    0 < b_N44 ∧ b_MH < b_N44 ∧
    0 < c_N44 ∧
    (2 + beta) * (Phi0 * U_pp - U_p) = beta * (3 + beta) * U_p ∧
    U_p < Phi0 * U_pp := by
  have h1my : 0 < 1 - y0 := sub_pos.mpr hy1
  have hMN2 : 0 < M_N ^ 2 := sq_pos_of_pos hMN
  have hb_pos : 0 < b_N44 := by
    have hden : 0 < 2 * M_N ^ 2 * (1 - y0) := mul_pos (mul_pos (by norm_num) hMN2) h1my
    have hrhs : 0 < 3 * A0 * beta := mul_pos (mul_pos (by norm_num) hA0) hbeta
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  have hc_pos : 0 < c_N44 := by
    have hden : 0 < M_N ^ 2 * (1 - y0) ^ 2 := mul_pos hMN2 (sq_pos_of_pos h1my)
    have hrhs : 0 < A0 * beta ^ 2 := mul_pos hA0 (sq_pos_of_pos hbeta)
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  have h2pb : 0 < 2 + beta := by linarith
  have hUp_pos : 0 < U_p := by
    have hrhs : 0 < (2 + beta) * U0 := mul_pos h2pb hU0
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hPhi0) hle
    linarith
  have hcurv_id : (2 + beta) * (Phi0 * U_pp - U_p) = beta * (3 + beta) * U_p := by
    have hmul : Phi0 * ((2 + beta) * (Phi0 * U_pp - U_p) - beta * (3 + beta) * U_p) = 0 := by
      calc
        Phi0 * ((2 + beta) * (Phi0 * U_pp - U_p) - beta * (3 + beta) * U_p)
            = (2 + beta) * (Phi0 ^ 2 * U_pp) - (2 + 4 * beta + beta ^ 2) * (Phi0 * U_p) := by ring
        _ = (2 + beta) * ((2 + 4 * beta + beta ^ 2) * U0) -
            (2 + 4 * beta + beta ^ 2) * ((2 + beta) * U0) := by rw [hUpp, hUp]
        _ = 0 := by ring
    rcases lt_trichotomy ((2 + beta) * (Phi0 * U_pp - U_p)) (beta * (3 + beta) * U_p) with hlt | heq | hgt
    · have := mul_neg_of_pos_of_neg hPhi0 (sub_neg.mpr hlt); linarith
    · exact heq
    · have := mul_pos hPhi0 (sub_pos.mpr hgt); linarith
  have hcurv_lt : U_p < Phi0 * U_pp := by
    have hrhs : 0 < beta * (3 + beta) * U_p := mul_pos (mul_pos hbeta (by linarith)) hUp_pos
    by_contra hge; push_neg at hge
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2pb) (sub_nonpos.mpr hge)
    linarith
  exact ⟨hb_pos, lt_trans hbMH hb_pos, hc_pos, hcurv_id, hcurv_lt⟩

/-! ## Master Package Theorem -/

/-- Master Stage-`T2` package uniting:
1. `N44` `U_q(sl_3)` Casimir-triality integrality (`3 ∣ 3 C_2(m, n) ↔ 3 ∣ (m - n)`),
   `ℤ/3`-triality Galois fixed-subring lock (`a_1 = a_2 = 0`), and unique positive split
   `(a, b) = (3, 3)`;
2. Microscopic `N44` thermal-step cell-gluing positive cubic (`b_MH < 0 < b_N44`),
   vacuum-stable quartic (`0 < c_N44`), and saturation curvature stiffening (`U' < Φ_0 U''`). -/
theorem n44_singlet_ring_and_braid_cubic_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    -- Part A
    (m n a b : ℤ)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hsum : a + b = 6) (h3a : 3 ∣ a) (h3b : 3 ∣ b)
    -- Part B
    (A0 beta M_N y0 Phi0 U0 U_p U_pp b_N44 c_N44 b_MH : R)
    (hA0 : 0 < A0) (hbeta : 0 < beta) (hMN : 0 < M_N)
    (hy1 : y0 < 1) (hPhi0 : 0 < Phi0) (hU0 : 0 < U0) (hbMH : b_MH < 0)
    (hb_def : 2 * M_N ^ 2 * (1 - y0) * b_N44 = 3 * A0 * beta)
    (hc_def : M_N ^ 2 * (1 - y0) ^ 2 * c_N44 = A0 * beta ^ 2)
    (hUp : Phi0 * U_p = (2 + beta) * U0)
    (hUpp : Phi0 ^ 2 * U_pp = (2 + 4 * beta + beta ^ 2) * U0) :
    ((3 ∣ su3CasimirNum m n ↔ 3 ∣ (m - n)) ∧ a = 3 ∧ b = 3) ∧
    (0 < b_N44 ∧ b_MH < b_N44 ∧ 0 < c_N44 ∧ U_p < Phi0 * U_pp) := by
  have hA1 := su3_casimir_divisible_by_3_iff_triality_zero m n
  have hA2 := n44_unique_colour_singlet_cell_split a b ha hb hsum h3a h3b
  have hB := n44_simplicial_gluing_positive_cubic_and_curvature
    A0 beta M_N y0 Phi0 U0 U_p U_pp b_N44 c_N44 b_MH
    hA0 hbeta hMN hy1 hPhi0 hU0 hbMH hb_def hc_def hUp hUpp
  exact ⟨⟨hA1.2.1, hA2.1, hA2.2⟩, ⟨hB.1, hB.2.1, hB.2.2.1, hB.2.2.2.2⟩⟩

end QOU.Nuclear.N44SingletRingAndBraidCubicBridge
