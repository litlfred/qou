import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-30: BEC Criticality, Degenerate Fermi Gas EOS, Pauli–Landau `3 : -1` Magnetism & Wiedemann–Franz / Wilson Ratio Bridge

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. **Bose–Einstein Condensation**: critical density–thermal wavelength lock `n λ_c³ = ζ(3/2)`,
   condensate fraction monotonicity `N_0 / N = 1 - (T/T_c)^{3/2}`, universal heat-capacity cusp
   `4 ζ(3/2) c_V(T_c^-) = 15 ζ(5/2)` exceeding the classical ideal-gas limit `3/2`, exact
   below-`T_c` entropy-energy lock `5 U = 3 T S`, and 3D non-relativistic virial `3 P = 2 u`,
2. **Ideal 3D Degenerate Fermi Gas**: zero-temperature equation of state `5 P_0 = 2 n E_F`,
   bulk modulus `3 B_0 = 5 P_0 = 2 n E_F > 3 P_0`, first-sound speed `3 c_s² = v_F²` (`c_s < v_F`),
   density monotonicity, and Pauli-exclusion suppression of electronic heat capacity below `3/2 N k_B`,
3. **Pauli Paramagnetism vs Landau Diamagnetism (`3 : -1`) & Bohr–van Leeuwen Limit**:
   free-electron net paramagnetism `3 χ_tot = 2 χ_P > 0`, exact effective-mass crossover
   `3 (m^*)² ≶ m_e²` explaining Bi net diamagnetism vs free-electron paramagnetism, exact
   cancellation at `3 (m^*)² = m_e²`, and classical Bohr–van Leeuwen vanishing `ħ = 0 ⟹ χ = 0`,
4. **Wiedemann–Franz Lorenz Number & Wilson Ratio `R_W = 1` Cross-Sector Bridges**:
   exact `3 e² L_0 = π² k_B²`, scattering-independent thermal/electrical universality, exact
   free-Fermi-gas Wilson ratio `π² k_B² χ_P = 3 μ_0 μ_B² γ` (`R_W = 1`), cross-sector lock
   `e² L_0 χ_P = μ_0 μ_B² γ` (all `3, π², k_B², N(0)` cancel!), Fermi-liquid Stoner enhancement
   `F_0^a < 0 ⟹ R_W > 1`, and exact quantum-Hall / Lorenz bridge `3 h L_0 = π² k_B² R_K`.

All 20 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.BECFermiGasPauliLandauAndLorenzBridge

private lemma lt_of_sq_lt_sq_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 < b ^ 2) : a < b := by
  have hdiff : (b - a) * (b + a) = b ^ 2 - a ^ 2 := by ring
  have hsum : 0 < b + a := by linarith
  have hpos : 0 < b - a := pos_of_mul_pos_left (by linarith : 0 < (b - a) * (b + a)) (le_of_lt hsum)
  linarith

private lemma lt_of_cube_lt_cube_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) (hc : a ^ 3 < b ^ 3) : a < b := by
  have hdiff : (b - a) * (b ^ 2 + b * a + a ^ 2) = b ^ 3 - a ^ 3 := by ring
  have hquad : 0 < b ^ 2 + b * a + a ^ 2 := by positivity
  have hpos : 0 < b - a := pos_of_mul_pos_left (by linarith : 0 < (b - a) * (b ^ 2 + b * a + a ^ 2)) (le_of_lt hquad)
  linarith

/-! ## Section 1: Bose–Einstein Condensation (`ζ(3/2)`, `C_V(T_c^-)` Cusp & Virial) -/

/-- Theorem 1: Higher boson density strictly shortens critical thermal wavelength (`n₁ < n₂ ⟹ λ₂ < λ₁`). -/
theorem bec_critical_density_thermal_wavelength_lock {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (z32 n1 n2 lam1 lam2 : K) (hn1 : 0 < n1) (hlt : n1 < n2)
    (hlam1 : 0 < lam1) (hlam2 : 0 < lam2)
    (h1 : n1 * lam1 ^ 3 = z32) (h2 : n2 * lam2 ^ 3 = z32) :
    lam2 < lam1 := by
  have hdiff : n1 * (lam1 ^ 3 - lam2 ^ 3) = (n2 - n1) * lam2 ^ 3 := by linear_combination h1 - h2
  have hrhs : 0 < (n2 - n1) * lam2 ^ 3 := mul_pos (by linarith) (by positivity)
  have hcube : 0 < lam1 ^ 3 - lam2 ^ 3 :=
    pos_of_mul_pos_right (by linarith : 0 < n1 * (lam1 ^ 3 - lam2 ^ 3)) (le_of_lt hn1)
  exact lt_of_cube_lt_cube_pos hlam2 hlam1 (by linarith)

/-- Theorem 2: BEC condensate fraction `f_0 = 1 - x` lies strictly in `(0, 1)` and strictly decreases with `x = (T/T_c)^{3/2}`. -/
theorem bec_condensate_fraction_strict_bounds {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (x1 x2 f1 f2 : K) (hx1 : 0 < x1) (hlt : x1 < x2) (hx2 : x2 < 1)
    (hf1 : f1 = 1 - x1) (hf2 : f2 = 1 - x2) :
    0 < f2 ∧ f2 < f1 ∧ f1 < 1 := by
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Theorem 3: Universal BEC heat-capacity cusp `4 ζ(3/2) c_V = 15 ζ(5/2)` strictly exceeds classical `3/2`
whenever `2 ζ(3/2) < 5 ζ(5/2)`. -/
theorem bec_heat_capacity_cusp_exceeds_classical_three_halves {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (z32 z52 cV : K) (hz32 : 0 < z32) (hbound : 2 * z32 < 5 * z52)
    (hcusp : 4 * z32 * cV = 15 * z52) :
    3 < 2 * cV := by
  have hdiff : (2 * z32) * (2 * cV - 3) = 3 * (5 * z52 - 2 * z32) := by linear_combination hcusp
  have hrhs : 0 < 3 * (5 * z52 - 2 * z32) := by linarith
  have h2z : 0 < 2 * z32 := by positivity
  have hpos : 0 < 2 * cV - 3 := pos_of_mul_pos_right (by linarith : 0 < (2 * z32) * (2 * cV - 3)) (le_of_lt h2z)
  linarith

/-- Theorem 4: Exact below-`T_c` ideal Bose gas entropy-energy ratio `5 U = 3 T S` (`S T / U = 5/3`). -/
theorem bec_below_tc_entropy_energy_ratio_five_thirds {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N kB T zrat U S : K)
    (hU : 2 * U = 3 * N * kB * T * zrat)
    (hS : 2 * S = 5 * N * kB * zrat) :
    5 * U = 3 * T * S := by
  have hmul : 2 * (5 * U - 3 * T * S) = 0 := by
    linear_combination 5 * hU - (3 * T) * hS
  linarith

/-- Theorem 5: Exact 3D non-relativistic ideal quantum gas virial identity `3 P = 2 u` (`0 < P < u`). -/
theorem bec_free_energy_pressure_virial_relation {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (P u : K) (hu : 0 < u) (hvir : 3 * P = 2 * u) :
    0 < P ∧ P < u := by
  exact ⟨by linarith, by linarith⟩

/-! ## Section 2: Ideal 3D Degenerate Fermi Gas Equation of State & Bulk Modulus -/

/-- Theorem 6: Exact zero-temperature degenerate Fermi gas pressure `5 P_0 = 2 n E_F`. -/
theorem fermi_gas_zero_temp_pressure_energy_lock {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (n EF u0 P0 : K)
    (hu : 5 * u0 = 3 * n * EF) (hP : 3 * P0 = 2 * u0) :
    5 * P0 = 2 * n * EF := by
  have hmul : 3 * (5 * P0 - 2 * n * EF) = 0 := by linear_combination 5 * hP + 2 * hu
  linarith

/-- Theorem 7: Exact degenerate Fermi gas bulk modulus `3 B_0 = 2 n E_F` and strict ordering `P_0 < B_0`. -/
theorem fermi_gas_bulk_modulus_five_thirds_pressure {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (n EF P0 B0 : K) (hn : 0 < n) (hEF : 0 < EF)
    (hP : 5 * P0 = 2 * n * EF) (hB : 3 * B0 = 5 * P0) :
    3 * B0 = 2 * n * EF ∧ P0 < B0 := by
  have hP_pos : 0 < P0 := by
    have h2 : 0 < 2 * n * EF := by positivity
    linarith
  exact ⟨by linear_combination hB + hP, by linarith⟩

/-- Theorem 8: Zero-temperature Fermi-gas first-sound speed `3 c_s² = v_F²` (`c_s < v_F`). -/
theorem fermi_gas_sound_speed_vF_over_sqrt3 {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (m n EF B0 cs vF : K) (hm : 0 < m) (hn : 0 < n) (hcs : 0 < cs) (hvF : 0 < vF)
    (hB : 3 * B0 = 2 * n * EF) (hcs_def : m * n * cs ^ 2 = B0) (hvF_def : m * vF ^ 2 = 2 * EF) :
    3 * cs ^ 2 = vF ^ 2 ∧ cs < vF := by
  have hmn : 0 < m * n := mul_pos hm hn
  have hmul : (m * n) * (3 * cs ^ 2 - vF ^ 2) = 0 := by
    linear_combination 3 * hcs_def + hB - n * hvF_def
  have hsq : 3 * cs ^ 2 = vF ^ 2 := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hmn)
    linarith
  have hlt_sq : cs ^ 2 < vF ^ 2 := by
    have hcs2 : 0 < cs ^ 2 := by positivity
    linarith
  exact ⟨hsq, lt_of_sq_lt_sq_pos hcs hvF hlt_sq⟩

/-- Theorem 9: Strict density monotonicity of degenerate Fermi gas pressure (`n₁ < n₂ ∧ E_{F1} < E_{F2} ⟹ P₁ < P₂`). -/
theorem fermi_gas_pressure_strict_density_monotonicity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (n1 n2 EF1 EF2 P1 P2 : K) (hn1 : 0 < n1) (hEF1 : 0 < EF1) (hnlt : n1 < n2) (hElt : EF1 < EF2)
    (h1 : 5 * P1 = 2 * n1 * EF1) (h2 : 5 * P2 = 2 * n2 * EF2) :
    P1 < P2 := by
  have hdiff : 5 * (P2 - P1) = 2 * ((n2 - n1) * EF2 + n1 * (EF2 - EF1)) := by
    linear_combination h2 - h1
  have hEF2 : 0 < EF2 := lt_trans hEF1 hElt
  have ht1 : 0 < (n2 - n1) * EF2 := mul_pos (by linarith) hEF2
  have ht2 : 0 < n1 * (EF2 - EF1) := mul_pos hn1 (by linarith)
  linarith

/-- Theorem 10: Pauli-exclusion suppression of degenerate electronic heat capacity below classical `3/2 N k_B`. -/
theorem fermi_gas_sommerfeld_linear_heat_capacity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi N kB t Cel : K) (hN : 0 < N) (hkB : 0 < kB) (ht_small : pi ^ 2 * t < 3)
    (hCel : 2 * Cel = pi ^ 2 * N * kB * t) :
    2 * Cel < 3 * N * kB := by
  have hdiff : 3 * N * kB - 2 * Cel = (3 - pi ^ 2 * t) * (N * kB) := by linear_combination -hCel
  have hpos : 0 < (3 - pi ^ 2 * t) * (N * kB) := mul_pos (by linarith) (mul_pos hN hkB)
  linarith

/-! ## Section 3: Pauli Paramagnetism vs Landau Diamagnetism (`3 : -1`) & Bohr–van Leeuwen -/

/-- Theorem 11: Exact Pauli–Landau `3 : -1` net paramagnetism (`3 χ_tot = 2 χ_P`, `0 < χ_tot < χ_P`). -/
theorem pauli_landau_three_to_minus_one_net_paramagnetism {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (chiP chiL chiTot : K) (hP : 0 < chiP)
    (hL : 3 * chiL = -chiP) (hT : chiTot = chiP + chiL) :
    3 * chiTot = 2 * chiP ∧ 0 < chiTot ∧ chiTot < chiP := by
  have h3 : 3 * chiTot = 2 * chiP := by linear_combination 3 * hT + hL
  exact ⟨h3, by linarith, by linarith⟩

/-- Theorem 12: Effective-mass Pauli–Landau diamagnetic/paramagnetic trichotomy:
`3 (m^*)² < m_e² ⟹ χ_tot < 0` (light carriers e.g. Bi) and `m_e² < 3 (m^*)² ⟹ 0 < χ_tot`. -/
theorem pauli_landau_effective_mass_diamagnetic_crossover {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (me mstar chiP chiL chiTot : K) (hm : 0 < mstar) (hP : 0 < chiP)
    (hL : 3 * mstar ^ 2 * chiL = -(me ^ 2) * chiP) (hT : chiTot = chiP + chiL) :
    (3 * mstar ^ 2 < me ^ 2 → chiTot < 0) ∧ (me ^ 2 < 3 * mstar ^ 2 → 0 < chiTot) := by
  have hden : 0 < 3 * mstar ^ 2 := by positivity
  have heq : (3 * mstar ^ 2) * chiTot = (3 * mstar ^ 2 - me ^ 2) * chiP := by
    linear_combination (3 * mstar ^ 2) * hT + hL
  refine ⟨fun hlt => ?_, fun hgt => ?_⟩
  · have hneg : 0 < (3 * mstar ^ 2) * (-chiTot) := by
      have hp : 0 < (me ^ 2 - 3 * mstar ^ 2) * chiP := mul_pos (by linarith) hP
      linarith
    have hnt : 0 < -chiTot := pos_of_mul_pos_right hneg (le_of_lt hden)
    linarith
  · have hpos : 0 < (3 * mstar ^ 2) * chiTot := by
      have hp : 0 < (3 * mstar ^ 2 - me ^ 2) * chiP := mul_pos (by linarith) hP
      linarith
    exact pos_of_mul_pos_right hpos (le_of_lt hden)

/-- Theorem 13: Exact Pauli–Landau cancellation (`χ_tot = 0`) at the critical effective mass `3 (m^*)² = m_e²`. -/
theorem pauli_landau_exact_crossover_cancellation {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (me mstar chiP chiL chiTot : K) (hm : 0 < mstar)
    (hcrit : 3 * mstar ^ 2 = me ^ 2)
    (hL : 3 * mstar ^ 2 * chiL = -(me ^ 2) * chiP) (hT : chiTot = chiP + chiL) :
    chiTot = 0 := by
  have hden : 0 < 3 * mstar ^ 2 := by positivity
  have hmul : (3 * mstar ^ 2) * chiTot = 0 := by
    linear_combination (3 * mstar ^ 2) * hT + hL + chiP * hcrit
  exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hden)

/-- Theorem 14: Exact Bohr–van Leeuwen classical limit (`ħ = 0 ⟹ χ_cl = 0`). -/
theorem bohr_van_leeuwen_classical_vanishing {R : Type*} [CommRing R]
    (C hbar chi : R) (hdef : chi = C * hbar ^ 2) (h0 : hbar = 0) :
    chi = 0 := by
  rw [hdef, h0]
  ring

/-! ## Section 4: Wiedemann–Franz Lorenz Number & Wilson Ratio `R_W = 1` Cross-Sector Bridges -/

/-- Theorem 15: Exact Wiedemann–Franz law `3 e² κ_th = π² k_B² σ T` from `3 e² L_0 = π² k_B²`. -/
theorem wiedemann_franz_lorenz_number_exact {R : Type*} [CommRing R]
    (pi e kB L0 sigma T kappa_th : R)
    (hL : 3 * e ^ 2 * L0 = pi ^ 2 * kB ^ 2) (hWF : kappa_th = L0 * sigma * T) :
    3 * e ^ 2 * kappa_th = pi ^ 2 * kB ^ 2 * sigma * T := by
  linear_combination (3 * e ^ 2) * hWF + (sigma * T) * hL

/-- Theorem 16: Scattering-independent Wiedemann–Franz metal-to-metal ratio (`κ₁ σ₂ = κ₂ σ₁` at common `T`). -/
theorem wiedemann_franz_conductance_ratio_universality {R : Type*} [CommRing R]
    (L0 T sig1 sig2 kap1 kap2 : R)
    (h1 : kap1 = L0 * sig1 * T) (h2 : kap2 = L0 * sig2 * T) :
    kap1 * sig2 = kap2 * sig1 := by
  linear_combination sig2 * h1 - sig1 * h2

/-- Theorem 17: Exact free-Fermi-gas Wilson Ratio unity (`π² k_B² χ_P = 3 μ_0 μ_B² γ`, `N(0)` cancels identically!). -/
theorem wilson_ratio_free_fermi_gas_exact_unity {R : Type*} [CommRing R]
    (pi kB mu0 muB N0 chiP gamma : R)
    (hP : chiP = mu0 * muB ^ 2 * N0) (hg : 3 * gamma = pi ^ 2 * kB ^ 2 * N0) :
    pi ^ 2 * kB ^ 2 * chiP = 3 * mu0 * muB ^ 2 * gamma := by
  linear_combination (pi ^ 2 * kB ^ 2) * hP - (mu0 * muB ^ 2) * hg

/-- Theorem 18: Cross-sector Lorenz–Pauli–Sommerfeld identity `e² L_0 χ_P = μ_0 μ_B² γ`
(`3, π², k_B², N(0)` all cancel identically!). -/
theorem wilson_ratio_lorenz_connection {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi e kB mu0 muB L0 chiP gamma : K)
    (hL : 3 * e ^ 2 * L0 = pi ^ 2 * kB ^ 2)
    (hW : pi ^ 2 * kB ^ 2 * chiP = 3 * mu0 * muB ^ 2 * gamma) :
    e ^ 2 * L0 * chiP = mu0 * muB ^ 2 * gamma := by
  have hmul : 3 * (e ^ 2 * L0 * chiP - mu0 * muB ^ 2 * gamma) = 0 := by
    linear_combination chiP * hL + hW
  linarith

/-- Theorem 19: Landau Fermi-liquid Wilson ratio enhancement (`F_0^a < 0 ⟹ 1 < R_W`; `0 < F_0^a ⟹ R_W < 1`). -/
theorem wilson_ratio_fermi_liquid_enhancement {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (F0a RW : K) (hden : 0 < 1 + F0a) (hdef : (1 + F0a) * RW = 1) :
    (F0a < 0 → 1 < RW) ∧ (0 < F0a → RW < 1) := by
  refine ⟨fun hneg => ?_, fun hpos => ?_⟩
  · have hdiff : (1 + F0a) * (RW - 1) = -F0a := by linear_combination hdef
    have hp : 0 < RW - 1 := pos_of_mul_pos_right (by linarith : 0 < (1 + F0a) * (RW - 1)) (le_of_lt hden)
    linarith
  · have hdiff : (1 + F0a) * (1 - RW) = F0a := by linear_combination -hdef
    have hp : 0 < 1 - RW := pos_of_mul_pos_right (by linarith : 0 < (1 + F0a) * (1 - RW)) (le_of_lt hden)
    linarith

/-- Theorem 20: Exact Quantum-Hall / Wiedemann–Franz bridge `3 h L_0 = π² k_B² R_K` (`e²` cancels identically!)
and strict positivity `0 < L_0`. -/
theorem lorenz_number_von_klitzing_bridge {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi e h kB L0 RK : K) (hpi : 0 < pi) (he : 0 < e) (hkB : 0 < kB)
    (hL : 3 * e ^ 2 * L0 = pi ^ 2 * kB ^ 2) (hRK : e ^ 2 * RK = h) :
    3 * h * L0 = pi ^ 2 * kB ^ 2 * RK ∧ 0 < L0 := by
  have he2 : 0 < e ^ 2 := by positivity
  have hmul : e ^ 2 * (3 * h * L0 - pi ^ 2 * kB ^ 2 * RK) = 0 := by
    linear_combination h * hL - (pi ^ 2 * kB ^ 2) * hRK
  have heq : 3 * h * L0 = pi ^ 2 * kB ^ 2 * RK := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt he2)
    linarith
  have hnum : 0 < pi ^ 2 * kB ^ 2 := by positivity
  have hL_pos : 0 < L0 :=
    pos_of_mul_pos_right (by linarith : 0 < (3 * e ^ 2) * L0) (by positivity)
  exact ⟨heq, hL_pos⟩

end QOU.StandardModel.BECFermiGasPauliLandauAndLorenzBridge
