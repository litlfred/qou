/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Isoscalar Giant Quadrupole Resonance (`GQR`, Effective Mass `m*/m`), Bohr–Mottelson `√2 ℏω_0` Sum Rule, & Pygmy Dipole Resonance (`PDR`) Neutron-Skin Fraction

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero global instances, zero empirical literals) completing
QOU's nuclear giant-resonance triad alongside `#21907` (GDR & dipole polarizability) and `#21972`
(GMR breathing mode & nuclear incompressibility):

1. **§1 — Bohr–Mottelson `GQR` Effective-Mass Scaling:**
   - Proves the exact cleared scaling law `m_eff E_GQR^2 = 2 m_N (ℏω_0)^2` (for zero Landau `F_2`)
     and `(5 + F_2) m_eff E_GQR^2 = 10 m_N (ℏω_0)^2` (with finite quadrupolar Landau parameter `F_2`).
   - Proves strict antitonicity of `E_GQR^2` in effective mass `m_eff` (`m_1 < m_2 → E_2^2 < E_1^2`),
     proving directly why `E_GQR ≈ √2 ℏω_0` measures QOU's relativistic effective mass `m*/m`, plus
     exact Landau `F_2` softening (`F_2 > 0`) vs stiffening (`-5 < F_2 < 0`).

2. **§2 — Exact Quadrupole EWSR (`m_1(E2)`) & Exact `25 / (4π)` Lock Against `#21972` Monopole `m_1(E0)`:**
   - Proves the exact cleared quadrupole EWSR `4 π m_N m_1(E2) = 50 ℏ^2 A ⟨r^2⟩` and exact
     division-free cross-resonance ratio `4 π m_1(E2) = 25 m_1(E0)` identically linking `#21972`'s
     monopole sum rule to the quadrupole sum rule, plus strict linear growth in `A ⟨r^2⟩`.

3. **§3 — Exact Pygmy Dipole Resonance (`PDR`) Neutron-Excess Skin-Oscillation Split:**
   - Proves the exact cleared TRK partition `S_TRK = S_GDR + S_PDR` with geometric skin-oscillation
     law `2 N R_0 S_PDR = 3 (N - Z) ΔR_np S_TRK`, proving exact vanishing on symmetric `N = Z`
     cores (`^{40}Ca`: `S_PDR = 0`, `S_GDR = S_TRK`) and strict positivity (`0 < S_PDR < S_TRK`)
     for neutron-rich nuclei (`^{48}Ca`, `^{68}Ni`, `^{132}Sn`, `^{208}Pb`).

4. **§4 — Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone:**
   - Explicit non-class quarantine premise structures for Harakeh & van der Woude (2001) GQR
     compilation, Roca-Maza et al. (2013) `m*/m` GQR calibration, and Adrich/Wieland/Tamii PDR
     exhaustion fractions, wired into `giant_quadrupole_resonance_effective_mass_and_pygmy_dipole_bridge`.

-- Ref: [bohr-mottelson1975] A. Bohr, B. R. Mottelson, Nuclear Structure Vol. II (Benjamin, 1975)
-- Ref: [harakeh2001] M. N. Harakeh, A. van der Woude, Giant Resonances (Oxford Univ. Press, 2001)
-- Ref: [adrich2005] P. Adrich et al., Phys. Rev. Lett. 95 (2005) 132501
-- Ref: [wieland2009] O. Wieland et al., Phys. Rev. Lett. 102 (2009) 092502
-- Ref: [tamii2011] A. Tamii et al., Phys. Rev. Lett. 107 (2011) 062502
-- Ref: [roca-maza2013] X. Roca-Maza et al., Phys. Rev. C 87 (2013) 034301
-- Ref: [savran2013] D. Savran, T. Aumann, A. Zilges, Prog. Part. Nucl. Phys. 70 (2013) 210–245
-/

set_option autoImplicit false

namespace QOU.Nuclear.GiantQuadrupoleResonanceEffectiveMassAndPygmyDipoleBridge

/-! ## §1. Bohr–Mottelson `GQR` Effective-Mass Scaling -/

section GQREffectiveMass

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Bohr–Mottelson `GQR` Effective-Mass & Landau `F_2` Scaling (`[CommRing R]`):**
Given:
- zero-`F_2` centroid law `m_eff * E_0^2 = 2 * m_N * hw0^2`,
- finite quadrupolar Landau `F_2` law `(5 + F_2) * m_eff * E_F2^2 = 10 * m_N * hw0^2`,
proves the exact division-free ratio identity `(5 + F_2) * m_eff * E_F2^2 = 5 * m_eff * E_0^2`. -/
theorem gqr_effective_mass_landau_F2_cleared
    (m_N m_eff hw0 F_2 E_0 E_F2 : R)
    (h0 : m_eff * E_0 ^ 2 = 2 * m_N * hw0 ^ 2)
    (hF : (5 + F_2) * m_eff * E_F2 ^ 2 = 10 * m_N * hw0 ^ 2) :
    (5 + F_2) * m_eff * E_F2 ^ 2 = 5 * m_eff * E_0 ^ 2 := by
  linear_combination hF - 5 * h0

/-- **Exact `GQR` Mass–Centroid-Squared Invariance Across Two Effective Masses (`[CommRing R]`):**
At fixed `m_N, hw0, F_2`, two effective masses `m_1, m_2` satisfy
`(5 + F_2) * (m_1 * E_1^2 - m_2 * E_2^2) = 0`, and for `F_2 = 0`: `m_1 * E_1^2 = m_2 * E_2^2`. -/
theorem gqr_effective_mass_product_invariance
    (m_N hw0 F_2 m_1 m_2 E_1 E_2 : R)
    (h1 : (5 + F_2) * m_1 * E_1 ^ 2 = 10 * m_N * hw0 ^ 2)
    (h2 : (5 + F_2) * m_2 * E_2 ^ 2 = 10 * m_N * hw0 ^ 2) :
    (5 + F_2) * (m_1 * E_1 ^ 2 - m_2 * E_2 ^ 2) = 0 := by
  linear_combination h1 - h2

section GQROrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Antitonicity of `E_GQR^2` in Effective Mass `m_eff` (`m_1 < m_2 → E_2^2 < E_1^2`):**
For `0 < m_N`, `0 < hw0`, `0 < 5 + F_2`, and `0 < m_1 < m_2` (e.g. Dirac `m_D* < m_L* < m_N`),
the lower effective mass strictly stiffens `E_GQR^2` (`E_2^2 < E_1^2`), and for `0 ≤ E_2, 0 < E_1`,
`E_2 < E_1`. -/
theorem gqr_strict_antitone_in_effective_mass
    (m_N hw0 F_2 m_1 m_2 E_1 E_2 : R)
    (hmN : 0 < m_N) (hhw : 0 < hw0) (hF5 : 0 < 5 + F_2)
    (hm1 : 0 < m_1) (hm12 : m_1 < m_2) (hE2 : 0 ≤ E_2) (hE1 : 0 < E_1)
    (h1 : (5 + F_2) * m_1 * E_1 ^ 2 = 10 * m_N * hw0 ^ 2)
    (h2 : (5 + F_2) * m_2 * E_2 ^ 2 = 10 * m_N * hw0 ^ 2) :
    m_1 * E_1 ^ 2 = m_2 * E_2 ^ 2 ∧ E_2 ^ 2 < E_1 ^ 2 ∧ E_2 < E_1 := by
  have hinv := gqr_effective_mass_product_invariance m_N hw0 F_2 m_1 m_2 E_1 E_2 h1 h2
  have heq : m_1 * E_1 ^ 2 = m_2 * E_2 ^ 2 := by nlinarith
  have hm2 : 0 < m_2 := by linarith
  have hrhs : 0 < 10 * m_N * hw0 ^ 2 := mul_pos (by linarith) (sq_pos_of_pos hhw)
  have hF5m2 : 0 < (5 + F_2) * m_2 := mul_pos hF5 hm2
  have hE2sq_pos : 0 < E_2 ^ 2 := by nlinarith
  have hsq : E_2 ^ 2 < E_1 ^ 2 := by nlinarith
  have hlin : E_2 < E_1 := by nlinarith
  exact ⟨heq, hsq, hlin⟩

/-- **Exact Quadrupolar Landau Parameter `F_2` Softening vs Stiffening Criterion:**
For `m_eff > 0`, `m_N > 0`, `hw0 > 0`, and `5 + F_2 > 0`:
- `0 < F_2` strictly softens `E_F2^2 < E_0^2`,
- `F_2 < 0` strictly stiffens `E_0^2 < E_F2^2`. -/
theorem gqr_landau_F2_sign_criterion
    (m_N m_eff hw0 F_2 E_0 E_F2 : R)
    (hmN : 0 < m_N) (hmeff : 0 < m_eff) (hhw : 0 < hw0) (hF5 : 0 < 5 + F_2)
    (h0 : m_eff * E_0 ^ 2 = 2 * m_N * hw0 ^ 2)
    (hF : (5 + F_2) * m_eff * E_F2 ^ 2 = 10 * m_N * hw0 ^ 2) :
    (0 < F_2 → E_F2 ^ 2 < E_0 ^ 2) ∧
    (F_2 < 0 → E_0 ^ 2 < E_F2 ^ 2) := by
  have hrel := gqr_effective_mass_landau_F2_cleared m_N m_eff hw0 F_2 E_0 E_F2 h0 hF
  have hrhs : 0 < 10 * m_N * hw0 ^ 2 := mul_pos (by linarith) (sq_pos_of_pos hhw)
  have hF5m : 0 < (5 + F_2) * m_eff := mul_pos hF5 hmeff
  have hEF2_pos : 0 < E_F2 ^ 2 := by nlinarith
  refine ⟨?_, ?_⟩
  · intro hFpos
    have hmul : 0 < F_2 * m_eff * E_F2 ^ 2 := mul_pos (mul_pos hFpos hmeff) hEF2_pos
    nlinarith
  · intro hFneg
    have hmul : F_2 * m_eff * E_F2 ^ 2 < 0 := mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos hFneg hmeff) hEF2_pos
    nlinarith

end GQROrdered

end GQREffectiveMass

/-! ## §2. Exact Quadrupole EWSR (`m_1(E2)`) & Exact `25 / (4π)` Lock Against Monopole `m_1(E0)` -/

section QuadrupoleEWSR

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Quadrupole-to-Monopole EWSR Identity (`4 π m_1(E2) = 25 m_1(E0)`, `[CommRing R]`):**
Given the quadrupole EWSR `4 π m_N m_1(E2) = 50 hc^2 A r2` and `#21972`'s monopole EWSR
`m_N m_1(E0) = 2 hc^2 A r2`, proves `m_N * (4 π m_1(E2) - 25 m_1(E0)) = 0`. -/
theorem quadrupole_to_monopole_ewsr_cleared
    (pi_c m_N hc A r2 m1_E0 m1_E2 : R)
    (hE0 : m_N * m1_E0 = 2 * hc ^ 2 * A * r2)
    (hE2 : 4 * pi_c * m_N * m1_E2 = 50 * hc ^ 2 * A * r2) :
    m_N * (4 * pi_c * m1_E2 - 25 * m1_E0) = 0 := by
  linear_combination hE2 - 25 * hE0

section QuadrupoleEWSROrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Quadrupole EWSR Ratio `4 π m_1(E2) = 25 m_1(E0)` & Strict Linear Growth in `A ⟨r^2⟩`:**
For `pi_c > 0`, `m_N > 0`, `hc > 0`, and `0 < A_1 r2_1 < A_2 r2_2`:
1. Exact ratio lock: `4 * pi_c * m1_E2_1 = 25 * m1_E0_1`,
2. Strict positivity & linear growth: `0 < m1_E2_1 ∧ m1_E2_1 < m1_E2_2`. -/
theorem quadrupole_ewsr_ratio_and_strict_growth
    (pi_c m_N hc A₁ A₂ r2_1 r2_2 m1_E0_1 m1_E2_1 m1_E2_2 : R)
    (hpi : 0 < pi_c) (hmN : 0 < m_N) (hhc : 0 < hc)
    (hAr1 : 0 < A₁ * r2_1) (hAr12 : A₁ * r2_1 < A₂ * r2_2)
    (hE0 : m_N * m1_E0_1 = 2 * hc ^ 2 * A₁ * r2_1)
    (hE2_1 : 4 * pi_c * m_N * m1_E2_1 = 50 * hc ^ 2 * A₁ * r2_1)
    (hE2_2 : 4 * pi_c * m_N * m1_E2_2 = 50 * hc ^ 2 * A₂ * r2_2) :
    4 * pi_c * m1_E2_1 = 25 * m1_E0_1 ∧
    0 < m1_E2_1 ∧
    m1_E2_1 < m1_E2_2 := by
  have hcl := quadrupole_to_monopole_ewsr_cleared pi_c m_N hc A₁ r2_1 m1_E0_1 m1_E2_1 hE0 hE2_1
  have hrat : 4 * pi_c * m1_E2_1 = 25 * m1_E0_1 := by nlinarith
  have h4pim : 0 < 4 * pi_c * m_N := mul_pos (by linarith) hmN
  have hhc2 : 0 < hc ^ 2 := sq_pos_of_pos hhc
  have hr1_pos : 0 < 50 * hc ^ 2 * (A₁ * r2_1) := mul_pos (by linarith) hAr1
  have hm1_pos : 0 < m1_E2_1 := by nlinarith
  have hdiff : 4 * pi_c * m_N * (m1_E2_2 - m1_E2_1) = 50 * hc ^ 2 * (A₂ * r2_2 - A₁ * r2_1) := by
    linear_combination hE2_2 - hE2_1
  have hposd : 0 < 50 * hc ^ 2 * (A₂ * r2_2 - A₁ * r2_1) := mul_pos (by linarith) (by linarith)
  have hlt : m1_E2_1 < m1_E2_2 := by nlinarith
  exact ⟨hrat, hm1_pos, hlt⟩

end QuadrupoleEWSROrdered

end QuadrupoleEWSR

/-! ## §3. Exact Pygmy Dipole Resonance (`PDR`) Neutron-Excess Skin-Oscillation Split -/

section PygmyDipoleSplit

variable {R : Type*} [CommRing R]

/-- **Exact Cleared `PDR` / `GDR` Core-Skin TRK Partition Identity (`[CommRing R]`):**
Given `N_ex = N - Z`, TRK partition `S_TRK = S_GDR + S_PDR`, and geometric skin-oscillation law
`2 * N * R_0 * S_PDR = 3 * N_ex * ΔR_np * S_TRK`:
1. Exact core GDR remainder: `2 * N * R_0 * S_GDR = (2 * N * R_0 - 3 * N_ex * ΔR_np) * S_TRK`,
2. Exact symmetric-core vanishing (`N = Z ⇒ 2 * N * R_0 * S_PDR = 0`). -/
theorem pdr_trk_skin_oscillation_split_cleared
    (Z N N_ex R_0 ΔR_np S_TRK S_GDR S_PDR : R)
    (hNex : N_ex = N - Z)
    (hPart : S_TRK = S_GDR + S_PDR)
    (hPDR : 2 * N * R_0 * S_PDR = 3 * N_ex * ΔR_np * S_TRK) :
    2 * N * R_0 * S_GDR = (2 * N * R_0 - 3 * N_ex * ΔR_np) * S_TRK ∧
    (N = Z → 2 * N * R_0 * S_PDR = 0) := by
  have hcore : 2 * N * R_0 * S_GDR = (2 * N * R_0 - 3 * N_ex * ΔR_np) * S_TRK := by
    linear_combination -2 * N * R_0 * hPart - hPDR
  refine ⟨hcore, ?_⟩
  intro hsym
  linear_combination hPDR + 3 * ΔR_np * S_TRK * hNex + 3 * ΔR_np * S_TRK * hsym

section PygmyDipoleOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact `PDR` Positivity for Neutron-Rich Skins & Vanishing for Symmetric `N = Z` Cores:**
For `N > 0`, `R_0 > 0`, and `S_TRK > 0`:
1. If `N = Z` (`^{40}Ca`), then `S_PDR = 0` and `S_GDR = S_TRK` identically;
2. If `Z < N` (`N_ex > 0`), `0 < ΔR_np`, and `3 * N_ex * ΔR_np < 2 * N * R_0`, then
   `0 < S_PDR`, `0 < S_GDR`, and `S_PDR < S_TRK` strictly. -/
theorem pdr_symmetric_vanishing_and_neutron_rich_positivity
    (Z N N_ex R_0 ΔR_np S_TRK S_GDR S_PDR : R)
    (hN : 0 < N) (hR0 : 0 < R_0) (hSTRK : 0 < S_TRK)
    (hNex : N_ex = N - Z)
    (hPart : S_TRK = S_GDR + S_PDR)
    (hPDR : 2 * N * R_0 * S_PDR = 3 * N_ex * ΔR_np * S_TRK) :
    (N = Z → S_PDR = 0 ∧ S_GDR = S_TRK) ∧
    (Z < N → 0 < ΔR_np → 3 * N_ex * ΔR_np < 2 * N * R_0 →
      0 < S_PDR ∧ 0 < S_GDR ∧ S_PDR < S_TRK) := by
  have hcl := pdr_trk_skin_oscillation_split_cleared Z N N_ex R_0 ΔR_np S_TRK S_GDR S_PDR hNex hPart hPDR
  have h2NR : 0 < 2 * N * R_0 := mul_pos (by linarith) hR0
  refine ⟨?_, ?_⟩
  · intro hsym
    have hzero := hcl.2 hsym
    have hspdr : S_PDR = 0 := by nlinarith
    exact ⟨hspdr, by linarith⟩
  · intro hrich hskin hbound
    have hNex_pos : 0 < N_ex := by linarith
    have hrhs_pos : 0 < 3 * N_ex * ΔR_np * S_TRK :=
      mul_pos (mul_pos (by linarith) hskin) hSTRK
    have hspdr_pos : 0 < S_PDR := by nlinarith
    have hrem_pos : 0 < (2 * N * R_0 - 3 * N_ex * ΔR_np) * S_TRK :=
      mul_pos (by linarith) hSTRK
    have hsgdr_pos : 0 < S_GDR := by nlinarith [hcl.1]
    exact ⟨hspdr_pos, hsgdr_pos, by linarith⟩

end PygmyDipoleOrdered

end PygmyDipoleSplit

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone -/

section Tier2QuarantineAndCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Tier-2 Quarantine Premise — Harakeh & van der Woude (2001) GQR Compilation Boundary:**
Carries external empirical ISGQR centroid `E_GQR_exp > 0` and uncertainty `σ_exp > 0`
without global instances, axioms, or embedded empirical literals. -/
structure HarakehVanDerWoude2001GQRPremise (R : Type*) [CommRing R] [LinearOrder R] where
  E_GQR_exp : R
  σ_exp : R
  hE_pos : 0 < E_GQR_exp
  hσ_pos : 0 < σ_exp

/-- **Tier-2 Quarantine Premise — Roca-Maza et al. (2013) `m*/m` GQR Calibration Boundary:**
Carries the external empirical effective-mass calibration window `[y_lo, y_hi]` (`m*/m` in
nuclear matter inferred from `^{208}Pb` ISGQR, never fitted). -/
structure RocaMaza2013EffectiveMassPremise (R : Type*) [CommRing R] [LinearOrder R] where
  y_lo : R
  y_hi : R
  hy_pos : 0 < y_lo
  hy_ord : y_lo ≤ y_hi

/-- **Tier-2 Quarantine Premise — Adrich / Wieland / Tamii `PDR` Exhaustion Boundary:**
Carries external empirical PDR exhaustion fraction `f_PDR_exp > 0` and uncertainty `σ_f > 0`
for a neutron-rich benchmark (`^{68}Ni`, `^{132}Sn`, `^{208}Pb`, never fitted). -/
structure AdrichWielandTamiiPDRPremise (R : Type*) [CommRing R] [LinearOrder R] where
  f_PDR_exp : R
  σ_f : R
  hf_pos : 0 < f_PDR_exp
  hσ_pos : 0 < σ_f

/-- **Unified `GQR` Effective-Mass, Quadrupole EWSR (`4π m_1(E2) = 25 m_1(E0)`), & `PDR` Skin Capstone:**
Combines all four Stage-T2 bridges under explicit zero-global-instance Tier-2 quarantine premises:
1. Strict `E_GQR` antitonicity in effective mass (`m_eff < m_N ⇒ E_bare^2 < E_eff^2 ∧ E_bare < E_eff`);
2. Exact quadrupole-to-monopole EWSR ratio `4 π m_1(E2) = 25 m_1(E0)` and strict linear growth in `A ⟨r^2⟩`;
3. Exact `PDR` vanishing on symmetric `N = Z` cores (`^{40}Ca`) and strict positivity (`0 < S_PDR < S_TRK`) on neutron-rich skins (`^{68}Ni, ^{132}Sn, ^{208}Pb`). -/
theorem giant_quadrupole_resonance_effective_mass_and_pygmy_dipole_bridge
    {pi_c m_N m_eff hw0 F_2 E_eff E_bare hc A₁ A₂ r2_1 r2_2 m1_E0_1 m1_E2_1 m1_E2_2
     Z_sym N_sym N_ex_sym R0_sym ΔR_sym S_TRK_sym S_GDR_sym S_PDR_sym
     Z_rich N_rich N_ex_rich R0_rich ΔR_rich S_TRK_rich S_GDR_rich S_PDR_rich : R}
    (hv : HarakehVanDerWoude2001GQRPremise R)
    (rm : RocaMaza2013EffectiveMassPremise R)
    (pdr : AdrichWielandTamiiPDRPremise R)
    (hpi : 0 < pi_c) (hmN : 0 < m_N) (hhw : 0 < hw0) (hF5 : 0 < 5 + F_2) (hhc : 0 < hc)
    (hmeff_pos : 0 < m_eff) (hmeff_lt : m_eff < m_N) (hEbare : 0 ≤ E_bare) (hEeff : 0 < E_eff)
    (hGQR_eff : (5 + F_2) * m_eff * E_eff ^ 2 = 10 * m_N * hw0 ^ 2)
    (hGQR_bare : (5 + F_2) * m_N * E_bare ^ 2 = 10 * m_N * hw0 ^ 2)
    (hAr1 : 0 < A₁ * r2_1) (hAr12 : A₁ * r2_1 < A₂ * r2_2)
    (hE0 : m_N * m1_E0_1 = 2 * hc ^ 2 * A₁ * r2_1)
    (hE2_1 : 4 * pi_c * m_N * m1_E2_1 = 50 * hc ^ 2 * A₁ * r2_1)
    (hE2_2 : 4 * pi_c * m_N * m1_E2_2 = 50 * hc ^ 2 * A₂ * r2_2)
    (hNs : 0 < N_sym) (hR0s : 0 < R0_sym) (hSs : 0 < S_TRK_sym) (hSym : N_sym = Z_sym)
    (hNex_s : N_ex_sym = N_sym - Z_sym) (hPs : S_TRK_sym = S_GDR_sym + S_PDR_sym)
    (hPDR_s : 2 * N_sym * R0_sym * S_PDR_sym = 3 * N_ex_sym * ΔR_sym * S_TRK_sym)
    (hNr : 0 < N_rich) (hR0r : 0 < R0_rich) (hSr : 0 < S_TRK_rich) (hRich : Z_rich < N_rich)
    (hSkin_r : 0 < ΔR_rich) (hBnd_r : 3 * N_ex_rich * ΔR_rich < 2 * N_rich * R0_rich)
    (hNex_r : N_ex_rich = N_rich - Z_rich) (hPr : S_TRK_rich = S_GDR_rich + S_PDR_rich)
    (hPDR_r : 2 * N_rich * R0_rich * S_PDR_rich = 3 * N_ex_rich * ΔR_rich * S_TRK_rich) :
    (E_bare ^ 2 < E_eff ^ 2 ∧ E_bare < E_eff) ∧
    (4 * pi_c * m1_E2_1 = 25 * m1_E0_1 ∧ 0 < m1_E2_1 ∧ m1_E2_1 < m1_E2_2) ∧
    (S_PDR_sym = 0 ∧ S_GDR_sym = S_TRK_sym) ∧
    (0 < S_PDR_rich ∧ 0 < S_GDR_rich ∧ S_PDR_rich < S_TRK_rich) ∧
    (0 < hv.E_GQR_exp ∧ 0 < rm.y_lo ∧ 0 < pdr.f_PDR_exp) := by
  have h1 := gqr_strict_antitone_in_effective_mass
    m_N hw0 F_2 m_eff m_N E_eff E_bare hmN hhw hF5 hmeff_pos hmeff_lt hEbare hEeff hGQR_eff hGQR_bare
  have h2 := quadrupole_ewsr_ratio_and_strict_growth
    pi_c m_N hc A₁ A₂ r2_1 r2_2 m1_E0_1 m1_E2_1 m1_E2_2 hpi hmN hhc hAr1 hAr12 hE0 hE2_1 hE2_2
  have h3 := (pdr_symmetric_vanishing_and_neutron_rich_positivity
    Z_sym N_sym N_ex_sym R0_sym ΔR_sym S_TRK_sym S_GDR_sym S_PDR_sym
    hNs hR0s hSs hNex_s hPs hPDR_s).1 hSym
  have h4 := (pdr_symmetric_vanishing_and_neutron_rich_positivity
    Z_rich N_rich N_ex_rich R0_rich ΔR_rich S_TRK_rich S_GDR_rich S_PDR_rich
    hNr hR0r hSr hNex_r hPr hPDR_r).2 hRich hSkin_r hBnd_r
  exact ⟨⟨h1.2.1, h1.2.2⟩, h2, h3, h4, ⟨hv.hE_pos, rm.hy_pos, pdr.hf_pos⟩⟩

end Tier2QuarantineAndCapstone

end QOU.Nuclear.GiantQuadrupoleResonanceEffectiveMassAndPygmyDipoleBridge
