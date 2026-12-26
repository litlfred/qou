import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Ordinary Muon Capture on Hydrogen (MuCap) & Radiative Neutron Beta Decay (RDK-II) Bridge

Pure Stage-T2 commutative-ring and strictly-ordered-ring formalization unifying
two flagship precision weak-hadronic observables:

1. **Ordinary Muon Capture on the Proton (`mu^- + p -> n + nu_mu`, MuCap / CMS 2007)**:
   - Exact cleared two-body kinematics and spacelike momentum transfer `Q^2 > 0`.
   - Exact cleared relativistic Dirac singlet (`F_S`) and triplet (`F_T0`, `F_T-`)
     capture amplitudes derived from the full nucleon weak current `(g_V, g_M, g_A, g_P)`.
   - Exact static hyperfine statistical sum rule
     `(g_V + 3*g_A)^2 + 3*(g_V - g_A)^2 = 4*(g_V^2 + 3*g_A^2)`,
     exact chiral `V - A` triplet vanishing at `g_A = g_V`,
     strict `Lambda_S / Lambda_T > 49` (and `> 177` for `g_V <= g_A <= 1.3 g_V`)
     hyperfine suppression bounds, and exact negative pseudoscalar slope
     `d F_S / d g_P < 0`.
2. **Radiative Neutron Beta Decay (`n -> p + e^- + anti-nu_e + gamma`, NIST RDK-II)**:
   - Exact weak-coupling cancellation theorem: in `BR = Gamma_rad / Gamma_0`,
     `G_F^2 * |V_ud|^2 * (1 + 3*g_A^2) * m_e^5 / (2*pi^3*hbar)` cancels identically,
     leaving pure `pi * f_0 * BR = alpha * I_rad`.
   - Exact photon-window additivity (`[0.4, 14.1] + [14.1, 782] = [0.4, 782] keV`)
     and exact Low-theorem soft-photon limit of the Sirlin-Bernard kernel.
3. **Weak-Coupling-Free Hyperfine Ratio Invariance & Concrete `ℤ` Non-Vacuity Witness**.

Zero `sorry`, zero custom axioms, zero `[Field]`, zero real/complex imports.
-/

namespace QOU.StandardModel.MuCapAndRadiativeNeutronDecayBridge

/-! ## Section 1: MuCap Kinematics, Relativistic Dirac Amplitudes & V-A Suppression -/

/-- Exact cleared two-body kinematics for `mu^- + p -> n + nu_mu` at rest:
`2 * (m_p + m_mu) * E_nu = (m_p + m_mu)^2 - m_n^2`, `E_n + E_nu = m_p + m_mu`,
and spacelike momentum transfer `Q^2 = -q^2 = 2 * m_mu * E_nu - m_mu^2`. -/
def IsMuCapKinematics {R : Type*} [CommRing R]
    (m_p m_mu m_n E_nu E_n Q2 : R) : Prop :=
  2 * (m_p + m_mu) * E_nu = (m_p + m_mu) ^ 2 - m_n ^ 2 ∧
    E_n + E_nu = m_p + m_mu ∧
    Q2 = 2 * m_mu * E_nu - m_mu ^ 2

/-- Muon capture momentum transfer `Q^2` is strictly spacelike (`Q^2 > 0`)
whenever `0 < m_mu` and `m_mu < 2 * E_nu` (`Q^2 = 0.877 * m_mu^2 > 0`). -/
theorem mucap_kinematics_spacelike_Q2_pos {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {m_p m_mu m_n E_nu E_n Q2 : R}
    (hK : IsMuCapKinematics m_p m_mu m_n E_nu E_n Q2)
    (hmu : 0 < m_mu) (hE : m_mu < 2 * E_nu) :
    0 < Q2 := by
  rcases hK with ⟨_, _, hQ⟩
  have hfac : Q2 = m_mu * (2 * E_nu - m_mu) := by linear_combination hQ
  have hsub : 0 < 2 * E_nu - m_mu := sub_pos.mpr hE
  rw [hfac]
  positivity

/-- Exact cleared numerator of the relativistic Dirac singlet capture amplitude
`2 * M * (E_n + m_n) * F_S` derived from the full nucleon weak current
`g_V gamma^a + i g_M/(2M) sigma^{ab} q_b - g_A gamma^a gamma_5 - (g_P/m_mu) q^a gamma_5`. -/
def mucapSingletNum {R : Type*} [CommRing R]
    (E En mn mmu M gv gm ga gp : R) : R :=
  2 * E ^ 2 * gm + 2 * E * En * gm + 2 * E * M * ga - 2 * E * M * gp +
    6 * E * M * gv - 3 * E * gm * mmu + 2 * E * gm * mn +
    6 * En * M * ga + 2 * En * M * gv + 6 * M * ga * mn + 2 * M * gv * mn

/-- Exact cleared numerator of the `m = 0` relativistic Dirac triplet amplitude
`-2 * M * (E_n + m_n) * F_T0`. -/
def mucapTripletZeroNum {R : Type*} [CommRing R]
    (E En mn mmu M gv gm ga gp : R) : R :=
  2 * E ^ 2 * gm + 2 * E * En * gm - 2 * E * M * ga + 2 * E * M * gp +
    2 * E * M * gv - E * gm * mmu + 2 * E * gm * mn +
    2 * En * M * ga - 2 * En * M * gv + 2 * M * ga * mn - 2 * M * gv * mn

/-- Exact cleared numerator of the `m = -1` relativistic Dirac triplet amplitude
`F_{T-}` (with spin-1 Clebsch-Gordan normalization absorbed into the squared weight `2`). -/
def mucapTripletMinusNum {R : Type*} [CommRing R]
    (E En mn mmu M gv gm ga gp : R) : R :=
  2 * E * M * ga - 2 * E * M * gp - 2 * E * M * gv + E * gm * mmu +
    2 * En * M * ga - 2 * En * M * gv + 2 * M * ga * mn - 2 * M * gv * mn

/-- Exact static limit (`E = 0`, `E_n = m_n`): the three cleared Dirac numerators
reduce identically to `4 * M * m_n * (g_V + 3 * g_A)` (singlet) and
`4 * M * m_n * (g_A - g_V)` (triplet `m = 0` and `m = -1`). -/
theorem mucap_static_limit_singlet_triplet {R : Type*} [CommRing R]
    (mn mmu M gv gm ga gp : R) :
    mucapSingletNum 0 mn mn mmu M gv gm ga gp = 4 * M * mn * (gv + 3 * ga) ∧
      mucapTripletZeroNum 0 mn mn mmu M gv gm ga gp = 4 * M * mn * (ga - gv) ∧
      mucapTripletMinusNum 0 mn mn mmu M gv gm ga gp = 4 * M * mn * (ga - gv) := by
  unfold mucapSingletNum mucapTripletZeroNum mucapTripletMinusNum
  refine ⟨by ring, by ring, by ring⟩

/-- Exact hyperfine statistical sum rule:
weighting the singlet (`1/4`) and triplet (`3/4`) static squared amplitudes
recovers the unpolarized Fermi + Gamow-Teller strength `g_V^2 + 3 * g_A^2`:
`(g_V + 3 * g_A)^2 + 3 * (g_V - g_A)^2 = 4 * (g_V^2 + 3 * g_A^2)`. -/
theorem mucap_static_hyperfine_statistical_sum_rule {R : Type*} [CommRing R]
    (gv ga : R) :
    (gv + 3 * ga) ^ 2 + 3 * (gv - ga) ^ 2 = 4 * (gv ^ 2 + 3 * ga ^ 2) := by
  ring

/-- Exact chiral `V - A` triplet forbiddenness: at `g_A = g_V`, the static
triplet squared amplitude vanishes identically (`(g_V - g_A)^2 = 0`), while the
singlet squared amplitude equals `16 * g_V^2 = 4 * (g_V^2 + 3 * g_A^2)`. -/
theorem mucap_chiral_VA_exact_triplet_vanishing {R : Type*} [CommRing R]
    {gv ga : R} (hVA : ga = gv) :
    (gv - ga) ^ 2 = 0 ∧ (gv + 3 * ga) ^ 2 = 16 * gv ^ 2 := by
  subst hVA
  constructor <;> ring

/-- Exact `V - A` hyperfine suppression bound (`Lambda_S^{(0)} / Lambda_T^{(0)} > 49`):
for any positive `g_V > 0` and axial coupling in the wide window
`3/5 * g_V < g_A < 2 * g_V` (cleared: `3 * g_V < 5 * g_A ∧ g_A < 2 * g_V`),
the static singlet rate strictly exceeds `49` times the triplet rate. -/
theorem mucap_VA_hyperfine_suppression_gt_49 {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {gv ga : R} (hlo : 3 * gv < 5 * ga) (hhi : ga < 2 * gv) :
    49 * (gv - ga) ^ 2 < (gv + 3 * ga) ^ 2 := by
  have hfac : (gv + 3 * ga) ^ 2 - 49 * (gv - ga) ^ 2 = 8 * (2 * gv - ga) * (5 * ga - 3 * gv) := by
    ring
  have h1 : 0 < 2 * gv - ga := by linarith
  have h2 : 0 < 5 * ga - 3 * gv := by linarith
  have hpos : 0 < 8 * (2 * gv - ga) * (5 * ga - 3 * gv) := by positivity
  linarith

/-- Sharp nucleon `V - A` hyperfine suppression bound (`> 177x` in the static limit):
for `g_V > 0` and `g_V <= g_A <= 13/10 * g_V` (holding for both Cloudy Bag `1.2656`
and PDG `1.2754`), `(g_V + 3 * g_A)^2 > 177 * (g_V - g_A)^2`. -/
theorem mucap_VA_hyperfine_suppression_nucleon_gt_177 {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {gv ga : R} (hgv : 0 < gv) (hlo : gv ≤ ga) (hhi : 10 * ga ≤ 13 * gv) :
    177 * (gv - ga) ^ 2 < (gv + 3 * ga) ^ 2 := by
  have h1 : 0 ≤ 13 * gv - 10 * ga := by linarith
  have h2 : 0 ≤ ga - gv := by linarith
  have hquad :
      100 * ((gv + 3 * ga) ^ 2 - 177 * (gv - ga) ^ 2) =
        1680 * (13 * gv - 10 * ga) * (ga - gv) +
          264 * (13 * gv - 10 * ga) * gv + 808 * gv ^ 2 := by
    ring
  have ha : 0 ≤ 1680 * (13 * gv - 10 * ga) * (ga - gv) := by positivity
  have hb : 0 ≤ 264 * (13 * gv - 10 * ga) * gv := by positivity
  have hc : 0 < 808 * gv ^ 2 := by positivity
  linarith

/-- Exact negative pseudoscalar sensitivity of MuCap:
in the full relativistic Dirac singlet numerator `mucapSingletNum`, increasing
`g_P` (`gp1 < gp2`) at `E > 0, M > 0` strictly decreases `mucapSingletNum`,
certifying `d Lambda_S / d g_P < 0` (the basis of MuCap's `g_P` extraction). -/
theorem mucap_singlet_antitone_in_gP {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E En mn mmu M gv gm ga gp1 gp2 : R}
    (hE : 0 < E) (hM : 0 < M) (hgp : gp1 < gp2) :
    mucapSingletNum E En mn mmu M gv gm ga gp2 <
      mucapSingletNum E En mn mmu M gv gm ga gp1 := by
  have hdiff :
      mucapSingletNum E En mn mmu M gv gm ga gp1 -
        mucapSingletNum E En mn mmu M gv gm ga gp2 =
      2 * E * M * (gp2 - gp1) := by
    unfold mucapSingletNum
    ring
  have hpos : 0 < 2 * E * M * (gp2 - gp1) := by
    have hsub : 0 < gp2 - gp1 := sub_pos.mpr hgp
    positivity
  linarith

/-- Cleared MuCap hyperfine capture rate definition with radiative factor `1 + Delta_RC`. -/
def IsMuCapRate {R : Type*} [CommRing R] (pref F_sq Delta_RC Lam : R) : Prop :=
  Lam = pref * F_sq * (1 + Delta_RC)

/-- Weak-coupling-free MuCap hyperfine ratio invariance:
for singlet and triplet rates sharing `(pref, Delta_RC)`,
`Lambda_S * F_T_sq = Lambda_T * F_S_sq`, cancelling `G_F^2 * |V_ud|^2 * (alpha m_r)^3 * (1 + Delta_RC)`. -/
theorem mucap_hyperfine_ratio_weak_cancellation {R : Type*} [CommRing R]
    {pref F_S_sq F_T_sq Delta_RC Lam_S Lam_T : R}
    (hS : IsMuCapRate pref F_S_sq Delta_RC Lam_S)
    (hT : IsMuCapRate pref F_T_sq Delta_RC Lam_T) :
    Lam_S * F_T_sq = Lam_T * F_S_sq := by
  unfold IsMuCapRate at hS hT
  linear_combination F_T_sq * hS - F_S_sq * hT

/-! ## Section 2: Radiative Neutron Beta Decay (`n -> p e^- anti-nu_e gamma`, RDK-II) -/

/-- Cleared non-radiative free-neutron beta-decay rate:
`2 * pi^3 * hbar * Gamma_0 = G_F^2 * V_ud^2 * (1 + 3 * g_A^2) * m_e^5 * f_0`. -/
def IsNeutronBaseRate {R : Type*} [CommRing R]
    (piVal hbar G_F V_ud g_A m_e f_0 Gamma_0 : R) : Prop :=
  2 * piVal ^ 3 * hbar * Gamma_0 = G_F ^ 2 * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * m_e ^ 5 * f_0

/-- Cleared inner-bremsstrahlung radiative neutron beta-decay rate over a photon
energy window:
`2 * pi^4 * hbar * Gamma_rad = alpha * G_F^2 * V_ud^2 * (1 + 3 * g_A^2) * m_e^5 * I_rad`. -/
def IsRadiativeNeutronRate {R : Type*} [CommRing R]
    (piVal hbar alpha G_F V_ud g_A m_e I_rad Gamma_rad : R) : Prop :=
  2 * piVal ^ 4 * hbar * Gamma_rad =
    alpha * G_F ^ 2 * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * m_e ^ 5 * I_rad

/-- Exact Radiative Neutron Branching-Ratio Weak-Coupling Cancellation Theorem:
combining `IsNeutronBaseRate`, `IsRadiativeNeutronRate`, and `Gamma_rad = BR * Gamma_0`
cancels `G_F^2 * |V_ud|^2 * (1 + 3 * g_A^2) * m_e^5 / (2 * pi^3 * hbar)` identically,
yielding `pi * f_0 * BR = alpha * I_rad` (pure Form-C `alpha_EM` and Pathway-A1 `dm_np` test!). -/
theorem radiative_neutron_br_weak_cancellation {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {piVal hbar alpha G_F V_ud g_A m_e f_0 I_rad Gamma_0 Gamma_rad BR : R}
    (h0 : IsNeutronBaseRate piVal hbar G_F V_ud g_A m_e f_0 Gamma_0)
    (hr : IsRadiativeNeutronRate piVal hbar alpha G_F V_ud g_A m_e I_rad Gamma_rad)
    (hBR : Gamma_rad = BR * Gamma_0)
    (hGF : 0 < G_F) (hV : 0 < V_ud) (hme : 0 < m_e) :
    piVal * f_0 * BR = alpha * I_rad := by
  have hprod :
      G_F ^ 2 * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * m_e ^ 5 * (piVal * f_0 * BR - alpha * I_rad) = 0 := by
    unfold IsNeutronBaseRate at h0
    unfold IsRadiativeNeutronRate at hr
    linear_combination hr - 2 * piVal ^ 4 * hbar * hBR - piVal * BR * h0
  have hpos : 0 < G_F ^ 2 * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * m_e ^ 5 := by
    have hg : 0 < 1 + 3 * g_A ^ 2 := by positivity
    positivity
  rcases mul_eq_zero.mp hprod with hleft | hright
  · linarith
  · linarith

/-- Strict monotonicity of the radiative branching ratio in `alpha_EM` and `I_rad`:
at fixed positive `piVal` and `f_0`, raising `I_rad` strictly raises `BR`. -/
theorem radiative_neutron_br_strict_mono_in_Irad {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {piVal f_0 alpha I1 I2 BR1 BR2 : R}
    (h1 : piVal * f_0 * BR1 = alpha * I1)
    (h2 : piVal * f_0 * BR2 = alpha * I2)
    (hpi : 0 < piVal) (hf : 0 < f_0) (halp : 0 < alpha) (hI : I1 < I2) :
    BR1 < BR2 := by
  have hdiff : piVal * f_0 * (BR2 - BR1) = alpha * (I2 - I1) := by linear_combination h2 - h1
  have hrhs : 0 < alpha * (I2 - I1) := by
    have hsub : 0 < I2 - I1 := sub_pos.mpr hI
    positivity
  have hcoeff : 0 < piVal * f_0 := by positivity
  have hprod : 0 < piVal * f_0 * (BR2 - BR1) := by rw [hdiff]; exact hrhs
  have hpos : 0 < BR2 - BR1 := by
    by_contra hle
    have hle' : BR2 - BR1 ≤ 0 := not_lt.mp hle
    have : piVal * f_0 * (BR2 - BR1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle'
    linarith
  linarith

/-- Disjoint photon-window additivity (linking RDK-II's APD `[0.4, 14.1] keV`
and BGO `[14.1, 782] keV` windows): if `I_tot = I_1 + I_2`, then `BR_tot = BR_1 + BR_2`. -/
theorem radiative_neutron_window_additivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {piVal f_0 alpha I1 I2 BR1 BR2 BR_tot : R}
    (h1 : piVal * f_0 * BR1 = alpha * I1)
    (h2 : piVal * f_0 * BR2 = alpha * I2)
    (htot : piVal * f_0 * BR_tot = alpha * (I1 + I2))
    (hpi : 0 < piVal) (hf : 0 < f_0) :
    BR_tot = BR1 + BR2 := by
  have hprod : piVal * f_0 * (BR_tot - (BR1 + BR2)) = 0 := by
    linear_combination htot - h1 - h2
  have hpos : 0 < piVal * f_0 := by positivity
  rcases mul_eq_zero.mp hprod with hleft | hright
  · linarith
  · linarith

/-- Exact Low-theorem soft-photon limit (`omega = 0`) of the Sirlin-Bernard
inner-bremsstrahlung kernel `(E^2 + (E + omega)^2) * L - 2 * (E + omega) * p`:
at `omega = 0` it equals `2 * E * (E * L - p)` identically. -/
theorem radiative_neutron_sirlin_kernel_soft_limit {R : Type*} [CommRing R]
    (E L p : R) :
    (E ^ 2 + (E + 0) ^ 2) * L - 2 * (E + 0) * p = 2 * E * (E * L - p) := by
  ring

/-! ## Section 3: Concrete `ℤ` Non-Vacuity Witness -/

/-- Concrete integer non-vacuity witness certifying simultaneous satisfiability
of `IsMuCapKinematics`, `IsMuCapRate`, `IsNeutronBaseRate`, `IsRadiativeNeutronRate`,
and the radiative branching-ratio cancellation over `ℤ`. -/
theorem mucap_and_radiative_neutron_nonvacuous_Z :
    ∃ (m_p m_mu m_n E_nu E_n Q2 piVal hbar alpha G_F V_ud g_A m_e f_0 I_rad Gamma_0 Gamma_rad BR : ℤ),
      0 < Q2 ∧ 0 < piVal ∧ 0 < BR ∧
      IsMuCapKinematics m_p m_mu m_n E_nu E_n Q2 ∧
      IsNeutronBaseRate piVal hbar G_F V_ud g_A m_e f_0 Gamma_0 ∧
      IsRadiativeNeutronRate piVal hbar alpha G_F V_ud g_A m_e I_rad Gamma_rad ∧
      Gamma_rad = BR * Gamma_0 ∧
      piVal * f_0 * BR = alpha * I_rad := by
  refine ⟨2, 2, 0, 2, 2, 4, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · norm_num
  · norm_num
  · norm_num
  · unfold IsMuCapKinematics; norm_num
  · unfold IsNeutronBaseRate; norm_num
  · unfold IsRadiativeNeutronRate; norm_num
  · norm_num
  · norm_num

end QOU.StandardModel.MuCapAndRadiativeNeutronDecayBridge
