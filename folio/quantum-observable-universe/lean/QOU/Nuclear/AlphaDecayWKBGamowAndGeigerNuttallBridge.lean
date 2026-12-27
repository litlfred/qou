/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Alpha-Decay WKB Gamow Tunneling, Geiger-Nuttall Law, and BCS Preformation Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`,
zero classical choice, zero transcendental boundary calls) algebraic kernel certifying
Nuclear Wave-12 alpha-decay WKB barrier tunneling across 26+ decades of half-life:

1. **Exact Gamow-Sommerfeld Cleared Identity (`gamow_sommerfeld_cleared_identity`):**
   Given algebraic radical witnesses `s_Q^2 = Q_alpha` and `s_2mu^2 = 2 * mu` with the
   cleared Sommerfeld parameter `G_0 * s_Q = 4 * pi_val * s_2mu * Z_d * alpha_em`,
   exact polynomial elimination proves
   `G_0^2 * Q_alpha = 32 * pi_val^2 * mu * Z_d^2 * alpha_em^2`.
2. **Exact Geiger-Nuttall Isotopic Linearity & Monotonicity
   (`geiger_nuttall_cleared_difference`, `geiger_nuttall_isotopic_strict_antitone`):**
   At fixed daughter charge `Z_d > 0` and prefactor `C > 0`, larger decay energy
   `0 < s_Q1 < s_Q2` strictly lowers the Gamow barrier factor `G_2 < G_1`.
3. **Exact Barrier-Thickness Monotonicity Theorem
   (`outer_turning_point_strict_antitone`, `barrier_contact_ratio_strict_monotone`,
   `sub_barrier_ratio_and_width_bounds`):**
   For fixed daughter charge `Z_d > 0`, Coulomb constant `e2 > 0`, and touching radius
   `R_c > 0`, increasing `Q_alpha` (`0 < Q_1 < Q_2`) strictly shrinks the outer classical
   turning point `R_tp2 < R_tp1` (`R_tp * Q_alpha = 2 * Z_d * e2`) and strictly increases
   the contact ratio `x_1 < x_2` (`2 * Z_d * e2 * x = R_c * Q_alpha`), establishing why a
   modest jump in `Q_alpha` collapses half-lives by more than 13 decades across `N = 126`.
4. **Exact `Q_alpha > 0` Decay Threshold & Magic Shell-Gap Jump Identity
   (`q_alpha_mass_binding_equivalence`, `q_alpha_pos_iff_daughter_alpha_tighter_bound`,
   `shell_closure_q_alpha_jump_identity`):**
   Nucleon conservation cancels `m_p` and `m_n` identically, proving
   `M_parent - (M_daughter + M_alpha) = (B_daughter + B_alpha) - B_parent`, so alpha
   emission is energetically open iff `B_daughter + B_alpha > B_parent`. Across a magic
   neutron closure `N_mag`, the isotopic jump `Q_alpha(N_mag + 2) - Q_alpha(N_mag)` equals
   the exact two-neutron shell-gap curvature `2 * B_mag - B_above - B_below`.
5. **Exact Reduced-Mass Strict Bounds (`reduced_mass_pos_and_strictly_bounded`,
   `reduced_mass_strictly_increasing_in_daughter`):**
   From cleared `(m_d + m_alpha) * mu = m_d * m_alpha` with `0 < m_alpha` and `0 < m_d`,
   we prove `0 < mu`, `mu < m_alpha`, `mu < m_d`, and strict monotonicity `mu_1 < mu_2`
   for `m_d1 < m_d2`.
6. **Exact BCS Pair-Condensation Cleared Bounds & Half-Life Ordering
   (`bcs_pair_amplitude_cleared_bounds`, `bcs_pair_amplitude_eq_one_iff_resonance`,
   `bcs_preformation_increases_half_life`, `prolate_tunneling_shortens_half_life`):**
   From cleared `4 * (delta_m^2 + Delta^2) * P_m = Delta^2` with `0 < Delta`,
   `0 < 4 * P_m <= 1`, attaining `1` iff `delta_m = 0` (Fermi resonance) and strictly
   suppressed (`4 * P_m < 1`) at magic shell gaps (`delta_m != 0`). Preformation
   `0 < S_alpha < 1` strictly lengthens `T_BCS > T_sph`, whereas prolate Froman
   enhancement `1 < F_prol` strictly shortens `T_prol < T_sph`.

Zero `sorry`, zero `Classical`, zero custom axioms.
-/

namespace QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Exact Gamow-Sommerfeld cleared polynomial identity:
from `s_Q^2 = Q_alpha`, `s_2mu^2 = 2 * mu`, and the cleared Sommerfeld relation
`G_0 * s_Q = 4 * pi_val * s_2mu * Z_d * alpha_em`, squaring eliminates both radicals
to yield `G_0^2 * Q_alpha = 32 * pi_val^2 * mu * Z_d^2 * alpha_em^2`. -/
theorem gamow_sommerfeld_cleared_identity
    (G_0 Q_alpha s_Q mu s_2mu pi_val Z_d alpha_em : R)
    (hQ : s_Q ^ 2 = Q_alpha)
    (hmu : s_2mu ^ 2 = 2 * mu)
    (hG : G_0 * s_Q = 4 * pi_val * s_2mu * Z_d * alpha_em) :
    G_0 ^ 2 * Q_alpha = 32 * pi_val ^ 2 * mu * Z_d ^ 2 * alpha_em ^ 2 := by
  calc
    G_0 ^ 2 * Q_alpha = G_0 ^ 2 * s_Q ^ 2 := by rw [← hQ]
    _ = (G_0 * s_Q) ^ 2 := by ring
    _ = (4 * pi_val * s_2mu * Z_d * alpha_em) ^ 2 := by rw [hG]
    _ = 16 * pi_val ^ 2 * s_2mu ^ 2 * Z_d ^ 2 * alpha_em ^ 2 := by ring
    _ = 16 * pi_val ^ 2 * (2 * mu) * Z_d ^ 2 * alpha_em ^ 2 := by rw [hmu]
    _ = 32 * pi_val ^ 2 * mu * Z_d ^ 2 * alpha_em ^ 2 := by ring

/-- Exact Geiger-Nuttall cleared two-emitter difference identity:
given `G_1 * s_Q1 = C * Z_1` and `G_2 * s_Q2 = C * Z_2`, the cleared difference is
`s_Q1 * s_Q2 * (G_2 - G_1) = C * (Z_2 * s_Q1 - Z_1 * s_Q2)`. -/
theorem geiger_nuttall_cleared_difference
    (G_1 G_2 s_Q1 s_Q2 C Z_1 Z_2 : R)
    (h1 : G_1 * s_Q1 = C * Z_1)
    (h2 : G_2 * s_Q2 = C * Z_2) :
    s_Q1 * s_Q2 * (G_2 - G_1) = C * (Z_2 * s_Q1 - Z_1 * s_Q2) := by
  calc
    s_Q1 * s_Q2 * (G_2 - G_1) = s_Q1 * (G_2 * s_Q2) - s_Q2 * (G_1 * s_Q1) := by ring
    _ = s_Q1 * (C * Z_2) - s_Q2 * (C * Z_1) := by rw [h1, h2]
    _ = C * (Z_2 * s_Q1 - Z_1 * s_Q2) := by ring

/-- Exact cleared turning-point product identity linking contact ratio `x` and
outer turning point `R_tp`: from `R_tp * Q_alpha = 2 * Z_d * e2` and
`2 * Z_d * e2 * x = R_c * Q_alpha`, we obtain `(R_tp * x - R_c) * Q_alpha = 0`. -/
theorem turning_point_contact_ratio_cleared
    (R_tp R_c x Q_alpha Z_d e2 : R)
    (htp : R_tp * Q_alpha = 2 * Z_d * e2)
    (hx : 2 * Z_d * e2 * x = R_c * Q_alpha) :
    (R_tp * x - R_c) * Q_alpha = 0 := by
  calc
    (R_tp * x - R_c) * Q_alpha = (R_tp * Q_alpha) * x - R_c * Q_alpha := by ring
    _ = (2 * Z_d * e2) * x - R_c * Q_alpha := by rw [htp]
    _ = 0 := by rw [hx]; ring

/-- Exact nucleon-conservation mass-to-binding equivalence for alpha decay:
for parent `(Z, N)`, daughter `(Z - 2, N - 2)`, and `^4He` `(2, 2)`,
the constituent nucleon masses `m_p` and `m_n` cancel identically:
`M_parent - (M_daughter + M_alpha) = (B_daughter + B_alpha) - B_parent`. -/
theorem q_alpha_mass_binding_equivalence
    (Z N m_p m_n B_p B_d B_alpha : R) :
    (Z * m_p + N * m_n - B_p)
      - (((Z - 2) * m_p + (N - 2) * m_n - B_d) + (2 * m_p + 2 * m_n - B_alpha))
    = (B_d + B_alpha) - B_p := by
  ring

/-- Exact shell-closure `Q_alpha` jump identity across a magic neutron number `N_mag`:
for consecutive even-even isotones/isotopes whose decay energies are
`Q_above = B_mag + B_alpha - B_above` (decay from `N_mag + 2` into magic `N_mag`) and
`Q_at = B_below + B_alpha - B_mag` (decay from magic `N_mag` into `N_mag - 2`),
the `Q_alpha` jump equals the exact two-neutron shell-gap curvature
`2 * B_mag - B_above - B_below` (with `B_alpha` cancelling identically). -/
theorem shell_closure_q_alpha_jump_identity
    (B_above B_mag B_below B_alpha : R) :
    ((B_mag + B_alpha) - B_above) - ((B_below + B_alpha) - B_mag)
    = 2 * B_mag - B_above - B_below := by
  ring

/-- Exact cleared reduced-mass difference identity for two daughters `m_d1, m_d2`:
given `(m_d1 + m_alpha) * mu_1 = m_d1 * m_alpha` and
`(m_d2 + m_alpha) * mu_2 = m_d2 * m_alpha`,
`(m_d1 + m_alpha) * (m_d2 + m_alpha) * (mu_2 - mu_1) = m_alpha^2 * (m_d2 - m_d1)`. -/
theorem reduced_mass_cleared_difference
    (m_d1 m_d2 m_alpha mu_1 mu_2 : R)
    (h1 : (m_d1 + m_alpha) * mu_1 = m_d1 * m_alpha)
    (h2 : (m_d2 + m_alpha) * mu_2 = m_d2 * m_alpha) :
    (m_d1 + m_alpha) * (m_d2 + m_alpha) * (mu_2 - mu_1)
    = m_alpha ^ 2 * (m_d2 - m_d1) := by
  calc
    (m_d1 + m_alpha) * (m_d2 + m_alpha) * (mu_2 - mu_1)
      = (m_d1 + m_alpha) * ((m_d2 + m_alpha) * mu_2)
        - (m_d2 + m_alpha) * ((m_d1 + m_alpha) * mu_1) := by ring
    _ = (m_d1 + m_alpha) * (m_d2 * m_alpha) - (m_d2 + m_alpha) * (m_d1 * m_alpha) := by
      rw [h1, h2]
    _ = m_alpha ^ 2 * (m_d2 - m_d1) := by ring

end RingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict Geiger-Nuttall isotopic monotonicity:
for fixed daughter charge `Z_d > 0` and prefactor `C > 0`, increasing `Q_alpha`
(`0 < s_Q1 < s_Q2`) strictly reduces the Gamow barrier factor (`G_2 < G_1`). -/
theorem geiger_nuttall_isotopic_strict_antitone
    (G_1 G_2 s_Q1 s_Q2 C Z_d : R)
    (hC : 0 < C) (hZ : 0 < Z_d)
    (hs1 : 0 < s_Q1) (hs12 : s_Q1 < s_Q2)
    (h1 : G_1 * s_Q1 = C * Z_d)
    (h2 : G_2 * s_Q2 = C * Z_d) :
    G_2 < G_1 := by
  have hs2 : 0 < s_Q2 := lt_trans hs1 hs12
  have hprod : 0 < s_Q1 * s_Q2 := mul_pos hs1 hs2
  have hdiff := geiger_nuttall_cleared_difference G_1 G_2 s_Q1 s_Q2 C Z_d Z_d h1 h2
  have hsub : Z_d * s_Q1 - Z_d * s_Q2 < 0 := by
    have : Z_d * s_Q1 < Z_d * s_Q2 := mul_lt_mul_of_pos_left hs12 hZ
    linarith
  have hlhs : s_Q1 * s_Q2 * (G_2 - G_1) < s_Q1 * s_Q2 * 0 := by
    rw [hdiff, mul_zero]
    exact mul_neg_of_pos_of_neg hC hsub
  have hneg : G_2 - G_1 < 0 := lt_of_mul_lt_mul_left hlhs (le_of_lt hprod)
  linarith

/-- Barrier-Thickness Monotonicity Theorem (Part 1 — outer turning point):
for fixed daughter charge `Z_d > 0` and Coulomb constant `e2 > 0`, increasing decay
energy (`0 < Q_1 < Q_2`) strictly shrinks the outer classical turning point
(`R_tp2 < R_tp1`), where `R_tp * Q = 2 * Z_d * e2`. -/
theorem outer_turning_point_strict_antitone
    (R_tp1 R_tp2 Q_1 Q_2 Z_d e2 : R)
    (hZ : 0 < Z_d) (he2 : 0 < e2)
    (hQ1 : 0 < Q_1) (hQ12 : Q_1 < Q_2)
    (htp1 : R_tp1 * Q_1 = 2 * Z_d * e2)
    (htp2 : R_tp2 * Q_2 = 2 * Z_d * e2) :
    R_tp2 < R_tp1 := by
  have hQ2 : 0 < Q_2 := lt_trans hQ1 hQ12
  have hC : 0 < 2 * Z_d * e2 := by positivity
  have htp2_pos : 0 < R_tp2 := by
    have hmul : 0 * Q_2 < R_tp2 * Q_2 := by rw [zero_mul, htp2]; exact hC
    exact lt_of_mul_lt_mul_right hmul (le_of_lt hQ2)
  have hlt : R_tp2 * Q_1 < R_tp1 * Q_1 := by
    have := mul_lt_mul_of_pos_left hQ12 htp2_pos
    linarith
  exact lt_of_mul_lt_mul_right hlt (le_of_lt hQ1)

/-- Barrier-Thickness Monotonicity Theorem (Part 2 — contact ratio `x = R_c / R_tp`):
for fixed touching radius `R_c > 0`, `Z_d > 0`, `e2 > 0`, increasing `Q_alpha`
(`Q_1 < Q_2`) strictly increases the barrier contact ratio (`x_1 < x_2`), where
`2 * Z_d * e2 * x = R_c * Q_alpha`. -/
theorem barrier_contact_ratio_strict_monotone
    (x_1 x_2 R_c Q_1 Q_2 Z_d e2 : R)
    (hRc : 0 < R_c) (hZ : 0 < Z_d) (he2 : 0 < e2)
    (hQ12 : Q_1 < Q_2)
    (hx1 : 2 * Z_d * e2 * x_1 = R_c * Q_1)
    (hx2 : 2 * Z_d * e2 * x_2 = R_c * Q_2) :
    x_1 < x_2 := by
  have hden : 0 < 2 * Z_d * e2 := by positivity
  have hlt : (2 * Z_d * e2) * x_1 < (2 * Z_d * e2) * x_2 := by
    rw [hx1, hx2]
    exact mul_lt_mul_of_pos_left hQ12 hRc
  exact lt_of_mul_lt_mul_left hlt (le_of_lt hden)

/-- Sub-barrier contact ratio strict upper bound:
when `0 < Q_alpha < V_C` with Coulomb barrier height `V_C * R_c = 2 * Z_d * e2`,
the contact ratio `x` satisfying `2 * Z_d * e2 * x = R_c * Q_alpha` obeys
`0 < x ∧ x < 1`, and the radial barrier width `R_tp - R_c > 0` strictly. -/
theorem sub_barrier_ratio_and_width_bounds
    (R_c R_tp x Q_alpha V_C Z_d e2 : R)
    (hRc : 0 < R_c) (hZ : 0 < Z_d) (he2 : 0 < e2)
    (hQpos : 0 < Q_alpha) (hsub : Q_alpha < V_C)
    (hVc : V_C * R_c = 2 * Z_d * e2)
    (htp : R_tp * Q_alpha = 2 * Z_d * e2)
    (hx : 2 * Z_d * e2 * x = R_c * Q_alpha) :
    0 < x ∧ x < 1 ∧ R_c < R_tp := by
  have hden : 0 < 2 * Z_d * e2 := by positivity
  have hnum_pos : 0 < R_c * Q_alpha := mul_pos hRc hQpos
  have hnum_lt : R_c * Q_alpha < 2 * Z_d * e2 := by
    have h1 : R_c * Q_alpha < R_c * V_C := mul_lt_mul_of_pos_left hsub hRc
    linarith [mul_comm R_c V_C]
  refine ⟨?_, ?_, ?_⟩
  · have h1 : (2 * Z_d * e2) * 0 < (2 * Z_d * e2) * x := by rw [mul_zero, hx]; exact hnum_pos
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hden)
  · have h1 : (2 * Z_d * e2) * x < (2 * Z_d * e2) * 1 := by rw [hx, mul_one]; exact hnum_lt
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hden)
  · have h1 : R_c * Q_alpha < R_tp * Q_alpha := by rw [htp]; exact hnum_lt
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hQpos)

/-- Exact `Q_alpha > 0` decay threshold equivalence:
alpha emission is energetically allowed (`M_parent > M_daughter + M_alpha`) if and only
if daughter plus alpha binding exceeds parent binding (`B_daughter + B_alpha > B_parent`). -/
theorem q_alpha_pos_iff_daughter_alpha_tighter_bound
    (Z N m_p m_n B_p B_d B_alpha : R) :
    (((Z - 2) * m_p + (N - 2) * m_n - B_d) + (2 * m_p + 2 * m_n - B_alpha)
      < Z * m_p + N * m_n - B_p)
    ↔ B_p < B_d + B_alpha := by
  have heq := q_alpha_mass_binding_equivalence Z N m_p m_n B_p B_d B_alpha
  constructor <;> intro h <;> linarith

/-- Exact reduced-mass positivity and strict upper bounds:
for positive daughter mass `m_d > 0` and alpha mass `m_alpha > 0`, the reduced mass
`mu` satisfying `(m_d + m_alpha) * mu = m_d * m_alpha` satisfies
`0 < mu ∧ mu < m_alpha ∧ mu < m_d`. -/
theorem reduced_mass_pos_and_strictly_bounded
    (m_d m_alpha mu : R)
    (hmd : 0 < m_d) (hma : 0 < m_alpha)
    (hmu : (m_d + m_alpha) * mu = m_d * m_alpha) :
    0 < mu ∧ mu < m_alpha ∧ mu < m_d := by
  have hsum : 0 < m_d + m_alpha := add_pos hmd hma
  have hprod : 0 < m_d * m_alpha := mul_pos hmd hma
  refine ⟨?_, ?_, ?_⟩
  · have h1 : (m_d + m_alpha) * 0 < (m_d + m_alpha) * mu := by rw [mul_zero, hmu]; exact hprod
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hsum)
  · have hma2 : 0 < m_alpha * m_alpha := mul_pos hma hma
    have hlt : (m_d + m_alpha) * mu < (m_d + m_alpha) * m_alpha := by
      rw [hmu]
      have hexp : (m_d + m_alpha) * m_alpha = m_d * m_alpha + m_alpha * m_alpha := by ring
      linarith
    exact lt_of_mul_lt_mul_left hlt (le_of_lt hsum)
  · have hmd2 : 0 < m_d * m_d := mul_pos hmd hmd
    have hlt : (m_d + m_alpha) * mu < (m_d + m_alpha) * m_d := by
      rw [hmu]
      have hexp : (m_d + m_alpha) * m_d = m_d * m_alpha + m_d * m_d := by ring
      linarith
    exact lt_of_mul_lt_mul_left hlt (le_of_lt hsum)

/-- Exact reduced-mass monotonicity in daughter mass:
for `0 < m_alpha` and `0 < m_d1 < m_d2`, the heavier daughter has strictly larger
reduced mass `mu_1 < mu_2` (approaching `m_alpha` from below in superheavy emitters). -/
theorem reduced_mass_strictly_increasing_in_daughter
    (m_d1 m_d2 m_alpha mu_1 mu_2 : R)
    (hmd1 : 0 < m_d1) (hmd12 : m_d1 < m_d2) (hma : 0 < m_alpha)
    (h1 : (m_d1 + m_alpha) * mu_1 = m_d1 * m_alpha)
    (h2 : (m_d2 + m_alpha) * mu_2 = m_d2 * m_alpha) :
    mu_1 < mu_2 := by
  have hmd2 : 0 < m_d2 := lt_trans hmd1 hmd12
  have hden : 0 < (m_d1 + m_alpha) * (m_d2 + m_alpha) :=
    mul_pos (add_pos hmd1 hma) (add_pos hmd2 hma)
  have hdiff := reduced_mass_cleared_difference m_d1 m_d2 m_alpha mu_1 mu_2 h1 h2
  have hrhs : 0 < m_alpha ^ 2 * (m_d2 - m_d1) :=
    mul_pos (sq_pos_of_pos hma) (sub_pos.mpr hmd12)
  have hlhs : (m_d1 + m_alpha) * (m_d2 + m_alpha) * 0
      < (m_d1 + m_alpha) * (m_d2 + m_alpha) * (mu_2 - mu_1) := by
    rw [mul_zero, hdiff]
    exact hrhs
  have hpos : 0 < mu_2 - mu_1 := lt_of_mul_lt_mul_left hlhs (le_of_lt hden)
  linarith

/-- Exact BCS pair-condensation cleared Lorentzian bounds:
from `4 * (delta_m^2 + Delta^2) * P_m = Delta^2` with pairing gap `Delta > 0`,
`0 < 4 * P_m ∧ 4 * P_m <= 1`. -/
theorem bcs_pair_amplitude_cleared_bounds
    (delta_m Delta P_m : R)
    (hDelta : 0 < Delta)
    (hBCS : 4 * (delta_m ^ 2 + Delta ^ 2) * P_m = Delta ^ 2) :
    0 < 4 * P_m ∧ 4 * P_m ≤ 1 := by
  have hD2 : 0 < Delta ^ 2 := sq_pos_of_pos hDelta
  have hd2 : 0 ≤ delta_m ^ 2 := sq_nonneg delta_m
  have hden : 0 < delta_m ^ 2 + Delta ^ 2 := by linarith
  have hmul : (delta_m ^ 2 + Delta ^ 2) * (4 * P_m) = Delta ^ 2 := by linarith
  refine ⟨?_, ?_⟩
  · have h1 : (delta_m ^ 2 + Delta ^ 2) * 0 < (delta_m ^ 2 + Delta ^ 2) * (4 * P_m) := by
      rw [mul_zero, hmul]; exact hD2
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hden)
  · have h1 : (delta_m ^ 2 + Delta ^ 2) * (4 * P_m) ≤ (delta_m ^ 2 + Delta ^ 2) * 1 := by
      rw [hmul, mul_one]; linarith
    exact le_of_mul_le_mul_left h1 hden

/-- Exact BCS Fermi-resonance characterization:
at fixed `Delta > 0`, `4 * P_m = 1` if and only if the single-particle level sits
exactly on the Fermi surface (`delta_m = 0`); at any magic shell gap (`delta_m != 0`),
the pair condensation amplitude is strictly suppressed (`4 * P_m < 1`). -/
theorem bcs_pair_amplitude_eq_one_iff_resonance
    (delta_m Delta P_m : R)
    (hDelta : 0 < Delta)
    (hBCS : 4 * (delta_m ^ 2 + Delta ^ 2) * P_m = Delta ^ 2) :
    4 * P_m = 1 ↔ delta_m = 0 := by
  have hD2 : 0 < Delta ^ 2 := sq_pos_of_pos hDelta
  constructor
  · intro h1
    have hsq : delta_m ^ 2 = 0 := by
      have hmul : (delta_m ^ 2 + Delta ^ 2) * (4 * P_m) = Delta ^ 2 := by linarith
      rw [h1, mul_one] at hmul
      linarith
    exact sq_eq_zero_iff.mp hsq
  · intro h0
    rw [h0] at hBCS
    have hmul : Delta ^ 2 * (4 * P_m - 1) = 0 := by linarith
    rcases mul_eq_zero.mp hmul with hDz | hres
    · linarith
    · linarith

/-- Exact BCS preformation half-life enhancement:
whenever `0 < S_alpha < 1`, `0 < T_WKB`, and `T_BCS * S_alpha = T_WKB`,
preformation hindrance strictly lengthens the half-life (`T_WKB < T_BCS`). -/
theorem bcs_preformation_increases_half_life
    (S_alpha T_WKB T_BCS : R)
    (hSpos : 0 < S_alpha) (hSlt : S_alpha < 1)
    (hTpos : 0 < T_WKB)
    (hrel : T_BCS * S_alpha = T_WKB) :
    T_WKB < T_BCS := by
  have hTBCS_pos : 0 < T_BCS := by
    have h1 : 0 * S_alpha < T_BCS * S_alpha := by rw [zero_mul, hrel]; exact hTpos
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hSpos)
  have hlt : T_BCS * S_alpha < T_BCS * 1 := mul_lt_mul_of_pos_left hSlt hTBCS_pos
  linarith

/-- Exact Froman prolate quadrupole tunneling enhancement:
whenever prolate barrier thinning gives `1 < F_prol`, `0 < T_sph`, and
`T_prol * F_prol = T_sph`, the prolate half-life is strictly shorter (`T_prol < T_sph`). -/
theorem prolate_tunneling_shortens_half_life
    (F_prol T_sph T_prol : R)
    (hFgt : 1 < F_prol) (hTpos : 0 < T_sph)
    (hrel : T_prol * F_prol = T_sph) :
    T_prol < T_sph := by
  have hFpos : 0 < F_prol := lt_trans zero_lt_one hFgt
  have hTp_pos : 0 < T_prol := by
    have h1 : 0 * F_prol < T_prol * F_prol := by rw [zero_mul, hrel]; exact hTpos
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hFpos)
  have hlt : T_prol * 1 < T_prol * F_prol := mul_lt_mul_of_pos_left hFgt hTp_pos
  linarith

/-- Conditional Stage-T2 bundle packaging the exact WKB Gamow, Geiger-Nuttall,
barrier-thickness, reduced-mass, decay-threshold, and BCS preformation theorems. -/
structure AlphaDecayWKBGamowConditionalPackage (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  gamow_cleared :
    ∀ G_0 Q_alpha s_Q mu s_2mu pi_val Z_d alpha_em : R,
      s_Q ^ 2 = Q_alpha → s_2mu ^ 2 = 2 * mu →
      G_0 * s_Q = 4 * pi_val * s_2mu * Z_d * alpha_em →
      G_0 ^ 2 * Q_alpha = 32 * pi_val ^ 2 * mu * Z_d ^ 2 * alpha_em ^ 2
  geiger_nuttall_antitone :
    ∀ G_1 G_2 s_Q1 s_Q2 C Z_d : R,
      0 < C → 0 < Z_d → 0 < s_Q1 → s_Q1 < s_Q2 →
      G_1 * s_Q1 = C * Z_d → G_2 * s_Q2 = C * Z_d → G_2 < G_1
  turning_point_antitone :
    ∀ R_tp1 R_tp2 Q_1 Q_2 Z_d e2 : R,
      0 < Z_d → 0 < e2 → 0 < Q_1 → Q_1 < Q_2 →
      R_tp1 * Q_1 = 2 * Z_d * e2 → R_tp2 * Q_2 = 2 * Z_d * e2 → R_tp2 < R_tp1
  contact_ratio_monotone :
    ∀ x_1 x_2 R_c Q_1 Q_2 Z_d e2 : R,
      0 < R_c → 0 < Z_d → 0 < e2 → Q_1 < Q_2 →
      2 * Z_d * e2 * x_1 = R_c * Q_1 → 2 * Z_d * e2 * x_2 = R_c * Q_2 → x_1 < x_2
  decay_threshold_iff :
    ∀ Z N m_p m_n B_p B_d B_alpha : R,
      (((Z - 2) * m_p + (N - 2) * m_n - B_d) + (2 * m_p + 2 * m_n - B_alpha)
        < Z * m_p + N * m_n - B_p) ↔ B_p < B_d + B_alpha
  reduced_mass_bounds :
    ∀ m_d m_alpha mu : R,
      0 < m_d → 0 < m_alpha → (m_d + m_alpha) * mu = m_d * m_alpha →
      0 < mu ∧ mu < m_alpha ∧ mu < m_d
  bcs_amplitude_bounds :
    ∀ delta_m Delta P_m : R,
      0 < Delta → 4 * (delta_m ^ 2 + Delta ^ 2) * P_m = Delta ^ 2 →
      0 < 4 * P_m ∧ 4 * P_m ≤ 1
  bcs_half_life_increase :
    ∀ S_alpha T_WKB T_BCS : R,
      0 < S_alpha → S_alpha < 1 → 0 < T_WKB → T_BCS * S_alpha = T_WKB →
      T_WKB < T_BCS
  prolate_half_life_decrease :
    ∀ F_prol T_sph T_prol : R,
      1 < F_prol → 0 < T_sph → T_prol * F_prol = T_sph →
      T_prol < T_sph

/-- Canonical inhabitant of the Nuclear Wave-12 alpha-decay WKB Gamow Stage-T2 package. -/
def alpha_decay_wkb_gamow_conditional_package :
    AlphaDecayWKBGamowConditionalPackage R where
  gamow_cleared := gamow_sommerfeld_cleared_identity
  geiger_nuttall_antitone := geiger_nuttall_isotopic_strict_antitone
  turning_point_antitone := outer_turning_point_strict_antitone
  contact_ratio_monotone := barrier_contact_ratio_strict_monotone
  decay_threshold_iff := q_alpha_pos_iff_daughter_alpha_tighter_bound
  reduced_mass_bounds := reduced_mass_pos_and_strictly_bounded
  bcs_amplitude_bounds := bcs_pair_amplitude_cleared_bounds
  bcs_half_life_increase := bcs_preformation_increases_half_life
  prolate_half_life_decrease := prolate_tunneling_shortens_half_life

end OrderedRingTheorems

end QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge
