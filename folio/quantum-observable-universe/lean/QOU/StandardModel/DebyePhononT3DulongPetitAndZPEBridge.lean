import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-32: Quantum Solid-State Phonon Thermodynamics — Debye `T³` Law, Dulong–Petit Ceiling, Zero-Point Energy & Electron–Phonon Crossover Bridge

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. **Debye `T³` Law & Phonon–Photon `3 : 2` Polarization Bridge**: exact `I_4 = 4 I_3` link
   to `#19056` Stefan–Boltzmann (`15 I_4 = 4 π⁴`), cleared-denominator low-`T` heat capacity
   `5 C_V Θ_D³ = 12 π⁴ N k_B T³`, cubic temperature monotonicity, stiffer-lattice suppression,
   and exact `2 u_ph c_s³ = 3 u_em c³` (`3 : 2` acoustic-vs-photon polarization lock),
2. **Debye Zero-Point Energy & High-`T` Dulong–Petit Ceiling**: `8 U_ZPE = 9 N k_B Θ_D > 0`,
   exact `8 U_ZPE = 3 U_cl(Θ_D)` quantum zero-point fraction, strict high-`T` Bernoulli quantum
   suppression `C_V^{hi}(y) < 3 N k_B` for every `y = Θ_D / T > 0`, exact `y = 0` Dulong–Petit
   limit, and monotonicity in `y = Θ_D / T`,
3. **Metal Electronic-vs-Phonon Heat-Capacity Crossover (`C_V = γ T + β T³`)**: exact balance
   `γ T_c = β T_c³` at `T_c² β = γ`, strict electron dominance for `0 < T < T_c`, strict phonon
   dominance for `T_c < T`, positive crossover uniqueness, and linearized `C_V / T = γ + β T²`,
4. **Harmonic-Cube Mean Sound Velocity (`3 / c_s³ = 1 / c_L³ + 2 / c_T³`)**: strict sandwich
   `c_T < c_s < c_L` for `0 < c_T < c_L`, isotropic limit `c_L = c_T ⟹ c_s = c_T`, strict
   transverse-mode dominance (`c_T³ < 2 c_L³`), and Debye-temperature monotonicity in `c_s`.

All 20 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.DebyePhononT3DulongPetitAndZPEBridge

private lemma sq_lt_sq_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have h : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
  have hp : 0 < (b - a) * (b + a) := mul_pos (by linarith) (by linarith)
  linarith

private lemma cube_lt_cube_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a < b) : a ^ 3 < b ^ 3 := by
  have hb : 0 < b := lt_trans ha hab
  have h : b ^ 3 - a ^ 3 = (b - a) * (b ^ 2 + b * a + a ^ 2) := by ring
  have hp : 0 < (b - a) * (b ^ 2 + b * a + a ^ 2) := mul_pos (by linarith) (by positivity)
  linarith

private lemma lt_of_cube_lt_cube_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) (hc : a ^ 3 < b ^ 3) : a < b := by
  have hdiff : (b - a) * (b ^ 2 + b * a + a ^ 2) = b ^ 3 - a ^ 3 := by ring
  have hquad : 0 < b ^ 2 + b * a + a ^ 2 := by positivity
  have hpos : 0 < b - a := pos_of_mul_pos_left (by linarith : 0 < (b - a) * (b ^ 2 + b * a + a ^ 2)) (le_of_lt hquad)
  linarith

private lemma eq_of_cube_eq_cube_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) (hc : a ^ 3 = b ^ 3) : a = b := by
  have hmul : (a - b) * (a ^ 2 + a * b + b ^ 2) = 0 := by linear_combination hc
  have hquad : 0 < a ^ 2 + a * b + b ^ 2 := by positivity
  have h0 := (mul_eq_zero.mp hmul).resolve_right (ne_of_gt hquad)
  linarith

private lemma eq_of_sq_eq_sq_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 = b ^ 2) : a = b := by
  have hmul : (a - b) * (a + b) = 0 := by linear_combination hsq
  have hsum : 0 < a + b := by linarith
  have h0 := (mul_eq_zero.mp hmul).resolve_right (ne_of_gt hsum)
  linarith

/-! ## Section 1: Debye `T³` Law & Phonon–Photon `3 : 2` Polarization Bridge -/

/-- Theorem 1: Exact Debye-to-blackbody integral lock `I_4 = 4 I_3` (`15 I_3 = π⁴ ∧ 15 I_4 = 4 π⁴`). -/
theorem debye_integral_i4_four_times_blackbody_i3 {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi I3 I4 : K) (h3 : 15 * I3 = pi ^ 4) (h4 : 15 * I4 = 4 * pi ^ 4) :
    I4 = 4 * I3 := by
  have hmul : 15 * (I4 - 4 * I3) = 0 := by linear_combination h4 - 4 * h3
  linarith

/-- Theorem 2: Cleared-denominator Debye `T³` law `5 C_V Θ_D³ = 12 π⁴ N k_B T³`. -/
theorem debye_t3_low_temp_heat_capacity_law {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi N kB T ThD I4 CV : K)
    (hI4 : 15 * I4 = 4 * pi ^ 4) (hCV : CV * ThD ^ 3 = 9 * N * kB * T ^ 3 * I4) :
    5 * CV * ThD ^ 3 = 12 * pi ^ 4 * N * kB * T ^ 3 := by
  have hmul : 3 * (5 * CV * ThD ^ 3 - 12 * pi ^ 4 * N * kB * T ^ 3) = 0 := by
    linear_combination 15 * hCV + (9 * N * kB * T ^ 3) * hI4
  linarith

/-- Theorem 3: Strict cubic temperature monotonicity of Debye `T³` heat capacity (`0 < T₁ < T₂ ⟹ C₁ < C₂`). -/
theorem debye_t3_heat_capacity_cubic_temperature_monotonicity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi N kB ThD T1 T2 C1 C2 : K)
    (hpi : 0 < pi) (hN : 0 < N) (hkB : 0 < kB) (hTh : 0 < ThD) (hT1 : 0 < T1) (hlt : T1 < T2)
    (h1 : 5 * C1 * ThD ^ 3 = 12 * pi ^ 4 * N * kB * T1 ^ 3)
    (h2 : 5 * C2 * ThD ^ 3 = 12 * pi ^ 4 * N * kB * T2 ^ 3) :
    C1 < C2 := by
  have hcube : T1 ^ 3 < T2 ^ 3 := cube_lt_cube_of_pos hT1 hlt
  have hdiff : (5 * ThD ^ 3) * (C2 - C1) = (12 * pi ^ 4 * N * kB) * (T2 ^ 3 - T1 ^ 3) := by
    linear_combination h2 - h1
  have hrhs : 0 < (12 * pi ^ 4 * N * kB) * (T2 ^ 3 - T1 ^ 3) := mul_pos (by positivity) (by linarith)
  have hden : 0 < 5 * ThD ^ 3 := by positivity
  have hpos : 0 < C2 - C1 := pos_of_mul_pos_right (by linarith : 0 < (5 * ThD ^ 3) * (C2 - C1)) (le_of_lt hden)
  linarith

/-- Theorem 4: Stiffer crystal (`Θ_D1 < Θ_D2`, e.g. Diamond vs Lead) strictly lowers low-`T` heat capacity (`C₂ < C₁`). -/
theorem debye_t3_stiffer_lattice_lower_heat_capacity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi N kB T Th1 Th2 C1 C2 : K)
    (hpi : 0 < pi) (hN : 0 < N) (hkB : 0 < kB) (hT : 0 < T) (hTh1 : 0 < Th1) (hlt : Th1 < Th2)
    (h1 : 5 * C1 * Th1 ^ 3 = 12 * pi ^ 4 * N * kB * T ^ 3)
    (h2 : 5 * C2 * Th2 ^ 3 = 12 * pi ^ 4 * N * kB * T ^ 3) :
    C2 < C1 := by
  have hTh2 : 0 < Th2 := lt_trans hTh1 hlt
  have hcube : Th1 ^ 3 < Th2 ^ 3 := cube_lt_cube_of_pos hTh1 hlt
  have hnum : 0 < 12 * pi ^ 4 * N * kB * T ^ 3 := by positivity
  have hC2_pos : 0 < C2 :=
    pos_of_mul_pos_right (by linarith : 0 < (5 * Th2 ^ 3) * C2) (by positivity)
  have hdiff : (5 * Th1 ^ 3) * (C1 - C2) = (5 * (Th2 ^ 3 - Th1 ^ 3)) * C2 := by linear_combination h1 - h2
  have hrhs : 0 < (5 * (Th2 ^ 3 - Th1 ^ 3)) * C2 := mul_pos (by linarith) hC2_pos
  have hpos : 0 < C1 - C2 := pos_of_mul_pos_right (by linarith : 0 < (5 * Th1 ^ 3) * (C1 - C2)) (by positivity)
  linarith

/-- Theorem 5: Phonon–photon `3 : 2` polarization bridge (`2 u_ph c_s³ = 3 u_em c³`) and strict
phonon energy-density dominance `u_em < u_ph` whenever `0 < c_s < c`. -/
theorem phonon_photon_three_to_two_polarization_bridge {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (Krad cs c uph uem : K) (hK : 0 < Krad) (hcs : 0 < cs) (hlt : cs < c)
    (hph : uph * cs ^ 3 = 3 * Krad) (hem : uem * c ^ 3 = 2 * Krad) :
    2 * uph * cs ^ 3 = 3 * uem * c ^ 3 ∧ uem < uph := by
  have hbridge : 2 * uph * cs ^ 3 = 3 * uem * c ^ 3 := by linear_combination 2 * hph - 3 * hem
  have hc : 0 < c := lt_trans hcs hlt
  have hcube : cs ^ 3 < c ^ 3 := cube_lt_cube_of_pos hcs hlt
  have huem_pos : 0 < uem := pos_of_mul_pos_left (by linarith : 0 < uem * c ^ 3) (by positivity)
  have hdiff : (2 * cs ^ 3) * (uph - uem) = (3 * c ^ 3 - 2 * cs ^ 3) * uem := by linear_combination hbridge
  have hcoef : 0 < 3 * c ^ 3 - 2 * cs ^ 3 := by
    have hcs3 : 0 < cs ^ 3 := by positivity
    linarith
  have hrhs : 0 < (3 * c ^ 3 - 2 * cs ^ 3) * uem := mul_pos hcoef huem_pos
  have hpos : 0 < uph - uem := pos_of_mul_pos_right (by linarith : 0 < (2 * cs ^ 3) * (uph - uem)) (by positivity)
  exact ⟨hbridge, by linarith⟩

/-! ## Section 2: Debye Zero-Point Energy & High-`T` Dulong–Petit Ceiling -/

/-- Theorem 6: Debye zero-point energy `8 U_ZPE = 9 N k_B Θ_D` is strictly positive and increases with `Θ_D`. -/
theorem debye_zero_point_energy_exact_nine_eighths {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N kB Th1 Th2 U1 U2 : K) (hN : 0 < N) (hkB : 0 < kB) (hTh1 : 0 < Th1) (hlt : Th1 < Th2)
    (h1 : 8 * U1 = 9 * N * kB * Th1) (h2 : 8 * U2 = 9 * N * kB * Th2) :
    0 < U1 ∧ U1 < U2 := by
  have hU1_pos : 0 < U1 := by
    have hr : 0 < 9 * N * kB * Th1 := by positivity
    linarith
  have hdiff : 8 * (U2 - U1) = (9 * N * kB) * (Th2 - Th1) := by linear_combination h2 - h1
  have hrhs : 0 < (9 * N * kB) * (Th2 - Th1) := mul_pos (by positivity) (by linarith)
  exact ⟨hU1_pos, by linarith⟩

/-- Theorem 7: Exact `3/8` zero-point-to-classical thermal energy ratio at `T = Θ_D` (`8 U_ZPE = 3 U_cl`). -/
theorem debye_zpe_to_classical_thermal_ratio {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N kB ThD UZPE Ucl : K) (hN : 0 < N) (hkB : 0 < kB) (hTh : 0 < ThD)
    (hZ : 8 * UZPE = 9 * N * kB * ThD) (hC : Ucl = 3 * N * kB * ThD) :
    8 * UZPE = 3 * Ucl ∧ UZPE < Ucl := by
  have heq : 8 * UZPE = 3 * Ucl := by linear_combination hZ - 3 * hC
  have hUcl_pos : 0 < Ucl := by
    have hr : 0 < 3 * N * kB * ThD := by positivity
    linarith
  exact ⟨heq, by linarith⟩

/-- Theorem 8: Strict quantum suppression below Dulong–Petit (`20 C_hi = 3 N k_B (20 - y²)` with `y > 0` implies `C_hi < 3 N k_B`). -/
theorem debye_high_temp_quantum_suppression_below_dulong_petit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N kB y Chi : K) (hN : 0 < N) (hkB : 0 < kB) (hy : 0 < y)
    (hhi : 20 * Chi = 3 * N * kB * (20 - y ^ 2)) :
    Chi < 3 * N * kB := by
  have hdiff : 20 * (3 * N * kB - Chi) = (3 * N * kB) * y ^ 2 := by linear_combination -hhi
  have hrhs : 0 < (3 * N * kB) * y ^ 2 := by positivity
  linarith

/-- Theorem 9: Exact high-temperature classical Dulong–Petit limit (`y = 0 ⟹ C_hi = 3 N k_B`). -/
theorem debye_high_temp_classical_dulong_petit_limit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N kB y Chi : K) (hy : y = 0) (hhi : 20 * Chi = 3 * N * kB * (20 - y ^ 2)) :
    Chi = 3 * N * kB := by
  rw [hy] at hhi
  linarith

/-- Theorem 10: Larger `y = Θ_D / T` strictly deepens quantum heat-capacity suppression (`0 < y₁ < y₂ ⟹ C₂ < C₁`). -/
theorem debye_high_temp_monotone_in_y {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N kB y1 y2 C1 C2 : K) (hN : 0 < N) (hkB : 0 < kB) (hy1 : 0 < y1) (hlt : y1 < y2)
    (h1 : 20 * C1 = 3 * N * kB * (20 - y1 ^ 2))
    (h2 : 20 * C2 = 3 * N * kB * (20 - y2 ^ 2)) :
    C2 < C1 := by
  have hsq : y1 ^ 2 < y2 ^ 2 := sq_lt_sq_of_pos hy1 hlt
  have hdiff : 20 * (C1 - C2) = (3 * N * kB) * (y2 ^ 2 - y1 ^ 2) := by linear_combination h1 - h2
  have hrhs : 0 < (3 * N * kB) * (y2 ^ 2 - y1 ^ 2) := mul_pos (by positivity) (by linarith)
  linarith

/-- Theorem 11: Molar Dulong–Petit constant `C_DP = 3 R = 3 N_A k_B` positivity. -/
theorem debye_molar_dulong_petit_3R_positivity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (NA kB R CDP : K) (hNA : 0 < NA) (hkB : 0 < kB)
    (hR : R = NA * kB) (hC : CDP = 3 * R) :
    CDP = 3 * NA * kB ∧ 0 < CDP := by
  have heq : CDP = 3 * NA * kB := by linear_combination hC + 3 * hR
  exact ⟨heq, by rw [heq]; positivity⟩

/-! ## Section 3: Metal Electronic-vs-Phonon Heat-Capacity Crossover (`C_V = γ T + β T³`) -/

/-- Theorem 12: Exact 50/50 electronic-phonon balance at `T_c² β = γ` (`γ T_c = β T_c³`). -/
theorem metal_electron_phonon_crossover_exact_balance {R : Type*} [CommRing R]
    (gamma beta Tc Ctot : R)
    (hcross : Tc ^ 2 * beta = gamma) (hC : Ctot = gamma * Tc + beta * Tc ^ 3) :
    gamma * Tc = beta * Tc ^ 3 ∧ Ctot = 2 * gamma * Tc := by
  have heq : gamma * Tc = beta * Tc ^ 3 := by linear_combination -Tc * hcross
  exact ⟨heq, by linear_combination hC - heq⟩

/-- Theorem 13: Strict low-temperature electronic dominance (`0 < T < T_c ⟹ β T³ < γ T`). -/
theorem metal_low_temp_electron_dominance {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (gamma beta Tc T : K) (hbeta : 0 < beta) (hT : 0 < T) (hlt : T < Tc)
    (hcross : Tc ^ 2 * beta = gamma) :
    beta * T ^ 3 < gamma * T := by
  have hsq : T ^ 2 < Tc ^ 2 := sq_lt_sq_of_pos hT hlt
  have hdiff : gamma * T - beta * T ^ 3 = (beta * T) * (Tc ^ 2 - T ^ 2) := by linear_combination -T * hcross
  have hrhs : 0 < (beta * T) * (Tc ^ 2 - T ^ 2) := mul_pos (mul_pos hbeta hT) (by linarith)
  linarith

/-- Theorem 14: Strict high-temperature phonon dominance (`T_c < T ⟹ γ T < β T³`). -/
theorem metal_high_temp_phonon_dominance {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (gamma beta Tc T : K) (hbeta : 0 < beta) (hTc : 0 < Tc) (hlt : Tc < T)
    (hcross : Tc ^ 2 * beta = gamma) :
    gamma * T < beta * T ^ 3 := by
  have hT : 0 < T := lt_trans hTc hlt
  have hsq : Tc ^ 2 < T ^ 2 := sq_lt_sq_of_pos hTc hlt
  have hdiff : beta * T ^ 3 - gamma * T = (beta * T) * (T ^ 2 - Tc ^ 2) := by linear_combination T * hcross
  have hrhs : 0 < (beta * T) * (T ^ 2 - Tc ^ 2) := mul_pos (mul_pos hbeta hT) (by linarith)
  linarith

/-- Theorem 15: Uniqueness of the positive electron–phonon crossover temperature (`T₁ = T₂`). -/
theorem metal_crossover_temperature_uniqueness {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (gamma beta T1 T2 : K) (hbeta : 0 < beta) (h1pos : 0 < T1) (h2pos : 0 < T2)
    (h1 : T1 ^ 2 * beta = gamma) (h2 : T2 ^ 2 * beta = gamma) :
    T1 = T2 := by
  have hmul : beta * (T1 ^ 2 - T2 ^ 2) = 0 := by linear_combination h1 - h2
  have hsq : T1 ^ 2 = T2 ^ 2 := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hbeta)
    linarith
  exact eq_of_sq_eq_sq_pos h1pos h2pos hsq

/-- Theorem 16: Linearized low-`T` calorimetry law (`C_V / T = γ + β T²`). -/
theorem metal_linearized_cv_over_t_intercept_slope {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (gamma beta T CV CoverT : K) (hT : 0 < T)
    (hCV : CV = gamma * T + beta * T ^ 3) (hdiv : CoverT * T = CV) :
    CoverT = gamma + beta * T ^ 2 := by
  have hmul : T * (CoverT - (gamma + beta * T ^ 2)) = 0 := by linear_combination hdiv + hCV
  have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hT)
  linarith

/-! ## Section 4: Harmonic-Cube Mean Sound Velocity (`3 / c_s³ = 1 / c_L³ + 2 / c_T³`) -/

/-- Theorem 17: Strict harmonic-cube sound-velocity sandwich (`0 < c_T < c_L ⟹ c_T < c_s < c_L`). -/
theorem debye_mean_sound_velocity_strict_sandwich {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (cL cT cs : K) (hcT : 0 < cT) (hlt : cT < cL) (hcs : 0 < cs)
    (hharm : 3 * cL ^ 3 * cT ^ 3 = cs ^ 3 * (cT ^ 3 + 2 * cL ^ 3)) :
    cT < cs ∧ cs < cL := by
  have hcL : 0 < cL := lt_trans hcT hlt
  have hcube : cT ^ 3 < cL ^ 3 := cube_lt_cube_of_pos hcT hlt
  have hden : 0 < cT ^ 3 + 2 * cL ^ 3 := by positivity
  have hlo_diff : (cT ^ 3 + 2 * cL ^ 3) * (cs ^ 3 - cT ^ 3) = cT ^ 3 * (cL ^ 3 - cT ^ 3) := by
    linear_combination -hharm
  have hlo_rhs : 0 < cT ^ 3 * (cL ^ 3 - cT ^ 3) := mul_pos (by positivity) (by linarith)
  have hlo_cube : 0 < cs ^ 3 - cT ^ 3 :=
    pos_of_mul_pos_right (by linarith : 0 < (cT ^ 3 + 2 * cL ^ 3) * (cs ^ 3 - cT ^ 3)) (le_of_lt hden)
  have hhi_diff : (cT ^ 3 + 2 * cL ^ 3) * (cL ^ 3 - cs ^ 3) = (2 * cL ^ 3) * (cL ^ 3 - cT ^ 3) := by
    linear_combination hharm
  have hhi_rhs : 0 < (2 * cL ^ 3) * (cL ^ 3 - cT ^ 3) := mul_pos (by positivity) (by linarith)
  have hhi_cube : 0 < cL ^ 3 - cs ^ 3 :=
    pos_of_mul_pos_right (by linarith : 0 < (cT ^ 3 + 2 * cL ^ 3) * (cL ^ 3 - cs ^ 3)) (le_of_lt hden)
  exact ⟨lt_of_cube_lt_cube_pos hcT hcs (by linarith), lt_of_cube_lt_cube_pos hcs hcL (by linarith)⟩

/-- Theorem 18: Isotropic limit (`c_L = c_T ⟹ c_s = c_T`). -/
theorem debye_mean_sound_velocity_isotropic_limit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (cL cT cs : K) (hcT : 0 < cT) (hcs : 0 < cs) (heq : cL = cT)
    (hharm : 3 * cL ^ 3 * cT ^ 3 = cs ^ 3 * (cT ^ 3 + 2 * cL ^ 3)) :
    cs = cT := by
  rw [heq] at hharm
  have hmul : (3 * cT ^ 3) * (cs ^ 3 - cT ^ 3) = 0 := by linear_combination -hharm
  have hden : 0 < 3 * cT ^ 3 := by positivity
  have hcube : cs ^ 3 = cT ^ 3 := by
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hden)
    linarith
  exact eq_of_cube_eq_cube_pos hcs hcT hcube

/-- Theorem 19: Transverse acoustic modes strictly dominate longitudinal contribution (`0 < c_T < c_L ⟹ c_T³ < 2 c_L³`). -/
theorem debye_transverse_mode_dominance_over_longitudinal {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (cL cT : K) (hcT : 0 < cT) (hlt : cT < cL) :
    cT ^ 3 < 2 * cL ^ 3 := by
  have hcL : 0 < cL := lt_trans hcT hlt
  have hcube : cT ^ 3 < cL ^ 3 := cube_lt_cube_of_pos hcT hlt
  have hcL3 : 0 < cL ^ 3 := by positivity
  linarith

/-- Theorem 20: Debye temperature increases strictly with mean acoustic sound velocity (`c₁ < c₂ ⟹ Θ_D1 < Θ_D2`). -/
theorem debye_temperature_linear_in_sound_velocity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kB hbar qD c1 c2 Th1 Th2 : K) (hkB : 0 < kB) (hhbar : 0 < hbar) (hqD : 0 < qD) (hlt : c1 < c2)
    (h1 : kB * Th1 = hbar * qD * c1) (h2 : kB * Th2 = hbar * qD * c2) :
    Th1 < Th2 := by
  have hdiff : kB * (Th2 - Th1) = (hbar * qD) * (c2 - c1) := by linear_combination h2 - h1
  have hrhs : 0 < (hbar * qD) * (c2 - c1) := mul_pos (mul_pos hhbar hqD) (by linarith)
  have hpos : 0 < Th2 - Th1 := pos_of_mul_pos_right (by linarith : 0 < kB * (Th2 - Th1)) (le_of_lt hkB)
  linarith

end QOU.StandardModel.DebyePhononT3DulongPetitAndZPEBridge
