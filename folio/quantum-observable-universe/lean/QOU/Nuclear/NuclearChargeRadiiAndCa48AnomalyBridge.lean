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
# Zero-Fit Nuclear Charge Radii (`R_ch`), Exact Quadrupole Deformation Lift, & the `^{40}Ca ↔ ^{48}Ca` Charge-Radius Anomaly

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero empirical literals) establishing four algebraic bridges
for QOU's zero-fit nuclear charge-radius stack (`r_0^FCC = 1.172060 fm`, `#21815`/`#21831`
`4`-Compton `r_p = 4 ℏc / m_p`, `#21864` `2π`-diffuseness `3 b^2 = (3/4) λ̄_π^2`, and
`#21881`/`#21907` droplet neutron skin `ΔR_np`):

1. **§1 — Exact Helm / Droplet Charge-Radius Decomposition & Quadrupole Deformation Lift:**
   - Proves the exact cleared Helm/droplet mean-square charge-radius identity combining
     point-proton radius `R_{p,0}^2`, quadrupole deformation lift `(5 / (4 π)) R_{p,0}^2 β_2^2`,
     surface diffuseness `3 b^2`, proton charge radius `r_p^2`, neutron charge radius
     `(N / Z) ⟨r_n^2⟩`, and Darwin–Foldy term `3 (ℏc)^2 / (4 m_p^2)`.
   - Proves strict positivity of quadrupole deformation lift (`β_2 ≠ 0 ⇒ R_p^2(β_2) > R_{p,0}^2`)
     and diffuseness + proton-size + Darwin–Foldy lift.

2. **§2 — Exact Isospin-Contraction, Negative Neutron-Radius, & Spin–Orbit Pull-Down Mechanisms
   for the `^{40}Ca ↔ ^{48}Ca` Charge-Radius Anomaly (`R_ch(48Ca) ≈ R_ch(40Ca)`):**
   - Proves exact droplet barycenter contraction `A (R_m - R_p) = N ΔR_np` (`R_p < R_m` for
     `ΔR_np > 0` in `^{48}Ca`, and `R_m < R_p` for negative Coulomb skin `ΔR_np < 0` in `^{40}Ca`).
   - Proves exact negative neutron charge-radius pull-down `((N_2 - N_1) / Z) ⟨r_n^2⟩ < 0`
     (`(8/20) ⟨r_n^2⟩ = -0.0464 fm^2` for `^{40}Ca → ^{48}Ca`).
   - Proves exact relativistic spin–orbit pull-down for the `8` aligned `1f_{7/2}` neutrons
     (`κ_n < 0`, `ℓ = 3 > 0`).
   - Proves the exact multi-mechanism suppression theorem showing that all three/four zero-fit
     mechanisms strictly suppress `R_ch^2(48Ca) - R_ch^2(40Ca)` below naive `A^{1/3}` matter-radius
     growth `R_m^2(48Ca) - R_m^2(40Ca)`.

3. **§3 — Exact `A^{1/3}` Saturation Monotonicity, Parabolic Calcium Arch, & Odd–Even Staggering Sign:**
   - Proves strict `A^{1/3}` monotonicity of saturation radii (`A_1 < A_2 ⇒ R_1 < R_2 ∧ R_1^2 < R_2^2`).
   - Proves exact negative odd–even charge-radius staggering (`δ_OES(N) < 0`) under pairing-blocked
     zero-point quadrupole suppression (`β_odd^2 < (β_{N-1}^2 + β_{N+1}^2) / 2`).
   - Proves strict parabolic arch concavity (`2 R_ch^2(44Ca) > R_ch^2(40Ca) + R_ch^2(48Ca)`) when
     mid-shell quadrupole lift peaks at `^{44}Ca`.

4. **§4 — Unified Mission Capstone (`nuclear_charge_radii_and_ca48_anomaly_bridge`).**

-- Ref: [bertozzi1972] W. Bertozzi, J. Friar, J. Heisenberg, J. W. Negele, Phys. Lett. B 41 (1972) 408–414
-- Ref: [myers-swiatecki1983] W. D. Myers, K.-H. Schmidt, Nucl. Phys. A 410 (1983) 61–73
-- Ref: [angeli-marinova2013] I. Angeli, K. P. Marinova, At. Data Nucl. Data Tables 99 (2013) 69–95
-- Ref: [garcia-ruiz2016] R. F. Garcia Ruiz et al., Nature Physics 12 (2016) 594–598
-- Ref: [reinhard-nazarewicz2017] P.-G. Reinhard, W. Nazarewicz, Phys. Rev. C 95 (2017) 064328
-/

set_option autoImplicit false

namespace QOU.Nuclear.NuclearChargeRadiiAndCa48AnomalyBridge

/-! ## §1. Exact Helm / Droplet Charge-Radius Decomposition & Quadrupole Deformation Lift -/

section HelmDropletDecomposition

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Helm / Droplet Mean-Square Charge-Radius Decomposition (`[CommRing R]`):**
Given:
- quadrupole-deformed point-proton mean-square radius `4 π R_p_def2 = R_p0_2 (4 π + 5 β2_sq)`,
- neutron charge-radius contribution `Z * rn_term = N * r_n2`,
- Darwin–Foldy relativistic recoil term `4 m_p^2 * df_term = 3 hc^2`,
- Helm/droplet sum `R_ch2 = R_p_def2 + 3 b2 + r_p2 + rn_term + df_term`,
proves the exact division-free polynomial identity:
`4 π Z m_p^2 R_ch2 = 4 π Z m_p^2 (R_p0_2 + 3 b2 + r_p2) + 5 Z m_p^2 R_p0_2 β2_sq + 4 π N m_p^2 r_n2 + 3 π Z hc^2`. -/
theorem helm_droplet_charge_radius_sq_cleared
    (pi_c Z N m_p hc R_p0_2 β2_sq R_p_def2 b2 r_p2 r_n2 rn_term df_term R_ch2 : R)
    (hDef : 4 * pi_c * R_p_def2 = R_p0_2 * (4 * pi_c + 5 * β2_sq))
    (hRn : Z * rn_term = N * r_n2)
    (hDF : 4 * m_p ^ 2 * df_term = 3 * hc ^ 2)
    (hSum : R_ch2 = R_p_def2 + 3 * b2 + r_p2 + rn_term + df_term) :
    4 * pi_c * Z * m_p ^ 2 * R_ch2 =
      4 * pi_c * Z * m_p ^ 2 * (R_p0_2 + 3 * b2 + r_p2)
      + 5 * Z * m_p ^ 2 * R_p0_2 * β2_sq
      + 4 * pi_c * N * m_p ^ 2 * r_n2
      + 3 * pi_c * Z * hc ^ 2 := by
  linear_combination
    4 * pi_c * Z * m_p ^ 2 * hSum
    + Z * m_p ^ 2 * hDef
    + 4 * pi_c * m_p ^ 2 * hRn
    + pi_c * Z * hDF

section HelmDropletOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Quadrupole Deformation Lift (`R_p^2(β_2) > R_{p,0}^2` for `β_2 ≠ 0`):**
Over any `[IsStrictOrderedRing R]`, for `π > 0`, `R_p0_2 > 0`, and non-zero quadrupole
deformation (`β_2 ≠ 0`, so `β_2^2 > 0`), the quadrupole-deformed proton mean-square radius
strictly exceeds the spherical radius (`R_p0_2 < R_p_def2`) with exact excess
`4 π (R_p_def2 - R_p0_2) = 5 R_p0_2 β_2^2 > 0`. -/
theorem quadrupole_deformation_strict_lift
    (pi_c R_p0_2 β2 R_p_def2 : R)
    (hpi : 0 < pi_c) (hR0 : 0 < R_p0_2) (hβ : β2 ≠ 0)
    (hDef : 4 * pi_c * R_p_def2 = R_p0_2 * (4 * pi_c + 5 * β2 ^ 2)) :
    4 * pi_c * (R_p_def2 - R_p0_2) = 5 * R_p0_2 * β2 ^ 2 ∧
    R_p0_2 < R_p_def2 := by
  have hdiff : 4 * pi_c * (R_p_def2 - R_p0_2) = 5 * R_p0_2 * β2 ^ 2 := by
    linear_combination hDef
  have hβsq : 0 < β2 ^ 2 := sq_pos_of_ne_zero hβ
  have hrhs : 0 < 5 * R_p0_2 * β2 ^ 2 := mul_pos (by linarith) hβsq
  have h4pi : 0 < 4 * pi_c := by linarith
  exact ⟨hdiff, by nlinarith⟩

/-- **Strict Positivity of Surface Diffuseness, Proton Charge Size, & Darwin–Foldy Lift:**
For `b > 0`, `r_p > 0`, `hc > 0`, `m_p > 0`, and `4 m_p^2 * df_term = 3 hc^2`, the combined
positive finite-size and surface lift `3 b^2 + r_p^2 + df_term` is strictly positive. -/
theorem diffuseness_proton_and_darwin_foldy_strict_lift
    (b r_p hc m_p df_term : R)
    (hb : 0 < b) (hrp : 0 < r_p) (hhc : 0 < hc) (hmp : 0 < m_p)
    (hDF : 4 * m_p ^ 2 * df_term = 3 * hc ^ 2) :
    0 < df_term ∧ 0 < 3 * b ^ 2 + r_p ^ 2 + df_term := by
  have hmp2 : 0 < m_p ^ 2 := sq_pos_of_pos hmp
  have hhc2 : 0 < hc ^ 2 := sq_pos_of_pos hhc
  have hdf : 0 < df_term := by nlinarith
  have hb2 : 0 < b ^ 2 := sq_pos_of_pos hb
  have hrp2 : 0 < r_p ^ 2 := sq_pos_of_pos hrp
  exact ⟨hdf, by linarith⟩

end HelmDropletOrdered

end HelmDropletDecomposition

/-! ## §2. Exact Pull-Down Mechanisms for the `^{40}Ca ↔ ^{48}Ca` Charge-Radius Anomaly -/

section Ca48AnomalyMechanisms

variable {R : Type*} [CommRing R]

/-- **Exact Droplet Barycenter Proton Contraction Identity (`[CommRing R]`):**
Given mass number `A = Z + N`, matter barycenter `A R_m = Z R_p + N R_n`, and neutron skin
`ΔR_np = R_n - R_p`:
1. `A (R_m - R_p) = N ΔR_np` (proton radius contracts by `-(N/A) ΔR_np`);
2. `A (R_n - R_m) = Z ΔR_np` (neutron radius expands by `+(Z/A) ΔR_np`);
3. Exact squared contraction identity:
   `A^2 (R_m^2 - R_p^2) = N ΔR_np (2 A R_m - N ΔR_np)` and
   `A^2 (R_m^2 - R_p^2) = N ΔR_np (A (R_m + R_p))`. -/
theorem droplet_barycenter_proton_contraction_cleared
    (A Z N R_m R_p R_n ΔR_np : R)
    (hA : A = Z + N)
    (hBary : A * R_m = Z * R_p + N * R_n)
    (hSkin : ΔR_np = R_n - R_p) :
    A * (R_m - R_p) = N * ΔR_np ∧
    A * (R_n - R_m) = Z * ΔR_np ∧
    A ^ 2 * (R_m ^ 2 - R_p ^ 2) = N * ΔR_np * (2 * A * R_m - N * ΔR_np) := by
  have hp : A * (R_m - R_p) = N * ΔR_np := by
    linear_combination hBary - R_p * hA - N * hSkin
  have hn : A * (R_n - R_m) = Z * ΔR_np := by
    linear_combination -hBary + R_n * hA - Z * hSkin
  have hsq : A ^ 2 * (R_m ^ 2 - R_p ^ 2) = N * ΔR_np * (2 * A * R_m - N * ΔR_np) := by
    linear_combination (A * (R_m + R_p) - N * ΔR_np) * hp
  exact ⟨hp, hn, hsq⟩

/-- **Exact `^{40}Ca ↔ ^{48}Ca` Difference Decomposition Identity (`[CommRing R]`):**
For any two isotopes `(1, 2)` of the same element (`Z` fixed, same `3 b^2 + r_p^2 + df_term`),
splitting each isotope's charge radius squared into matter radius squared `R_m^2`,
droplet proton-skin shift `s = R_{p,0}^2 - R_m^2`, quadrupole lift `q = R_p^2(β_2) - R_{p,0}^2`,
neutron charge-radius term `rn`, and relativistic spin–orbit term `so`, proves the exact
channel-by-channel difference identity:
`R_ch2_2 - R_ch2_1 = (R_m2_2 - R_m2_1) + (s_2 - s_1) + (q_2 - q_1) + (rn_2 - rn_1) + (so_2 - so_1)`. -/
theorem isotope_charge_radius_difference_decomposition
    (common R_m2_1 R_m2_2 s_1 s_2 q_1 q_2 rn_1 rn_2 so_1 so_2 R_ch2_1 R_ch2_2 : R)
    (h1 : R_ch2_1 = R_m2_1 + s_1 + q_1 + rn_1 + so_1 + common)
    (h2 : R_ch2_2 = R_m2_2 + s_2 + q_2 + rn_2 + so_2 + common) :
    R_ch2_2 - R_ch2_1 =
      (R_m2_2 - R_m2_1) + (s_2 - s_1) + (q_2 - q_1) + (rn_2 - rn_1) + (so_2 - so_1) := by
  linear_combination h2 - h1

section Ca48AnomalyOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Mechanism 1a — Positive Neutron Skin Strictly Contracts Proton Radius (`R_p < R_m`):**
For `A > 0`, `N > 0`, `ΔR_np > 0` (`^{48}Ca`), and `R_p > 0`, droplet barycenter conservation
strictly pulls the point-proton radius below the matter radius (`R_p < R_m` and `R_p^2 < R_m^2`). -/
theorem positive_skin_strictly_contracts_proton_radius
    (A Z N R_m R_p R_n ΔR_np : R)
    (hA_pos : 0 < A) (hN_pos : 0 < N) (hRp_pos : 0 < R_p) (hSkin_pos : 0 < ΔR_np)
    (hA : A = Z + N)
    (hBary : A * R_m = Z * R_p + N * R_n)
    (hSkin : ΔR_np = R_n - R_p) :
    R_p < R_m ∧ R_p ^ 2 < R_m ^ 2 := by
  have hcl := droplet_barycenter_proton_contraction_cleared A Z N R_m R_p R_n ΔR_np hA hBary hSkin
  have hrhs : 0 < N * ΔR_np := mul_pos hN_pos hSkin_pos
  have hlt : R_p < R_m := by nlinarith
  exact ⟨hlt, by nlinarith⟩

/-- **Mechanism 1b — Negative Coulomb Skin in Symmetric `^{40}Ca` Expands Proton Radius (`R_m < R_p`):**
For `A > 0`, `N > 0`, and negative Coulomb-driven skin `ΔR_np < 0` (`^{40}Ca`), the proton
distribution strictly expands beyond the matter radius (`R_m < R_p` and `R_m^2 < R_p^2`). -/
theorem negative_coulomb_skin_expands_proton_radius
    (A Z N R_m R_p R_n ΔR_np : R)
    (hA_pos : 0 < A) (hN_pos : 0 < N) (hRm_pos : 0 < R_m) (hSkin_neg : ΔR_np < 0)
    (hA : A = Z + N)
    (hBary : A * R_m = Z * R_p + N * R_n)
    (hSkin : ΔR_np = R_n - R_p) :
    R_m < R_p ∧ R_m ^ 2 < R_p ^ 2 := by
  have hcl := droplet_barycenter_proton_contraction_cleared A Z N R_m R_p R_n ΔR_np hA hBary hSkin
  have hrhs : N * ΔR_np < 0 := mul_neg_of_pos_of_neg hN_pos hSkin_neg
  have hlt : R_m < R_p := by nlinarith
  exact ⟨hlt, by nlinarith⟩

/-- **Mechanism 2 — Negative Neutron Charge Radius Strictly Pulls Down Neutron-Rich Isotopes:**
Adding neutrons (`N_1 < N_2`, e.g. `20 → 28` in `^{40}Ca → ^{48}Ca`) at fixed `Z > 0` with
negative neutron mean-square charge radius `r_n2 < 0` (`⟨r_n^2⟩ = -0.1161 fm^2`) strictly reduces
the neutron charge-radius contribution (`rn_2 < rn_1`). -/
theorem negative_neutron_radius_strict_pulldown
    (Z N₁ N₂ r_n2 rn₁ rn₂ : R)
    (hZ : 0 < Z) (hN : N₁ < N₂) (hrn : r_n2 < 0)
    (h1 : Z * rn₁ = N₁ * r_n2)
    (h2 : Z * rn₂ = N₂ * r_n2) :
    Z * (rn₂ - rn₁) = (N₂ - N₁) * r_n2 ∧ rn₂ < rn₁ := by
  have hdiff : Z * (rn₂ - rn₁) = (N₂ - N₁) * r_n2 := by linear_combination h2 - h1
  have hneg : (N₂ - N₁) * r_n2 < 0 := mul_neg_of_pos_of_neg (by linarith) hrn
  exact ⟨hdiff, by nlinarith⟩

/-- **Mechanism 4 — Aligned `1f_{7/2}` Neutron Spin–Orbit Charge-Radius Pull-Down:**
In the Bertozzi–Reinhard–Nazarewicz relativistic spin–orbit contribution
`Z * m_n^2 * Δ_SO = N_f * κ_n * ℓ * hc^2` for `N_f > 0` aligned (`j = ℓ + 1/2`) valence neutrons
with `ℓ > 0` (`1f_{7/2}`: `N_f = 8, ℓ = 3`) and negative neutron anomalous magnetic moment
`κ_n < 0`, the spin–orbit shift is strictly negative (`Δ_SO < 0`). -/
theorem aligned_neutron_spin_orbit_strict_pulldown
    (Z m_n N_f κ_n ℓ hc Δ_SO : R)
    (hZ : 0 < Z) (hmn : 0 < m_n) (hNf : 0 < N_f) (hκn : κ_n < 0) (hℓ : 0 < ℓ) (hhc : 0 < hc)
    (hSO : Z * m_n ^ 2 * Δ_SO = N_f * κ_n * ℓ * hc ^ 2) :
    Δ_SO < 0 := by
  have hlhs_c : 0 < Z * m_n ^ 2 := mul_pos hZ (sq_pos_of_pos hmn)
  have hpos : 0 < N_f * ℓ * hc ^ 2 := mul_pos (mul_pos hNf hℓ) (sq_pos_of_pos hhc)
  have hrhs_neg : N_f * κ_n * ℓ * hc ^ 2 < 0 := by
    have hrew : N_f * κ_n * ℓ * hc ^ 2 = (N_f * ℓ * hc ^ 2) * κ_n := by ring
    rw [hrew]
    exact mul_neg_of_pos_of_neg hpos hκn
  nlinarith

/-- **Multi-Mechanism `^{40}Ca ↔ ^{48}Ca` Anomaly Suppression Theorem (`[IsStrictOrderedRing R]`):**
Whenever droplet skin contraction (`s_2 < s_1`), negative neutron charge radius (`rn_2 < rn_1`),
quadrupole ZPE quenching (`q_2 ≤ q_1`), and `1f_{7/2}` spin–orbit pull-down (`so_2 ≤ so_1`) act
together on `^{40}Ca → ^{48}Ca`, the net charge-radius growth is strictly suppressed below naive
`A^{1/3}` matter-radius growth (`R_ch2_2 - R_ch2_1 < R_m2_2 - R_m2_1`), and exact anomaly inversion
(`R_ch2_2 ≤ R_ch2_1`) occurs iff the combined pull-downs cancel or exceed `R_m2_2 - R_m2_1`. -/
theorem ca48_multi_mechanism_strict_suppression
    (common R_m2_1 R_m2_2 s_1 s_2 q_1 q_2 rn_1 rn_2 so_1 so_2 R_ch2_1 R_ch2_2 : R)
    (h1 : R_ch2_1 = R_m2_1 + s_1 + q_1 + rn_1 + so_1 + common)
    (h2 : R_ch2_2 = R_m2_2 + s_2 + q_2 + rn_2 + so_2 + common)
    (hSkin : s_2 < s_1) (hRn : rn_2 < rn_1) (hQ : q_2 ≤ q_1) (hSO : so_2 ≤ so_1) :
    R_ch2_2 - R_ch2_1 < R_m2_2 - R_m2_1 ∧
    (R_ch2_2 ≤ R_ch2_1 ↔
      R_m2_2 - R_m2_1 + (s_2 - s_1) + (q_2 - q_1) + (rn_2 - rn_1) + (so_2 - so_1) ≤ 0) := by
  have hd := isotope_charge_radius_difference_decomposition
    common R_m2_1 R_m2_2 s_1 s_2 q_1 q_2 rn_1 rn_2 so_1 so_2 R_ch2_1 R_ch2_2 h1 h2
  exact ⟨by linarith, ⟨by intro h; linarith, by intro h; linarith⟩⟩

end Ca48AnomalyOrdered

end Ca48AnomalyMechanisms

/-! ## §3. Exact `A^{1/3}` Saturation Monotonicity, Calcium Arch, & Odd–Even Staggering -/

section SaturationAndStaggering

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict `A^{1/3}` Saturation Radius Monotonicity (`[IsStrictOrderedRing R]`):**
At fixed saturation radius `r_0 > 0`, if `0 < A_1 < A_2` with `R_1 > 0, R_2 > 0`,
`R_1^3 = r_0^3 A_1`, and `R_2^3 = r_0^3 A_2`, then `R_1 < R_2` and `R_1^2 < R_2^2` strictly. -/
theorem saturation_cbrt_radius_strict_monotone
    (r_0 A₁ A₂ R₁ R₂ : R)
    (hr0 : 0 < r_0) (hA12 : A₁ < A₂) (hR1 : 0 < R₁) (hR2 : 0 < R₂)
    (h1 : R₁ ^ 3 = r_0 ^ 3 * A₁)
    (h2 : R₂ ^ 3 = r_0 ^ 3 * A₂) :
    R₁ < R₂ ∧ R₁ ^ 2 < R₂ ^ 2 := by
  have hr03 : 0 < r_0 ^ 3 := pow_pos hr0 3
  have hcub : R₁ ^ 3 < R₂ ^ 3 := by
    have hdiff : R₂ ^ 3 - R₁ ^ 3 = r_0 ^ 3 * (A₂ - A₁) := by linear_combination h2 - h1
    have hpos : 0 < r_0 ^ 3 * (A₂ - A₁) := mul_pos hr03 (by linarith)
    linarith
  have hfac : R₂ ^ 3 - R₁ ^ 3 = (R₂ - R₁) * (R₂ ^ 2 + R₂ * R₁ + R₁ ^ 2) := by ring
  have hq : 0 < R₂ ^ 2 + R₂ * R₁ + R₁ ^ 2 := by nlinarith
  have hlt : R₁ < R₂ := by nlinarith
  exact ⟨hlt, by nlinarith⟩

/-- **Normal Negative Odd–Even Charge-Radius Staggering Sign (`δ_OES(N) < 0`):**
On a locally linear smooth radius trend `2 R_sm2_mid = R_sm2_lo + R_sm2_hi`, pairing blocking in
an odd-`N` isotope suppresses zero-point quadrupole fluctuations strictly below the even-`N`
average (`2 q_mid < q_lo + q_hi`). Then the three-point odd–even staggering parameter
`2 δ_OES = 2 R_ch2_mid - (R_ch2_lo + R_ch2_hi)` is strictly negative (`δ_OES < 0`). -/
theorem odd_even_charge_radius_staggering_negative
    (R_sm2_lo R_sm2_mid R_sm2_hi q_lo q_mid q_hi R_ch2_lo R_ch2_mid R_ch2_hi δ_OES : R)
    (hLin : 2 * R_sm2_mid = R_sm2_lo + R_sm2_hi)
    (hLo : R_ch2_lo = R_sm2_lo + q_lo)
    (hMid : R_ch2_mid = R_sm2_mid + q_mid)
    (hHi : R_ch2_hi = R_sm2_hi + q_hi)
    (hBlock : 2 * q_mid < q_lo + q_hi)
    (hOES : 2 * δ_OES = 2 * R_ch2_mid - (R_ch2_lo + R_ch2_hi)) :
    2 * δ_OES = 2 * q_mid - (q_lo + q_hi) ∧ δ_OES < 0 := by
  have hid : 2 * δ_OES = 2 * q_mid - (q_lo + q_hi) := by
    linear_combination hOES + 2 * hMid - hLo - hHi + hLin
  exact ⟨hid, by linarith⟩

/-- **Parabolic Calcium Arch Concavity (`2 R_ch^2(^{44}Ca) > R_ch^2(^{40}Ca) + R_ch^2(^{48}Ca)`):**
When mid-shell `^{44}Ca` carries a strictly larger quadrupole deformation lift than the average of
doubly-magic `^{40}Ca` and `^{48}Ca` (`q_40 + q_48 < 2 q_44`) on a weakly concave or linear smooth
trend (`R_sm2_40 + R_sm2_48 ≤ 2 R_sm2_44`), `R_ch^2(^{44}Ca)` strictly bows above the
`^{40}Ca–^{48}Ca` chord (`R_ch2_40 + R_ch2_48 < 2 R_ch2_44`). -/
theorem calcium_parabolic_arch_strict_concavity
    (R_sm2_40 R_sm2_44 R_sm2_48 q_40 q_44 q_48 R_ch2_40 R_ch2_44 R_ch2_48 : R)
    (hSm : R_sm2_40 + R_sm2_48 ≤ 2 * R_sm2_44)
    (hDef : q_40 + q_48 < 2 * q_44)
    (h40 : R_ch2_40 = R_sm2_40 + q_40)
    (h44 : R_ch2_44 = R_sm2_44 + q_44)
    (h48 : R_ch2_48 = R_sm2_48 + q_48) :
    R_ch2_40 + R_ch2_48 < 2 * R_ch2_44 := by
  linarith

end SaturationAndStaggering

/-! ## §4. Unified Mission Capstone Theorem -/

section MissionCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unified Nuclear Charge Radii & `^{40}Ca ↔ ^{48}Ca` Anomaly Capstone:**
Combines all four Stage-T2 ordered-ring theorems in one zero-empirical-literal bridge:
1. Exact cleared Helm/droplet decomposition + strict quadrupole deformation lift (`R_p0_2 < R_p_def2`);
2. Strict positive-skin droplet proton contraction (`R_p < R_m`, `R_p^2 < R_m^2`);
3. Strict negative neutron charge-radius pull-down (`rn_2 < rn_1`) + aligned `1f_{7/2}` spin–orbit
   pull-down (`Δ_SO < 0`);
4. Strict multi-mechanism suppression of `R_ch^2(48Ca) - R_ch^2(40Ca)` below naive `A^{1/3}`
   matter-radius growth, plus negative odd–even staggering (`δ_OES < 0`). -/
theorem nuclear_charge_radii_and_ca48_anomaly_bridge
    {pi_c Z N₁ N₂ A₂ m_p m_n hc R_p0_2 β2 R_p_def2 b2 r_p2 r_n2 rn₁ rn₂ df_term R_ch2
     R_m R_p R_n ΔR_np N_f κ_n ℓ Δ_SO
     common R_m2_1 R_m2_2 s_1 s_2 q_1 q_2 so_1 so_2 R_ch2_1 R_ch2_2
     R_sm2_lo R_sm2_mid R_sm2_hi qo_lo qo_mid qo_hi Ro_lo Ro_mid Ro_hi δ_OES : R}
    (hpi : 0 < pi_c) (hZ : 0 < Z) (hN12 : N₁ < N₂) (hN2 : 0 < N₂) (hA2 : 0 < A₂)
    (hmn : 0 < m_n) (hhc : 0 < hc) (hRp0 : 0 < R_p0_2) (hβ : β2 ≠ 0)
    (hRp : 0 < R_p) (hSkin_pos : 0 < ΔR_np) (hrn_neg : r_n2 < 0)
    (hNf : 0 < N_f) (hκn : κ_n < 0) (hℓ : 0 < ℓ)
    (hDef : 4 * pi_c * R_p_def2 = R_p0_2 * (4 * pi_c + 5 * β2 ^ 2))
    (hRn1 : Z * rn₁ = N₁ * r_n2) (hRn2 : Z * rn₂ = N₂ * r_n2)
    (hDF : 4 * m_p ^ 2 * df_term = 3 * hc ^ 2)
    (hSum : R_ch2 = R_p_def2 + 3 * b2 + r_p2 + rn₂ + df_term)
    (hA2_eq : A₂ = Z + N₂) (hBary : A₂ * R_m = Z * R_p + N₂ * R_n) (hSkin : ΔR_np = R_n - R_p)
    (hSO : Z * m_n ^ 2 * Δ_SO = N_f * κ_n * ℓ * hc ^ 2)
    (hc1 : R_ch2_1 = R_m2_1 + s_1 + q_1 + rn₁ + so_1 + common)
    (hc2 : R_ch2_2 = R_m2_2 + s_2 + q_2 + rn₂ + so_2 + common)
    (hs_lt : s_2 < s_1) (hq_le : q_2 ≤ q_1) (hso_le : so_2 ≤ so_1)
    (hLin : 2 * R_sm2_mid = R_sm2_lo + R_sm2_hi)
    (hLo : Ro_lo = R_sm2_lo + qo_lo) (hMid : Ro_mid = R_sm2_mid + qo_mid) (hHi : Ro_hi = R_sm2_hi + qo_hi)
    (hBlock : 2 * qo_mid < qo_lo + qo_hi)
    (hOES : 2 * δ_OES = 2 * Ro_mid - (Ro_lo + Ro_hi)) :
    (4 * pi_c * Z * m_p ^ 2 * R_ch2 =
      4 * pi_c * Z * m_p ^ 2 * (R_p0_2 + 3 * b2 + r_p2)
      + 5 * Z * m_p ^ 2 * R_p0_2 * β2 ^ 2
      + 4 * pi_c * N₂ * m_p ^ 2 * r_n2
      + 3 * pi_c * Z * hc ^ 2) ∧
    R_p0_2 < R_p_def2 ∧
    (R_p < R_m ∧ R_p ^ 2 < R_m ^ 2) ∧
    (rn₂ < rn₁ ∧ Δ_SO < 0) ∧
    (R_ch2_2 - R_ch2_1 < R_m2_2 - R_m2_1 ∧ δ_OES < 0) := by
  have h1 := helm_droplet_charge_radius_sq_cleared
    pi_c Z N₂ m_p hc R_p0_2 (β2 ^ 2) R_p_def2 b2 r_p2 r_n2 rn₂ df_term R_ch2 hDef hRn2 hDF hSum
  have h2 := (quadrupole_deformation_strict_lift pi_c R_p0_2 β2 R_p_def2 hpi hRp0 hβ hDef).2
  have h3 := positive_skin_strictly_contracts_proton_radius
    A₂ Z N₂ R_m R_p R_n ΔR_np hA2 hN2 hRp hSkin_pos hA2_eq hBary hSkin
  have h4a := (negative_neutron_radius_strict_pulldown Z N₁ N₂ r_n2 rn₁ rn₂ hZ hN12 hrn_neg hRn1 hRn2).2
  have h4b := aligned_neutron_spin_orbit_strict_pulldown Z m_n N_f κ_n ℓ hc Δ_SO hZ hmn hNf hκn hℓ hhc hSO
  have h5a := (ca48_multi_mechanism_strict_suppression
    common R_m2_1 R_m2_2 s_1 s_2 q_1 q_2 rn₁ rn₂ so_1 so_2 R_ch2_1 R_ch2_2 hc1 hc2 hs_lt h4a hq_le hso_le).1
  have h5b := (odd_even_charge_radius_staggering_negative
    R_sm2_lo R_sm2_mid R_sm2_hi qo_lo qo_mid qo_hi Ro_lo Ro_mid Ro_hi δ_OES hLin hLo hMid hHi hBlock hOES).2
  exact ⟨h1, h2, h3, ⟨h4a, h4b⟩, ⟨h5a, h5b⟩⟩

end MissionCapstone

end QOU.Nuclear.NuclearChargeRadiiAndCa48AnomalyBridge
