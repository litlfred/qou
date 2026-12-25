import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-18: Chandrasekhar Mass Limit, Lane–Emden Polytropes, Oppenheimer–Volkoff Free-Fermi Limit & Γ₁ > 4/3 Stability

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. Polytropic Virial & Total Energy Theorem (`3 (Γ₁ - 1) E_tot = (3 Γ₁ - 4) U_grav`), proving
   dynamical stability `E_tot < 0 ↔ Γ₁ > 4/3`, neutral instability `E_tot = 0` at `Γ₁ = 4/3` (`n = 3`),
   and instability `E_tot > 0` for `1 < Γ₁ < 4/3`,
2. Polytropic index conversion `n (3 Γ₁ - 4) = 3 - n`, non-relativistic `n = 3/2` stability &
   inverted mass-radius cube law `R³ M = const` (`M₁ < M₂ ⟹ R₂ < R₁`), and ultra-relativistic
   `n = 3` central-density independence,
3. Chandrasekhar `Y_e²` quadratic scaling, exact iron-to-carbon ratio `196 M_Fe = 169 M_C < 196 M_C`,
   and the micro-macro Planck-cube nucleon-count law `N_Ch m_u³ = α_Ch M_Pl³`,
4. Exact analytic Lane–Emden polynomial benchmarks (`n = 0` and `n = 5` Schuster),
5. General Relativistic TOV gravity amplification over Newtonian hydrostatic equilibrium,
   Buchdahl compactness horizon avoidance, Oppenheimer–Volkoff vs QOU RMF mass-lift ordering,
   and exact ideal relativistic Fermi-gas trace-positivity cancellation & causal sound speed
   `c_s²(x) = x² / (3 (1 + x²)) < 1/3 < 1`.

All 18 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.ChandrasekharLimitAndPolytropeStabilityBridge

/-! ## Section 1: Virial Theorem & Polytropic Dynamical Stability (`Γ₁ > 4/3`) -/

/-- Theorem 1: Exact polytropic Virial total-energy identity `3 (Γ₁ - 1) E_tot = (3 Γ₁ - 4) U_grav`. -/
theorem polytropic_total_energy_virial_exact {R : Type*} [CommRing R]
    (G1 Uint Ugrav Etot : R)
    (hvir : 3 * (G1 - 1) * Uint + Ugrav = 0)
    (hE : Etot = Uint + Ugrav) :
    3 * (G1 - 1) * Etot = (3 * G1 - 4) * Ugrav := by
  rw [hE]
  linear_combination hvir

/-- Theorem 2: Dynamical stability criterion: for `Γ₁ > 1` and gravitational energy `U_grav < 0`,
a polytrope is gravitationally bound (`E_tot < 0`) iff `3 Γ₁ > 4` (`Γ₁ > 4/3`). -/
theorem polytrope_dynamical_stability_iff_gamma_gt_four_thirds {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K]
    (G1 Uint Ugrav Etot : K)
    (hG1 : 1 < G1) (hU : Ugrav < 0)
    (hvir : 3 * (G1 - 1) * Uint + Ugrav = 0)
    (hE : Etot = Uint + Ugrav) :
    Etot < 0 ↔ 4 < 3 * G1 := by
  have hident := polytropic_total_energy_virial_exact G1 Uint Ugrav Etot hvir hE
  have hden : 0 < 3 * (G1 - 1) := by linarith
  constructor
  · intro hEtot
    have hlhs : 3 * (G1 - 1) * Etot < 0 := mul_neg_of_pos_of_neg hden hEtot
    have hrhs : (3 * G1 - 4) * Ugrav < 0 := by linarith
    by_contra hle
    push_neg at hle
    have : 0 ≤ (3 * G1 - 4) * Ugrav := mul_nonneg_of_nonpos_of_nonpos (by linarith) (le_of_lt hU)
    linarith
  · intro hgt
    have hrhs : (3 * G1 - 4) * Ugrav < 0 := mul_neg_of_pos_of_neg (by linarith) hU
    have hlhs : 3 * (G1 - 1) * Etot < 0 := by linarith
    by_contra hge
    push_neg at hge
    have : 0 ≤ 3 * (G1 - 1) * Etot := mul_nonneg (le_of_lt hden) hge
    linarith

/-- Theorem 3: Exact neutral instability (`E_tot = 0`) at the ultra-relativistic limit `3 Γ₁ = 4`. -/
theorem polytrope_neutral_instability_at_four_thirds {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (G1 Uint Ugrav Etot : K)
    (hfour : 3 * G1 = 4)
    (hvir : 3 * (G1 - 1) * Uint + Ugrav = 0)
    (hE : Etot = Uint + Ugrav) :
    Etot = 0 := by
  have hident := polytropic_total_energy_virial_exact G1 Uint Ugrav Etot hvir hE
  have h1 : 3 * (G1 - 1) = 1 := by linarith
  have h2 : 3 * G1 - 4 = 0 := by linarith
  rw [h1, h2, one_mul, zero_mul] at hident
  exact hident

/-- Theorem 4: Strict dynamical instability (`0 < E_tot`) whenever `1 < Γ₁ < 4/3` and `U_grav < 0`. -/
theorem polytrope_unbound_below_four_thirds {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (G1 Uint Ugrav Etot : K)
    (hG1 : 1 < G1) (hlt : 3 * G1 < 4) (hU : Ugrav < 0)
    (hvir : 3 * (G1 - 1) * Uint + Ugrav = 0)
    (hE : Etot = Uint + Ugrav) :
    0 < Etot := by
  have hident := polytropic_total_energy_virial_exact G1 Uint Ugrav Etot hvir hE
  have hden : 0 < 3 * (G1 - 1) := by linarith
  have hrhs : 0 < (3 * G1 - 4) * Ugrav := mul_pos_of_neg_of_neg (by linarith) hU
  have hlhs : 0 < 3 * (G1 - 1) * Etot := by linarith
  by_contra hle
  push_neg at hle
  have : 3 * (G1 - 1) * Etot ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-! ## Section 2: Polytropic Index Conversion & White-Dwarf Mass-Radius Law -/

/-- Theorem 5: Polytropic index conversion `n Γ₁ = n + 1 ⟹ n (3 Γ₁ - 4) = 3 - n`, proving
`4 < 3 Γ₁ ↔ n < 3` for all `n > 0`. -/
theorem polytrope_index_gamma_conversion {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (n G1 : K) (hn : 0 < n) (hpol : n * G1 = n + 1) :
    n * (3 * G1 - 4) = 3 - n ∧ (4 < 3 * G1 ↔ n < 3) := by
  have hident : n * (3 * G1 - 4) = 3 - n := by linear_combination 3 * hpol
  refine ⟨hident, ?_⟩
  constructor
  · intro hgt
    have hpos : 0 < n * (3 * G1 - 4) := mul_pos hn (by linarith)
    linarith
  · intro hlt
    have hpos : 0 < n * (3 * G1 - 4) := by linarith
    by_contra hle
    push_neg at hle
    have : n * (3 * G1 - 4) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hn) (by linarith)
    linarith

/-- Theorem 6: Non-relativistic degenerate Fermi gas (`n = 3/2`, `Γ₁ = 5/3`) satisfies `2 E_tot = U_grav < 0`. -/
theorem nonrelativistic_fermi_polytrope_is_stable {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (G1 Uint Ugrav Etot : K)
    (h53 : 3 * G1 = 5) (hU : Ugrav < 0)
    (hvir : 3 * (G1 - 1) * Uint + Ugrav = 0)
    (hE : Etot = Uint + Ugrav) :
    2 * Etot = Ugrav ∧ Etot < 0 := by
  have hident := polytropic_total_energy_virial_exact G1 Uint Ugrav Etot hvir hE
  have h1 : 3 * (G1 - 1) = 2 := by linarith
  have h2 : 3 * G1 - 4 = 1 := by linarith
  rw [h1, h2, one_mul] at hident
  exact ⟨hident, by linarith⟩

/-- Theorem 7: Non-relativistic (`n = 3/2`) white-dwarf inverted mass-radius law `R³ M = const`:
heavier white dwarfs have strictly smaller radii (`M₁ < M₂ ⟹ R₂ < R₁`). -/
theorem polytrope_mass_radius_nonrel_cube_law {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (R1 R2 M1 M2 C : K)
    (hR1 : 0 < R1) (hR2 : 0 < R2) (hM1 : 0 < M1) (hlt : M1 < M2)
    (h1 : R1 ^ 3 * M1 = C) (h2 : R2 ^ 3 * M2 = C) :
    R2 < R1 := by
  have hM2 : 0 < M2 := lt_trans hM1 hlt
  have hdiff : M2 * (R1 ^ 3 - R2 ^ 3) = R1 ^ 3 * (M2 - M1) := by linear_combination h1 - h2
  have hpos : 0 < M2 * (R1 ^ 3 - R2 ^ 3) := by
    rw [hdiff]
    exact mul_pos (by positivity) (by linarith)
  have hcube : R2 ^ 3 < R1 ^ 3 := by
    by_contra hle
    push_neg at hle
    have : M2 * (R1 ^ 3 - R2 ^ 3) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hM2) (by linarith)
    linarith
  have hfac : R1 ^ 3 - R2 ^ 3 = (R1 - R2) * (R1 ^ 2 + R1 * R2 + R2 ^ 2) := by ring
  have hquad : 0 < R1 ^ 2 + R1 * R2 + R2 ^ 2 := by positivity
  by_contra hle
  push_neg at hle
  have : (R1 - R2) * (R1 ^ 2 + R1 * R2 + R2 ^ 2) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hquad)
  linarith

/-- Theorem 8: Ultra-relativistic (`n = 3`) central-density exponent `3 - n = 0` vanishes identically. -/
theorem polytrope_ultrarelativistic_density_independence {R : Type*} [CommRing R]
    (n : R) (hn : n = 3) :
    3 - n = 0 := by
  rw [hn]
  ring

/-! ## Section 3: Chandrasekhar `Y_e²` Scaling, Iron/Carbon Ratio & Planck-Cube Nucleon Count -/

/-- Theorem 9: Exact Chandrasekhar `Y_e²` quadratic scaling (`M₁ Y_{e,2}² = M₂ Y_{e,1}²`) and strict monotonicity. -/
theorem chandrasekhar_ye_quadratic_scaling {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (A Ye1 Ye2 M1 M2 : K)
    (hA : 0 < A) (hY1 : 0 < Ye1) (hlt : Ye1 < Ye2)
    (h1 : M1 = A * Ye1 ^ 2) (h2 : M2 = A * Ye2 ^ 2) :
    M1 * Ye2 ^ 2 = M2 * Ye1 ^ 2 ∧ M1 < M2 := by
  rw [h1, h2]
  refine ⟨by ring, ?_⟩
  have hsq : 0 < (Ye2 - Ye1) * (Ye2 + Ye1) := mul_pos (by linarith) (by linarith)
  have hdiff : A * Ye2 ^ 2 - A * Ye1 ^ 2 = A * ((Ye2 - Ye1) * (Ye2 + Ye1)) := by ring
  have hpos : 0 < A * ((Ye2 - Ye1) * (Ye2 + Ye1)) := mul_pos hA hsq
  linarith

/-- Theorem 10: Exact Chandrasekhar iron-to-carbon mass ratio `196 M_Ch(⁵⁶Fe) = 169 M_Ch(¹²C)` (`M_Fe < M_C`). -/
theorem chandrasekhar_iron_to_carbon_exact_ratio {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (A YeFe YeC MFe MC : K) (hA : 0 < A)
    (hFe : 56 * YeFe = 26) (hC : 2 * YeC = 1)
    (hMFe : MFe = A * YeFe ^ 2) (hMC : MC = A * YeC ^ 2) :
    196 * MFe = 169 * MC ∧ MFe < MC := by
  have h1 : 28 * YeFe = 13 := by linarith
  have h2 : 196 * (4 * YeFe ^ 2) = 169 * (4 * YeC ^ 2) := by
    have h1sq : (28 * YeFe) ^ 2 = 13 ^ 2 := by rw [h1]
    have h2sq : (2 * YeC) ^ 2 = 1 ^ 2 := by rw [hC]
    linear_combination h1sq - 169 * h2sq
  have h3 : 196 * YeFe ^ 2 = 169 * YeC ^ 2 := by linarith
  have heq : 196 * MFe = 169 * MC := by
    rw [hMFe, hMC]
    linear_combination A * h3
  have hMC_pos : 0 < MC := by
    have hYpos : 0 < YeC := by linarith
    rw [hMC]
    positivity
  exact ⟨heq, by linarith⟩

/-- Theorem 11: Exact micro-macro Planck-cube nucleon count `N_Ch m_u³ = α_Ch M_Pl³`. -/
theorem chandrasekhar_micro_macro_planck_cube_identity {R : Type*} [CommRing R]
    (MCh NCh mu MPl alphaCh : R)
    (hM : MCh * mu ^ 2 = alphaCh * MPl ^ 3)
    (hN : NCh * mu = MCh) :
    NCh * mu ^ 3 = alphaCh * MPl ^ 3 := by
  linear_combination hM + mu ^ 2 * hN

/-! ## Section 4: Analytic Lane–Emden Benchmarks (`n = 0`, `n = 5`) -/

/-- Theorem 12: Exact `n = 0` Lane–Emden polynomial solution `6 θ(ξ) = 6 - ξ²` satisfies the ODE
and vanishes iff `ξ² = 6`. -/
theorem lane_emden_n0_exact_solution {R : Type*} [CommRing R]
    (xi th dth ddth : R)
    (hth : 6 * th = 6 - xi ^ 2)
    (hdth : 3 * dth = -xi)
    (hddth : 3 * ddth = -1) :
    3 * (xi * ddth + 2 * dth + xi) = 0 ∧ (6 * th = 0 ↔ xi ^ 2 = 6) := by
  refine ⟨by linear_combination xi * hddth + 2 * hdth, ?_⟩
  rw [hth]
  constructor <;> intro h
  · linear_combination -h
  · linear_combination -h

/-- Theorem 13: Exact `n = 5` Schuster Lane–Emden algebraic ODE verification
(`(3 + ξ²) θ² = 3` satisfies `(3 + ξ²)² (ξ θ'' + 2 θ' + ξ θ⁵) = 0`). -/
theorem lane_emden_n5_exact_schuster_solution {R : Type*} [CommRing R]
    (xi th dth ddth : R)
    (hth2 : (3 + xi ^ 2) * th ^ 2 = 3)
    (hdth : (3 + xi ^ 2) * dth = -xi * th)
    (hddth : (3 + xi ^ 2) ^ 2 * ddth = (2 * xi ^ 2 - 3) * th) :
    (3 + xi ^ 2) ^ 2 * (xi * ddth + 2 * dth + xi * th ^ 5) = 0 := by
  have hth4 : (3 + xi ^ 2) ^ 2 * th ^ 4 = 9 := by
    have : ((3 + xi ^ 2) * th ^ 2) ^ 2 = 3 ^ 2 := by rw [hth2]
    linear_combination this
  linear_combination
    xi * hddth
    + 2 * (3 + xi ^ 2) * hdth
    + xi * th * hth4

/-! ## Section 5: General Relativistic TOV Amplification, Buchdahl Bound & Ideal Fermi EOS Causality -/

/-- Theorem 14: General Relativistic TOV gravity strictly amplifies Newtonian hydrostatic pressure
gradient: both numerator `(ε + P)(m + 4 π r³ P) > ε m` and denominator `0 < r (r - 2 m) < r²`. -/
theorem tov_gr_amplification_strictly_exceeds_newtonian {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi eps P m r : K)
    (hpi : 0 < pi) (heps : 0 < eps) (hP : 0 < P) (hm : 0 < m) (hr : 2 * m < r) :
    eps * m < (eps + P) * (m + 4 * pi * r ^ 3 * P) ∧
    0 < r * (r - 2 * m) ∧
    r * (r - 2 * m) < r ^ 2 := by
  have hrpos : 0 < r := by linarith
  have h1 : (eps + P) * (m + 4 * pi * r ^ 3 * P) - eps * m =
      P * m + 4 * pi * r ^ 3 * P * (eps + P) := by ring
  have h2 : 0 < P * m + 4 * pi * r ^ 3 * P * (eps + P) := by positivity
  have h3 : 0 < r * (r - 2 * m) := mul_pos hrpos (by linarith)
  have h4 : r ^ 2 - r * (r - 2 * m) = 2 * m * r := by ring
  have h5 : 0 < 2 * m * r := by positivity
  exact ⟨by linarith, h3, by linarith⟩

/-- Theorem 15: Buchdahl compactness limit (`2 G M < (8/9) R c²`) guarantees strict exterior metric
positivity `1 - 2 G M / (R c²) > 1/9 > 0`. -/
theorem buchdahl_compactness_strict_bound {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (GM Rc2 : K) (hbuch : 9 * (2 * GM) < 8 * Rc2) :
    Rc2 < 9 * (Rc2 - 2 * GM) := by
  linarith

/-- Theorem 16: Oppenheimer–Volkoff free-Fermi limit vs QOU RMF repulsive vector-meson lift:
`0 < M_OV < M_RMF` and `M_RMF = λ_lift M_OV` forces `1 < λ_lift`. -/
theorem free_fermi_ov_below_rmf_lift_ordering {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (MOV MRMF lift : K) (hOV : 0 < MOV) (hlt : MOV < MRMF) (hlift : MRMF = lift * MOV) :
    1 < lift := by
  have hdiff : (lift - 1) * MOV = MRMF - MOV := by linarith
  have hpos : 0 < (lift - 1) * MOV := by linarith
  by_contra hle
  push_neg at hle
  have : (lift - 1) * MOV ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hOV)
  linarith

/-- Theorem 17: Exact relativistic ideal Fermi-gas trace-positivity algebraic cancellation:
the cubic `x³` terms cancel identically in `ε - 3 P`, leaving `x(1 + 2x²) - x(2x² - 3) = 4 x`. -/
theorem fermi_eos_trace_cubic_cancellation {R : Type*} [CommRing R] (x : R) :
    x * (1 + 2 * x ^ 2) - x * (2 * x ^ 2 - 3) = 4 * x := by
  ring

/-- Theorem 18: Exact ideal relativistic Fermi-gas sound speed `3 (1 + x²) c_s² = x²` satisfies
strict sub-conformal causality `0 < c_s² < 1/3 < 1` for all `x > 0`. -/
theorem fermi_eos_sound_speed_strictly_causal {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (x cs2 : K) (hx : 0 < x)
    (hcs : 3 * (1 + x ^ 2) * cs2 = x ^ 2) :
    0 < cs2 ∧ 3 * cs2 < 1 ∧ cs2 < 1 := by
  have hden : 0 < 3 * (1 + x ^ 2) := by positivity
  have hx2 : 0 < x ^ 2 := by positivity
  have hpos : 0 < cs2 := by
    by_contra hle
    push_neg at hle
    have : 3 * (1 + x ^ 2) * cs2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  have hdiff : (1 + x ^ 2) * (1 - 3 * cs2) = 1 := by linear_combination -hcs
  have hsub : 3 * cs2 < 1 := by
    have h1x : 0 < 1 + x ^ 2 := by positivity
    by_contra hle
    push_neg at hle
    have : (1 + x ^ 2) * (1 - 3 * cs2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1x) (by linarith)
    linarith
  exact ⟨hpos, hsub, by linarith⟩

end QOU.StandardModel.ChandrasekharLimitAndPolytropeStabilityBridge
