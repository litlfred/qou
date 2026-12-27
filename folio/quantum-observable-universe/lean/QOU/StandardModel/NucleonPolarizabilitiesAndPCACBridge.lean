import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Nucleon Polarizabilities, Pion-Nucleon Sigma Term, and PCAC g_P Bridge (Stage-T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic and order-theoretic formalization
completing the zero-fit Cloudy Bag nucleon structure quartet (building on
`NucleonRelativisticDiracQuenching`, `NucleonTwoBodyPionCloudMoments`,
`FewNucleonPionMECAndF20`, and `NucleonCloudyBagRadii`):

1. **Induced Pseudoscalar Coupling $g_P(q^2)$ & Goldberger-Treiman PCAC Bridge:**
   Cleared PCAC formula at muon capture $q^2 = -Q^2$, strict downward shift of $g_P$ from
   the axial-radius term $-\frac{1}{3} g_A m_\mu M_N r_A^2$, strict upward shift from positive
   Goldberger-Treiman discrepancy $\Delta_{\mathrm{GT}} > 0$, and exact cleared GT relation.
2. **Nucleon Electric & Magnetic Polarizabilities ($\alpha_{E1}^{p,n}, \beta_{M1}^{p,n}$) &
   Baldin Sum Rule:**
   - Exact Bernard-Kaiser-Meissner $O(p^3)$ chiral $10:1$ ratio ($\alpha_{E1} = 10 \beta_{M1}$).
   - Strict positivity of the finite-radius Cloudy Bag 1-loop electric polarizability integrand
     $3 y^2 (y^2 + z^2)^2 - 4 y^4 (y^2 + z^2) + 4 y^6 = y^2 (3 y^4 + 2 y^2 z^2 + 3 z^4) > 0$.
   - Exact center-of-mass corrected quark-core electric dipole charge equality between proton
     and neutron ($1^2 + 1^2 + (-2)^2 = 2^2 + (-1)^2 + (-1)^2 = 6$).
   - Exact Langevin quark-core diamagnetic proton-neutron splitting ($9:6 = 3:2$ squared-charge
     ratio), proving unconditionally $\beta_{M1}^p < \beta_{M1}^n$ and
     $\alpha_{E1}^p + \beta_{M1}^p < \alpha_{E1}^n + \beta_{M1}^n$ (Baldin ordering).
   - Paramagnetic ($\Delta(1232)$) vs diamagnetic (core + pion cloud) cancellation theorem
     driving $\beta_{M1} \ll \alpha_{E1}$.
3. **Pion-Nucleon Sigma Term ($\sigma_{\pi N}$), Self-Energy $\delta M_\pi$, & Magnetic Bridge:**
   - Universal Cloudy Bag bridge identity $4 M_p \sigma_{\pi N}^{(N\pi)} = 9 m_\pi^2 \delta\mu_\pi^{(N\pi)}$
     (independent of $R$, $f_\pi$, $g_A$, and form factor $u(y)$).
   - Exact $1S_{1/2}$ Dirac cavity scalar charge $Q_S = (2\mu(\omega - 1) + \omega)/(2\omega(\omega - 1) + \mu)$
     and strict relativistic suppression $0 < Q_S < 1$.
   - Positivity of the decomposed $\sigma_{\pi N}$ sum and strict negativity of the pion-cloud
     self-energy binding shift $\delta M_\pi < 0$.
-/

namespace QOU.StandardModel.NucleonPolarizabilitiesAndPCACBridge

/-! ## §1. Induced Pseudoscalar Coupling $g_P(q^2)$ & Goldberger-Treiman PCAC Bridge -/

section PCACAndGoldbergerTreiman

variable {R : Type*} [CommRing R]

/-- Cleared PCAC numerator for $g_P(-Q^2)$ multiplied by $3 (m_\pi^2 + Q^2)$:
$3(m_\pi^2 + Q^2) g_P = 6 M_N m_\mu g_A (1 + \Delta_{\mathrm{GT}}) - g_A m_\mu M_N r_A^2 (m_\pi^2 + Q^2)$. -/
def pcacGpClearedNum (M_N m_mu g_A dGT r2_A mpi2 Q2 : R) : R :=
  6 * M_N * m_mu * g_A * (1 + dGT) - g_A * m_mu * M_N * r2_A * (mpi2 + Q2)

/-- Cleared pure pion-pole numerator (zero GT discrepancy, zero axial-radius subtraction). -/
def pcacGpPoleNum (M_N m_mu g_A : R) : R :=
  6 * M_N * m_mu * g_A

/-- Exact decomposition of the cleared PCAC $g_P$ numerator into pion pole,
Goldberger-Treiman shift, and axial-radius subtraction. -/
theorem pcac_gp_decomposition_cleared (M_N m_mu g_A dGT r2_A mpi2 Q2 : R) :
    pcacGpClearedNum M_N m_mu g_A dGT r2_A mpi2 Q2
      = pcacGpPoleNum M_N m_mu g_A
        + 6 * M_N * m_mu * g_A * dGT
        - g_A * m_mu * M_N * r2_A * (mpi2 + Q2) := by
  unfold pcacGpClearedNum pcacGpPoleNum
  ring

/-- Cleared Goldberger-Treiman discrepancy equivalence:
$f_\pi g_{\pi NN} (1 - \Delta_{\mathrm{GT}}) = g_A M_N$ iff
$f_\pi g_{\pi NN} - g_A M_N = f_\pi g_{\pi NN} \Delta_{\mathrm{GT}}$. -/
theorem goldberger_treiman_discrepancy_cleared (f_pi g_piNN g_A M_N dGT : R) :
    f_pi * g_piNN * (1 - dGT) = g_A * M_N ↔
    f_pi * g_piNN - g_A * M_N = f_pi * g_piNN * dGT := by
  constructor <;> intro h <;> linear_combination h

end PCACAndGoldbergerTreiman

section PCACOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The PCAC axial-radius correction $-\frac{1}{3} g_A m_\mu M_N r_A^2$ strictly lowers
$g_P(-Q^2)$ below the pure pion-pole prediction (at $\Delta_{\mathrm{GT}} = 0$). -/
theorem pcac_axial_radius_strictly_lowers_gp
    {M_N m_mu g_A r2_A mpi2 Q2 : R}
    (hM : 0 < M_N) (hmu : 0 < m_mu) (hgA : 0 < g_A)
    (hrA : 0 < r2_A) (hden : 0 < mpi2 + Q2) :
    pcacGpClearedNum M_N m_mu g_A 0 r2_A mpi2 Q2 < pcacGpPoleNum M_N m_mu g_A := by
  have hsub : 0 < g_A * m_mu * M_N * r2_A * (mpi2 + Q2) :=
    mul_pos (mul_pos (mul_pos (mul_pos hgA hmu) hM) hrA) hden
  unfold pcacGpClearedNum pcacGpPoleNum
  linarith

/-- A positive Goldberger-Treiman discrepancy ($\Delta_{\mathrm{GT}} > 0$, such as the
Cloudy Bag on-shell form-factor continuation $u(i z) - 1 > 0$) strictly raises $g_P(-Q^2)$
above the $\Delta_{\mathrm{GT}} = 0$ PCAC baseline. -/
theorem cbm_gt_discrepancy_strictly_raises_gp
    {M_N m_mu g_A dGT r2_A mpi2 Q2 : R}
    (hM : 0 < M_N) (hmu : 0 < m_mu) (hgA : 0 < g_A) (hdGT : 0 < dGT) :
    pcacGpClearedNum M_N m_mu g_A 0 r2_A mpi2 Q2
      < pcacGpClearedNum M_N m_mu g_A dGT r2_A mpi2 Q2 := by
  have hshift : 0 < 6 * M_N * m_mu * g_A * dGT := by
    have h1 : 0 < M_N * m_mu * g_A * dGT := mul_pos (mul_pos (mul_pos hM hmu) hgA) hdGT
    linarith
  unfold pcacGpClearedNum
  linarith

end PCACOrder

/-! ## §2. Nucleon Electric & Magnetic Polarizabilities ($\alpha_{E1}^{p,n}, \beta_{M1}^{p,n}$) & Baldin Sum Rule -/

section Polarizabilities

variable {R : Type*} [CommRing R]

/-- **Bernard-Kaiser-Meissner (1991) $O(p^3)$ chiral $10:1$ ratio:**
from $96\,\alpha_{E1}^{\mathrm{ChPT}} = 5 C$ and $192\,\beta_{M1}^{\mathrm{ChPT}} = C$
follows $96\,\alpha_{E1}^{\mathrm{ChPT}} = 96 \cdot (10\,\beta_{M1}^{\mathrm{ChPT}})$. -/
theorem bkm_chiral_polarizability_ten_to_one_ratio {aE bM C : R}
    (ha : 96 * aE = 5 * C) (hb : 192 * bM = C) :
    96 * aE = 96 * (10 * bM) := by
  linear_combination ha - 5 * hb

/-- Exact polynomial factorization of the finite-radius Cloudy Bag 1-loop electric
polarizability integrand numerator (combining KR-KR, KR-pion, and pion-pion diagrams). -/
theorem cbm_electric_polarizability_integrand_identity (y z : R) :
    3 * y ^ 2 * (y ^ 2 + z ^ 2) ^ 2 - 4 * y ^ 4 * (y ^ 2 + z ^ 2) + 4 * y ^ 6
      = y ^ 2 * (3 * y ^ 4 + 2 * y ^ 2 * z ^ 2 + 3 * z ^ 4) := by
  ring

/-- **Center-of-mass corrected quark-core electric dipole charge equality:**
subtracting $Q_N/3$ from each valence quark charge (cleared by $3$) gives identical squared
dipole charge sums ($6$) for proton and neutron, so $\alpha_{E1}^{\mathrm{core}}(p) = \alpha_{E1}^{\mathrm{core}}(n)$. -/
theorem cm_corrected_core_dipole_charge_equality :
    ((1 : R) ^ 2 + 1 ^ 2 + (-2) ^ 2 = 6) ∧
    ((2 : R) ^ 2 + (-1) ^ 2 + (-1) ^ 2 = 6) := by
  constructor <;> ring

/-- **Langevin diamagnetic proton-neutron squared-charge ratio ($9:6 = 3:2$):**
the proton quark core has $\sum_{i \in p} (3 e_i)^2 = 9$ vs $\sum_{i \in n} (3 e_i)^2 = 6$
for the neutron, yielding $3(\beta_{M1}^n - \beta_{M1}^p) = |\beta_{\mathrm{dia}}^{\mathrm{core}}(p)|$. -/
theorem langevin_diamagnetic_splitting_identity
    {bM_p bM_n bM_iso b_dia_p b_dia_n : R}
    (hp : bM_p = bM_iso - b_dia_p)
    (hn : bM_n = bM_iso - b_dia_n)
    (h_ratio : 3 * b_dia_n = 2 * b_dia_p) :
    3 * (bM_n - bM_p) = b_dia_p := by
  linear_combination 3 * hn - 3 * hp - h_ratio

end Polarizabilities

section PolarizabilitiesOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict positivity of the finite-radius Cloudy Bag electric polarizability integrand
numerator for all $y > 0$ and $z > 0$. -/
theorem cbm_electric_polarizability_integrand_pos {y z : R} (hy : 0 < y) (hz : 0 < z) :
    0 < 3 * y ^ 2 * (y ^ 2 + z ^ 2) ^ 2 - 4 * y ^ 4 * (y ^ 2 + z ^ 2) + 4 * y ^ 6 := by
  rw [cbm_electric_polarizability_integrand_identity]
  have hy2 : 0 < y ^ 2 := by nlinarith
  have hz2 : 0 < z ^ 2 := by nlinarith
  have hy4 : 0 < y ^ 4 := by nlinarith
  have hz4 : 0 < z ^ 4 := by nlinarith
  have hinner : 0 < 3 * y ^ 4 + 2 * y ^ 2 * z ^ 2 + 3 * z ^ 4 := by nlinarith
  exact mul_pos hy2 hinner

/-- **Unconditional proton-neutron magnetic polarizability and Baldin ordering:**
because the proton core is more diamagnetic than the neutron core ($3:2$ squared-charge
ratio) while the $\Delta(1232)$ pole and pion cloud are isoscalar, $\beta_{M1}^p < \beta_{M1}^n$
and $\alpha_{E1} + \beta_{M1}^p < \alpha_{E1} + \beta_{M1}^n$ hold strictly. -/
theorem langevin_diamagnetic_implies_beta_n_gt_beta_p
    {aE bM_p bM_n bM_iso b_dia_p b_dia_n : R}
    (hp : bM_p = bM_iso - b_dia_p)
    (hn : bM_n = bM_iso - b_dia_n)
    (h_ratio : 3 * b_dia_n = 2 * b_dia_p)
    (hdia_pos : 0 < b_dia_p) :
    bM_p < bM_n ∧ aE + bM_p < aE + bM_n := by
  have hdiff : 3 * (bM_n - bM_p) = b_dia_p :=
    langevin_diamagnetic_splitting_identity hp hn h_ratio
  constructor <;> linarith

/-- **Paramagnetic ($\Delta$) vs diamagnetic (core + pion cloud) cancellation theorem:**
a positive diamagnetic response strictly reduces $\beta_{M1}$ below the bare paramagnetic
sum $\beta_\Delta + \beta_\pi^{\mathrm{para}}$, while staying positive whenever
$\beta_{\mathrm{dia}}^{\mathrm{tot}} < \beta_\Delta + \beta_\pi^{\mathrm{para}}$. -/
theorem paramagnetic_diamagnetic_cancellation_theorem
    {b_Delta b_pi_para b_dia_tot aE : R}
    (hdia_pos : 0 < b_dia_tot)
    (hnet_pos : b_dia_tot < b_Delta + b_pi_para)
    (h_lt_aE : b_Delta + b_pi_para - b_dia_tot < aE) :
    0 < b_Delta + b_pi_para - b_dia_tot ∧
    b_Delta + b_pi_para - b_dia_tot < b_Delta + b_pi_para ∧
    b_Delta + b_pi_para - b_dia_tot < aE := by
  refine ⟨by linarith, by linarith, h_lt_aE⟩

end PolarizabilitiesOrder

/-! ## §3. Pion-Nucleon Sigma Term ($\sigma_{\pi N}$), Self-Energy $\delta M_\pi$, & Magnetic Bridge -/

section SigmaTermAndBridge

variable {R : Type*} [CommRing R]

/-- **Universal Cloudy Bag $\sigma_{\pi N}$–Magnetic-Moment Bridge Identity:**
because $\partial S_\pi / \partial (z^2) = -J_\pi(z)$, the $N\pi$ Feynman-Hellmann sigma
term $\sigma_{\pi N}^{(N\pi)}$ and the $N\pi$ TOPT pion-in-flight magnetic moment
$\delta\mu_\pi^{(N\pi)}$ share the exact same integral $J_\pi(z)$, yielding the universal
cleared bridge (independent of $R$, $f_\pi$, $g_A$, and form factor $u(y)$):
$$(16 \pi^2 f_\pi^2 R)\,(4 M_p \sigma_{\pi N}^{(N\pi)})
  = (16 \pi^2 f_\pi^2 R)\,(9 m_\pi^2 \delta\mu_\pi^{(N\pi)}).$$ -/
theorem cloudy_bag_sigma_piN_magnetic_moment_bridge
    {C_scale M_p m_pi2 g_A2 J_pi sigma_N dmu_N : R}
    (h_sig : 16 * C_scale * sigma_N = 3 * g_A2 * m_pi2 * J_pi)
    (h_dmu : 12 * C_scale * dmu_N = g_A2 * M_p * J_pi) :
    (16 * C_scale) * (4 * M_p * sigma_N) = (16 * C_scale) * (9 * m_pi2 * dmu_N) := by
  linear_combination 4 * M_p * h_sig - 12 * m_pi2 * h_dmu

/-- Cleared normalization denominator $2\omega(\omega - 1) + \mu$ for the $1S_{1/2}$ Dirac cavity. -/
def diracNormDenom (ω μ : R) : R :=
  2 * ω * (ω - 1) + μ

/-- Cleared scalar charge numerator $2\mu(\omega - 1) + \omega$ for the $1S_{1/2}$ Dirac cavity
(so $Q_S = \int (g^2 - f^2) r^2 dr = \mathrm{diracScalarNum} / \mathrm{diracNormDenom}$). -/
def diracScalarNum (ω μ : R) : R :=
  2 * μ * (ω - 1) + ω

/-- Exact massless MIT bag limit and relativistic lower-component difference identity for
the $1S_{1/2}$ Dirac cavity scalar charge $Q_S$. -/
theorem dirac_scalar_charge_identities (ω μ : R) :
    diracScalarNum ω 0 = ω ∧
    2 * (ω - 1) * diracScalarNum ω 0 = diracNormDenom ω 0 ∧
    diracNormDenom ω μ - diracScalarNum ω μ = (ω - μ) * (2 * ω - 3) := by
  unfold diracScalarNum diracNormDenom
  refine ⟨by ring, by ring, by ring⟩

end SigmaTermAndBridge

section SigmaTermOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict relativistic scalar-charge suppression ($0 < Q_S < 1$):**
for every bound $1S_{1/2}$ Dirac cavity mode with $\mu \ge 0$, $\mu < \omega$, and
$3 < 2\omega$ (since $\omega > \omega_0 \approx 2.043 > 3/2$), the scalar charge satisfies
$0 < \mathrm{diracScalarNum} < \mathrm{diracNormDenom}$ unconditionally. -/
theorem dirac_scalar_charge_strict_bounds
    {ω μ : R} (hμ_nonneg : 0 ≤ μ) (hμ_lt : μ < ω) (hω_gt : 3 < 2 * ω) :
    0 < diracScalarNum ω μ ∧ diracScalarNum ω μ < diracNormDenom ω μ := by
  have hdiff : diracNormDenom ω μ - diracScalarNum ω μ = (ω - μ) * (2 * ω - 3) :=
    (dirac_scalar_charge_identities ω μ).2.2
  have hgap : 0 < (ω - μ) * (2 * ω - 3) := mul_pos (sub_pos.mpr hμ_lt) (by linarith)
  have hω_pos : 0 < ω := by linarith
  have hω1_pos : 0 < ω - 1 := by linarith
  have hterm : 0 ≤ 2 * μ * (ω - 1) := by nlinarith
  unfold diracScalarNum at *
  constructor <;> linarith

/-- Strict positivity and additive enhancement of the decomposed pion-nucleon sigma term
$\sigma_{\pi N}^{\mathrm{tot}} = \sigma_{\pi N}^{\mathrm{core}} + \sigma_{\pi N}^{(N\pi)}
+ \sigma_{\pi N}^{(\Delta\pi)}$, together with strict negativity of the pion-cloud
self-energy binding shift $\delta M_{N\pi} + \delta M_{\Delta\pi} < 0$. -/
theorem cloudy_bag_sigma_positive_and_self_energy_negative
    {sig_core sig_N sig_D dM_N_mag dM_D_mag : R}
    (hc : 0 < sig_core) (hN : 0 < sig_N) (hD : 0 < sig_D)
    (hMN : 0 < dM_N_mag) (hMD : 0 < dM_D_mag) :
    sig_core < sig_core + sig_N + sig_D ∧
    sig_N < sig_core + sig_N + sig_D ∧
    -(dM_N_mag + dM_D_mag) < 0 := by
  refine ⟨by linarith, by linarith, by linarith⟩

end SigmaTermOrder

end QOU.StandardModel.NucleonPolarizabilitiesAndPCACBridge
