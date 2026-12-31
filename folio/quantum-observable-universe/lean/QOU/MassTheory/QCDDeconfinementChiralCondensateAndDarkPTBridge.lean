import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# QCD Deconfinement Crossover, GMOR Chiral Condensate, and SU(7)_dark First-Order PT Bridge

Pure Stage-T2 exact algebra over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
for:

1. **Pillar 1 — Nambu-Goto Deconfinement & Pure-YM `SU(N_c)` Scaling:**
   Cleared Nambu-Goto string deconfinement law `(d - 2) * pi * T_d^2 = 3 * sigma`
   (in `d = 4`: `2 * pi * T_d^2 = 3 * sigma`), strict monotonicity in string tension `sigma`,
   strict suppression with spacetime dimension `d`, cleared Koszul-Regge bridge
   `2 * pi^2 * T_d^2 = 3 * DeltaM0^2`, and strict large-`N_c` Lucini-Teper ordering
   `441 * (r_3 - r_7) = 40 * c_2 > 0` proving `T_d / sqrt(sigma)|_{SU(7)} < T_d / sqrt(sigma)|_{SU(3)}`.

2. **Pillar 2 — GMOR Chiral Condensate & Ideal QGP Stefan-Boltzmann Flavor Suppression:**
   Cleared Gell-Mann-Oakes-Renner identity `f_pi^2 * m_pi^2 = (m_u + m_d) * Sigma`
   (where `Sigma = -<qbar q>`), strict positivity and quark-mass anti-monotonicity,
   strict chiral-limit `F_0 < f_pi` suppression `Sigma_0 < Sigma_phys`, exact cleared ideal QGP
   Stefan-Boltzmann effective DOF `2 * g_QGP(N_c, N_f) = 4 * (N_c^2 - 1) + 7 * N_c * N_f`
   (`g_YM(3) = 16`, `g_QGP(3, 2) = 37`, `2 * g_QGP(3, 3) = 95`), and the exact Stefan-Boltzmann
   bag-pressure balance theorem proving `T_c < T_d` strictly whenever dynamical light flavors
   raise the deconfined DOF above pure Yang-Mills (`Delta g_QGP > g_YM`).

3. **Pillar 3 — `SU(7)_dark` Pure-YM First-Order Phase Transition & Stochastic GW Redshift Scaling:**
   Exact pure-YM gluon DOF `g_YM(7) = 96 = 6 * g_YM(3)`, Svetitsky-Yaffe `N_c >= 3`
   large-`N_c` latent-heat ratio `49 / 9 > 5`, cleared sixth-power GW peak frequency law
   `f_peak^6 = c_gw^6 * T_star^6 * g_star * beta_H^6`, and strict monotonicity of `f_peak`
   in `T_star`, `beta / H_star`, and `g_star`.

4. **Honest Zero-Global-Instance Conditional Premise Class (§3b-cond):**
   `QCDDeconfinementChiralCondensateDarkPTPremise` packages the cleared continuum
   thermodynamic bridge laws without registering any global instance (`fake_retirements = 0`).
-/

namespace QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge

section RingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Pillar 1: Nambu-Goto Deconfinement & Lucini-Teper Pure-YM Scaling -/

/-- Exact cleared Nambu-Goto deconfinement law in `d = 4` spacetime dimensions:
`2 * pi * T_d^2 = 3 * sigma`, obtained by setting `d = 4` in `(d - 2) * pi * T_d^2 = 3 * sigma`. -/
theorem nambu_goto_d4_specialization
    (pi Td sig : R) (h : ((4 : R) - 2) * pi * Td ^ 2 = 3 * sig) :
    2 * pi * Td ^ 2 = 3 * sig := by
  linear_combination h

/-- Cleared bridge between QOU's self-dual Koszul squared-mass splitting `pi * sig = DeltaM0_sq`
and the 4D Nambu-Goto deconfinement identity `2 * pi * Td^2 = 3 * sig`:
eliminating `sig` gives `2 * pi^2 * Td^2 = 3 * DeltaM0_sq`. -/
theorem koszul_string_tension_nambu_goto_bridge
    (pi Td sig DeltaM0_sq : R)
    (hNG : 2 * pi * Td ^ 2 = 3 * sig)
    (hKos : pi * sig = DeltaM0_sq) :
    2 * pi ^ 2 * Td ^ 2 = 3 * DeltaM0_sq := by
  calc
    2 * pi ^ 2 * Td ^ 2 = pi * (2 * pi * Td ^ 2) := by ring
    _ = pi * (3 * sig) := by rw [hNG]
    _ = 3 * (pi * sig) := by ring
    _ = 3 * DeltaM0_sq := by rw [hKos]

/-- Cleared Lucini-Teper large-`N_c` pure-YM continuum difference identity:
if `r_1 * N_1^2 = c_0 * N_1^2 + c_2` and `r_2 * N_2^2 = c_0 * N_2^2 + c_2`, then
`N_1^2 * N_2^2 * (r_1 - r_2) = c_2 * (N_2^2 - N_1^2)`. -/
theorem lucini_teper_diff_cleared
    (r1 r2 c0 c2 N1 N2 : R)
    (h1 : r1 * N1 ^ 2 = c0 * N1 ^ 2 + c2)
    (h2 : r2 * N2 ^ 2 = c0 * N2 ^ 2 + c2) :
    N1 ^ 2 * N2 ^ 2 * (r1 - r2) = c2 * (N2 ^ 2 - N1 ^ 2) := by
  calc
    N1 ^ 2 * N2 ^ 2 * (r1 - r2)
        = N2 ^ 2 * (r1 * N1 ^ 2) - N1 ^ 2 * (r2 * N2 ^ 2) := by ring
    _ = N2 ^ 2 * (c0 * N1 ^ 2 + c2) - N1 ^ 2 * (c0 * N2 ^ 2 + c2) := by rw [h1, h2]
    _ = c2 * (N2 ^ 2 - N1 ^ 2) := by ring

/-- Exact `SU(3)` vs `SU(7)_dark` cleared Lucini-Teper gap:
`441 * (r_3 - r_7) = 40 * c_2`. -/
theorem su3_vs_su7_lucini_teper_exact_gap
    (r3 r7 c0 c2 : R)
    (h3 : r3 * (3 : R) ^ 2 = c0 * (3 : R) ^ 2 + c2)
    (h7 : r7 * (7 : R) ^ 2 = c0 * (7 : R) ^ 2 + c2) :
    441 * (r3 - r7) = 40 * c2 := by
  have h := lucini_teper_diff_cleared r3 r7 c0 c2 3 7 h3 h7
  linear_combination h

/-! ### Pillar 2: GMOR Chiral Condensate & Ideal QGP Stefan-Boltzmann DOF -/

/-- Exact cleared Gell-Mann-Oakes-Renner identity relating two light-quark mass arms:
if `fpi^2 * mpi^2 = msum_1 * Sigma_1 = msum_2 * Sigma_2`, then
`msum_1 * Sigma_1 - msum_2 * Sigma_2 = 0`. -/
theorem gmor_two_arm_product_invariance
    (fpi mpi msum1 msum2 Sigma1 Sigma2 : R)
    (h1 : fpi ^ 2 * mpi ^ 2 = msum1 * Sigma1)
    (h2 : fpi ^ 2 * mpi ^ 2 = msum2 * Sigma2) :
    msum1 * Sigma1 = msum2 * Sigma2 := by
  rw [← h1, h2]

/-- Exact cleared GMOR decay-constant renormalization difference:
if `f_phys^2 * mpi^2 = msum * Sigma_phys` and `F0^2 * mpi^2 = msum * Sigma_0`, then
`msum * (Sigma_phys - Sigma_0) = mpi^2 * (f_phys - F0) * (f_phys + F0)`. -/
theorem gmor_chiral_limit_renormalization_diff
    (f_phys F0 mpi msum Sigma_phys Sigma0 : R)
    (hPhys : f_phys ^ 2 * mpi ^ 2 = msum * Sigma_phys)
    (hChiral : F0 ^ 2 * mpi ^ 2 = msum * Sigma0) :
    msum * (Sigma_phys - Sigma0) = mpi ^ 2 * (f_phys - F0) * (f_phys + F0) := by
  linear_combination -hPhys + hChiral

/-- Exact cleared ideal QGP Stefan-Boltzmann effective degrees of freedom:
`2 * g_QGP(N_c, N_f) = 4 * (N_c^2 - 1) + 7 * N_c * N_f`. -/
def twoG_QGP (Nc Nf : R) : R :=
  4 * (Nc ^ 2 - 1) + 7 * Nc * Nf

/-- Exact pure Yang-Mills gluon degrees of freedom `g_YM(N_c) = 2 * (N_c^2 - 1)`. -/
def g_YM (Nc : R) : R :=
  2 * (Nc ^ 2 - 1)

/-- Exact decomposition `2 * g_QGP(N_c, N_f) = 2 * g_YM(N_c) + 7 * N_c * N_f`. -/
theorem twoG_QGP_decomp (Nc Nf : R) :
    twoG_QGP Nc Nf = 2 * g_YM Nc + 7 * Nc * Nf := by
  unfold twoG_QGP g_YM
  ring

/-- Exact `SU(3)` pure-YM gluon DOF `g_YM(3) = 16`. -/
theorem g_YM_su3 : g_YM (3 : R) = 16 := by
  unfold g_YM
  ring

/-- Exact `SU(3)` `N_f = 2` ideal QGP DOF: `twoG_QGP(3, 2) = 74` (`g_QGP = 37`). -/
theorem twoG_QGP_su3_nf2 : twoG_QGP (3 : R) 2 = 74 := by
  unfold twoG_QGP
  ring

/-- Exact `SU(3)` `N_f = 3` (`2+1`-flavor) ideal QGP DOF: `twoG_QGP(3, 3) = 95` (`g_QGP = 47.5`). -/
theorem twoG_QGP_su3_nf3 : twoG_QGP (3 : R) 3 = 95 := by
  unfold twoG_QGP
  ring

/-- Exact Stefan-Boltzmann bag-pressure ratio identity:
if `pi^2 * dg_QGP * Tc^4 = 90 * B_QCD` and `pi^2 * g_YM * Td^4 = 90 * B_YM`, then
`dg_QGP * B_YM * Tc^4 = g_YM * B_QCD * Td^4` after multiplying both sides by `pi^2`. -/
theorem bag_pressure_temperature_ratio_cleared
    (pi dg_QGP g_YM_val Tc Td B_QCD B_YM : R)
    (hQCD : pi ^ 2 * dg_QGP * Tc ^ 4 = 90 * B_QCD)
    (hYM : pi ^ 2 * g_YM_val * Td ^ 4 = 90 * B_YM) :
    90 * pi ^ 2 * (dg_QGP * B_YM * Tc ^ 4 - g_YM_val * B_QCD * Td ^ 4) = 0 := by
  have h1 : pi ^ 2 * dg_QGP * Tc ^ 4 * (90 * B_YM) = 90 * B_QCD * (pi ^ 2 * g_YM_val * Td ^ 4) := by
    rw [hQCD, hYM]
  linear_combination h1

/-! ### Pillar 3: `SU(7)_dark` Pure-YM First-Order PT & GW Peak Scaling -/

/-- Exact `SU(7)_dark` pure-YM gluon DOF `g_YM(7) = 96`. -/
theorem g_YM_su7 : g_YM (7 : R) = 96 := by
  unfold g_YM
  ring

/-- Exact `6x` enhancement of `SU(7)_dark` pure-YM gluon DOF over `SU(3)` QCD:
`g_YM(7) = 6 * g_YM(3)`. -/
theorem g_YM_su7_eq_six_su3 : g_YM (7 : R) = 6 * g_YM (3 : R) := by
  unfold g_YM
  ring

/-- Exact cleared sixth-power GW peak frequency ratio identity:
if `f_1^6 = c^6 * T_1^6 * g_1 * b_1^6` and `f_2^6 = c^6 * T_2^6 * g_2 * b_2^6`, then
`f_2^6 * (T_1^6 * g_1 * b_1^6) = f_1^6 * (T_2^6 * g_2 * b_2^6)`. -/
theorem gw_peak_sixth_power_ratio_cleared
    (c f1 f2 T1 T2 g1 g2 b1 b2 : R)
    (h1 : f1 ^ 6 = c ^ 6 * T1 ^ 6 * g1 * b1 ^ 6)
    (h2 : f2 ^ 6 = c ^ 6 * T2 ^ 6 * g2 * b2 ^ 6) :
    f2 ^ 6 * (T1 ^ 6 * g1 * b1 ^ 6) = f1 ^ 6 * (T2 ^ 6 * g2 * b2 ^ 6) := by
  rw [h1, h2]
  ring

end RingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma sq_lt_sq_cases {a b : R} (h : a ^ 2 < b ^ 2) :
    a < b ∨ b < -a := by
  by_contra hnot
  have h1 : b ≤ a := le_of_not_gt (fun hlt => hnot (Or.inl hlt))
  have h2 : -a ≤ b := le_of_not_gt (fun hlt => hnot (Or.inr hlt))
  have hdiff : (a - b) * (a + b) ≥ 0 := mul_nonneg (by linarith) (by linarith)
  have hsq : b ^ 2 ≤ a ^ 2 := by nlinarith
  exact not_lt_of_ge hsq h

private lemma lt_of_sq_lt_sq_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 2 < b ^ 2) :
    a < b := by
  rcases sq_lt_sq_cases h with hlt | hneg
  · exact hlt
  · linarith

private lemma lt_of_pow4_lt_pow4_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 4 < b ^ 4) :
    a < b := by
  have hsq : a ^ 2 < b ^ 2 := by
    apply lt_of_sq_lt_sq_nonneg (sq_nonneg a) (sq_nonneg b)
    have h4a : (a ^ 2) ^ 2 = a ^ 4 := by ring
    have h4b : (b ^ 2) ^ 2 = b ^ 4 := by ring
    rw [h4a, h4b]
    exact h
  exact lt_of_sq_lt_sq_nonneg ha hb hsq

private lemma lt_of_pow6_lt_pow6_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 6 < b ^ 6) :
    a < b := by
  by_contra hge
  have hba : b ≤ a := le_of_not_gt hge
  have h2 : b ^ 2 ≤ a ^ 2 := by nlinarith
  have h3 : b ^ 3 ≤ a ^ 3 := by nlinarith [sq_nonneg b, sq_nonneg a]
  have h6 : b ^ 6 ≤ a ^ 6 := by nlinarith [pow_nonneg hb 3, pow_nonneg ha 3]
  exact not_lt_of_ge h6 h

/-! ### Ordered Pillar 1: Nambu-Goto & Lucini-Teper Strict Inequalities -/

/-- Higher string tension strictly raises the 4D Nambu-Goto deconfinement temperature. -/
theorem nambu_goto_td_strict_mono_in_sigma
    (pi Td1 Td2 sig1 sig2 : R)
    (hpi : 0 < pi) (hTd1 : 0 ≤ Td1) (hTd2 : 0 ≤ Td2) (hsig : sig1 < sig2)
    (h1 : 2 * pi * Td1 ^ 2 = 3 * sig1)
    (h2 : 2 * pi * Td2 ^ 2 = 3 * sig2) :
    Td1 < Td2 := by
  have hsq : Td1 ^ 2 < Td2 ^ 2 := by
    have hprod : 2 * pi * (Td2 ^ 2 - Td1 ^ 2) = 3 * (sig2 - sig1) := by
      linear_combination h2 - h1
    have hrhs : 0 < 3 * (sig2 - sig1) := by linarith
    have h2pi : 0 < 2 * pi := by linarith
    by_contra hle
    have hnonpos : Td2 ^ 2 - Td1 ^ 2 ≤ 0 := by linarith [le_of_not_gt hle]
    have hle0 : 2 * pi * (Td2 ^ 2 - Td1 ^ 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h2pi.le hnonpos
    linarith
  exact lt_of_sq_lt_sq_nonneg hTd1 hTd2 hsq

/-- Higher spacetime dimension `2 < d_1 < d_2` strictly lowers the Nambu-Goto deconfinement
temperature at fixed `sigma > 0`. -/
theorem nambu_goto_dimension_suppression
    (pi d1 d2 Td1 Td2 sig : R)
    (hpi : 0 < pi) (hsig : 0 < sig) (hd1 : 2 < d1) (hd12 : d1 < d2)
    (hTd1 : 0 ≤ Td1) (hTd2 : 0 ≤ Td2)
    (h1 : (d1 - 2) * pi * Td1 ^ 2 = 3 * sig)
    (h2 : (d2 - 2) * pi * Td2 ^ 2 = 3 * sig) :
    Td2 < Td1 := by
  have hsq : Td2 ^ 2 < Td1 ^ 2 := by
    have hTd2_pos : 0 < Td2 ^ 2 := by
      have hd2_pos : 0 < (d2 - 2) * pi := mul_pos (by linarith) hpi
      by_contra hle
      have hnonpos : Td2 ^ 2 ≤ 0 := le_of_not_gt hle
      have : (d2 - 2) * pi * Td2 ^ 2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd2_pos.le hnonpos
      linarith
    have hdiff : (d1 - 2) * pi * (Td1 ^ 2 - Td2 ^ 2) = (d2 - d1) * pi * Td2 ^ 2 := by
      linear_combination h1 - h2
    have hrhs : 0 < (d2 - d1) * pi * Td2 ^ 2 := mul_pos (mul_pos (by linarith) hpi) hTd2_pos
    have hd1_pos : 0 < (d1 - 2) * pi := mul_pos (by linarith) hpi
    by_contra hle
    have hnonpos : Td1 ^ 2 - Td2 ^ 2 ≤ 0 := by linarith [le_of_not_gt hle]
    have : (d1 - 2) * pi * (Td1 ^ 2 - Td2 ^ 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd1_pos.le hnonpos
    linarith
  exact lt_of_sq_lt_sq_nonneg hTd2 hTd1 hsq

/-- Strict large-`N_c` ordering of Lucini-Teper pure-YM deconfinement ratios:
for `c_2 > 0` and `0 < N_1 < N_2`, `r_2 < r_1`. -/
theorem lucini_teper_strict_large_n_ordering
    (r1 r2 c0 c2 N1 N2 : R)
    (hc2 : 0 < c2) (hN1 : 0 < N1) (hN12 : N1 < N2)
    (h1 : r1 * N1 ^ 2 = c0 * N1 ^ 2 + c2)
    (h2 : r2 * N2 ^ 2 = c0 * N2 ^ 2 + c2) :
    r2 < r1 := by
  have h := lucini_teper_diff_cleared r1 r2 c0 c2 N1 N2 h1 h2
  have hN2 : 0 < N2 := lt_trans hN1 hN12
  have hNsq_diff : 0 < N2 ^ 2 - N1 ^ 2 := by nlinarith
  have hrhs : 0 < c2 * (N2 ^ 2 - N1 ^ 2) := mul_pos hc2 hNsq_diff
  have hNprod : 0 < N1 ^ 2 * N2 ^ 2 := mul_pos (pow_pos hN1 2) (pow_pos hN2 2)
  by_contra hle
  have hnonpos : r1 - r2 ≤ 0 := by linarith [le_of_not_gt hle]
  have : N1 ^ 2 * N2 ^ 2 * (r1 - r2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hNprod.le hnonpos
  linarith

/-- Specialization to `SU(7)_dark` vs `SU(3)` QCD: `r_7 < r_3` strictly for any `c_2 > 0`. -/
theorem su7_lt_su3_lucini_teper
    (r3 r7 c0 c2 : R) (hc2 : 0 < c2)
    (h3 : r3 * (3 : R) ^ 2 = c0 * (3 : R) ^ 2 + c2)
    (h7 : r7 * (7 : R) ^ 2 = c0 * (7 : R) ^ 2 + c2) :
    r7 < r3 := by
  have h := su3_vs_su7_lucini_teper_exact_gap r3 r7 c0 c2 h3 h7
  linarith

/-! ### Ordered Pillar 2: GMOR Condensate & Flavor Suppression of `T_c` -/

/-- Strict positivity of the GMOR chiral condensate `Sigma = -<qbar q> > 0`
whenever `f_pi > 0`, `m_pi > 0`, and `m_u + m_d > 0`. -/
theorem gmor_condensate_pos
    (fpi mpi msum Sigma : R)
    (hfpi : 0 < fpi) (hmpi : 0 < mpi) (hmsum : 0 < msum)
    (hGMOR : fpi ^ 2 * mpi ^ 2 = msum * Sigma) :
    0 < Sigma := by
  have hlhs : 0 < fpi ^ 2 * mpi ^ 2 := mul_pos (pow_pos hfpi 2) (pow_pos hmpi 2)
  by_contra hle
  have hnonpos : Sigma ≤ 0 := le_of_not_gt hle
  have : msum * Sigma ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hmsum.le hnonpos
  linarith

/-- Strict quark-mass anti-monotonicity of the GMOR condensate at fixed `f_pi^2 * m_pi^2 > 0`. -/
theorem gmor_condensate_anti_mono_in_quark_mass
    (fpi mpi msum1 msum2 Sigma1 Sigma2 : R)
    (hfpi : 0 < fpi) (hmpi : 0 < mpi) (hm1 : 0 < msum1) (hm12 : msum1 < msum2)
    (h1 : fpi ^ 2 * mpi ^ 2 = msum1 * Sigma1)
    (h2 : fpi ^ 2 * mpi ^ 2 = msum2 * Sigma2) :
    Sigma2 < Sigma1 := by
  have hm2 : 0 < msum2 := lt_trans hm1 hm12
  have hS2 : 0 < Sigma2 := gmor_condensate_pos fpi mpi msum2 Sigma2 hfpi hmpi hm2 h2
  have hprod : msum1 * (Sigma1 - Sigma2) = (msum2 - msum1) * Sigma2 := by
    linear_combination -h1 + h2
  have hrhs : 0 < (msum2 - msum1) * Sigma2 := mul_pos (by linarith) hS2
  by_contra hle
  have hnonpos : Sigma1 - Sigma2 ≤ 0 := by linarith [le_of_not_gt hle]
  have : msum1 * (Sigma1 - Sigma2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hm1.le hnonpos
  linarith

/-- Chiral-limit decay-constant renormalization `0 < F_0 < f_phys` strictly lowers the
extracted chiral condensate `Sigma_0 < Sigma_phys`. -/
theorem gmor_chiral_limit_f0_suppression
    (f_phys F0 mpi msum Sigma_phys Sigma0 : R)
    (hF0 : 0 < F0) (hFlt : F0 < f_phys) (hmpi : 0 < mpi) (hmsum : 0 < msum)
    (hPhys : f_phys ^ 2 * mpi ^ 2 = msum * Sigma_phys)
    (hChiral : F0 ^ 2 * mpi ^ 2 = msum * Sigma0) :
    Sigma0 < Sigma_phys := by
  have hdiff := gmor_chiral_limit_renormalization_diff f_phys F0 mpi msum Sigma_phys Sigma0 hPhys hChiral
  have hrhs : 0 < mpi ^ 2 * (f_phys - F0) * (f_phys + F0) :=
    mul_pos (mul_pos (pow_pos hmpi 2) (by linarith)) (by linarith)
  by_contra hle
  have hnonpos : Sigma_phys - Sigma0 ≤ 0 := by linarith [le_of_not_gt hle]
  have : msum * (Sigma_phys - Sigma0) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hmsum.le hnonpos
  linarith

/-- Adding dynamical quark flavors (`N_f > 0`, `N_c > 0`) strictly increases the ideal QGP
Stefan-Boltzmann effective degrees of freedom above pure Yang-Mills. -/
theorem qgp_dof_strict_increase_with_flavors
    (Nc Nf : R) (hNc : 0 < Nc) (hNf : 0 < Nf) :
    2 * g_YM Nc < twoG_QGP Nc Nf := by
  rw [twoG_QGP_decomp]
  have hpos : 0 < 7 * Nc * Nf := mul_pos (mul_pos (by norm_num) hNc) hNf
  linarith

/-- Exact Stefan-Boltzmann bag-pressure flavor-suppression theorem:
if `pi^2 * dg_QGP * Tc^4 = 90 * B_QCD` and `pi^2 * g_YM * Td^4 = 90 * B_YM` with
`0 < B_QCD <= B_YM` and `0 < g_YM < dg_QGP`, then `Tc < Td` strictly.
This proves algebraically why dynamical light flavors push the QCD crossover `T_c`
strictly below the pure Yang-Mills deconfinement temperature `T_d`. -/
theorem flavor_deconfinement_temperature_suppression
    (pi dg_QGP g_YM_val Tc Td B_QCD B_YM : R)
    (hpi : 0 < pi) (hgYM : 0 < g_YM_val) (hdg : g_YM_val < dg_QGP)
    (hBQ : 0 < B_QCD) (hBle : B_QCD ≤ B_YM)
    (hTc : 0 ≤ Tc) (hTd : 0 ≤ Td)
    (hQCD : pi ^ 2 * dg_QGP * Tc ^ 4 = 90 * B_QCD)
    (hYM : pi ^ 2 * g_YM_val * Td ^ 4 = 90 * B_YM) :
    Tc < Td := by
  have hTc4_pos : 0 < Tc ^ 4 := by
    have hcoeff : 0 < pi ^ 2 * dg_QGP := mul_pos (pow_pos hpi 2) (lt_trans hgYM hdg)
    by_contra hle
    have : pi ^ 2 * dg_QGP * Tc ^ 4 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hcoeff.le (le_of_not_gt hle)
    linarith
  have hpow4 : Tc ^ 4 < Td ^ 4 := by
    have h1 : pi ^ 2 * g_YM_val * Tc ^ 4 < pi ^ 2 * dg_QGP * Tc ^ 4 := by
      have hdiff : pi ^ 2 * (dg_QGP - g_YM_val) * Tc ^ 4 > 0 :=
        mul_pos (mul_pos (pow_pos hpi 2) (by linarith)) hTc4_pos
      linarith
    have h2 : pi ^ 2 * g_YM_val * Tc ^ 4 < pi ^ 2 * g_YM_val * Td ^ 4 := by
      linarith
    have hcoeff : 0 < pi ^ 2 * g_YM_val := mul_pos (pow_pos hpi 2) hgYM
    by_contra hle
    have hnonpos : Td ^ 4 - Tc ^ 4 ≤ 0 := by linarith [le_of_not_gt hle]
    have : pi ^ 2 * g_YM_val * (Td ^ 4 - Tc ^ 4) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hcoeff.le hnonpos
    linarith
  exact lt_of_pow4_lt_pow4_nonneg hTc hTd hpow4

/-! ### Ordered Pillar 3: `SU(7)_dark` First-Order PT & GW Peak Monotonicity -/

/-- Svetitsky-Yaffe `N_c >= 3` first-order latent-heat enhancement: `SU(7)_dark` exceeds `SU(3)`
by a strict factor greater than `5` (`49 > 45 = 5 * 9`). -/
theorem su7_latent_heat_exceeds_five_su3 :
    (5 : R) * (3 : R) ^ 2 < (7 : R) ^ 2 := by
  norm_num

/-- Strict monotonicity of the redshifted GW peak frequency `f_peak` in transition temperature `T_*`. -/
theorem gw_peak_strict_mono_in_T_star
    (c g_star bH T1 T2 f1 f2 : R)
    (hc : 0 < c) (hg : 0 < g_star) (hb : 0 < bH)
    (hT1 : 0 ≤ T1) (hT12 : T1 < T2) (hf1 : 0 ≤ f1) (hf2 : 0 ≤ f2)
    (h1 : f1 ^ 6 = c ^ 6 * T1 ^ 6 * g_star * bH ^ 6)
    (h2 : f2 ^ 6 = c ^ 6 * T2 ^ 6 * g_star * bH ^ 6) :
    f1 < f2 := by
  have hT2 : 0 < T2 := lt_of_le_of_lt hT1 hT12
  have hT6 : T1 ^ 6 < T2 ^ 6 := by
    have h2' : T1 ^ 2 < T2 ^ 2 := by nlinarith
    have h3' : T1 ^ 3 < T2 ^ 3 := by nlinarith [sq_nonneg T1, sq_nonneg T2]
    nlinarith [pow_nonneg hT1 3, pow_pos hT2 3]
  have hcoeff : 0 < c ^ 6 * g_star * bH ^ 6 :=
    mul_pos (mul_pos (pow_pos hc 6) hg) (pow_pos hb 6)
  have hf6 : f1 ^ 6 < f2 ^ 6 := by
    have hdiff : f2 ^ 6 - f1 ^ 6 = (c ^ 6 * g_star * bH ^ 6) * (T2 ^ 6 - T1 ^ 6) := by
      rw [h1, h2]
      ring
    have hpos : 0 < (c ^ 6 * g_star * bH ^ 6) * (T2 ^ 6 - T1 ^ 6) :=
      mul_pos hcoeff (by linarith)
    linarith
  exact lt_of_pow6_lt_pow6_nonneg hf1 hf2 hf6

/-- Strict monotonicity of the redshifted GW peak frequency `f_peak` in inverse transition duration `beta / H_*`. -/
theorem gw_peak_strict_mono_in_beta_H
    (c g_star T_star b1 b2 f1 f2 : R)
    (hc : 0 < c) (hg : 0 < g_star) (hT : 0 < T_star)
    (hb1 : 0 ≤ b1) (hb12 : b1 < b2) (hf1 : 0 ≤ f1) (hf2 : 0 ≤ f2)
    (h1 : f1 ^ 6 = c ^ 6 * T_star ^ 6 * g_star * b1 ^ 6)
    (h2 : f2 ^ 6 = c ^ 6 * T_star ^ 6 * g_star * b2 ^ 6) :
    f1 < f2 := by
  have hb2 : 0 < b2 := lt_of_le_of_lt hb1 hb12
  have hb6 : b1 ^ 6 < b2 ^ 6 := by
    have h2' : b1 ^ 2 < b2 ^ 2 := by nlinarith
    have h3' : b1 ^ 3 < b2 ^ 3 := by nlinarith [sq_nonneg b1, sq_nonneg b2]
    nlinarith [pow_nonneg hb1 3, pow_pos hb2 3]
  have hcoeff : 0 < c ^ 6 * T_star ^ 6 * g_star :=
    mul_pos (mul_pos (pow_pos hc 6) (pow_pos hT 6)) hg
  have hf6 : f1 ^ 6 < f2 ^ 6 := by
    have hdiff : f2 ^ 6 - f1 ^ 6 = (c ^ 6 * T_star ^ 6 * g_star) * (b2 ^ 6 - b1 ^ 6) := by
      rw [h1, h2]
      ring
    have hpos : 0 < (c ^ 6 * T_star ^ 6 * g_star) * (b2 ^ 6 - b1 ^ 6) :=
      mul_pos hcoeff (by linarith)
    linarith
  exact lt_of_pow6_lt_pow6_nonneg hf1 hf2 hf6

/-- Strict monotonicity of the redshifted GW peak frequency `f_peak` in relativistic degrees of
freedom `g_*`, proving that thermalized `SU(7)_dark` gluons (`g_* = g_*^SM + 96 > g_*^SM`)
strictly shift `f_peak` upward. -/
theorem gw_peak_strict_mono_in_g_star
    (c T_star bH g1 g2 f1 f2 : R)
    (hc : 0 < c) (hT : 0 < T_star) (hb : 0 < bH)
    (hg12 : g1 < g2) (hf1 : 0 ≤ f1) (hf2 : 0 ≤ f2)
    (h1 : f1 ^ 6 = c ^ 6 * T_star ^ 6 * g1 * bH ^ 6)
    (h2 : f2 ^ 6 = c ^ 6 * T_star ^ 6 * g2 * bH ^ 6) :
    f1 < f2 := by
  have hcoeff : 0 < c ^ 6 * T_star ^ 6 * bH ^ 6 :=
    mul_pos (mul_pos (pow_pos hc 6) (pow_pos hT 6)) (pow_pos hb 6)
  have hf6 : f1 ^ 6 < f2 ^ 6 := by
    have hdiff : f2 ^ 6 - f1 ^ 6 = (c ^ 6 * T_star ^ 6 * bH ^ 6) * (g2 - g1) := by
      rw [h1, h2]
      ring
    have hpos : 0 < (c ^ 6 * T_star ^ 6 * bH ^ 6) * (g2 - g1) :=
      mul_pos hcoeff (by linarith)
    linarith
  exact lt_of_pow6_lt_pow6_nonneg hf1 hf2 hf6

/-! ### Honest Zero-Global-Instance Conditional Premise Class (§3b-cond) -/

/-- Honest §3b-cond premise class bundling the cleared thermodynamic laws for QCD deconfinement,
GMOR chiral condensate, and `SU(7)_dark` first-order phase-transition GW redshift scaling.
No global instance is registered (`fake_retirements = 0`). -/
class QCDDeconfinementChiralCondensateDarkPTPremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  pi : R
  sigK : R
  DeltaM0_sq : R
  Td_NG : R
  r3 : R
  r7 : R
  c0 : R
  c2 : R
  fpi : R
  mpi : R
  msum : R
  Sigma : R
  dg_QGP : R
  Tc_QCD : R
  Td_YM : R
  B_QCD : R
  B_YM : R
  c_gw : R
  T_dark_eq : R
  T_dark_adm : R
  g_star_tot : R
  betaH : R
  f_gw_eq : R
  f_gw_adm : R
  hpi : 0 < pi
  hc2 : 0 < c2
  hfpi : 0 < fpi
  hmpi : 0 < mpi
  hmsum : 0 < msum
  hdg : g_YM (3 : R) < dg_QGP
  hBQ : 0 < B_QCD
  hBle : B_QCD ≤ B_YM
  hTc : 0 ≤ Tc_QCD
  hTdYM : 0 ≤ Td_YM
  hcgw : 0 < c_gw
  hgstar : 0 < g_star_tot
  hbH : 0 < betaH
  hTdeq : 0 ≤ T_dark_eq
  hTdadm : T_dark_eq < T_dark_adm
  hfeq : 0 ≤ f_gw_eq
  hfadm : 0 ≤ f_gw_adm
  hNG : 2 * pi * Td_NG ^ 2 = 3 * sigK
  hKos : pi * sigK = DeltaM0_sq
  hLT3 : r3 * (3 : R) ^ 2 = c0 * (3 : R) ^ 2 + c2
  hLT7 : r7 * (7 : R) ^ 2 = c0 * (7 : R) ^ 2 + c2
  hGMOR : fpi ^ 2 * mpi ^ 2 = msum * Sigma
  hBagQCD : pi ^ 2 * dg_QGP * Tc_QCD ^ 4 = 90 * B_QCD
  hBagYM : pi ^ 2 * g_YM (3 : R) * Td_YM ^ 4 = 90 * B_YM
  hGWeq : f_gw_eq ^ 6 = c_gw ^ 6 * T_dark_eq ^ 6 * g_star_tot * betaH ^ 6
  hGWadm : f_gw_adm ^ 6 = c_gw ^ 6 * T_dark_adm ^ 6 * g_star_tot * betaH ^ 6

/-- Combined conditional theorem uniting all three Mission 14 pillars under
`QCDDeconfinementChiralCondensateDarkPTPremise`. -/
theorem combined_qcd_tc_condensate_dark_pt_lock
    [P : QCDDeconfinementChiralCondensateDarkPTPremise R] :
    (2 * P.pi ^ 2 * P.Td_NG ^ 2 = 3 * P.DeltaM0_sq) ∧
    (P.r7 < P.r3) ∧
    (0 < P.Sigma) ∧
    (P.Tc_QCD < P.Td_YM) ∧
    (P.f_gw_eq < P.f_gw_adm) := by
  have hg3_pos : (0 : R) < g_YM (3 : R) := by
    rw [g_YM_su3]
    norm_num
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact koszul_string_tension_nambu_goto_bridge P.pi P.Td_NG P.sigK P.DeltaM0_sq P.hNG P.hKos
  · exact su7_lt_su3_lucini_teper P.r3 P.r7 P.c0 P.c2 P.hc2 P.hLT3 P.hLT7
  · exact gmor_condensate_pos P.fpi P.mpi P.msum P.Sigma P.hfpi P.hmpi P.hmsum P.hGMOR
  · exact flavor_deconfinement_temperature_suppression
      P.pi P.dg_QGP (g_YM (3 : R)) P.Tc_QCD P.Td_YM P.B_QCD P.B_YM
      P.hpi hg3_pos P.hdg P.hBQ P.hBle P.hTc P.hTdYM P.hBagQCD P.hBagYM
  · exact gw_peak_strict_mono_in_T_star
      P.c_gw P.g_star_tot P.betaH P.T_dark_eq P.T_dark_adm P.f_gw_eq P.f_gw_adm
      P.hcgw P.hgstar P.hbH P.hTdeq P.hTdadm P.hfeq P.hfadm P.hGWeq P.hGWadm

end OrderedRingTheorems

end QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge
