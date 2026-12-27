import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU Discrete-Substrate Astrophysical & Gravitational Continuum Bridges (F29 Wave 3)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) algebraic
derivation of four astrophysical and gravitational continuum laws as exact algebraic /
continuum-limit corollaries of QOU's discrete substrate (keeping Newton's constant `G`
explicitly parameterized as an open `F26` gravity-scale input, never fake-derived):

## Main Results
1. **Pillar 1 — Discrete Fermi-Sea Cell Counting → Ultrarelativistic Polytrope (`n = 3`) & Critical Mass:**
   - Spin-2 momentum-cell counting `3 π² n_e = k_F³` and ultrarelativistic momentum-flux
     pressure `4 P_UR = (ħ c) k_F n_e` directly derive the exact `γ = 4/3` (`n = 3`) polytropic
     equation of state `64 P_UR³ = 3 π² (ħ c)³ n_e⁴`.
   - Virial energy balance `3 (γ - 1) U_int + U_grav = 0` with `n (γ - 1) = 1` gives
     `n E_tot = (n - 3) U_int`, proving exact radius-cancellation marginality `E_tot = 0` at
     `n = 3`, stability `E_tot < 0` for `n < 3`, and instability `0 < E_tot` for `n > 3`.
   - Planck-mass factorization `M_Pl² G = ħ c` reduces the cleared critical mass to
     `4 M_Ch² (μ_e m_u)⁴ = 3 π ω₃² M_Pl⁶` and proves the exact Fe-56 vs C/O white-dwarf
     hierarchy `196 M_Fe = 169 M_CO` (`0 < M_Fe < M_CO`).
2. **Pillar 2 — QOU Form C `α(0)` & `m_e / m_p` Thomson Balance → Radiation Luminosity & Quartic Ceiling:**
   - From QOU Form C classical electron radius `m_e c r_e = α ħ` and Thomson cross section
     `3 σ_T = 8 π r_e²`, proves `3 m_e² c² σ_T = 8 π α² ħ²`.
   - Spherical radiation-gravity balance cancels `r²` identically to yield
     `L_rad σ_T = 4 π G M m_p c` and `2 α² ħ² L_rad = 3 G M m_p m_e² c³`, together with
     mass-independent Salpeter e-folding `t_Salp L_rad = ε M c²`, strict anti-monotonicity
     of the stellar radiation-pressure quartic `M² β⁴ = M₀² (1 - β)`, and the exact `960`
     radiation-to-degeneracy critical-mass bracket `3 M_Ch1 < M_rad0 ∧ M_rad0 < 4 M_Ch1`.
3. **Pillar 3 — Spin-2 Quadrupole Coupling → Binary Gravitational-Wave Flux & Chirp-Mass Ceiling:**
   - Circular binary quadrupole luminosity `5 c⁵ P_GW = 32 G μ² a⁴ Ω⁶` + Kepler's law
     `Ω² a³ = G M` directly derive the cleared chirp-mass flux law
     `125 c¹⁵ P_GW³ = 32768 G⁷ M_c¹⁰ Ω¹⁰`.
   - Exact AM–GM deficit `M² (1 - 4 ν) = (m₁ - m₂)² ≥ 0` proves `4 ν ≤ 1` and `64 M_c⁵ ≤ M⁵`.
   - Cleared eccentricity enhancement polynomial `quadrupoleEccNum e² = 96 + 292 e² + 37 e⁴`
     satisfies `quadrupoleEccNum 0 = 96`, strict positivity, and strict monotonicity in `e²`,
     forcing strict acceleration of orbital inspiral for every eccentric binary (`0 < e < 1`).
4. **Pillar 4 — Discrete Horizon Cell Counting → Area–Entropy (`1/4`), Merger Ceiling, & `G`-Free Viscosity/Entropy (`ħ/(4π k_B)`):**
   - Horizon geometry `c² r_s = 2 G M`, `A_H = 4 π r_s²`, Hawking temperature
     `8 π G M k_B T_H = ħ c³`, Planck area `c³ ℓ_P² = ħ G`, and `4 ℓ_P² S_H = k_B A_H`
     directly derive `ħ c S_H = 4 π k_B G M²`, exact Smarr identity `2 T_H S_H = M c²`, and
     exact QOU discrete-cell bridge `4 S_H = k_B S_cell N_cells`.
   - Proves the binary merger Hawking area theorem (`M₁² + M₂² < M_f² → S₁ + S₂ < S_f`) and
     the equal-mass radiation ceiling `5 M_rad < 3 m` (`M_rad / (2 m) < 30%`).
   - Eliminates `G` and `c` identically between horizon membrane shear viscosity
     `16 π G η_H = c³` and horizon areal entropy density `4 ħ G s_H = k_B c³` to prove
     the exact `G`-free universality law `4 π k_B η_H = ħ s_H` (`η_H / s_H = ħ / (4 π k_B)`).
-/

namespace QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge

/-- Cleared quadrupole eccentricity enhancement numerator `96 + 292 e² + 37 e⁴`
(corresponding to `96 * (1 + (73/24) e² + (37/96) e⁴)`). -/
def quadrupoleEccNum {R : Type*} [CommRing R] (e2 : R) : R :=
  96 + 292 * e2 + 37 * e2 ^ 2

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Pillar 1: Discrete Fermi-Sea Cell Counting & Polytropic Virial Algebra -/

/-- **Ultrarelativistic Fermi-Sea Polytrope (`n = 3`, `γ = 4/3`) Equation of State.** -/
theorem fermi_sea_ultrarelativistic_polytrope_n3_eos
    (pi n_e k_F hbar_c P_UR : R)
    (hFermi : 3 * pi ^ 2 * n_e = k_F ^ 3)
    (hPress : 4 * P_UR = hbar_c * k_F * n_e) :
    64 * P_UR ^ 3 = 3 * pi ^ 2 * hbar_c ^ 3 * n_e ^ 4 := by
  calc
    64 * P_UR ^ 3 = (4 * P_UR) ^ 3 := by ring
    _ = (hbar_c * k_F * n_e) ^ 3 := by rw [hPress]
    _ = hbar_c ^ 3 * k_F ^ 3 * n_e ^ 3 := by ring
    _ = hbar_c ^ 3 * (3 * pi ^ 2 * n_e) * n_e ^ 3 := by rw [← hFermi]
    _ = 3 * pi ^ 2 * hbar_c ^ 3 * n_e ^ 4 := by ring

/-- **Polytropic Virial Energy Identity (`n * E_tot = (n - 3) * U_int`).** -/
theorem polytrope_virial_total_energy_identity
    (n gamma U_int U_grav E_tot : R)
    (hPoly : n * (gamma - 1) = 1)
    (hEtot : E_tot = U_int + U_grav)
    (hVir : 3 * (gamma - 1) * U_int + U_grav = 0) :
    n * E_tot = (n - 3) * U_int := by
  have hUg : n * U_grav = -3 * U_int := by
    calc
      n * U_grav = n * (3 * (gamma - 1) * U_int + U_grav) - 3 * (n * (gamma - 1)) * U_int := by ring
      _ = n * 0 - 3 * 1 * U_int := by rw [hVir, hPoly]
      _ = -3 * U_int := by ring
  calc
    n * E_tot = n * (U_int + U_grav) := by rw [hEtot]
    _ = n * U_int + n * U_grav := by ring
    _ = n * U_int + (-3 * U_int) := by rw [hUg]
    _ = (n - 3) * U_int := by ring

/-- **Planck-Mass Factorization of the Critical Degenerate Mass.** -/
theorem critical_mass_planck_factorization_cleared
    (pi omega3 G hbar_c M_Pl mu_e m_u M_Ch : R)
    (hPl : M_Pl ^ 2 * G = hbar_c)
    (hCh : 4 * M_Ch ^ 2 * (mu_e * m_u) ^ 4 * G ^ 3 = 3 * pi * omega3 ^ 2 * hbar_c ^ 3) :
    G ^ 3 * (4 * M_Ch ^ 2 * (mu_e * m_u) ^ 4 - 3 * pi * omega3 ^ 2 * M_Pl ^ 6) = 0 := by
  calc
    G ^ 3 * (4 * M_Ch ^ 2 * (mu_e * m_u) ^ 4 - 3 * pi * omega3 ^ 2 * M_Pl ^ 6)
      = 4 * M_Ch ^ 2 * (mu_e * m_u) ^ 4 * G ^ 3 - 3 * pi * omega3 ^ 2 * (M_Pl ^ 2 * G) ^ 3 := by ring
    _ = 3 * pi * omega3 ^ 2 * hbar_c ^ 3 - 3 * pi * omega3 ^ 2 * hbar_c ^ 3 := by rw [hCh, hPl]
    _ = 0 := by ring

/-- **Exact Fe-56 vs C/O White-Dwarf Degenerate Mass Ratio (`196 M_Fe = 169 M_CO`).** -/
theorem iron_vs_co_critical_mass_ratio_cleared
    (mu_CO mu_Fe M_CO M_Fe : R)
    (hCO : mu_CO = 2)
    (hFe : 13 * mu_Fe = 28)
    (hScale : M_CO * mu_CO ^ 2 = M_Fe * mu_Fe ^ 2) :
    4 * (196 * M_Fe - 169 * M_CO) = 0 := by
  calc
    4 * (196 * M_Fe - 169 * M_CO)
      = M_Fe * (28 : R) ^ 2 - 169 * M_CO * (2 : R) ^ 2 := by ring
    _ = M_Fe * (13 * mu_Fe) ^ 2 - 169 * M_CO * mu_CO ^ 2 := by rw [← hFe, ← hCO]
    _ = 169 * (M_Fe * mu_Fe ^ 2 - M_CO * mu_CO ^ 2) := by ring
    _ = 169 * (M_CO * mu_CO ^ 2 - M_CO * mu_CO ^ 2) := by rw [← hScale]
    _ = 0 := by ring

/-! ### Pillar 2: QOU Form C Thomson Scattering & Radiation-Gravity Balance -/

/-- **QOU Form C Thomson Cross Section in Cleared Polynomial Form.** -/
theorem qou_formC_thomson_cross_section_cleared
    (pi alpha hbar m_e c r_e sigma_T : R)
    (hre : m_e * c * r_e = alpha * hbar)
    (hsig : 3 * sigma_T = 8 * pi * r_e ^ 2) :
    3 * m_e ^ 2 * c ^ 2 * sigma_T = 8 * pi * alpha ^ 2 * hbar ^ 2 := by
  calc
    3 * m_e ^ 2 * c ^ 2 * sigma_T = m_e ^ 2 * c ^ 2 * (3 * sigma_T) := by ring
    _ = m_e ^ 2 * c ^ 2 * (8 * pi * r_e ^ 2) := by rw [hsig]
    _ = 8 * pi * (m_e * c * r_e) ^ 2 := by ring
    _ = 8 * pi * (alpha * hbar) ^ 2 := by rw [hre]
    _ = 8 * pi * alpha ^ 2 * hbar ^ 2 := by ring

/-- **Radius-Cancellation Derivation of the Radiation-Gravity Luminosity Balance.** -/
theorem radiation_gravity_balance_radius_cancellation
    (pi r c G M m_p sigma_T L_rad F_rad F_grav : R)
    (hRad : 4 * pi * r ^ 2 * c * F_rad = L_rad * sigma_T)
    (hGrav : r ^ 2 * F_grav = G * M * m_p)
    (hBal : F_rad = F_grav) :
    L_rad * sigma_T = 4 * pi * G * M * m_p * c := by
  calc
    L_rad * sigma_T = 4 * pi * r ^ 2 * c * F_rad := hRad.symm
    _ = 4 * pi * r ^ 2 * c * F_grav := by rw [hBal]
    _ = 4 * pi * c * (r ^ 2 * F_grav) := by ring
    _ = 4 * pi * c * (G * M * m_p) := by rw [hGrav]
    _ = 4 * pi * G * M * m_p * c := by ring

/-- **Elimination of `σ_T` via QOU Form C `(α, m_e, m_p)` in the Radiation Luminosity Law.** -/
theorem radiation_luminosity_qou_formC_cleared
    (pi alpha hbar G M m_p m_e c sigma_T L_rad : R)
    (hSig : 3 * m_e ^ 2 * c ^ 2 * sigma_T = 8 * pi * alpha ^ 2 * hbar ^ 2)
    (hLum : L_rad * sigma_T = 4 * pi * G * M * m_p * c) :
    4 * pi * (2 * alpha ^ 2 * hbar ^ 2 * L_rad - 3 * G * M * m_p * m_e ^ 2 * c ^ 3) = 0 := by
  calc
    4 * pi * (2 * alpha ^ 2 * hbar ^ 2 * L_rad - 3 * G * M * m_p * m_e ^ 2 * c ^ 3)
      = (8 * pi * alpha ^ 2 * hbar ^ 2) * L_rad - 3 * m_e ^ 2 * c ^ 2 * (4 * pi * G * M * m_p * c) := by ring
    _ = (3 * m_e ^ 2 * c ^ 2 * sigma_T) * L_rad - 3 * m_e ^ 2 * c ^ 2 * (L_rad * sigma_T) := by rw [← hSig, ← hLum]
    _ = 0 := by ring

