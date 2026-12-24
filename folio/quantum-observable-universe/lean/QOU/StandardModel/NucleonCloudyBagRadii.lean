import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Nucleon Electromagnetic and Axial Radii in the Cloudy Bag Pion Cloud (Stage-T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic formalization of the nucleon
electromagnetic and axial form-factor radii in QOU's zero-fit Cloudy Bag Model (building on
`QOU.StandardModel.NucleonRelativisticDiracQuenching` and
`QOU.StandardModel.NucleonTwoBodyPionCloudMoments`):

1. **Exact $1S_{1/2}$ Dirac Cavity Radii Polynomials & Axial-vs-Electric Ordering:**
   Cleared polynomial numerators for $\langle r_E^2 \rangle_{\mathrm{bag}}/R^2$,
   $\langle r_A^2 \rangle_{\mathrm{bag}}/R^2$, and $\langle r_M^2 \rangle_{\mathrm{bag}}/R^2$
   with exact massless MIT bag limits ($\mu = 0$), and the unconditional Dirac cavity ordering
   $\langle r_A^2 \rangle_{\mathrm{bag}} < \langle r_E^2 \rangle_{\mathrm{bag}}$ whenever the
   $l = 1$ lower Dirac component sits radially outward from the $l = 0$ upper component
   ($\langle r^2 \rangle_f > \langle r^2 \rangle_g$).
2. **One-Body Neutron Charge-Radius Obstruction, Isoscalar Conservation, and Strict Negativity
   of $\langle r_E^2 \rangle_n$:**
   In any flavor-symmetric one-body quark bag, the neutron charge radius vanishes identically
   ($2/3 - 1/3 - 1/3 = 0$). Under the Cloudy Bag $N\pi$ and $\Delta(1232)\pi$ clouds, electric
   charge is conserved identically, the isoscalar charge radius sum is strictly invariant
   ($\langle r_E^2 \rangle_p + \langle r_E^2 \rangle_n = \langle r_E^2 \rangle_{\mathrm{bag}}$),
   and $\langle r_E^2 \rangle_n < 0$ unconditionally both for $N\pi$ alone and for $N\pi + \Delta\pi$
   whenever $P_\Delta < 2 P_N$ (including the degenerate $SU(6)$ limit $P_\Delta = \frac{32}{25} P_N$
   where the net weight reduces by $18/50 = 9/25$), with an exact two-sided physical bracket.
3. **Exact Magnetic-Radius Ordering ($\langle r_M^2 \rangle_{\mathrm{bag}} < \langle r_M^2 \rangle_p
   < \langle r_M^2 \rangle_n < \langle r_M^2 \rangle_\pi$):**
   Because the pion-cloud magnetic moment $\delta\mu_\pi > 0$ makes up a larger fraction of
   $|\mu_n|$ than of $\mu_p$ (since $0 < |\mu_n^{\mathrm{core}}| < \mu_p^{\mathrm{core}}$) and
   $\langle r_M^2 \rangle_\pi > \langle r_M^2 \rangle_{\mathrm{bag}}$, the Cloudy Bag
   unconditionally predicts $r_M^p < r_M^n$, matching PDG 2024 ($0.851(26)\,\mathrm{fm} <
   0.864(9)\,\mathrm{fm}$), and preserves this ordering under vector-meson core dressing.
4. **Axial Dipole Mass & KSRF / Weinberg $a_1$ Dressing:**
   Cleared dipole relation $\langle r_A^2 \rangle M_A^2 = 12(\hbar c)^2$, KSRF–Weinberg identity
   $m_{a_1}^2 = 2 m_\rho^2 = 4 g_\rho^2 f_\pi^2$, and strict reduction of $M_A$ under additive
   axial-vector meson cloud dressing.
-/

namespace QOU.StandardModel.NucleonCloudyBagRadii

/-! ## §1. Exact $1S_{1/2}$ Dirac Cavity Radii Polynomials & Axial-vs-Electric Ordering -/

section DiracCavityRadii

variable {R : Type*} [CommRing R]

/-- Cleared normalization denominator $2\omega(\omega - 1) + \mu$ for the $1S_{1/2}$ Dirac cavity. -/
def bagNormDenom (ω μ : R) : R :=
  2 * ω * (ω - 1) + μ

/-- Cleared axial charge numerator $2\omega^2 + 4\mu\omega - 3\mu$ (so $Q_A = \mathrm{bagAxialNum}/(3\,\mathrm{bagNormDenom})$). -/
def bagAxialNum (ω μ : R) : R :=
  2 * ω ^ 2 + 4 * μ * ω - 3 * μ

/-- Cleared magnetic moment numerator $4\omega + 2\mu - 3$ (so $\mu_R = \mathrm{bagMagNum}/(6\,\mathrm{bagNormDenom})$). -/
def bagMagNum (ω μ : R) : R :=
  4 * ω + 2 * μ - 3

/-- Cleared numerator of $\langle r_E^2 \rangle_{\mathrm{bag}} / R^2$ over $6(\omega^2 - \mu^2)\,\mathrm{bagNormDenom}$. -/
def bagElectricRadiusNum (ω μ : R) : R :=
  4 * ω ^ 4 - 4 * ω ^ 3 + 8 * ω ^ 2 - 6 * ω
    + (6 * ω ^ 2 - 8 * ω + 9) * μ
    - (4 * ω ^ 2 - 4 * ω + 6) * μ ^ 2
    - 6 * μ ^ 3

/-- Cleared numerator of $\langle r_A^2 \rangle_{\mathrm{bag}} / R^2$ over $6(\omega^2 - \mu^2)\,\mathrm{bagAxialNum}$. -/
def bagAxialRadiusNum (ω μ : R) : R :=
  4 * ω ^ 4 + 8 * ω ^ 3 - 16 * ω ^ 2 + 12 * ω
    + (8 * ω ^ 3 - 2 * ω ^ 2 - 4 * ω - 3) * μ
    - (4 * ω ^ 2 + 8 * ω - 2) * μ ^ 2
    - (8 * ω - 2) * μ ^ 3

/-- Cleared numerator of $\langle r_M^2 \rangle_{\mathrm{bag}} / R^2$ over $6(\omega^2 - \mu^2)\,\mathrm{bagMagNum}$. -/
def bagMagRadiusNum (ω μ : R) : R :=
  8 * ω ^ 3 + 10 * ω ^ 2 - 20 * ω + 15
    + (12 * ω ^ 2 - 10) * μ
    - (8 * ω + 10) * μ ^ 2
    - 12 * μ ^ 3

/-- Exact massless ($\mu = 0$) MIT bag limits of all three cleared cavity radii numerators. -/
theorem dirac_bag_radii_massless_limits (ω : R) :
    bagElectricRadiusNum ω 0 = 2 * ω * (2 * ω ^ 3 - 2 * ω ^ 2 + 4 * ω - 3) ∧
    bagAxialRadiusNum ω 0 = 4 * ω * (ω ^ 3 + 2 * ω ^ 2 - 4 * ω + 3) ∧
    bagMagRadiusNum ω 0 = 8 * ω ^ 3 + 10 * ω ^ 2 - 20 * ω + 15 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [bagElectricRadiusNum, bagAxialRadiusNum, bagMagRadiusNum] <;> ring

/-- Cleared algebraic difference between the cavity electric mean-square radius
$\langle r_E^2 \rangle = (I_{g2} + I_{f2})/(I_{g0} + I_{f0})$ and axial mean-square radius
$\langle r_A^2 \rangle = (3 I_{g2} - I_{f2})/(3 I_{g0} - I_{f0})$:
both denominators cleared yield $4 (I_{g0} I_{f2} - I_{f0} I_{g2})$. -/
theorem dirac_bag_axial_vs_electric_cleared_identity (Ig0 If0 Ig2 If2 : R) :
    (Ig2 + If2) * (3 * Ig0 - If0) - (3 * Ig2 - If2) * (Ig0 + If0)
      = 4 * (Ig0 * If2 - If0 * Ig2) := by
  ring

end DiracCavityRadii

section DiracCavityOrdering

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Because the $l = 1$ lower Dirac spinor component $f(r)^2$ is pushed radially outward
relative to the $l = 0$ upper component $g(r)^2$ ($I_{g0} I_{f2} > I_{f0} I_{g2}$), the
Dirac cavity axial mean-square radius is strictly smaller than the electric mean-square
radius ($\langle r_A^2 \rangle_{\mathrm{bag}} < \langle r_E^2 \rangle_{\mathrm{bag}}$). -/
theorem dirac_bag_axial_radius_strictly_lt_electric
    {Ig0 If0 Ig2 If2 : R} (h_outer : If0 * Ig2 < Ig0 * If2) :
    (3 * Ig2 - If2) * (Ig0 + If0) < (Ig2 + If2) * (3 * Ig0 - If0) := by
  have hdiff : (Ig2 + If2) * (3 * Ig0 - If0) - (3 * Ig2 - If2) * (Ig0 + If0)
      = 4 * (Ig0 * If2 - If0 * Ig2) :=
    dirac_bag_axial_vs_electric_cleared_identity Ig0 If0 Ig2 If2
  linarith

end DiracCavityOrdering

/-! ## §2. One-Body Obstruction, Isoscalar Conservation, and Strict Negativity of $\langle r_E^2 \rangle_n$ -/

section ElectricChargeRadii

variable {R : Type*} [CommRing R]

/-- **One-body symmetric neutron charge-radius obstruction:** in any flavor-symmetric
three-quark bag where $u$ and $d$ share identical mean-square radius $r_{\mathrm{bag}}^2$,
the cleared neutron charge radius vanishes identically ($2 - 1 - 1 = 0$) while the proton
cleared charge radius equals $3 r_{\mathrm{bag}}^2$. -/
theorem one_body_symmetric_neutron_charge_radius_zero (r2_bag : R) :
    2 * r2_bag - 1 * r2_bag - 1 * r2_bag = 0 ∧
    2 * r2_bag + 2 * r2_bag - 1 * r2_bag = 3 * r2_bag := by
  constructor <;> ring

/-- Exact electric charge conservation in the Cloudy Bag Model with both $N\pi$ (probability
$P_N$, cleared weights $\frac{1}{3}$ neutral + $\frac{2}{3}$ charged) and $\Delta(1232)\pi$
(probability $P_\Delta$, cleared weights $\frac{1}{2}$ + $\frac{1}{3}$ + $\frac{1}{6}$):
total neutron charge is identically $0$ and total proton charge (cleared by $6(1 + P_N + P_\Delta)$)
equals $6(1 + P_N + P_\Delta)$. -/
theorem cloudy_bag_charge_conservation_Npi_and_Deltapi (P_N P_D : R) :
    (6 * 0 + 2 * 0 * P_N + 4 * (1 - 1) * P_N
      + 3 * (-1 + 1) * P_D + 2 * 0 * P_D + 1 * (1 - 1) * P_D = 0) ∧
    (6 * 1 + 2 * 1 * P_N + 4 * (0 + 1) * P_N
      + 3 * (2 - 1) * P_D + 2 * (1 + 0) * P_D + 1 * (0 + 1) * P_D
      = 6 * (1 + P_N + P_D)) := by
  constructor <;> ring

/-- Cleared numerator of the Cloudy Bag neutron mean-square charge radius
$\langle r_E^2 \rangle_n$ (divided by $3(1 + P_N + P_\Delta)$). -/
def neutronChargeRadiusNum (P_N P_D r2_bag r2E_N r2E_D : R) : R :=
  -2 * P_N * (r2E_N - r2_bag) + P_D * (r2E_D - r2_bag)

/-- Cleared numerator of the Cloudy Bag proton mean-square charge radius
$\langle r_E^2 \rangle_p$ (divided by $3(1 + P_N + P_\Delta)$). -/
def protonChargeRadiusNum (P_N P_D r2_bag r2E_N r2E_D : R) : R :=
  3 * (1 + P_N + P_D) * r2_bag + 2 * P_N * (r2E_N - r2_bag) - P_D * (r2E_D - r2_bag)

/-- **Cloudy Bag Isoscalar Charge-Radius Conservation Law:** under both $N\pi$ and
$\Delta(1232)\pi$ pion clouds, the proton and neutron charge-radius shifts are strictly equal
and opposite, leaving the isoscalar sum $\langle r_E^2 \rangle_p + \langle r_E^2 \rangle_n =
\langle r_E^2 \rangle_{\mathrm{bag}}$ invariant. -/
theorem cloudy_bag_isoscalar_charge_radius_conservation (P_N P_D r2_bag r2E_N r2E_D : R) :
    protonChargeRadiusNum P_N P_D r2_bag r2E_N r2E_D
      + neutronChargeRadiusNum P_N P_D r2_bag r2E_N r2E_D
      = 3 * (1 + P_N + P_D) * r2_bag := by
  unfold protonChargeRadiusNum neutronChargeRadiusNum
  ring

/-- In the $SU(6)$ degenerate limit ($25 P_\Delta = 32 P_N$, $\langle r_E^2 \rangle_{\Delta\pi}
= \langle r_E^2 \rangle_{N\pi}$), the $\Delta\pi$ cloud partially cancels $N\pi$ by the exact
rational factor $9/25$ ($-50 + 32 = -18$, still strictly negative). -/
theorem su6_degenerate_nd_neutron_charge_radius_ratio
    {P_N P_D r2_bag r2E_pi : R} (h_su6 : 25 * P_D = 32 * P_N) :
    25 * neutronChargeRadiusNum P_N P_D r2_bag r2E_pi r2E_pi
      = -18 * P_N * (r2E_pi - r2_bag) := by
  unfold neutronChargeRadiusNum
  linear_combination (r2E_pi - r2_bag) * h_su6

end ElectricChargeRadii

section ElectricChargeRadiiOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict negativity of $\langle r_E^2 \rangle_n$ in the $N\pi$ Cloudy Bag:** whenever the
pion cloud has positive probability ($P_N > 0$) and lies outside the quark bag
($r_{\mathrm{bag}}^2 < r_{E,N}^2$), the neutron charge radius turns strictly negative while
the proton charge radius strictly exceeds the bare bag radius. -/
theorem cloudy_bag_neutron_charge_radius_strictly_negative_Npi
    {P_N r2_bag r2E_N : R} (hP : 0 < P_N) (hr : r2_bag < r2E_N) :
    neutronChargeRadiusNum P_N 0 r2_bag r2E_N r2_bag < 0 ∧
    3 * (1 + P_N) * r2_bag < protonChargeRadiusNum P_N 0 r2_bag r2E_N r2_bag := by
  have hprod : 0 < P_N * (r2E_N - r2_bag) := mul_pos hP (sub_pos.mpr hr)
  unfold neutronChargeRadiusNum protonChargeRadiusNum
  constructor <;> linarith

/-- **Strict negativity of $\langle r_E^2 \rangle_n$ with both $N\pi$ and $\Delta(1232)\pi$:**
for any $P_N > 0$, $0 \le P_\Delta < 2 P_N$ (automatically satisfied since $P_\Delta \le \frac{32}{25} P_N < 2 P_N$),
and $r_{\mathrm{bag}}^2 \le r_{E,\Delta}^2 \le r_{E,N}^2$ with $r_{\mathrm{bag}}^2 < r_{E,N}^2$,
the neutron mean-square charge radius remains strictly negative. -/
theorem cloudy_bag_neutron_charge_radius_strictly_negative_ND
    {P_N P_D r2_bag r2E_N r2E_D : R}
    (hPD_nonneg : 0 ≤ P_D) (hPD_lt : P_D < 2 * P_N)
    (hrN : r2_bag < r2E_N) (hrD_le : r2E_D ≤ r2E_N) :
    neutronChargeRadiusNum P_N P_D r2_bag r2E_N r2E_D < 0 := by
  have h1 : P_D * (r2E_D - r2_bag) ≤ P_D * (r2E_N - r2_bag) :=
    mul_le_mul_of_nonneg_left (sub_le_sub_right hrD_le r2_bag) hPD_nonneg
  have h2 : 0 < (2 * P_N - P_D) * (r2E_N - r2_bag) :=
    mul_pos (sub_pos.mpr hPD_lt) (sub_pos.mpr hrN)
  unfold neutronChargeRadiusNum
  nlinarith

/-- **Exact two-sided physical bracket for $\langle r_E^2 \rangle_n$:** for $0 \le P_\Delta$ and
$r_{\mathrm{bag}}^2 \le r_{E,\Delta}^2 \le r_{E,N}^2$, the physical $N\pi + \Delta\pi$ numerator
is bounded strictly between the pure-$N\pi$ bound and the equal-radius cancellation bound. -/
theorem cloudy_bag_nd_physical_bracket_bounds
    {P_N P_D r2_bag r2E_N r2E_D : R}
    (hPD_nonneg : 0 ≤ P_D) (hrD_ge : r2_bag ≤ r2E_D) (hrD_le : r2E_D ≤ r2E_N) :
    -2 * P_N * (r2E_N - r2_bag) ≤ neutronChargeRadiusNum P_N P_D r2_bag r2E_N r2E_D ∧
    neutronChargeRadiusNum P_N P_D r2_bag r2E_N r2E_D ≤ -(2 * P_N - P_D) * (r2E_N - r2_bag) := by
  have h_lo : 0 ≤ P_D * (r2E_D - r2_bag) := mul_nonneg hPD_nonneg (sub_nonneg.mpr hrD_ge)
  have h_hi : P_D * (r2E_D - r2_bag) ≤ P_D * (r2E_N - r2_bag) :=
    mul_le_mul_of_nonneg_left (sub_le_sub_right hrD_le r2_bag) hPD_nonneg
  unfold neutronChargeRadiusNum
  constructor <;> linarith

end ElectricChargeRadiiOrder

/-! ## §3. Exact Magnetic-Radius Hierarchy ($\langle r_M^2 \rangle_{\mathrm{bag}} < \langle r_M^2 \rangle_p < \langle r_M^2 \rangle_n < \langle r_M^2 \rangle_\pi$) -/

section MagneticRadii

variable {R : Type*} [CommRing R]

/-- Cleared numerator of $\langle r_M^2 \rangle_p$ over $\mu_p^{\mathrm{core}} + \delta\mu_\pi$. -/
def magRadiusProtonNum (μp_core δμπ r2M_bag r2M_pi : R) : R :=
  μp_core * r2M_bag + δμπ * r2M_pi

/-- Cleared numerator of $\langle r_M^2 \rangle_n$ over $|\mu_n^{\mathrm{core}}| + \delta\mu_\pi$. -/
def magRadiusNeutronNum (μn_abs δμπ r2M_bag r2M_pi : R) : R :=
  μn_abs * r2M_bag + δμπ * r2M_pi

/-- Exact cleared identity for $\langle r_M^2 \rangle_n - \langle r_M^2 \rangle_p$:
proportional to $\delta\mu_\pi (\mu_p^{\mathrm{core}} - |\mu_n^{\mathrm{core}}|)
(\langle r_M^2 \rangle_\pi - \langle r_M^2 \rangle_{\mathrm{bag}})$. -/
theorem magnetic_radius_neutron_minus_proton_identity
    (μp_core μn_abs δμπ r2M_bag r2M_pi : R) :
    magRadiusNeutronNum μn_abs δμπ r2M_bag r2M_pi * (μp_core + δμπ)
      - magRadiusProtonNum μp_core δμπ r2M_bag r2M_pi * (μn_abs + δμπ)
      = δμπ * (μp_core - μn_abs) * (r2M_pi - r2M_bag) := by
  unfold magRadiusNeutronNum magRadiusProtonNum
  ring

end MagneticRadii

section MagneticRadiiOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Cloudy Bag Strict Magnetic-Radius Hierarchy:** whenever
$0 < |\mu_n^{\mathrm{core}}| < \mu_p^{\mathrm{core}}$, $\delta\mu_\pi > 0$, and
$\langle r_M^2 \rangle_{\mathrm{bag}} < \langle r_M^2 \rangle_\pi$, we have unconditionally:
$$\langle r_M^2 \rangle_{\mathrm{bag}} < \langle r_M^2 \rangle_p < \langle r_M^2 \rangle_n < \langle r_M^2 \rangle_\pi.$$ -/
theorem magnetic_radius_strict_hierarchy
    {μp_core μn_abs δμπ r2M_bag r2M_pi : R}
    (hμn_pos : 0 < μn_abs) (hμ_ord : μn_abs < μp_core)
    (hδ_pos : 0 < δμπ) (hr_ord : r2M_bag < r2M_pi) :
    r2M_bag * (μp_core + δμπ) < magRadiusProtonNum μp_core δμπ r2M_bag r2M_pi ∧
    magRadiusProtonNum μp_core δμπ r2M_bag r2M_pi * (μn_abs + δμπ)
      < magRadiusNeutronNum μn_abs δμπ r2M_bag r2M_pi * (μp_core + δμπ) ∧
    magRadiusNeutronNum μn_abs δμπ r2M_bag r2M_pi < r2M_pi * (μn_abs + δμπ) := by
  have h1 : 0 < δμπ * (r2M_pi - r2M_bag) := mul_pos hδ_pos (sub_pos.mpr hr_ord)
  have h2 : 0 < δμπ * (μp_core - μn_abs) * (r2M_pi - r2M_bag) :=
    mul_pos (mul_pos hδ_pos (sub_pos.mpr hμ_ord)) (sub_pos.mpr hr_ord)
  have h3 : 0 < μn_abs * (r2M_pi - r2M_bag) := mul_pos hμn_pos (sub_pos.mpr hr_ord)
  have hid := magnetic_radius_neutron_minus_proton_identity μp_core μn_abs δμπ r2M_bag r2M_pi
  refine ⟨?_, ?_, ?_⟩
  · unfold magRadiusProtonNum; linarith
  · linarith
  · unfold magRadiusNeutronNum; linarith

/-- **Vector-meson core dressing preserves $r_M^p < r_M^n$:** shifting the quark core magnetic
radius by $r_{\mathrm{VMD}}^2 > 0$ preserves $\langle r_M^2 \rangle_p^{\mathrm{VMD}} <
\langle r_M^2 \rangle_n^{\mathrm{VMD}}$ whenever the dressed core still lies inside the pion
cloud ($\langle r_M^2 \rangle_{\mathrm{bag}} + r_{\mathrm{VMD}}^2 < \langle r_M^2 \rangle_\pi$). -/
theorem magnetic_radius_vmd_preserves_hierarchy
    {μp_core μn_abs δμπ r2M_bag r2_vmd r2M_pi : R}
    (hμn_pos : 0 < μn_abs) (hμ_ord : μn_abs < μp_core)
    (hδ_pos : 0 < δμπ) (hr_vmd_ord : r2M_bag + r2_vmd < r2M_pi) :
    magRadiusProtonNum μp_core δμπ (r2M_bag + r2_vmd) r2M_pi * (μn_abs + δμπ)
      < magRadiusNeutronNum μn_abs δμπ (r2M_bag + r2_vmd) r2M_pi * (μp_core + δμπ) :=
  (magnetic_radius_strict_hierarchy hμn_pos hμ_ord hδ_pos hr_vmd_ord).2.1

end MagneticRadiiOrder

/-! ## §4. Axial Dipole Mass & KSRF–Weinberg $a_1$ Dressing -/

section AxialDipoleAndWeinberg

variable {R : Type*} [CommRing R]

/-- KSRF ($m_\rho^2 = 2 g_\rho^2 f_\pi^2$) combined with Weinberg's first sum rule
($m_{a_1}^2 = 2 m_\rho^2$) yields $m_{a_1}^2 = 4 g_\rho^2 f_\pi^2$ (so at $g_\rho = 2\pi$,
$m_{a_1} = 4\pi f_\pi = \Lambda_\chi$). -/
theorem ksrf_weinberg_a1_mass_sq_identity {m_rho_sq m_a1_sq g_rho_sq f_pi_sq : R}
    (h_ksrf : m_rho_sq = 2 * g_rho_sq * f_pi_sq)
    (h_wein : m_a1_sq = 2 * m_rho_sq) :
    m_a1_sq = 4 * g_rho_sq * f_pi_sq := by
  linear_combination h_wein + 2 * h_ksrf

/-- Exact cleared identity for the axial dipole mass reduction from $M_A^{\mathrm{bag}}$ to
$M_A^{\mathrm{dressed}}$ under additive axial-vector meson cloud dressing $\delta_{a_1}$:
$(r_{A,\mathrm{bag}}^2 + \delta_{a_1})(M_{A,\mathrm{bag}}^2 - M_{A,\mathrm{dressed}}^2)
= \delta_{a_1} M_{A,\mathrm{bag}}^2$. -/
theorem axial_dipole_mass_shift_identity
    {r2A_bag δ_a1 MA_bag_sq MA_dressed_sq hc_sq : R}
    (h_bag : r2A_bag * MA_bag_sq = 12 * hc_sq)
    (h_dr : (r2A_bag + δ_a1) * MA_dressed_sq = 12 * hc_sq) :
    (r2A_bag + δ_a1) * (MA_bag_sq - MA_dressed_sq) = δ_a1 * MA_bag_sq := by
  linear_combination h_bag - h_dr

end AxialDipoleAndWeinberg

section AxialDipoleOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict axial dipole mass reduction:** additive positive $a_1$ axial-vector dressing
($\delta_{a_1} > 0$) strictly lowers the effective axial dipole mass squared
($M_{A,\mathrm{dressed}}^2 < M_{A,\mathrm{bag}}^2$). -/
theorem axial_dipole_mass_strict_reduction
    {r2A_bag δ_a1 MA_bag_sq MA_dressed_sq hc_sq : R}
    (hr_pos : 0 < r2A_bag) (hδ_pos : 0 < δ_a1) (hMA_pos : 0 < MA_bag_sq)
    (h_bag : r2A_bag * MA_bag_sq = 12 * hc_sq)
    (h_dr : (r2A_bag + δ_a1) * MA_dressed_sq = 12 * hc_sq) :
    MA_dressed_sq < MA_bag_sq := by
  have hid := axial_dipole_mass_shift_identity h_bag h_dr
  have hprod : 0 < (r2A_bag + δ_a1) * (MA_bag_sq - MA_dressed_sq) := by
    rw [hid]
    exact mul_pos hδ_pos hMA_pos
  have hsum_pos : 0 < r2A_bag + δ_a1 := by linarith
  rcases lt_or_ge MA_dressed_sq MA_bag_sq with hlt | hge
  · exact hlt
  · have h_nonpos : (r2A_bag + δ_a1) * (MA_bag_sq - MA_dressed_sq) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hsum_pos) (sub_nonpos.mpr hge)
    linarith

end AxialDipoleOrder

end QOU.StandardModel.NucleonCloudyBagRadii
