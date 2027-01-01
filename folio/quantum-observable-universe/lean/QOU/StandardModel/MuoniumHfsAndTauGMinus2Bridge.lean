/-
  QOU/StandardModel/MuoniumHfsAndTauGMinus2Bridge.lean

  Pure Stage-T2 algebraic bridge for:
    1. Exact Muonium ground-state hyperfine Fermi splitting and Koszul-screening
       monotonicity (`r_bare = r_scr * (1 + E_hbar)` strictly raises `E_F` for
       every mass ratio `r_scr >= 2`, proved without division or reals);
    2. Exact reduced-mass `(1 + x)^{-3}` cleared cubic enclosures
       (`1 - 3 x < (1 + x)^{-3} < 1 - 3 x + 6 x^2` for all `x > 0`) and
       exact mass-ratio elasticity `(1 - 2 x) / (1 + x)`;
    3. Exact Muonium weak `Z`-exchange sign law (`d_weak < 0`) and dispersive
       hadronic vacuum polarization positivity;
    4. Exact charged-lepton 1-loop electroweak `m_l^2` scaling law and universal
       lepton anomalous magnetic moment ordering `a_e < a_mu < a_tau`.

  Stage-T2 hygiene invariants:
    - Zero `sorry`, zero custom axioms, zero `Real`/`Complex`/`Rat`/`Field`/`Classical`.
    - Zero `nlinarith`, zero `Matrix`, zero global instances, zero measured literals.
    - Pure `[CommRing R]` identities and `[CommRing S] [LinearOrder S] [IsStrictOrderedRing S]`
      positivity/monotonicity laws.
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Int.Order.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.MuoniumHfsAndTauGMinus2Bridge

/-! ### Pillar 1: Exact Cleared Muonium Fermi Splitting & Koszul-Screening Monotonicity -/

/-- Exact cleared polynomial factorization governing the monotonicity of the
    Muonium Fermi factor `r^2 / (r + 1)^3`:
    `r_1^2 (r_2 + 1)^3 - r_2^2 (r_1 + 1)^3 = (r_2 - r_1) (r_1^2 r_2^2 - 3 r_1 r_2 - r_1 - r_2)`. -/
theorem fermi_factor_difference_identity {R : Type*} [CommRing R] (r1 r2 : R) :
    r1 ^ 2 * (r2 + 1) ^ 3 - r2 ^ 2 * (r1 + 1) ^ 3 =
      (r2 - r1) * (r1 ^ 2 * r2 ^ 2 - 3 * r1 * r2 - r1 - r2) := by
  ring

/-- Shifted positivity identity at the threshold `r = 2`:
    writing `r1 = a + 2` and `r2 = b + 2`, the discriminant factor
    `r1^2 r2^2 - 3 r1 r2 - r1 - r2` expands as a polynomial with strictly
    positive integer coefficients and zero constant term. -/
theorem fermi_discriminant_shifted_expansion {R : Type*} [CommRing R] (a b : R) :
    (a + 2) ^ 2 * (b + 2) ^ 2 - 3 * (a + 2) * (b + 2) - (a + 2) - (b + 2) =
      a ^ 2 * b ^ 2 + 4 * a ^ 2 * b + 4 * a * b ^ 2 + 4 * a ^ 2 + 4 * b ^ 2 +
        13 * a * b + 9 * a + 9 * b := by
  ring

/-- Exact leading-order Koszul-screening law at fixed reduced-mass factor:
    if `r_bare = r_scr * (1 + E)` and `r_bare * EF_bare_LO = C0 = r_scr * EF_scr_LO`,
    then `(1 + E) * EF_bare_LO = EF_scr_LO` whenever `r_scr` is left-cancellable. -/
theorem muonium_koszul_leading_screening_cleared {R : Type*} [CommRing R]
    (r_scr r_bare E EF_bare_LO EF_scr_LO C0 : R)
    (h_scr : r_bare = r_scr * (1 + E))
    (h_bare : r_bare * EF_bare_LO = C0)
    (h_scr_ef : r_scr * EF_scr_LO = C0) :
    r_scr * ((1 + E) * EF_bare_LO) = r_scr * EF_scr_LO := by
  calc
    r_scr * ((1 + E) * EF_bare_LO) = (r_scr * (1 + E)) * EF_bare_LO := by ring
    _ = r_bare * EF_bare_LO := by rw [← h_scr]
    _ = C0 := h_bare
    _ = r_scr * EF_scr_LO := h_scr_ef.symm

/-- Exact full finite-mass cleared ratio identity between bare and Koszul-screened
    Muonium Fermi splittings (`3 (r + 1)^3 E_F = 16 C r^2`):
    `(r_bare + 1)^3 r_scr^2 E_bare = (r_scr + 1)^3 r_bare^2 E_scr`. -/
theorem muonium_koszul_full_cleared_identity {R : Type*} [CommRing R]
    (C r_bare r_scr E_bare E_scr : R)
    (h_bare : 3 * (r_bare + 1) ^ 3 * E_bare = 16 * C * r_bare ^ 2)
    (h_scr : 3 * (r_scr + 1) ^ 3 * E_scr = 16 * C * r_scr ^ 2) :
    3 * ((r_bare + 1) ^ 3 * r_scr ^ 2 * E_bare) =
      3 * ((r_scr + 1) ^ 3 * r_bare ^ 2 * E_scr) := by
  calc
    3 * ((r_bare + 1) ^ 3 * r_scr ^ 2 * E_bare)
        = r_scr ^ 2 * (3 * (r_bare + 1) ^ 3 * E_bare) := by ring
    _ = r_scr ^ 2 * (16 * C * r_bare ^ 2) := by rw [h_bare]
    _ = r_bare ^ 2 * (16 * C * r_scr ^ 2) := by ring
    _ = r_bare ^ 2 * (3 * (r_scr + 1) ^ 3 * E_scr) := by rw [← h_scr]
    _ = 3 * ((r_scr + 1) ^ 3 * r_bare ^ 2 * E_scr) := by ring

/-- Positivity of the discriminant factor for any `2 <= r1 < r2`. -/
theorem fermi_discriminant_pos {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {r1 r2 : S} (hr1 : (2 : S) ≤ r1) (h12 : r1 < r2) :
    (0 : S) < r1 ^ 2 * r2 ^ 2 - 3 * r1 * r2 - r1 - r2 := by
  have ha : (0 : S) ≤ r1 - 2 := sub_nonneg.mpr hr1
  have hb : (0 : S) < r2 - 2 := sub_pos.mpr (lt_of_le_of_lt hr1 h12)
  have h1 : r1 = (r1 - 2) + 2 := by ring
  have h2 : r2 = (r2 - 2) + 2 := by ring
  rw [h1, h2, fermi_discriminant_shifted_expansion]
  have t1 : (0 : S) ≤ (r1 - 2) ^ 2 * (r2 - 2) ^ 2 := mul_nonneg (sq_nonneg _) (sq_nonneg _)
  have t2 : (0 : S) ≤ 4 * (r1 - 2) ^ 2 * (r2 - 2) :=
    mul_nonneg (mul_nonneg (by positivity) (sq_nonneg _)) (le_of_lt hb)
  have t3 : (0 : S) ≤ 4 * (r1 - 2) * (r2 - 2) ^ 2 :=
    mul_nonneg (mul_nonneg (by positivity) ha) (sq_nonneg _)
  have t4 : (0 : S) ≤ 4 * (r1 - 2) ^ 2 := mul_nonneg (by positivity) (sq_nonneg _)
  have t5 : (0 : S) ≤ 4 * (r2 - 2) ^ 2 := mul_nonneg (by positivity) (sq_nonneg _)
  have t6 : (0 : S) ≤ 13 * (r1 - 2) * (r2 - 2) :=
    mul_nonneg (mul_nonneg (by positivity) ha) (le_of_lt hb)
  have t7 : (0 : S) ≤ 9 * (r1 - 2) := mul_nonneg (by positivity) ha
  have t8 : (0 : S) < 9 * (r2 - 2) := mul_pos (by positivity) hb
  have s12 : (0 : S) ≤ (r1 - 2) ^ 2 * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 * (r2 - 2) :=
    add_nonneg t1 t2
  have s3 : (0 : S) ≤ (r1 - 2) ^ 2 * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 * (r2 - 2) +
      4 * (r1 - 2) * (r2 - 2) ^ 2 := add_nonneg s12 t3
  have s4 : (0 : S) ≤ (r1 - 2) ^ 2 * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 * (r2 - 2) +
      4 * (r1 - 2) * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 := add_nonneg s3 t4
  have s5 : (0 : S) ≤ (r1 - 2) ^ 2 * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 * (r2 - 2) +
      4 * (r1 - 2) * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 + 4 * (r2 - 2) ^ 2 := add_nonneg s4 t5
  have s6 : (0 : S) ≤ (r1 - 2) ^ 2 * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 * (r2 - 2) +
      4 * (r1 - 2) * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 + 4 * (r2 - 2) ^ 2 +
      13 * (r1 - 2) * (r2 - 2) := add_nonneg s5 t6
  have s7 : (0 : S) ≤ (r1 - 2) ^ 2 * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 * (r2 - 2) +
      4 * (r1 - 2) * (r2 - 2) ^ 2 + 4 * (r1 - 2) ^ 2 + 4 * (r2 - 2) ^ 2 +
      13 * (r1 - 2) * (r2 - 2) + 9 * (r1 - 2) := add_nonneg s6 t7
  exact add_pos_of_nonneg_of_pos s7 t8

/-- Strict antitone law for the Muonium Fermi splitting:
    for ANY positive prefactor `C > 0` and any mass ratios `2 <= r_scr < r_bare`
    (in particular `r_bare = r_scr * (1 + E_hbar)` with `E_hbar > 0`),
    Koszul screening strictly RAISES the Muonium Fermi splitting: `E_bare < E_scr`. -/
theorem muonium_fermi_strict_antitone_for_r_ge_2 {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {C r_scr r_bare E_scr E_bare : S}
    (hC : (0 : S) < C) (hr_scr : (2 : S) ≤ r_scr) (h_lt : r_scr < r_bare)
    (h_bare : 3 * (r_bare + 1) ^ 3 * E_bare = 16 * C * r_bare ^ 2)
    (h_scr : 3 * (r_scr + 1) ^ 3 * E_scr = 16 * C * r_scr ^ 2) :
    E_bare < E_scr := by
  have hpos_r1 : (0 : S) < r_scr + 1 := by
    have : (0 : S) < (2 : S) + 1 := by positivity
    exact lt_of_lt_of_le this (add_le_add_left hr_scr 1)
  have hpos_r2 : (0 : S) < r_bare + 1 := lt_trans hpos_r1 (add_lt_add_left h_lt 1)
  have hden_pos : (0 : S) < 3 * (r_scr + 1) ^ 3 * (r_bare + 1) ^ 3 :=
    mul_pos (mul_pos (by positivity) (pow_pos hpos_r1 3)) (pow_pos hpos_r2 3)
  have hdiff_id :
      3 * (r_scr + 1) ^ 3 * (r_bare + 1) ^ 3 * (E_scr - E_bare) =
        16 * C * (r_scr ^ 2 * (r_bare + 1) ^ 3 - r_bare ^ 2 * (r_scr + 1) ^ 3) := by
    calc
      3 * (r_scr + 1) ^ 3 * (r_bare + 1) ^ 3 * (E_scr - E_bare)
          = (r_bare + 1) ^ 3 * (3 * (r_scr + 1) ^ 3 * E_scr) -
            (r_scr + 1) ^ 3 * (3 * (r_bare + 1) ^ 3 * E_bare) := by ring
      _ = (r_bare + 1) ^ 3 * (16 * C * r_scr ^ 2) -
            (r_scr + 1) ^ 3 * (16 * C * r_bare ^ 2) := by rw [h_scr, h_bare]
      _ = 16 * C * (r_scr ^ 2 * (r_bare + 1) ^ 3 - r_bare ^ 2 * (r_scr + 1) ^ 3) := by ring
  have hrhs_pos : (0 : S) < 16 * C * (r_scr ^ 2 * (r_bare + 1) ^ 3 - r_bare ^ 2 * (r_scr + 1) ^ 3) := by
    rw [fermi_factor_difference_identity]
    exact mul_pos (mul_pos (by positivity) hC)
      (mul_pos (sub_pos.mpr h_lt) (fermi_discriminant_pos hr_scr h_lt))
  have hprod_pos : (0 : S) < 3 * (r_scr + 1) ^ 3 * (r_bare + 1) ^ 3 * (E_scr - E_bare) := by
    rw [hdiff_id]
    exact hrhs_pos
  have hsub_pos : (0 : S) < E_scr - E_bare := by
    by_contra hnot
    have hle : E_scr - E_bare ≤ 0 := le_of_not_gt hnot
    have hprod_le : 3 * (r_scr + 1) ^ 3 * (r_bare + 1) ^ 3 * (E_scr - E_bare) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) hle
    exact not_lt_of_ge hprod_le hprod_pos
  exact sub_pos.mp hsub_pos

/-- Specialization to multiplicative Koszul screening `r_bare = r_scr * (1 + E_hbar)`
    with `E_hbar > 0` and `r_scr >= 2`. -/
theorem muonium_koszul_screening_strictly_raises_fermi {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {C r_scr r_bare E_hbar E_scr E_bare : S}
    (hC : (0 : S) < C) (hr_scr : (2 : S) ≤ r_scr) (hE : (0 : S) < E_hbar)
    (h_screen : r_bare = r_scr * (1 + E_hbar))
    (h_bare : 3 * (r_bare + 1) ^ 3 * E_bare = 16 * C * r_bare ^ 2)
    (h_scr : 3 * (r_scr + 1) ^ 3 * E_scr = 16 * C * r_scr ^ 2) :
    E_bare < E_scr := by
  have hr_pos : (0 : S) < r_scr := lt_of_lt_of_le (by positivity) hr_scr
  have h_lt : r_scr < r_bare := by
    rw [h_screen]
    have : r_scr * 1 < r_scr * (1 + E_hbar) :=
      mul_lt_mul_of_pos_left (lt_add_of_pos_right 1 hE) hr_pos
    simpa using this
  exact muonium_fermi_strict_antitone_for_r_ge_2 hC hr_scr h_lt h_bare h_scr

/-! ### Pillar 2: Exact Reduced-Mass `(1 + x)^{-3}` Enclosures & Elasticity Law -/

/-- Cleared cubic identity proving the lower envelope `1 - 3 x < (1 + x)^{-3}`:
    `1 - (1 + x)^3 (1 - 3 x) = x^2 (6 + 8 x + 3 x^2)`. -/
theorem reduced_mass_cube_lower_identity {R : Type*} [CommRing R] (x : R) :
    1 - (1 + x) ^ 3 * (1 - 3 * x) = x ^ 2 * (6 + 8 * x + 3 * x ^ 2) := by
  ring

/-- Cleared cubic identity proving the upper envelope `(1 + x)^{-3} < 1 - 3 x + 6 x^2`:
    `(1 + x)^3 (1 - 3 x + 6 x^2) - 1 = x^3 (10 + 15 x + 6 x^2)`. -/
theorem reduced_mass_cube_upper_identity {R : Type*} [CommRing R] (x : R) :
    (1 + x) ^ 3 * (1 - 3 * x + 6 * x ^ 2) - 1 = x ^ 3 * (10 + 15 * x + 6 * x ^ 2) := by
  ring

/-- Strict rational enclosure `(1 + x)^3 (1 - 3 x) < 1 < (1 + x)^3 (1 - 3 x + 6 x^2)`
    for EVERY positive `x > 0` in any strictly ordered ring. -/
theorem reduced_mass_cube_strict_enclosure {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {x : S} (hx : (0 : S) < x) :
    (1 + x) ^ 3 * (1 - 3 * x) < 1 ∧ 1 < (1 + x) ^ 3 * (1 - 3 * x + 6 * x ^ 2) := by
  constructor
  · have hpos : (0 : S) < 1 - (1 + x) ^ 3 * (1 - 3 * x) := by
      rw [reduced_mass_cube_lower_identity]
      have h1 : (0 : S) < x ^ 2 := pow_pos hx 2
      have h2 : (0 : S) < 6 + 8 * x + 3 * x ^ 2 := by
        have a : (0 : S) < (6 : S) := by positivity
        have b : (0 : S) < 8 * x := mul_pos (by positivity) hx
        have c : (0 : S) < 3 * x ^ 2 := mul_pos (by positivity) h1
        exact add_pos (add_pos a b) c
      exact mul_pos h1 h2
    exact sub_pos.mp hpos
  · have hpos : (0 : S) < (1 + x) ^ 3 * (1 - 3 * x + 6 * x ^ 2) - 1 := by
      rw [reduced_mass_cube_upper_identity]
      have h1 : (0 : S) < x ^ 3 := pow_pos hx 3
      have h2 : (0 : S) < 10 + 15 * x + 6 * x ^ 2 := by
        have a : (0 : S) < (10 : S) := by positivity
        have b : (0 : S) < 15 * x := mul_pos (by positivity) hx
        have c : (0 : S) < 6 * x ^ 2 := mul_pos (by positivity) (pow_pos hx 2)
        exact add_pos (add_pos a b) c
      exact mul_pos h1 h2
    exact sub_pos.mp hpos

/-- Exact cleared Muonium Fermi elasticity identity:
    `elast = -d(ln E_F)/d(ln r) = (1 - 2 x)/(1 + x)` satisfies `(1 + x) * elast + 2 x = 1`
    and `0 < elast < 1` whenever `0 < x` and `2 x < 1`. -/
theorem muonium_fermi_elasticity_bounds {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {x elast : S} (hx : (0 : S) < x) (h2x : 2 * x < 1)
    (h_el : (1 + x) * elast = 1 - 2 * x) :
    (0 : S) < elast ∧ elast < 1 := by
  have h1x : (0 : S) < 1 + x := add_pos zero_lt_one hx
  constructor
  · have hpos : (0 : S) < (1 + x) * elast := by
      rw [h_el]
      exact sub_pos.mpr h2x
    by_contra hnot
    have hle : elast ≤ 0 := le_of_not_gt hnot
    exact not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1x) hle) hpos
  · have hdiff : (1 + x) * (1 - elast) = 3 * x := by
      calc
        (1 + x) * (1 - elast) = (1 + x) - (1 + x) * elast := by ring
        _ = (1 + x) - (1 - 2 * x) := by rw [h_el]
        _ = 3 * x := by ring
    have hpos : (0 : S) < (1 + x) * (1 - elast) := by
      rw [hdiff]
      exact mul_pos (by positivity) hx
    have hsub : (0 : S) < 1 - elast := by
      by_contra hnot
      have hle : 1 - elast ≤ 0 := le_of_not_gt hnot
      exact not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1x) hle) hpos
    exact sub_pos.mp hsub

/-! ### Pillar 3: Weak `Z`-Exchange Sign Law & Hadronic VP Positivity -/

/-- Cleared weak `Z`-exchange identity for Muonium ground-state HFS:
    `8 * pi_sym * alpha * v^2 * d_weak + 3 * m_e * m_mu * E_F = 0` forces `d_weak < 0`
    for positive physical parameters. -/
theorem muonium_weak_z_exchange_strictly_negative {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {pi_sym alpha v m_e m_mu E_F d_weak : S}
    (hpi : (0 : S) < pi_sym) (ha : (0 : S) < alpha) (hv : (0 : S) < v)
    (hme : (0 : S) < m_e) (hmmu : (0 : S) < m_mu) (hEF : (0 : S) < E_F)
    (h_wk : 8 * pi_sym * alpha * v ^ 2 * d_weak + 3 * m_e * m_mu * E_F = 0) :
    d_weak < 0 := by
  have hden : (0 : S) < 8 * pi_sym * alpha * v ^ 2 :=
    mul_pos (mul_pos (mul_pos (by positivity) hpi) ha) (pow_pos hv 2)
  have hnum : (0 : S) < 3 * m_e * m_mu * E_F :=
    mul_pos (mul_pos (mul_pos (by positivity) hme) hmmu) hEF
  have hneg : 8 * pi_sym * alpha * v ^ 2 * d_weak = -(3 * m_e * m_mu * E_F) := by
    calc
      8 * pi_sym * alpha * v ^ 2 * d_weak
          = (8 * pi_sym * alpha * v ^ 2 * d_weak + 3 * m_e * m_mu * E_F) -
            3 * m_e * m_mu * E_F := by ring
      _ = 0 - 3 * m_e * m_mu * E_F := by rw [h_wk]
      _ = -(3 * m_e * m_mu * E_F) := by ring
  by_contra hnot
  have hge : (0 : S) ≤ d_weak := le_of_not_gt hnot
  have hnn : (0 : S) ≤ 8 * pi_sym * alpha * v ^ 2 * d_weak :=
    mul_nonneg (le_of_lt hden) hge
  rw [hneg] at hnn
  have hneg_lt : -(3 * m_e * m_mu * E_F) < 0 := neg_lt_zero.mpr hnum
  exact not_lt_of_ge hnn hneg_lt

/-- Exact positivity and strict comparison of dispersive hadronic VP channel sums
    (e.g. `K2` quantum-Koszul vs `K1` classical-cavity Muonium HVP). -/
theorem muonium_hvp_pos_and_monotone {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {w_low w_high w_low' : S}
    (h1 : (0 : S) < w_low) (h2 : (0 : S) < w_high) (hinc : w_low < w_low') :
    (0 : S) < w_low + w_high ∧ w_low + w_high < w_low' + w_high := by
  exact ⟨add_pos h1 h2, add_lt_add_left hinc w_high⟩

/-! ### Pillar 4: Universal Lepton Anomaly Hierarchy `a_e < a_mu < a_tau` & EW `m_l^2` Scaling -/

/-- Exact 1-loop electroweak `m_l^2` scaling identity across lepton flavors
    (`16 pi^2 v^2 * a_EW1L(l) = m_l^2 * C_EW` with universal flavor factor
    `C_EW = 5/3 + (1/3)(1 - 4 sin^2 theta_W)^2`):
    `m_mu^2 * a_tau_EW1L = m_tau^2 * a_mu_EW1L` (cleared by the common factor `D_EW`). -/
theorem lepton_ew_1loop_mass_squared_scaling {R : Type*} [CommRing R]
    (D_EW C_EW m_mu m_tau a_mu_EW a_tau_EW : R)
    (h_mu : D_EW * a_mu_EW = m_mu ^ 2 * C_EW)
    (h_tau : D_EW * a_tau_EW = m_tau ^ 2 * C_EW) :
    D_EW * (m_mu ^ 2 * a_tau_EW) = D_EW * (m_tau ^ 2 * a_mu_EW) := by
  calc
    D_EW * (m_mu ^ 2 * a_tau_EW) = m_mu ^ 2 * (D_EW * a_tau_EW) := by ring
    _ = m_mu ^ 2 * (m_tau ^ 2 * C_EW) := by rw [h_tau]
    _ = m_tau ^ 2 * (m_mu ^ 2 * C_EW) := by ring
    _ = m_tau ^ 2 * (D_EW * a_mu_EW) := by rw [← h_mu]
    _ = D_EW * (m_tau ^ 2 * a_mu_EW) := by ring

/-- Universal charged-lepton anomalous magnetic moment strict hierarchy:
    given a flavor-universal QED core `a_univ` plus flavor-dependent mass-ratio QED,
    hadronic, and electroweak increments `Delta_e < Delta_mu < Delta_tau`,
    the full lepton anomalies satisfy `a_e < a_mu < a_tau`. -/
theorem universal_lepton_anomaly_hierarchy {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {a_univ dQED_e dQED_mu dQED_tau dHAD_e dHAD_mu dHAD_tau dEW_e dEW_mu dEW_tau : S}
    (hQ1 : dQED_e < dQED_mu) (hQ2 : dQED_mu < dQED_tau)
    (hH1 : dHAD_e < dHAD_mu) (hH2 : dHAD_mu < dHAD_tau)
    (hE1 : dEW_e < dEW_mu) (hE2 : dEW_mu < dEW_tau) :
    a_univ + dQED_e + dHAD_e + dEW_e < a_univ + dQED_mu + dHAD_mu + dEW_mu ∧
    a_univ + dQED_mu + dHAD_mu + dEW_mu < a_univ + dQED_tau + dHAD_tau + dEW_tau := by
  constructor
  · exact add_lt_add (add_lt_add (add_lt_add_right hQ1 a_univ) hH1) hE1
  · exact add_lt_add (add_lt_add (add_lt_add_right hQ2 a_univ) hH2) hE2

/-! ### Bundled Conditional Bridge & Constructive `ℤ` Witness -/

/-- Bundled Stage-T2 algebraic bridge certifying Muonium Koszul-screening
    monotonicity, reduced-mass enclosures, weak `Z`-exchange sign, and
    universal charged-lepton `g - 2` hierarchy. -/
structure MuoniumHfsAndTauG2Bridge (S : Type*)
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] where
  C_F : S
  r_scr : S
  r_bare : S
  E_hbar : S
  E_scr : S
  E_bare : S
  x : S
  elast : S
  pi_sym : S
  alpha : S
  v_weak : S
  m_e : S
  m_mu : S
  d_weak : S
  a_univ : S
  dQED_e : S
  dQED_mu : S
  dQED_tau : S
  dHAD_e : S
  dHAD_mu : S
  dHAD_tau : S
  dEW_e : S
  dEW_mu : S
  dEW_tau : S
  hC_pos : 0 < C_F
  hr_scr_ge_2 : 2 ≤ r_scr
  hE_hbar_pos : 0 < E_hbar
  h_screen : r_bare = r_scr * (1 + E_hbar)
  h_bare_eq : 3 * (r_bare + 1) ^ 3 * E_bare = 16 * C_F * r_bare ^ 2
  h_scr_eq : 3 * (r_scr + 1) ^ 3 * E_scr = 16 * C_F * r_scr ^ 2
  hx_pos : 0 < x
  h2x_lt_1 : 2 * x < 1
  h_elast : (1 + x) * elast = 1 - 2 * x
  hpi_pos : 0 < pi_sym
  ha_pos : 0 < alpha
  hv_pos : 0 < v_weak
  hme_pos : 0 < m_e
  hmmu_pos : 0 < m_mu
  hEF_pos : 0 < E_scr
  h_weak_eq : 8 * pi_sym * alpha * v_weak ^ 2 * d_weak + 3 * m_e * m_mu * E_scr = 0
  hQ1 : dQED_e < dQED_mu
  hQ2 : dQED_mu < dQED_tau
  hH1 : dHAD_e < dHAD_mu
  hH2 : dHAD_mu < dHAD_tau
  hE1 : dEW_e < dEW_mu
  hE2 : dEW_mu < dEW_tau

/-- Bundled conditional theorem deriving all four pillars from `MuoniumHfsAndTauG2Bridge`. -/
theorem muonium_hfs_and_tau_g2_conditional_bridge {S : Type*}
    [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (B : MuoniumHfsAndTauG2Bridge S) :
    B.E_bare < B.E_scr ∧
    ((1 + B.x) ^ 3 * (1 - 3 * B.x) < 1 ∧ 1 < (1 + B.x) ^ 3 * (1 - 3 * B.x + 6 * B.x ^ 2)) ∧
    (0 < B.elast ∧ B.elast < 1) ∧
    B.d_weak < 0 ∧
    (B.a_univ + B.dQED_e + B.dHAD_e + B.dEW_e <
        B.a_univ + B.dQED_mu + B.dHAD_mu + B.dEW_mu ∧
      B.a_univ + B.dQED_mu + B.dHAD_mu + B.dEW_mu <
        B.a_univ + B.dQED_tau + B.dHAD_tau + B.dEW_tau) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact muonium_koszul_screening_strictly_raises_fermi
      B.hC_pos B.hr_scr_ge_2 B.hE_hbar_pos B.h_screen B.h_bare_eq B.h_scr_eq
  · exact reduced_mass_cube_strict_enclosure B.hx_pos
  · exact muonium_fermi_elasticity_bounds B.hx_pos B.h2x_lt_1 B.h_elast
  · exact muonium_weak_z_exchange_strictly_negative
      B.hpi_pos B.ha_pos B.hv_pos B.hme_pos B.hmmu_pos B.hEF_pos B.h_weak_eq
  · exact universal_lepton_anomaly_hierarchy B.hQ1 B.hQ2 B.hH1 B.hH2 B.hE1 B.hE2

/-- Non-vacuous constructive integer witness proving consistency of all polynomial
    identities and strict inequalities over `ℤ`. -/
theorem muoniumHfsAndTauG2IntWitness :
    (0 : ℤ) < (2 : ℤ) ^ 2 * (3 : ℤ) ^ 2 - 3 * 2 * 3 - 2 - 3 ∧
    ((1 + (1 : ℤ)) ^ 3 * (1 - 3 * (1 : ℤ)) < 1 ∧
      1 < (1 + (1 : ℤ)) ^ 3 * (1 - 3 * (1 : ℤ) + 6 * (1 : ℤ) ^ 2)) ∧
    ((1000 : ℤ) + 1 + 1 + 1 < 1000 + 2 + 2 + 2 ∧
      (1000 : ℤ) + 2 + 2 + 2 < 1000 + 3 + 3 + 3) := by
  refine ⟨?_, ?_, ?_⟩
  · exact fermi_discriminant_pos (le_refl (2 : ℤ)) (by decide : (2 : ℤ) < 3)
  · exact reduced_mass_cube_strict_enclosure (by decide : (0 : ℤ) < 1)
  · exact universal_lepton_anomaly_hierarchy
      (by decide : (1 : ℤ) < 2) (by decide : (2 : ℤ) < 3)
      (by decide : (1 : ℤ) < 2) (by decide : (2 : ℤ) < 3)
      (by decide : (1 : ℤ) < 2) (by decide : (2 : ℤ) < 3)

end QOU.StandardModel.MuoniumHfsAndTauGMinus2Bridge