/-- **Mass-Independent Salpeter Timescale-Luminosity Product Identity.** -/
theorem salpeter_timescale_luminosity_product_cleared
    (pi G M m_p c sigma_T eps t_Salp L_rad : R)
    (hSalp : 4 * pi * G * m_p * t_Salp = eps * sigma_T * c)
    (hLum : L_rad * sigma_T = 4 * pi * G * M * m_p * c) :
    sigma_T * (t_Salp * L_rad - eps * M * c ^ 2) = 0 := by
  calc
    sigma_T * (t_Salp * L_rad - eps * M * c ^ 2)
      = t_Salp * (L_rad * sigma_T) - M * c * (eps * sigma_T * c) := by ring
    _ = t_Salp * (4 * pi * G * M * m_p * c) - M * c * (4 * pi * G * m_p * t_Salp) := by rw [hLum, ← hSalp]
    _ = 0 := by ring

/-- **Exact Finite-Difference Identity for the Stellar Radiation-Pressure Quartic.** -/
theorem radiation_pressure_quartic_difference
    (M0 M1 M2 b1 b2 : R)
    (h1 : M1 ^ 2 * b1 ^ 4 = M0 ^ 2 * (1 - b1))
    (h2 : M2 ^ 2 * b2 ^ 4 = M0 ^ 2 * (1 - b2)) :
    (M1 ^ 2 - M2 ^ 2) * b1 ^ 4 * b2 ^ 4 =
      M0 ^ 2 * ((1 - b1) * b2 ^ 4 - (1 - b2) * b1 ^ 4) := by
  calc
    (M1 ^ 2 - M2 ^ 2) * b1 ^ 4 * b2 ^ 4
      = (M1 ^ 2 * b1 ^ 4) * b2 ^ 4 - (M2 ^ 2 * b2 ^ 4) * b1 ^ 4 := by ring
    _ = M0 ^ 2 * (1 - b1) * b2 ^ 4 - M0 ^ 2 * (1 - b2) * b1 ^ 4 := by rw [h1, h2]
    _ = M0 ^ 2 * ((1 - b1) * b2 ^ 4 - (1 - b2) * b1 ^ 4) := by ring

/-! ### Pillar 3: Spin-2 Quadrupole Gravitational-Wave Flux & Chirp-Mass Algebra -/

/-- **Exact AM–GM Symmetric Mass-Ratio Deficit (`M² (1 - 4 ν) = (m₁ - m₂)²`).** -/
theorem symmetric_mass_ratio_amgm_deficit
    (m1 m2 M nu : R)
    (hM : M = m1 + m2)
    (hnu : M ^ 2 * nu = m1 * m2) :
    M ^ 2 * (1 - 4 * nu) = (m1 - m2) ^ 2 := by
  calc
    M ^ 2 * (1 - 4 * nu) = M ^ 2 - 4 * (M ^ 2 * nu) := by ring
    _ = (m1 + m2) ^ 2 - 4 * (m1 * m2) := by rw [hnu, hM]
    _ = (m1 - m2) ^ 2 := by ring

/-- **Exact Cleared Circular-Binary Quadrupole Flux Law in Terms of Chirp Mass `M_c`.**

Eliminating `a` between circular quadrupole power `5 * c^5 * P_GW = 32 * G * mu^2 * a^4 * Omega^6`,
Kepler's third law `Omega^2 * a^3 = G * M`, `mu = nu * M`, and chirp mass `Mc^5 = nu^3 * M^5` proves
`125 * c^15 * P_GW^3 = 32768 * G^7 * Mc^10 * Omega^10` (equivalently
`125 * (G * P_GW / c^5)^3 = 32768 * (G * Mc * Omega / c^3)^10`). -/
theorem quadrupole_gw_flux_chirp_mass_cleared
    (G c M mu nu Mc a Omega P_GW : R)
    (hP : 5 * c ^ 5 * P_GW = 32 * G * mu ^ 2 * a ^ 4 * Omega ^ 6)
    (hKep : Omega ^ 2 * a ^ 3 = G * M)
    (hmu : mu = nu * M)
    (hMc : Mc ^ 5 = nu ^ 3 * M ^ 5) :
    125 * c ^ 15 * P_GW ^ 3 = 32768 * G ^ 7 * Mc ^ 10 * Omega ^ 10 := by
  calc
    125 * c ^ 15 * P_GW ^ 3 = (5 * c ^ 5 * P_GW) ^ 3 := by ring
    _ = (32 * G * mu ^ 2 * a ^ 4 * Omega ^ 6) ^ 3 := by rw [hP]
    _ = 32768 * G ^ 3 * mu ^ 6 * (Omega ^ 2 * a ^ 3) ^ 4 * Omega ^ 10 := by ring
    _ = 32768 * G ^ 3 * (nu * M) ^ 6 * (G * M) ^ 4 * Omega ^ 10 := by rw [hKep, hmu]
    _ = 32768 * G ^ 7 * (nu ^ 3 * M ^ 5) ^ 2 * Omega ^ 10 := by ring
    _ = 32768 * G ^ 7 * (Mc ^ 5) ^ 2 * Omega ^ 10 := by rw [← hMc]
    _ = 32768 * G ^ 7 * Mc ^ 10 * Omega ^ 10 := by ring

/-- **Circular Limit & Finite-Difference Factorization of `quadrupoleEccNum`.** -/
theorem quadrupole_ecc_num_identities (e2_1 e2_2 : R) :
    quadrupoleEccNum (0 : R) = 96 ∧
    quadrupoleEccNum e2_2 - quadrupoleEccNum e2_1 =
      (e2_2 - e2_1) * (292 + 37 * (e2_1 + e2_2)) := by
  unfold quadrupoleEccNum
  exact ⟨by ring, by ring⟩

/-! ### Pillar 4: Discrete Horizon Cell Counting, Smarr Identity, & `G`-Free Viscosity/Entropy -/

/-- **Schwarzschild Horizon Area, Entropy, Smarr Law, & Discrete QOU Cell Bridge (Cleared).** -/
theorem horizon_area_entropy_smarr_and_cell_bridge_cleared
    (pi G M c hbar k_B r_s A_H ell_P2 T_H S_H S_cell N_cells : R)
    (hrs : c ^ 2 * r_s = 2 * G * M)
    (hA : A_H = 4 * pi * r_s ^ 2)
    (hlP : c ^ 3 * ell_P2 = hbar * G)
    (hTH : 8 * pi * G * M * k_B * T_H = hbar * c ^ 3)
    (hSH : 4 * ell_P2 * S_H = k_B * A_H)
    (hCell : N_cells * S_cell * ell_P2 = A_H) :
    c ^ 4 * A_H = 16 * pi * G ^ 2 * M ^ 2 ∧
    ell_P2 * (4 * S_H - k_B * S_cell * N_cells) = 0 ∧
    (4 * c ^ 4 * ell_P2) * (hbar * c * S_H - 4 * pi * k_B * G * M ^ 2) = 0 ∧
    ((hbar * c * S_H = 4 * pi * k_B * G * M ^ 2) →
      hbar * c * (2 * T_H * S_H - M * c ^ 2) = 0) := by
  have hAc4 : c ^ 4 * A_H = 16 * pi * G ^ 2 * M ^ 2 := by
    calc
      c ^ 4 * A_H = 4 * pi * (c ^ 2 * r_s) ^ 2 := by rw [hA]; ring
      _ = 4 * pi * (2 * G * M) ^ 2 := by rw [hrs]
      _ = 16 * pi * G ^ 2 * M ^ 2 := by ring
  have hCellEq : ell_P2 * (4 * S_H - k_B * S_cell * N_cells) = 0 := by
    calc
      ell_P2 * (4 * S_H - k_B * S_cell * N_cells)
        = (4 * ell_P2 * S_H) - k_B * (N_cells * S_cell * ell_P2) := by ring
      _ = k_B * A_H - k_B * A_H := by rw [hSH, hCell]
      _ = 0 := by ring
  have hSform : (4 * c ^ 4 * ell_P2) * (hbar * c * S_H - 4 * pi * k_B * G * M ^ 2) = 0 := by
    calc
      (4 * c ^ 4 * ell_P2) * (hbar * c * S_H - 4 * pi * k_B * G * M ^ 2)
        = hbar * c ^ 5 * (4 * ell_P2 * S_H) - 16 * pi * k_B * G * M ^ 2 * c * (c ^ 3 * ell_P2) := by ring
      _ = hbar * c ^ 5 * (k_B * A_H) - 16 * pi * k_B * G * M ^ 2 * c * (hbar * G) := by rw [hSH, hlP]
      _ = hbar * c * k_B * (c ^ 4 * A_H) - hbar * c * k_B * (16 * pi * G ^ 2 * M ^ 2) := by ring
      _ = 0 := by rw [hAc4]; ring
  have hSmarr : (hbar * c * S_H = 4 * pi * k_B * G * M ^ 2) →
      hbar * c * (2 * T_H * S_H - M * c ^ 2) = 0 := by
    intro hS
    calc
      hbar * c * (2 * T_H * S_H - M * c ^ 2)
        = 2 * T_H * (hbar * c * S_H) - M * (hbar * c ^ 3) := by ring
      _ = 2 * T_H * (4 * pi * k_B * G * M ^ 2) - M * (8 * pi * G * M * k_B * T_H) := by rw [hS, ← hTH]
      _ = 0 := by ring
  exact ⟨hAc4, hCellEq, hSform, hSmarr⟩

/-- **`G`-Free Horizon Viscosity-to-Entropy Universality Identity (`4 π k_B η_H = ħ s_H`).** -/
theorem horizon_viscosity_to_entropy_gn_free_cleared
    (pi G c hbar k_B eta_H s_H : R)
    (heta : 16 * pi * G * eta_H = c ^ 3)
    (hs : 4 * hbar * G * s_H = k_B * c ^ 3) :
    4 * G * (4 * pi * k_B * eta_H - hbar * s_H) = 0 := by
  calc
    4 * G * (4 * pi * k_B * eta_H - hbar * s_H)
      = k_B * (16 * pi * G * eta_H) - (4 * hbar * G * s_H) := by ring
    _ = k_B * c ^ 3 - k_B * c ^ 3 := by rw [heta, hs]
    _ = 0 := by ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Pillar 1 Ordered Theorems -/

/-- **Polytropic Stability Trichotomy at `n = 3` (`γ = 4/3`).** -/
theorem polytrope_stability_trichotomy_at_n3
    {n gamma U_int U_grav E_tot : R}
    (hn : 0 < n) (hU : 0 < U_int)
    (hPoly : n * (gamma - 1) = 1)
    (hEtot : E_tot = U_int + U_grav)
    (hVir : 3 * (gamma - 1) * U_int + U_grav = 0) :
    (n = 3 → E_tot = 0) ∧
    (n < 3 → E_tot < 0) ∧
    (3 < n → 0 < E_tot) := by
  have hid := polytrope_virial_total_energy_identity n gamma U_int U_grav E_tot hPoly hEtot hVir
  refine ⟨?_, ?_, ?_⟩
  · intro h3
    rw [h3] at hid
    linarith
  · intro hlt
    have hrhs : (n - 3) * U_int < 0 := mul_neg_of_neg_of_pos (by linarith) hU
    by_contra hge
    push_neg at hge
    have hp : 0 ≤ n * E_tot := mul_nonneg (le_of_lt hn) hge
    linarith
  · intro hgt
    have hrhs : 0 < (n - 3) * U_int := mul_pos (by linarith) hU
    by_contra hle
    push_neg at hle
    have hp : n * E_tot ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hn) hle
    linarith

/-- **Planck-Mass Factorization & Fe-56 vs C/O Critical Mass Hierarchy.** -/
theorem critical_mass_planck_exact_and_fe_below_co
    {pi omega3 G hbar_c M_Pl mu_e m_u M_Ch mu_CO mu_Fe M_CO M_Fe : R}
    (hG : 0 < G) (hMCO : 0 < M_CO)
    (hPl : M_Pl ^ 2 * G = hbar_c)
    (hCh : 4 * M_Ch ^ 2 * (mu_e * m_u) ^ 4 * G ^ 3 = 3 * pi * omega3 ^ 2 * hbar_c ^ 3)
    (hCO : mu_CO = 2) (hFe : 13 * mu_Fe = 28)
    (hScale : M_CO * mu_CO ^ 2 = M_Fe * mu_Fe ^ 2) :
    4 * M_Ch ^ 2 * (mu_e * m_u) ^ 4 = 3 * pi * omega3 ^ 2 * M_Pl ^ 6 ∧
    196 * M_Fe = 169 * M_CO ∧
    0 < M_Fe ∧ M_Fe < M_CO := by
  have h1 := critical_mass_planck_factorization_cleared pi omega3 G hbar_c M_Pl mu_e m_u M_Ch hPl hCh
  have hG3 : 0 < G ^ 3 := pow_pos hG 3
  have hPlExact : 4 * M_Ch ^ 2 * (mu_e * m_u) ^ 4 = 3 * pi * omega3 ^ 2 * M_Pl ^ 6 := by
    have hz := (mul_eq_zero.mp h1).resolve_left (ne_of_gt hG3)
    linarith
  have h2 := iron_vs_co_critical_mass_ratio_cleared mu_CO mu_Fe M_CO M_Fe hCO hFe hScale
  have h196 : 196 * M_Fe = 169 * M_CO := by linarith
  exact ⟨hPlExact, h196, by linarith, by linarith⟩

/-! ### Pillar 2 Ordered Theorems -/

/-- **QOU Form C Radiation Luminosity, Salpeter Product, & Exact `960` Mass-Ratio Bracket.**

From `3 < pi ∧ 5 * pi < 16`, QOU Form C Thomson cross section, hydrostatic radiation balance,
Salpeter timescale, and `pi^4 * M_rad0^2 = 960 * M_Ch1^2`, proves:
1. `2 * alpha^2 * hbar^2 * L_rad = 3 * G * M * m_p * m_e^2 * c^3`,
2. `t_Salp * L_rad = eps * M * c^2`,
3. `3 * M_Ch1 < M_rad0` and `M_rad0 < 4 * M_Ch1` (via `9 < 960 / pi^4 < 12 < 16`). -/
theorem qou_formC_radiation_luminosity_salpeter_and_960_bracket
    {pi alpha hbar G M m_p m_e c r_e sigma_T eps t_Salp L_rad M_rad0 M_Ch1 : R}
    (hpi_lo : 3 < pi) (hpi_hi : 5 * pi < 16)
    (hSig_pos : 0 < sigma_T) (hCh1_pos : 0 < M_Ch1) (hRad0_pos : 0 < M_rad0)
    (hre : m_e * c * r_e = alpha * hbar)
    (hsig : 3 * sigma_T = 8 * pi * r_e ^ 2)
    (hLum : L_rad * sigma_T = 4 * pi * G * M * m_p * c)
    (hSalp : 4 * pi * G * m_p * t_Salp = eps * sigma_T * c)
    (h960 : pi ^ 4 * M_rad0 ^ 2 = 960 * M_Ch1 ^ 2) :
    2 * alpha ^ 2 * hbar ^ 2 * L_rad = 3 * G * M * m_p * m_e ^ 2 * c ^ 3 ∧
    t_Salp * L_rad = eps * M * c ^ 2 ∧
    3 * M_Ch1 < M_rad0 ∧
    M_rad0 < 4 * M_Ch1 := by
  have hSig := qou_formC_thomson_cross_section_cleared pi alpha hbar m_e c r_e sigma_T hre hsig
  have hLumC := radiation_luminosity_qou_formC_cleared pi alpha hbar G M m_p m_e c sigma_T L_rad hSig hLum
  have h4pi : 0 < 4 * pi := by linarith
  have hLumExact : 2 * alpha ^ 2 * hbar ^ 2 * L_rad = 3 * G * M * m_p * m_e ^ 2 * c ^ 3 := by
    have hz := (mul_eq_zero.mp hLumC).resolve_left (ne_of_gt h4pi)
    linarith
  have hSalpC := salpeter_timescale_luminosity_product_cleared pi G M m_p c sigma_T eps t_Salp L_rad hSalp hLum
  have hSalpExact : t_Salp * L_rad = eps * M * c ^ 2 := by
    have hz := (mul_eq_zero.mp hSalpC).resolve_left (ne_of_gt hSig_pos)
    linarith
  have hpi2_lo : 9 < pi ^ 2 := by
    have hd : pi ^ 2 - 9 = (pi - 3) * (pi + 3) := by ring
    have hp : 0 < (pi - 3) * (pi + 3) := mul_pos (by linarith) (by linarith)
    linarith
  have hpi4_lo : 81 < pi ^ 4 := by
    have hd : pi ^ 4 - 81 = (pi ^ 2 - 9) * (pi ^ 2 + 9) := by ring
    have hp : 0 < (pi ^ 2 - 9) * (pi ^ 2 + 9) := mul_pos (by linarith) (by linarith)
    linarith
  have hpi2_hi : 25 * pi ^ 2 < 256 := by
    have hd : 256 - 25 * pi ^ 2 = (16 - 5 * pi) * (16 + 5 * pi) := by ring
    have hp : 0 < (16 - 5 * pi) * (16 + 5 * pi) := mul_pos (by linarith) (by linarith)
    linarith
  have hpi4_hi : 625 * pi ^ 4 < 65536 := by
    have hd : 65536 - 625 * pi ^ 4 = (256 - 25 * pi ^ 2) * (256 + 25 * pi ^ 2) := by ring
    have hp : 0 < (256 - 25 * pi ^ 2) * (256 + 25 * pi ^ 2) := mul_pos (by linarith) (by linarith)
    linarith
  have hCh1_sq : 0 < M_Ch1 ^ 2 := pow_pos hCh1_pos 2
  have hMrad_sq_gt : 9 * M_Ch1 ^ 2 < M_rad0 ^ 2 := by
    have hcoeff : 9 * (625 * pi ^ 4) < 625 * 960 := by linarith
    have h2 : (9 * (625 * pi ^ 4)) * M_Ch1 ^ 2 < (625 * 960) * M_Ch1 ^ 2 :=
      mul_lt_mul_of_pos_right hcoeff hCh1_sq
    have h3 : 625 * pi ^ 4 * (9 * M_Ch1 ^ 2) < 625 * pi ^ 4 * M_rad0 ^ 2 := by
      calc
        625 * pi ^ 4 * (9 * M_Ch1 ^ 2) = (9 * (625 * pi ^ 4)) * M_Ch1 ^ 2 := by ring
        _ < (625 * 960) * M_Ch1 ^ 2 := h2
        _ = 625 * (960 * M_Ch1 ^ 2) := by ring
        _ = 625 * (pi ^ 4 * M_rad0 ^ 2) := by rw [← h960]
        _ = 625 * pi ^ 4 * M_rad0 ^ 2 := by ring
    by_contra hle
    push_neg at hle
    have hc : 625 * pi ^ 4 * M_rad0 ^ 2 ≤ 625 * pi ^ 4 * (9 * M_Ch1 ^ 2) :=
      mul_le_mul_of_nonneg_left hle (by linarith)
    linarith
  have h3Ch : 3 * M_Ch1 < M_rad0 := by
    by_contra hle
    push_neg at hle
    have hd : (3 * M_Ch1) ^ 2 - M_rad0 ^ 2 = (3 * M_Ch1 - M_rad0) * (3 * M_Ch1 + M_rad0) := by ring
    have hp : 0 ≤ (3 * M_Ch1 - M_rad0) * (3 * M_Ch1 + M_rad0) := mul_nonneg (by linarith) (by linarith)
    have h9 : (3 * M_Ch1) ^ 2 = 9 * M_Ch1 ^ 2 := by ring
    linarith
  have hMrad_sq_lt : M_rad0 ^ 2 < 16 * M_Ch1 ^ 2 := by
    have hcoeff : (960 : R) < 16 * pi ^ 4 := by linarith
    have h1 : pi ^ 4 * M_rad0 ^ 2 < pi ^ 4 * (16 * M_Ch1 ^ 2) := by
      calc
        pi ^ 4 * M_rad0 ^ 2 = 960 * M_Ch1 ^ 2 := h960
        _ < (16 * pi ^ 4) * M_Ch1 ^ 2 := mul_lt_mul_of_pos_right hcoeff hCh1_sq
        _ = pi ^ 4 * (16 * M_Ch1 ^ 2) := by ring
    by_contra hge
    push_neg at hge
    have hc : pi ^ 4 * (16 * M_Ch1 ^ 2) ≤ pi ^ 4 * M_rad0 ^ 2 :=
      mul_le_mul_of_nonneg_left hge (by linarith)
    linarith
  have h4Ch : M_rad0 < 4 * M_Ch1 := by
    by_contra hge
    push_neg at hge
    have hd : M_rad0 ^ 2 - (4 * M_Ch1) ^ 2 = (M_rad0 - 4 * M_Ch1) * (M_rad0 + 4 * M_Ch1) := by ring
    have hp : 0 ≤ (M_rad0 - 4 * M_Ch1) * (M_rad0 + 4 * M_Ch1) := mul_nonneg (by linarith) (by linarith)
    have h16 : (4 * M_Ch1) ^ 2 = 16 * M_Ch1 ^ 2 := by ring
    linarith
  exact ⟨hLumExact, hSalpExact, h3Ch, h4Ch⟩

/-- **Strict Anti-Monotonicity of the Stellar Radiation-Pressure Quartic (`β₁ < β₂ → M₂ < M₁`).** -/
theorem radiation_pressure_quartic_anti_monotone
    {M0 M1 M2 b1 b2 : R}
    (hM0 : 0 < M0) (hM1 : 0 < M1) (hM2 : 0 < M2)
    (hb1 : 0 < b1) (hb12 : b1 < b2) (hb2_lt1 : b2 < 1)
    (h1 : M1 ^ 2 * b1 ^ 4 = M0 ^ 2 * (1 - b1))
    (h2 : M2 ^ 2 * b2 ^ 4 = M0 ^ 2 * (1 - b2)) :
    M2 < M1 := by
  have hdiff := radiation_pressure_quartic_difference M0 M1 M2 b1 b2 h1 h2
  have hb2_pos : 0 < b2 := lt_trans hb1 hb12
  have hb4_lt : b1 ^ 4 < b2 ^ 4 := by
    have hsq : b1 ^ 2 < b2 ^ 2 := by
      have hd : b2 ^ 2 - b1 ^ 2 = (b2 - b1) * (b2 + b1) := by ring
      have hp : 0 < (b2 - b1) * (b2 + b1) := mul_pos (by linarith) (by linarith)
      linarith
    have hb1_sq : 0 < b1 ^ 2 := pow_pos hb1 2
    have hb2_sq : 0 < b2 ^ 2 := pow_pos hb2_pos 2
    have hd : b2 ^ 4 - b1 ^ 4 = (b2 ^ 2 - b1 ^ 2) * (b2 ^ 2 + b1 ^ 2) := by ring
    have hp : 0 < (b2 ^ 2 - b1 ^ 2) * (b2 ^ 2 + b1 ^ 2) := mul_pos (by linarith) (by linarith)
    linarith
  have h1mb_gt : 1 - b2 < 1 - b1 := by linarith
  have hnum_pos : 0 < (1 - b1) * b2 ^ 4 - (1 - b2) * b1 ^ 4 := by
    have hstep1 : (1 - b2) * b1 ^ 4 < (1 - b2) * b2 ^ 4 :=
      mul_lt_mul_of_pos_left hb4_lt (by linarith)
    have hstep2 : (1 - b2) * b2 ^ 4 < (1 - b1) * b2 ^ 4 :=
      mul_lt_mul_of_pos_right h1mb_gt (pow_pos hb2_pos 4)
    linarith
  have hrhs_pos : 0 < M0 ^ 2 * ((1 - b1) * b2 ^ 4 - (1 - b2) * b1 ^ 4) :=
    mul_pos (pow_pos hM0 2) hnum_pos
  have hb14_b24 : 0 < b1 ^ 4 * b2 ^ 4 := mul_pos (pow_pos hb1 4) (pow_pos hb2_pos 4)
  have hMsq : M2 ^ 2 < M1 ^ 2 := by
    by_contra hle
    push_neg at hle
    have hlhs : (M1 ^ 2 - M2 ^ 2) * b1 ^ 4 * b2 ^ 4 ≤ 0 := by
      have h1_le : (M1 ^ 2 - M2 ^ 2) * (b1 ^ 4 * b2 ^ 4) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hb14_b24)
      have hre : (M1 ^ 2 - M2 ^ 2) * b1 ^ 4 * b2 ^ 4 = (M1 ^ 2 - M2 ^ 2) * (b1 ^ 4 * b2 ^ 4) := by ring
      linarith
    linarith
  by_contra hle
  push_neg at hle
  have hd : M2 ^ 2 - M1 ^ 2 = (M2 - M1) * (M2 + M1) := by ring
  have hp : 0 ≤ (M2 - M1) * (M2 + M1) := mul_nonneg (by linarith) (by linarith)
  linarith

/-! ### Pillar 3 Ordered Theorems -/

/-- **Chirp-Mass AM–GM Upper Bound (`4 ν ≤ 1`, `64 M_c⁵ ≤ M⁵`) and Eccentricity Enhancement Monotonicity.** -/
theorem chirp_mass_amgm_ceiling_and_eccentricity_monotonicity
    {m1 m2 M nu Mc e2_1 e2_2 : R}
    (hM_pos : 0 < M) (hnu_pos : 0 < nu)
    (hM : M = m1 + m2) (hnu : M ^ 2 * nu = m1 * m2)
    (hMc : Mc ^ 5 = nu ^ 3 * M ^ 5)
    (he1 : 0 ≤ e2_1) (he12 : e2_1 < e2_2) :
    4 * nu ≤ 1 ∧
    64 * Mc ^ 5 ≤ M ^ 5 ∧
    (96 : R) ≤ quadrupoleEccNum e2_1 ∧
    quadrupoleEccNum e2_1 < quadrupoleEccNum e2_2 := by
  have hdef := symmetric_mass_ratio_amgm_deficit m1 m2 M nu hM hnu
  have hM2 : 0 < M ^ 2 := pow_pos hM_pos 2
  have hsq_nn : 0 ≤ (m1 - m2) ^ 2 := sq_nonneg (m1 - m2)
  have h4nu : 4 * nu ≤ 1 := by
    by_contra hgt
    push_neg at hgt
    have hneg : M ^ 2 * (1 - 4 * nu) < 0 := mul_neg_of_pos_of_neg hM2 (by linarith)
    linarith
  have h64 : 64 * Mc ^ 5 ≤ M ^ 5 := by
    have h4nu_pos : 0 < 4 * nu := mul_pos (by norm_num) hnu_pos
    have h4nu3 : (4 * nu) ^ 3 ≤ 1 := by
      have hsq : (4 * nu) ^ 2 ≤ 1 := by
        have hd : 1 - (4 * nu) ^ 2 = (1 - 4 * nu) * (1 + 4 * nu) := by ring
        have hp : 0 ≤ (1 - 4 * nu) * (1 + 4 * nu) := mul_nonneg (by linarith) (by linarith)
        linarith
      have hcu : (4 * nu) ^ 3 ≤ 1 * (4 * nu) := by
        calc
          (4 * nu) ^ 3 = (4 * nu) ^ 2 * (4 * nu) := by ring
          _ ≤ 1 * (4 * nu) := mul_le_mul_of_nonneg_right hsq (le_of_lt h4nu_pos)
      linarith
    have hM5 : 0 < M ^ 5 := pow_pos hM_pos 5
    have hmul : (4 * nu) ^ 3 * M ^ 5 ≤ 1 * M ^ 5 := mul_le_mul_of_nonneg_right h4nu3 (le_of_lt hM5)
    have hlhs : 64 * Mc ^ 5 = (4 * nu) ^ 3 * M ^ 5 := by
      calc
        64 * Mc ^ 5 = 64 * (nu ^ 3 * M ^ 5) := by rw [hMc]
        _ = (4 * nu) ^ 3 * M ^ 5 := by ring
    linarith
  have hecc_ge : (96 : R) ≤ quadrupoleEccNum e2_1 := by
    unfold quadrupoleEccNum
    have hsq : 0 ≤ e2_1 ^ 2 := sq_nonneg e2_1
    linarith
  have hecc_lt : quadrupoleEccNum e2_1 < quadrupoleEccNum e2_2 := by
    have hd := (quadrupole_ecc_num_identities e2_1 e2_2).2
    have hpos : 0 < (e2_2 - e2_1) * (292 + 37 * (e2_1 + e2_2)) :=
      mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨h4nu, h64, hecc_ge, hecc_lt⟩

/-! ### Pillar 4 Ordered Theorems -/

/-- **Exact Horizon Area–Entropy (`1/4`), Smarr Law, QOU Cell Bridge, & `G`-Free Viscosity/Entropy.** -/
theorem horizon_thermo_cell_bridge_and_gn_free_viscosity_ratio
    {pi G M c hbar k_B r_s A_H ell_P2 T_H S_H S_cell N_cells eta_H s_H : R}
    (hG : 0 < G) (hc : 0 < c) (hhbar : 0 < hbar) (hlP_pos : 0 < ell_P2)
    (hrs : c ^ 2 * r_s = 2 * G * M)
    (hA : A_H = 4 * pi * r_s ^ 2)
    (hlP : c ^ 3 * ell_P2 = hbar * G)
    (hTH : 8 * pi * G * M * k_B * T_H = hbar * c ^ 3)
    (hSH : 4 * ell_P2 * S_H = k_B * A_H)
    (hCell : N_cells * S_cell * ell_P2 = A_H)
    (heta : 16 * pi * G * eta_H = c ^ 3)
    (hs : 4 * hbar * G * s_H = k_B * c ^ 3) :
    hbar * c * S_H = 4 * pi * k_B * G * M ^ 2 ∧
    2 * T_H * S_H = M * c ^ 2 ∧
    4 * S_H = k_B * S_cell * N_cells ∧
    4 * pi * k_B * eta_H = hbar * s_H := by
  have hcl := horizon_area_entropy_smarr_and_cell_bridge_cleared
    pi G M c hbar k_B r_s A_H ell_P2 T_H S_H S_cell N_cells hrs hA hlP hTH hSH hCell
  have h4c4l : 0 < 4 * c ^ 4 * ell_P2 :=
    mul_pos (mul_pos (by norm_num) (pow_pos hc 4)) hlP_pos
  have hSexact : hbar * c * S_H = 4 * pi * k_B * G * M ^ 2 := by
    have hz := (mul_eq_zero.mp hcl.2.2.1).resolve_left (ne_of_gt h4c4l)
    linarith
  have hhc : 0 < hbar * c := mul_pos hhbar hc
  have hSmarr : 2 * T_H * S_H = M * c ^ 2 := by
    have hz := (mul_eq_zero.mp (hcl.2.2.2 hSexact)).resolve_left (ne_of_gt hhc)
    linarith
  have hCellExact : 4 * S_H = k_B * S_cell * N_cells := by
    have hz := (mul_eq_zero.mp hcl.2.1).resolve_left (ne_of_gt hlP_pos)
    linarith
  have hvisc_cl := horizon_viscosity_to_entropy_gn_free_cleared pi G c hbar k_B eta_H s_H heta hs
  have h4G : 0 < 4 * G := mul_pos (by norm_num) hG
  have hvisc : 4 * pi * k_B * eta_H = hbar * s_H := by
    have hz := (mul_eq_zero.mp hvisc_cl).resolve_left (ne_of_gt h4G)
    linarith
  exact ⟨hSexact, hSmarr, hCellExact, hvisc⟩

/-- **Hawking Area Theorem & Equal-Mass Binary Merger Radiation Ceiling (`M_rad / (2 m) < 30%`).** -/
theorem hawking_area_merger_theorem_and_equal_mass_radiation_ceiling
    {pi G c hbar k_B M1 M2 Mf S1 S2 Sf m M_rad : R}
    (hpi : 0 < pi) (hG : 0 < G) (hc : 0 < c) (hhbar : 0 < hbar) (hkB : 0 < k_B)
    (hm : 0 < m) (hMrad_lt : M_rad < 2 * m)
    (hS1 : hbar * c * S1 = 4 * pi * k_B * G * M1 ^ 2)
    (hS2 : hbar * c * S2 = 4 * pi * k_B * G * M2 ^ 2)
    (hSf : hbar * c * Sf = 4 * pi * k_B * G * Mf ^ 2)
    (hArea : M1 ^ 2 + M2 ^ 2 < Mf ^ 2)
    (hEqArea : 2 * m ^ 2 < (2 * m - M_rad) ^ 2) :
    S1 + S2 < Sf ∧ 5 * M_rad < 3 * m := by
  have hhc : 0 < hbar * c := mul_pos hhbar hc
  have hfac : 0 < 4 * pi * k_B * G := mul_pos (mul_pos (mul_pos (by norm_num) hpi) hkB) hG
  have hSlt : S1 + S2 < Sf := by
    have hmul : hbar * c * (S1 + S2) < hbar * c * Sf := by
      calc
        hbar * c * (S1 + S2) = hbar * c * S1 + hbar * c * S2 := by ring
        _ = 4 * pi * k_B * G * (M1 ^ 2 + M2 ^ 2) := by rw [hS1, hS2]; ring
        _ < 4 * pi * k_B * G * Mf ^ 2 := mul_lt_mul_of_pos_left hArea hfac
        _ = hbar * c * Sf := hSf.symm
    by_contra hge
    push_neg at hge
    have hc' : hbar * c * Sf ≤ hbar * c * (S1 + S2) :=
      mul_le_mul_of_nonneg_left hge (le_of_lt hhc)
    linarith
  have hceil : 5 * M_rad < 3 * m := by
    by_contra hge
    push_neg at hge
    have hrem_pos : 0 < 2 * m - M_rad := by linarith
    have hrem_le : 5 * (2 * m - M_rad) ≤ 7 * m := by linarith
    have hsq_le : 25 * (2 * m - M_rad) ^ 2 ≤ 49 * m ^ 2 := by
      have hd : (7 * m) ^ 2 - (5 * (2 * m - M_rad)) ^ 2 =
          (7 * m - 5 * (2 * m - M_rad)) * (7 * m + 5 * (2 * m - M_rad)) := by ring
      have hp : 0 ≤ (7 * m - 5 * (2 * m - M_rad)) * (7 * m + 5 * (2 * m - M_rad)) :=
        mul_nonneg (by linarith) (by linarith)
      have heq1 : (7 * m) ^ 2 = 49 * m ^ 2 := by ring
      have heq2 : (5 * (2 * m - M_rad)) ^ 2 = 25 * (2 * m - M_rad) ^ 2 := by ring
      linarith
    have hm2 : 0 < m ^ 2 := pow_pos hm 2
    linarith
  exact ⟨hSlt, hceil⟩

/-- **Master Stage-T2 Package Theorem for F29 Wave 3 (Discrete-Substrate Astro & GR Bridges).** -/
theorem qou_substrate_astro_and_gr_f29_wave3_package
    {pi alpha hbar G M m_p m_e c r_e sigma_T L_rad eta_H s_H n_e k_F hbar_c P_UR m1 m2 M_bin nu Mc : R}
    (hpi : 0 < pi) (hG : 0 < G) (hM_bin_pos : 0 < M_bin) (hnu_pos : 0 < nu)
    (hFermi : 3 * pi ^ 2 * n_e = k_F ^ 3)
    (hPress : 4 * P_UR = hbar_c * k_F * n_e)
    (hre : m_e * c * r_e = alpha * hbar)
    (hsig : 3 * sigma_T = 8 * pi * r_e ^ 2)
    (hLum : L_rad * sigma_T = 4 * pi * G * M * m_p * c)
    (hM_bin : M_bin = m1 + m2) (hnu : M_bin ^ 2 * nu = m1 * m2) (hMc : Mc ^ 5 = nu ^ 3 * M_bin ^ 5)
    (heta : 16 * pi * G * eta_H = c ^ 3)
    (hs : 4 * hbar * G * s_H = 1 * c ^ 3) :
    64 * P_UR ^ 3 = 3 * pi ^ 2 * hbar_c ^ 3 * n_e ^ 4 ∧
    2 * alpha ^ 2 * hbar ^ 2 * L_rad = 3 * G * M * m_p * m_e ^ 2 * c ^ 3 ∧
    64 * Mc ^ 5 ≤ M_bin ^ 5 ∧
    4 * pi * 1 * eta_H = hbar * s_H := by
  have h1 := fermi_sea_ultrarelativistic_polytrope_n3_eos pi n_e k_F hbar_c P_UR hFermi hPress
  have hSig := qou_formC_thomson_cross_section_cleared pi alpha hbar m_e c r_e sigma_T hre hsig
  have hLumC := radiation_luminosity_qou_formC_cleared pi alpha hbar G M m_p m_e c sigma_T L_rad hSig hLum
  have h4pi : 0 < 4 * pi := by linarith
  have h2 : 2 * alpha ^ 2 * hbar ^ 2 * L_rad = 3 * G * M * m_p * m_e ^ 2 * c ^ 3 := by
    have hz := (mul_eq_zero.mp hLumC).resolve_left (ne_of_gt h4pi)
    linarith
  have h3 := (chirp_mass_amgm_ceiling_and_eccentricity_monotonicity
    hM_bin_pos hnu_pos hM_bin hnu hMc (le_refl (0 : R)) (by norm_num : (0 : R) < 1)).2.1
  have hvisc_cl := horizon_viscosity_to_entropy_gn_free_cleared pi G c hbar (1 : R) eta_H s_H heta hs
  have h4G : 0 < 4 * G := mul_pos (by norm_num) hG
  have h4 : 4 * pi * 1 * eta_H = hbar * s_H := by
    have hz := (mul_eq_zero.mp hvisc_cl).resolve_left (ne_of_gt h4G)
    linarith
  exact ⟨h1, h2, h3, h4⟩

end OrderedRingBounds

end QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge
