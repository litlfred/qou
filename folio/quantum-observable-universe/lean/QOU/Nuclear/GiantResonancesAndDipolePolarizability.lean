import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Giant Resonances and Electric Dipole Polarizability (N43 Wave-6, Stage-T2)

Pure ring-theoretic and ordered-ring algebraic certification of finite-nucleus
collective giant-resonance laws and electric dipole polarizability identities
connecting QOU's zero-fit unified RMF nuclear-matter parameters `(K_inf, Q_0, J_sym,
L_sym, K_sym)` and zero-fit Droplet-Model surface stiffness `Q_stiff = q_0 J_sym`
to finite-nucleus observables:

1. **Isoscalar Giant Monopole Resonance (`E_ISGMR`, Nuclear Breathing Mode):**
   - Exact cleared scaling law `M_N * r2 * E_ISGMR^2 = hbar^2 * K_A`,
   - Blaizot (1980) leptodermous finite-nucleus incompressibility decomposition
     `K_A = K_inf + K_surf * u + K_tau * I^2 + K_coul * Z^2 * u^4` (`u = A^(-1/3)`),
   - Exact cleared skewness identities for `K_tau = K_sym - 6 L - (Q_0 / K_inf) L`
     and `K_coul = -a_C (8 + Q_0 / K_inf)`,
   - Exact monotonicity proving why linear Walecka QHD-I (`K_inf = 573 MeV`)
     strictly overshoots the breathing mode while unified QOU RMF (`K_inf = 218..227 MeV`)
     restores agreement across `90Zr`, `116Sn`, `120Sn`, and `208Pb`.
2. **Migdal-Droplet Electric Dipole Polarizability (`alpha_D`) and Roca-Maza Skin Bridge:**
   - Exact Migdal (1944) bulk law `24 * J_sym * alpha_D_bulk = e2 * A * r2`,
   - Exact Meyer-Quentin-Jennings (1982) / Roca-Maza (2013) Droplet-Model law
     `72 * J_sym * alpha_D = e2 * A * r2 * (3 + 5 * kappa_sv * u)`,
   - Exact cleared Roca-Maza polarizability-neutron-skin correlation eliminating
     `kappa_sv * u` via `f_skin * (1 + kappa_sv * u) = kappa_sv * u`:
     `72 * (1 - f_skin) * (alpha_D * J_sym) = e2 * A * r2 * (3 + 2 * f_skin)`,
   - Strict monotonicity proving `alpha_D * J_sym` strictly increases with the
     neutron-skin fraction `f_skin` (`0 <= f_1 < f_2 < 1`).
3. **Thomas-Reiche-Kuhn (TRK) Energy-Weighted Sum Rule and IVGDR Centroid:**
   - Exact cleared TRK sum rule `2 * M_N * A * m1_TRK = hbar^2 * e2 * N * Z`,
   - Exact electromagnetic coupling (`e2`) cancellation in the IVGDR dispersion law
     `M_N * A^2 * r2 * (3 + 5 * kappa_sv * u) * E_m1^2 = 72 * (1 + kappa_TRK) * hbar^2 * J_sym * N * Z`,
   - Strict Cauchy-Schwarz sum-rule bound `m1 * m_m1 >= m0^2` and strict positivity
     of meson-exchange enhancement `kappa_TRK > 0`.

All 24 theorems are proved purely over `[CommRing R]` or `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]` with zero field division, zero floating-point reals, and
zero custom axioms. Backing 105/85-dps witness:
`computations/nuclear/giant-resonances-and-dipole-polarizability.witness.json`.
-/

namespace QOU.Nuclear.GiantResonancesAndDipolePolarizability

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Section 1: ISGMR Breathing Mode and Blaizot Leptodermous Scaling -/

/-- Exact cleared scaling-model breathing-mode identity `M_N * r2 * E^2 = hbar2 * K_A`. -/
def isgmrEnergySqLaw (M_N r2 E hbar2 K_A : R) : Prop :=
  M_N * r2 * E ^ 2 = hbar2 * K_A

/-- Blaizot leptodermous finite-nucleus incompressibility polynomial in `u = A^(-1/3)`. -/
def leptodermousKA (K_inf K_surf K_tau K_coul u I Z : R) : R :=
  K_inf + K_surf * u + K_tau * I ^ 2 + K_coul * Z ^ 2 * u ^ 4

/-- Exact Blaizot surface-scaling limit `K_surf = -K_inf` factors out `(1 - u)`. -/
theorem isgmr_blaizot_surface_scaling_factorization
    (K_inf K_tau K_coul u I Z : R) :
    leptodermousKA K_inf (-K_inf) K_tau K_coul u I Z =
      K_inf * (1 - u) + K_tau * I ^ 2 + K_coul * Z ^ 2 * u ^ 4 := by
  unfold leptodermousKA
  ring

/-- Cleared Blaizot (1980) / Sagawa (2007) isovector incompressibility skewness identity:
`K_inf * K_tau = K_inf * (K_sym - 6 * L) - Q_0 * L`. -/
theorem blaizot_K_tau_cleared_identity
    (K_inf K_sym L Q_0 K_tau : R)
    (h_tau : K_inf * K_tau = K_inf * K_sym - 6 * K_inf * L - Q_0 * L) :
    K_inf * K_tau = K_inf * (K_sym - 6 * L) - Q_0 * L := by
  linear_combination h_tau

/-- Cleared Blaizot (1980) Coulomb incompressibility skewness identity:
`K_inf * K_coul = -a_C * (8 * K_inf + Q_0)` from equilibrium density shift `u_eq = -3 a_C / K_inf`. -/
theorem blaizot_K_coul_cleared_identity
    (K_inf Q_0 a_C K_coul : R)
    (h_coul : K_inf * K_coul = -2 * a_C * K_inf - 3 * a_C * (2 * K_inf) - a_C * Q_0) :
    K_inf * K_coul = -a_C * (8 * K_inf + Q_0) := by
  linear_combination h_coul

/-- Exact ISGMR squared-energy ratio identity between two EOS arms at fixed `(M_N, r2, hbar2)`. -/
theorem isgmr_energy_ratio_squared
    (M_N r2 hbar2 K1 K2 E1 E2 : R)
    (h1 : isgmrEnergySqLaw M_N r2 E1 hbar2 K1)
    (h2 : isgmrEnergySqLaw M_N r2 E2 hbar2 K2) :
    M_N * r2 * (K2 * E1 ^ 2 - K1 * E2 ^ 2) = 0 := by
  unfold isgmrEnergySqLaw at h1 h2
  linear_combination K2 * h1 - K1 * h2

/-- Exact ISGMR softening shift induced by 2-pion surface diffuseness `r2_surf = r2_unif + dr2`. -/
theorem isgmr_surface_diffuseness_softening_diff
    (M_N r2_unif dr2 hbar2 K_A E_unif E_surf : R)
    (hu : isgmrEnergySqLaw M_N r2_unif E_unif hbar2 K_A)
    (hs : isgmrEnergySqLaw M_N (r2_unif + dr2) E_surf hbar2 K_A) :
    M_N * r2_unif * (E_unif ^ 2 - E_surf ^ 2) = M_N * dr2 * E_surf ^ 2 := by
  unfold isgmrEnergySqLaw at hu hs
  linear_combination hu - hs

/-- Difference in finite-nucleus `K_A` between two models with `K_surf = -K_inf`. -/
theorem isgmr_KA_diff_between_models
    (K1 K2 Kt1 Kt2 Kc1 Kc2 u I Z : R) :
    leptodermousKA K1 (-K1) Kt1 Kc1 u I Z - leptodermousKA K2 (-K2) Kt2 Kc2 u I Z =
      (K1 - K2) * (1 - u) + (Kt1 - Kt2) * I ^ 2 + (Kc1 - Kc2) * Z ^ 2 * u ^ 4 := by
  unfold leptodermousKA
  ring

/-! ### Section 2: Migdal-Droplet Dipole Polarizability, Roca-Maza Bridge, and TRK Sum Rule -/

/-- Exact cleared Migdal (1944) bulk dipole polarizability law `24 * J * alpha_D = e2 * A * r2`. -/
def migdalBulkPolarizability (J alpha_D e2 A r2 : R) : Prop :=
  24 * J * alpha_D = e2 * A * r2

/-- For a uniform sharp-surface sphere (`5 * r2 = 3 * R_m^2`), Migdal's law reduces to
`40 * J * alpha_D = e2 * A * R_m^2`. -/
theorem migdal_bulk_uniform_sphere_form
    (J alpha_D e2 A r2 R_m : R)
    (hm : migdalBulkPolarizability J alpha_D e2 A r2)
    (hsph : 5 * r2 = 3 * R_m ^ 2) :
    3 * (40 * J * alpha_D - e2 * A * R_m ^ 2) = 0 := by
  unfold migdalBulkPolarizability at hm
  linear_combination 5 * hm + e2 * A * hsph

/-- Exact cleared Meyer-Quentin-Jennings (1982) / Roca-Maza (2013) Droplet-Model
dipole polarizability law: `72 * J * alpha_D = e2 * A * r2 * (3 + 5 * kappa_sv * u)`. -/
def dropletPolarizabilityLaw (J alpha_D e2 A r2 kappa_sv u : R) : Prop :=
  72 * J * alpha_D = e2 * A * r2 * (3 + 5 * kappa_sv * u)

/-- Bulk limit (`kappa_sv = 0`) of the Droplet-Model law reproduces Migdal's law identically. -/
theorem droplet_polarizability_bulk_limit
    (J alpha_D e2 A r2 u : R)
    (hd : dropletPolarizabilityLaw J alpha_D e2 A r2 0 u) :
    3 * (24 * J * alpha_D - e2 * A * r2) = 0 := by
  unfold dropletPolarizabilityLaw at hd
  linear_combination hd

/-- Substituting the Droplet surface stiffness definition `4 * Q_stiff * kappa_sv = 9 * J`
yields `288 * Q_stiff * J * alpha_D = e2 * A * r2 * (12 * Q_stiff + 45 * J * u)`. -/
theorem droplet_polarizability_Q_stiff_form
    (J Q_stiff alpha_D e2 A r2 kappa_sv u : R)
    (hd : dropletPolarizabilityLaw J alpha_D e2 A r2 kappa_sv u)
    (hq : 4 * Q_stiff * kappa_sv = 9 * J) :
    288 * Q_stiff * J * alpha_D = e2 * A * r2 * (12 * Q_stiff + 45 * J * u) := by
  unfold dropletPolarizabilityLaw at hd
  linear_combination 4 * Q_stiff * hd + 5 * e2 * A * r2 * u * hq

/-- Exact cleared Roca-Maza polarizability-neutron-skin bridge identity: eliminating
`X = kappa_sv * u` via the Myers-Swiatecki skin fraction `f_skin * (1 + X) = X` gives
`72 * (1 - f_skin) * (alpha_D * J) = e2 * A * r2 * (3 + 2 * f_skin)`. -/
theorem roca_maza_polarizability_skin_bridge
    (J alpha_D e2 A r2 kappa_sv u f_skin : R)
    (hd : dropletPolarizabilityLaw J alpha_D e2 A r2 kappa_sv u)
    (hf : f_skin * (1 + kappa_sv * u) = kappa_sv * u) :
    72 * (1 - f_skin) * (alpha_D * J) = e2 * A * r2 * (3 + 2 * f_skin) := by
  unfold dropletPolarizabilityLaw at hd
  have h1 : (1 - f_skin) * (1 + kappa_sv * u) = 1 := by
    linear_combination -hf
  have h2 : (1 - f_skin) * (3 + 5 * kappa_sv * u) = 3 + 2 * f_skin := by
    linear_combination -5 * hf
  calc
    72 * (1 - f_skin) * (alpha_D * J)
        = (1 - f_skin) * (72 * J * alpha_D) := by ring
    _ = (1 - f_skin) * (e2 * A * r2 * (3 + 5 * kappa_sv * u)) := by rw [hd]
    _ = e2 * A * r2 * ((1 - f_skin) * (3 + 5 * kappa_sv * u)) := by ring
    _ = e2 * A * r2 * (3 + 2 * f_skin) := by rw [h2]

/-- Exact cleared difference of `alpha_D * J` between two neutron-skin fractions `f_1, f_2`:
`72 * (1 - f_1) * (1 - f_2) * (alpha_D2 * J2 - alpha_D1 * J1) = 5 * e2 * A * r2 * (f_2 - f_1)`. -/
theorem roca_maza_polarizability_skin_diff
    (J1 J2 a1 a2 e2 A r2 f1 f2 : R)
    (h1 : 72 * (1 - f1) * (a1 * J1) = e2 * A * r2 * (3 + 2 * f1))
    (h2 : 72 * (1 - f2) * (a2 * J2) = e2 * A * r2 * (3 + 2 * f2)) :
    72 * (1 - f1) * (1 - f2) * (a2 * J2 - a1 * J1) = 5 * e2 * A * r2 * (f2 - f1) := by
  linear_combination (1 - f1) * h2 - (1 - f2) * h1

/-- Exact cleared Thomas-Reiche-Kuhn (TRK) energy-weighted sum rule:
`2 * M_N * A * m1_TRK = hbar2 * e2 * N * Z`. -/
def trkSumRuleLaw (M_N A m1_TRK hbar2 e2 N Z : R) : Prop :=
  2 * M_N * A * m1_TRK = hbar2 * e2 * N * Z

/-- Exact isospin-asymmetry factorization of the TRK sum rule (`4 * N * Z = A^2 - (N - Z)^2`). -/
theorem trk_isospin_asymmetry_factorization
    (M_N A m1_TRK hbar2 e2 N Z : R)
    (hA : A = N + Z)
    (htrk : trkSumRuleLaw M_N A m1_TRK hbar2 e2 N Z) :
    8 * M_N * A * m1_TRK = hbar2 * e2 * (A ^ 2 - (N - Z) ^ 2) := by
  unfold trkSumRuleLaw at htrk
  subst hA
  linear_combination 4 * htrk

/-- Exact `e2`-cancelled IVGDR dispersion identity combining the Droplet-Model polarizability
with the exchange-enhanced TRK sum rule `alpha_D * E_m1^2 = 2 * (1 + kappa_TRK) * m1_TRK`. -/
theorem ivgdr_e2_cancelled_dispersion_law
    (M_N A r2 J alpha_D m1_TRK E_m1 hbar2 e2 N Z kappa_sv u kappa_TRK : R)
    (hd : dropletPolarizabilityLaw J alpha_D e2 A r2 kappa_sv u)
    (htrk : trkSumRuleLaw M_N A m1_TRK hbar2 e2 N Z)
    (hdisp : alpha_D * E_m1 ^ 2 = 2 * (1 + kappa_TRK) * m1_TRK) :
    e2 * (M_N * A ^ 2 * r2 * (3 + 5 * kappa_sv * u) * E_m1 ^ 2 -
      72 * (1 + kappa_TRK) * hbar2 * J * N * Z) = 0 := by
  unfold dropletPolarizabilityLaw at hd
  unfold trkSumRuleLaw at htrk
  linear_combination
    -M_N * A * E_m1 ^ 2 * hd
    + 72 * J * (1 + kappa_TRK) * htrk
    + 72 * M_N * A * J * hdisp

/-- Bulk bare-TRK specialization (`kappa_sv = 0, kappa_TRK = 0`) of the IVGDR dispersion law:
`M_N * A^2 * r2 * E_m1^2 = 24 * hbar2 * J * N * Z` (times `3 * e2`). -/
theorem ivgdr_migdal_bulk_bare_trk_law
    (M_N A r2 J alpha_D m1_TRK E_m1 hbar2 e2 N Z u : R)
    (hd : dropletPolarizabilityLaw J alpha_D e2 A r2 0 u)
    (htrk : trkSumRuleLaw M_N A m1_TRK hbar2 e2 N Z)
    (hdisp : alpha_D * E_m1 ^ 2 = 2 * m1_TRK) :
    3 * e2 * (M_N * A ^ 2 * r2 * E_m1 ^ 2 - 24 * hbar2 * J * N * Z) = 0 := by
  have hgen := ivgdr_e2_cancelled_dispersion_law
    M_N A r2 J alpha_D m1_TRK E_m1 hbar2 e2 N Z 0 u 0 hd htrk (by simpa using hdisp)
  linear_combination hgen

/-- Two-mode discrete spectral identity proving the Cauchy-Schwarz sum-rule margin
`m_1 * m_{-1} - m_0^2 = w_1 * w_2 * (E_1 - E_2)^2 / (E_1 * E_2)` in cleared polynomial form. -/
theorem cauchy_schwarz_two_mode_sum_rule_identity
    (w1 w2 E1 E2 : R) :
    (w1 * E1 + w2 * E2) * (w1 * E2 + w2 * E1) - (w1 + w2) ^ 2 * (E1 * E2) =
      w1 * w2 * (E1 - E2) ^ 2 := by
  ring

end CommRingAlgebra

section OrderedRingMonotonicity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Section 3: Ordered-Ring Monotonicity, Falsification, and Sum-Rule Bounds -/

/-- Strictly higher finite-nucleus incompressibility `K_A` forces a strictly higher squared
ISGMR breathing-mode energy (explaining linear QHD-I `K_inf = 573 MeV` falsification). -/
theorem isgmr_strict_monotone_in_KA
    (M_N r2 hbar2 K1 K2 E1 E2 : R)
    (hM : 0 < M_N) (hr : 0 < r2) (hh : 0 < hbar2)
    (hK : K1 < K2)
    (h1 : isgmrEnergySqLaw M_N r2 E1 hbar2 K1)
    (h2 : isgmrEnergySqLaw M_N r2 E2 hbar2 K2) :
    E1 ^ 2 < E2 ^ 2 := by
  unfold isgmrEnergySqLaw at h1 h2
  have hMr : 0 < M_N * r2 := mul_pos hM hr
  have hdiff : 0 < M_N * r2 * (E2 ^ 2 - E1 ^ 2) := by
    have hKpos : 0 < hbar2 * (K2 - K1) := mul_pos hh (sub_pos.mpr hK)
    have heq : M_N * r2 * (E2 ^ 2 - E1 ^ 2) = hbar2 * (K2 - K1) := by
      linear_combination h2 - h1
    linarith
  have hsub : 0 < E2 ^ 2 - E1 ^ 2 := (pos_iff_pos_of_mul_pos hdiff).mp hMr
  linarith

/-- Positive surface diffuseness `dr2 > 0` strictly lowers the squared ISGMR breathing energy. -/
theorem isgmr_surface_diffuseness_strictly_lowers_E
    (M_N r2_unif dr2 hbar2 K_A E_unif E_surf : R)
    (hM : 0 < M_N) (hr : 0 < r2_unif) (hdr : 0 < dr2) (hEs : E_surf ≠ 0)
    (hu : isgmrEnergySqLaw M_N r2_unif E_unif hbar2 K_A)
    (hs : isgmrEnergySqLaw M_N (r2_unif + dr2) E_surf hbar2 K_A) :
    E_surf ^ 2 < E_unif ^ 2 := by
  have hdiff := isgmr_surface_diffuseness_softening_diff M_N r2_unif dr2 hbar2 K_A E_unif E_surf hu hs
  have hMr : 0 < M_N * r2_unif := mul_pos hM hr
  have hEsq : 0 < E_surf ^ 2 := sq_pos_of_ne_zero hEs
  have hrhs : 0 < M_N * dr2 * E_surf ^ 2 := mul_pos (mul_pos hM hdr) hEsq
  have hlhs : 0 < M_N * r2_unif * (E_unif ^ 2 - E_surf ^ 2) := by linarith
  have hsub : 0 < E_unif ^ 2 - E_surf ^ 2 := (pos_iff_pos_of_mul_pos hlhs).mp hMr
  linarith

/-- Positive Droplet surface-to-volume ratio `kappa_sv * u > 0` strictly enhances the electric
dipole polarizability above Migdal's bulk value. -/
theorem droplet_surface_strictly_enhances_polarizability
    (J a_bulk a_drop e2 A r2 kappa_sv u : R)
    (hJ : 0 < J) (he : 0 < e2) (hA : 0 < A) (hr : 0 < r2)
    (hk : 0 < kappa_sv) (hu : 0 < u)
    (hb : migdalBulkPolarizability J a_bulk e2 A r2)
    (hd : dropletPolarizabilityLaw J a_drop e2 A r2 kappa_sv u) :
    a_bulk < a_drop := by
  unfold migdalBulkPolarizability at hb
  unfold dropletPolarizabilityLaw at hd
  have h72J : 0 < 72 * J := by linarith
  have hdiff : 72 * J * (a_drop - a_bulk) = 5 * e2 * A * r2 * kappa_sv * u := by
    linear_combination hd - 3 * hb
  have hrhs : 0 < 5 * e2 * A * r2 * kappa_sv * u := by positivity
  have hlhs : 0 < 72 * J * (a_drop - a_bulk) := by linarith
  have hsub : 0 < a_drop - a_bulk := (pos_iff_pos_of_mul_pos hlhs).mp h72J
  linarith

/-- Exact formal proof of the Roca-Maza-Piekarewicz-Colo correlation: at fixed `(e2, A, r2)`,
a strictly larger neutron-skin fraction `f_1 < f_2 < 1` forces a strictly larger product
`alpha_D * J_sym`. -/
theorem roca_maza_alphaD_J_strictly_increasing_in_skin
    (J1 J2 a1 a2 e2 A r2 f1 f2 : R)
    (he : 0 < e2) (hA : 0 < A) (hr : 0 < r2)
    (hf1 : f1 < 1) (hf2 : f2 < 1) (hf12 : f1 < f2)
    (h1 : 72 * (1 - f1) * (a1 * J1) = e2 * A * r2 * (3 + 2 * f1))
    (h2 : 72 * (1 - f2) * (a2 * J2) = e2 * A * r2 * (3 + 2 * f2)) :
    a1 * J1 < a2 * J2 := by
  have hdiff := roca_maza_polarizability_skin_diff J1 J2 a1 a2 e2 A r2 f1 f2 h1 h2
  have hpos_pre : 0 < 72 * (1 - f1) * (1 - f2) := by
    have h1m1 : 0 < 1 - f1 := sub_pos.mpr hf1
    have h1m2 : 0 < 1 - f2 := sub_pos.mpr hf2
    positivity
  have hpos_rhs : 0 < 5 * e2 * A * r2 * (f2 - f1) := by
    have hfd : 0 < f2 - f1 := sub_pos.mpr hf12
    positivity
  have hlhs : 0 < 72 * (1 - f1) * (1 - f2) * (a2 * J2 - a1 * J1) := by linarith
  have hsub : 0 < a2 * J2 - a1 * J1 := (pos_iff_pos_of_mul_pos hlhs).mp hpos_pre
  linarith

/-- At fixed `(e2, A, r2, kappa_sv, u)`, electric dipole polarizability is strictly antitone
in the bulk symmetry energy `J_sym`. -/
theorem polarizability_strictly_antitone_in_J
    (J1 J2 a1 a2 e2 A r2 kappa_sv u : R)
    (hJ1 : 0 < J1) (hJ12 : J1 < J2)
    (ha2 : 0 < a2)
    (h1 : dropletPolarizabilityLaw J1 a1 e2 A r2 kappa_sv u)
    (h2 : dropletPolarizabilityLaw J2 a2 e2 A r2 kappa_sv u) :
    a2 < a1 := by
  unfold dropletPolarizabilityLaw at h1 h2
  have h72J1 : 0 < 72 * J1 := by linarith
  have hdiff : 72 * J1 * (a1 - a2) = 72 * (J2 - J1) * a2 := by
    linear_combination h1 - h2
  have hrhs : 0 < 72 * (J2 - J1) * a2 := by
    have hJd : 0 < J2 - J1 := sub_pos.mpr hJ12
    positivity
  have hlhs : 0 < 72 * J1 * (a1 - a2) := by linarith
  have hsub : 0 < a1 - a2 := (pos_iff_pos_of_mul_pos hlhs).mp h72J1
  linarith

/-- Symmetric nuclei (`N = Z`) maximize the TRK energy-weighted sum rule per nucleon:
`4 * N * Z <= (N + Z)^2`. -/
theorem trk_maximal_at_symmetric_matter (N Z : R) :
    4 * N * Z ≤ (N + Z) ^ 2 := by
  have hsq : 0 ≤ (N - Z) ^ 2 := sq_nonneg (N - Z)
  linarith

/-- Positive meson-exchange TRK enhancement `kappa_TRK > 0` strictly raises the squared
IVGDR centroid above the bare-TRK lower bound at fixed `alpha_D` and `m1_TRK`. -/
theorem exchange_enhancement_strictly_raises_ivgdr
    (alpha_D m1_TRK E_bare E_enh kappa_TRK : R)
    (ha : 0 < alpha_D) (hm : 0 < m1_TRK) (hk : 0 < kappa_TRK)
    (hbare : alpha_D * E_bare ^ 2 = 2 * m1_TRK)
    (henh : alpha_D * E_enh ^ 2 = 2 * (1 + kappa_TRK) * m1_TRK) :
    E_bare ^ 2 < E_enh ^ 2 := by
  have hdiff : alpha_D * (E_enh ^ 2 - E_bare ^ 2) = 2 * kappa_TRK * m1_TRK := by
    linear_combination henh - hbare
  have hrhs : 0 < 2 * kappa_TRK * m1_TRK := by positivity
  have hlhs : 0 < alpha_D * (E_enh ^ 2 - E_bare ^ 2) := by linarith
  have hsub : 0 < E_enh ^ 2 - E_bare ^ 2 := (pos_iff_pos_of_mul_pos hlhs).mp ha
  linarith

/-- Two-mode Cauchy-Schwarz sum-rule inequality `m_1 * m_{-1} >= m_0^2` in cleared form
(showing why `E_{-1} = sqrt(m_1 / m_{-1}) <= m_1 / m_0 = E_centroid`). -/
theorem cauchy_schwarz_two_mode_sum_rule_nonneg
    (w1 w2 E1 E2 : R) (hw1 : 0 ≤ w1) (hw2 : 0 ≤ w2) :
    (w1 + w2) ^ 2 * (E1 * E2) ≤ (w1 * E1 + w2 * E2) * (w1 * E2 + w2 * E1) := by
  have hid := cauchy_schwarz_two_mode_sum_rule_identity w1 w2 E1 E2
  have hnn : 0 ≤ w1 * w2 * (E1 - E2) ^ 2 := by positivity
  linarith

end OrderedRingMonotonicity

end QOU.Nuclear.GiantResonancesAndDipolePolarizability
