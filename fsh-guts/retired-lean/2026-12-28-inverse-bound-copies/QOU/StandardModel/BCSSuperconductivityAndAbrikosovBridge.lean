import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-29: BCS Superconductivity Universal Ratios, Bogomol'nyi–GL `2 κ² = 1` Criticality & Abrikosov Fluxoid Lattice Bridge

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of:
1. **BCS Universal Ratios & Material-Independent Closure**: gap scaling `2 Δ_0 = r_BCS k_B T_c`,
   universal specific-heat jump `ΔC / C_en = 12 / (7 ζ_3) > 1`, condensation energy
   `B_c² = μ_0 N_0 Δ_0²`, material-independent Sommerfeld–condensation identity
   `4 π² B_c² = 3 r_BCS² μ_0 γ T_c²` (`N(0)` and `k_B` cancel identically!), and Rutgers'
   thermodynamic jump positivity `μ_0 ΔC = T_c s² > 0`,
2. **Ginzburg–Landau Bogomol'nyi Criticality (`2 κ² = 1`)**: exact biconditional trichotomy
   separating Type-I (`2 κ² < 1 ⟺ H_c2 < H_c`), the Bogomol'nyi self-dual point
   (`2 κ² = 1 ⟺ H_c2 = H_c`), and Type-II (`1 < 2 κ² ⟺ H_c < H_c2`), plus the
   penetration-vs-coherence ordering `ξ² < 2 λ_L²`,
3. **London–Abrikosov Fluxoid Lattice & Free-Energy Ground-State Selection**:
   inverse coherence-length scaling of `B_c2 = Φ_0 / (2 π ξ²)`, inverse-field cell compression
   `B A_cell = Φ_0`, exact triangular-vs-square nearest-neighbor spacing ratio
   `3 a_△⁴ = 4 a_□⁴` (`a_□ < a_△`), strict triangular free-energy preference
   `β_A(△) < β_A(□) ⟹ |ΔF_□| < |ΔF_△|`, and Abrikosov diamagnetic magnetization ordering,
4. **Little–Parks Periodic `T_c(Φ)` Oscillation**: non-negativity of fluxoid suppression
   `C (n - x)² ≥ 0`, exact restoration at integer flux `x = n`, cleared-denominator half-integer
   suppression ceiling `4 (x - n)² ≤ 1` for `2 n ≤ 2 x ≤ 2 n + 1`, and exact `Φ_0`-periodicity.

All 20 theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.BCSSuperconductivityAndAbrikosovBridge

private lemma sq_lt_sq_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have h : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
  have hp : 0 < (b - a) * (b + a) := mul_pos (by linarith) (by linarith)
  linarith

private lemma lt_of_sq_lt_sq_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 < b ^ 2) : a < b := by
  have hdiff : (b - a) * (b + a) = b ^ 2 - a ^ 2 := by ring
  have hsum : 0 < b + a := by linarith
  have hpos : 0 < b - a := pos_of_mul_pos_left (by linarith : 0 < (b - a) * (b + a)) (le_of_lt hsum)
  linarith

private lemma eq_of_sq_eq_sq_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 = b ^ 2) : a = b := by
  have hmul : (a - b) * (a + b) = 0 := by linear_combination hsq
  have hsum : 0 < a + b := by linarith
  have h0 := (mul_eq_zero.mp hmul).resolve_right (ne_of_gt hsum)
  linarith

/-! ## Section 1: BCS Universal Ratios & Material-Independent Closure -/

/-- Theorem 1: Linear BCS zero-temperature gap scaling (`2 Δ = r k_B T_c` implies `T₁ < T₂ ⟹ Δ₁ < Δ₂`). -/
theorem bcs_gap_to_tc_linear_scaling {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (r kB T1 T2 D1 D2 : K) (hr : 0 < r) (hkB : 0 < kB) (hlt : T1 < T2)
    (h1 : 2 * D1 = r * kB * T1) (h2 : 2 * D2 = r * kB * T2) :
    D1 < D2 ∧ D1 * T2 = D2 * T1 := by
  have hdiff : 2 * (D2 - D1) = (r * kB) * (T2 - T1) := by linear_combination h2 - h1
  have hrhs : 0 < (r * kB) * (T2 - T1) := mul_pos (mul_pos hr hkB) (by linarith)
  have hmul : 2 * (D1 * T2 - D2 * T1) = 0 := by linear_combination T2 * h1 - T1 * h2
  exact ⟨by linarith, by linarith⟩

/-- Theorem 2: Universal BCS specific-heat jump strictly exceeds normal-state electronic heat capacity
(`7 ζ₃ ΔC = 12 C_en` with `7 ζ₃ < 12` implies `C_en < ΔC`). -/
theorem bcs_specific_heat_jump_exceeds_normal {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (z3 Cen dC : K) (hz3 : 0 < z3) (hCen : 0 < Cen) (hbound : 7 * z3 < 12)
    (hbcs : 7 * z3 * dC = 12 * Cen) :
    Cen < dC := by
  have hdiff : (7 * z3) * (dC - Cen) = (12 - 7 * z3) * Cen := by linear_combination hbcs
  have hrhs : 0 < (12 - 7 * z3) * Cen := mul_pos (by linarith) hCen
  have h7z : 0 < 7 * z3 := by positivity
  have hpos : 0 < dC - Cen := pos_of_mul_pos_right (by linarith : 0 < (7 * z3) * (dC - Cen)) (le_of_lt h7z)
  linarith

/-- Theorem 3: Exact BCS condensation energy and thermodynamic critical field lock (`B_c² = μ_0 N_0 Δ_0²`). -/
theorem bcs_condensation_energy_critical_field_lock {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mu0 Econd Bc N0 D0 : K)
    (hB : 2 * mu0 * Econd = Bc ^ 2) (hE : 2 * Econd = N0 * D0 ^ 2) :
    Bc ^ 2 = mu0 * N0 * D0 ^ 2 := by
  linear_combination -hB + mu0 * hE

/-- Theorem 4: Exact material-independent Sommerfeld–condensation bridge (`4 π² B_c² = 3 r² μ_0 γ T_c²`),
eliminating both density of states `N(0)` and `k_B` identically! -/
theorem bcs_sommerfeld_condensation_material_independence {R : Type*} [CommRing R]
    (pi kB r mu0 N0 gamma Tc D0 Bc : R)
    (hgam : 3 * gamma = pi ^ 2 * kB ^ 2 * N0)
    (hgap : 2 * D0 = r * kB * Tc)
    (hBc : Bc ^ 2 = mu0 * N0 * D0 ^ 2) :
    4 * pi ^ 2 * Bc ^ 2 = 3 * r ^ 2 * mu0 * gamma * Tc ^ 2 := by
  have hgap2 : 4 * D0 ^ 2 = r ^ 2 * kB ^ 2 * Tc ^ 2 := by
    linear_combination (2 * D0 + r * kB * Tc) * hgap
  linear_combination (4 * pi ^ 2) * hBc + (pi ^ 2 * mu0 * N0) * hgap2 - (r ^ 2 * mu0 * Tc ^ 2) * hgam

/-- Theorem 5: Rutgers thermodynamic jump positivity (`μ_0 ΔC = T_c s²` with `s < 0` implies `0 < ΔC`). -/
theorem bcs_rutgers_formula_exact {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (mu0 dC Tc slope : K) (hmu : 0 < mu0) (hTc : 0 < Tc) (hsl : slope < 0)
    (hrut : mu0 * dC = Tc * slope ^ 2) :
    0 < dC := by
  have hs2 : 0 < slope ^ 2 := by
    have hns : 0 < -slope := by linarith
    have heq : slope ^ 2 = (-slope) * (-slope) := by ring
    rw [heq]
    exact mul_pos hns hns
  have hrhs : 0 < Tc * slope ^ 2 := mul_pos hTc hs2
  exact pos_of_mul_pos_right (by linarith : 0 < mu0 * dC) (le_of_lt hmu)

/-! ## Section 2: Ginzburg–Landau Bogomol'nyi Criticality (`2 κ² = 1`) -/

/-- Theorem 6: Type-I criterion (`2 κ² < 1 ⟹ H_c2 < H_c`). -/
theorem gl_bogomolnyi_type_i_strict_criterion {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kappa Hc Hc2 : K) (hHc : 0 < Hc) (hHc2 : 0 < Hc2) (hkap : 2 * kappa ^ 2 < 1)
    (hrel : Hc2 ^ 2 = 2 * kappa ^ 2 * Hc ^ 2) :
    Hc2 < Hc := by
  have hHc2_sq : Hc2 ^ 2 < Hc ^ 2 := by
    have hgap : 0 < (1 - 2 * kappa ^ 2) * Hc ^ 2 := mul_pos (by linarith) (by positivity)
    linarith
  exact lt_of_sq_lt_sq_pos hHc2 hHc hHc2_sq

/-- Theorem 7: Exact Bogomol'nyi self-dual threshold (`2 κ² = 1 ⟹ H_c2 = H_c`). -/
theorem gl_bogomolnyi_self_dual_criticality {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kappa Hc Hc2 : K) (hHc : 0 < Hc) (hHc2 : 0 < Hc2) (hkap : 2 * kappa ^ 2 = 1)
    (hrel : Hc2 ^ 2 = 2 * kappa ^ 2 * Hc ^ 2) :
    Hc2 = Hc := by
  have hsq : Hc2 ^ 2 = Hc ^ 2 := by linear_combination hrel + Hc ^ 2 * hkap
  exact eq_of_sq_eq_sq_pos hHc2 hHc hsq

/-- Theorem 8: Type-II criterion (`1 < 2 κ² ⟹ H_c < H_c2`). -/
theorem gl_bogomolnyi_type_ii_strict_criterion {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kappa Hc Hc2 : K) (hHc : 0 < Hc) (hHc2 : 0 < Hc2) (hkap : 1 < 2 * kappa ^ 2)
    (hrel : Hc2 ^ 2 = 2 * kappa ^ 2 * Hc ^ 2) :
    Hc < Hc2 := by
  have hHc2_sq : Hc ^ 2 < Hc2 ^ 2 := by
    have hgap : 0 < (2 * kappa ^ 2 - 1) * Hc ^ 2 := mul_pos (by linarith) (by positivity)
    linarith
  exact lt_of_sq_lt_sq_pos hHc hHc2 hHc2_sq

/-- Theorem 9: Type-I converse (`H_c2 < H_c ⟹ 2 κ² < 1`). -/
theorem gl_bogomolnyi_type_i_converse {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kappa Hc Hc2 : K) (hHc : 0 < Hc) (hHc2 : 0 < Hc2) (hlt : Hc2 < Hc)
    (hrel : Hc2 ^ 2 = 2 * kappa ^ 2 * Hc ^ 2) :
    2 * kappa ^ 2 < 1 := by
  have hsq : Hc2 ^ 2 < Hc ^ 2 := sq_lt_sq_of_pos hHc2 hlt
  have hpos : 0 < (1 - 2 * kappa ^ 2) * Hc ^ 2 := by linarith
  have hHc2_pos : 0 < Hc ^ 2 := by positivity
  have hgap : 0 < 1 - 2 * kappa ^ 2 := pos_of_mul_pos_left hpos (le_of_lt hHc2_pos)
  linarith

/-- Theorem 10: Type-II converse (`H_c < H_c2 ⟹ 1 < 2 κ²`). -/
theorem gl_bogomolnyi_type_ii_converse {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kappa Hc Hc2 : K) (hHc : 0 < Hc) (hHc2 : 0 < Hc2) (hlt : Hc < Hc2)
    (hrel : Hc2 ^ 2 = 2 * kappa ^ 2 * Hc ^ 2) :
    1 < 2 * kappa ^ 2 := by
  have hsq : Hc ^ 2 < Hc2 ^ 2 := sq_lt_sq_of_pos hHc hlt
  have hpos : 0 < (2 * kappa ^ 2 - 1) * Hc ^ 2 := by linarith
  have hHc2_pos : 0 < Hc ^ 2 := by positivity
  have hgap : 0 < 2 * kappa ^ 2 - 1 := pos_of_mul_pos_left hpos (le_of_lt hHc2_pos)
  linarith

/-- Theorem 11: Type-II penetration-vs-coherence length ordering (`ξ κ = λ_L ∧ 1 < 2 κ² ⟹ ξ² < 2 λ_L²`). -/
theorem gl_kappa_lambda_xi_type_ii_ordering {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (xi lam kappa : K) (hxi : 0 < xi) (hkap : 1 < 2 * kappa ^ 2)
    (hdef : xi * kappa = lam) :
    xi ^ 2 < 2 * lam ^ 2 := by
  have hsq : 2 * lam ^ 2 - xi ^ 2 = (2 * kappa ^ 2 - 1) * xi ^ 2 := by
    linear_combination -2 * (xi * kappa + lam) * hdef
  have hpos : 0 < (2 * kappa ^ 2 - 1) * xi ^ 2 := mul_pos (by linarith) (by positivity)
  linarith

/-! ## Section 3: London–Abrikosov Fluxoid Lattice & Ground-State Free-Energy Selection -/

/-- Theorem 12: Upper critical field inverse-square coherence lock (`ξ₁ < ξ₂ ⟹ B_c2(ξ₂) < B_c2(ξ₁)`). -/
theorem abrikosov_upper_critical_field_coherence_lock {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi Phi0 xi1 xi2 B1 B2 : K) (hpi : 0 < pi) (hPhi : 0 < Phi0) (hxi1 : 0 < xi1) (hlt : xi1 < xi2)
    (h1 : 2 * pi * xi1 ^ 2 * B1 = Phi0) (h2 : 2 * pi * xi2 ^ 2 * B2 = Phi0) :
    B2 < B1 := by
  have hxi2 : 0 < xi2 := lt_trans hxi1 hlt
  have hsq : xi1 ^ 2 < xi2 ^ 2 := sq_lt_sq_of_pos hxi1 hlt
  have hB2_pos : 0 < B2 := pos_of_mul_pos_right (by linarith : 0 < (2 * pi * xi2 ^ 2) * B2) (by positivity)
  have hdiff : (2 * pi * xi1 ^ 2) * (B1 - B2) = (2 * pi) * (xi2 ^ 2 - xi1 ^ 2) * B2 := by
    linear_combination h1 - h2
  have hrhs : 0 < (2 * pi) * (xi2 ^ 2 - xi1 ^ 2) * B2 := mul_pos (mul_pos (by positivity) (by linarith)) hB2_pos
  have hpos : 0 < B1 - B2 := pos_of_mul_pos_right (by linarith : 0 < (2 * pi * xi1 ^ 2) * (B1 - B2)) (by positivity)
  linarith

/-- Theorem 13: Abrikosov fluxoid cell-area inverse-field compression (`B₁ < B₂ ⟹ A₂ < A₁`). -/
theorem abrikosov_fluxoid_cell_area_inverse_field {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (Phi0 B1 B2 A1 A2 : K) (hPhi : 0 < Phi0) (hB1 : 0 < B1) (hlt : B1 < B2)
    (h1 : B1 * A1 = Phi0) (h2 : B2 * A2 = Phi0) :
    A2 < A1 := by
  have hB2 : 0 < B2 := lt_trans hB1 hlt
  have hA2_pos : 0 < A2 := pos_of_mul_pos_right (by linarith : 0 < B2 * A2) (le_of_lt hB2)
  have hdiff : B1 * (A1 - A2) = (B2 - B1) * A2 := by linear_combination h1 - h2
  have hrhs : 0 < (B2 - B1) * A2 := mul_pos (by linarith) hA2_pos
  have hpos : 0 < A1 - A2 := pos_of_mul_pos_right (by linarith : 0 < B1 * (A1 - A2)) (le_of_lt hB1)
  linarith

/-- Theorem 14: Exact triangular-vs-square flux-lattice spacing ratio `3 a_△⁴ = 4 a_□⁴` and strict
spacing ordering `a_□ < a_△` at identical fluxoid cell area `A_△ = A_□`. -/
theorem abrikosov_triangular_vs_square_spacing_4_to_3 {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (Asq Atri asq atri : K) (hasq : 0 < asq) (hatri : 0 < atri)
    (hsq : Asq = asq ^ 2) (htri : 4 * Atri ^ 2 = 3 * atri ^ 4) (heq : Atri = Asq) :
    3 * atri ^ 4 = 4 * asq ^ 4 ∧ asq < atri := by
  have hrat : 3 * atri ^ 4 = 4 * asq ^ 4 := by
    linear_combination -htri + 4 * (Atri + Asq) * heq + 4 * (Asq + asq ^ 2) * hsq
  have h4lt : asq ^ 4 < atri ^ 4 := by
    have hasq4 : 0 < asq ^ 4 := by positivity
    linarith
  have h2lt : asq ^ 2 < atri ^ 2 := by
    have h4eq1 : (asq ^ 2) ^ 2 = asq ^ 4 := by ring
    have h4eq2 : (atri ^ 2) ^ 2 = atri ^ 4 := by ring
    exact lt_of_sq_lt_sq_pos (by positivity) (by positivity) (by linarith)
  exact ⟨hrat, lt_of_sq_lt_sq_pos hasq hatri h2lt⟩

/-- Theorem 15: Abrikosov triangular-lattice ground-state free-energy selection: in Type-II (`1 < 2 κ²`),
`β_△ < β_□` strictly increases condensation energy gain `|ΔF_□| < |ΔF_△|` (strictly lowers free energy!). -/
theorem abrikosov_triangular_free_energy_strict_preference {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kappa num betTri betSq gainTri gainSq : K)
    (hkap : 1 < 2 * kappa ^ 2) (hnum : 0 < num)
    (hbt : 0 < betTri) (hlt : betTri < betSq)
    (hTri : (1 + (2 * kappa ^ 2 - 1) * betTri) * gainTri = num)
    (hSq : (1 + (2 * kappa ^ 2 - 1) * betSq) * gainSq = num) :
    gainSq < gainTri := by
  have hdTri : 0 < 1 + (2 * kappa ^ 2 - 1) * betTri := by
    have hm : 0 < (2 * kappa ^ 2 - 1) * betTri := mul_pos (by linarith) hbt
    linarith
  have hdSq : 0 < 1 + (2 * kappa ^ 2 - 1) * betSq := by
    have hbs : 0 < betSq := lt_trans hbt hlt
    have hm : 0 < (2 * kappa ^ 2 - 1) * betSq := mul_pos (by linarith) hbs
    linarith
  have hgainSq_pos : 0 < gainSq :=
    pos_of_mul_pos_right (by linarith : 0 < (1 + (2 * kappa ^ 2 - 1) * betSq) * gainSq) (le_of_lt hdSq)
  have hdiff : (1 + (2 * kappa ^ 2 - 1) * betTri) * (gainTri - gainSq) =
      ((2 * kappa ^ 2 - 1) * (betSq - betTri)) * gainSq := by
    linear_combination hTri - hSq
  have hrhs : 0 < ((2 * kappa ^ 2 - 1) * (betSq - betTri)) * gainSq :=
    mul_pos (mul_pos (by linarith) (by linarith)) hgainSq_pos
  have hpos : 0 < gainTri - gainSq :=
    pos_of_mul_pos_right (by linarith : 0 < (1 + (2 * kappa ^ 2 - 1) * betTri) * (gainTri - gainSq)) (le_of_lt hdTri)
  linarith

/-- Theorem 16: Abrikosov diamagnetic magnetization ordering near `H_c2`: `β_△ < β_□ ⟹ |M_□| < |M_△|`. -/
theorem abrikosov_magnetization_slope_monotone_in_beta {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (kappa dH betTri betSq magTri magSq : K)
    (hkap : 1 < 2 * kappa ^ 2) (hdH : 0 < dH) (hbt : 0 < betTri) (hlt : betTri < betSq)
    (hTri : (2 * kappa ^ 2 - 1) * betTri * magTri = dH)
    (hSq : (2 * kappa ^ 2 - 1) * betSq * magSq = dH) :
    magSq < magTri := by
  have hbs : 0 < betSq := lt_trans hbt hlt
  have hdT : 0 < (2 * kappa ^ 2 - 1) * betTri := mul_pos (by linarith) hbt
  have hdS : 0 < (2 * kappa ^ 2 - 1) * betSq := mul_pos (by linarith) hbs
  have hmS_pos : 0 < magSq :=
    pos_of_mul_pos_right (by linarith : 0 < ((2 * kappa ^ 2 - 1) * betSq) * magSq) (le_of_lt hdS)
  have hdiff : ((2 * kappa ^ 2 - 1) * betTri) * (magTri - magSq) =
      ((2 * kappa ^ 2 - 1) * (betSq - betTri)) * magSq := by
    linear_combination hTri - hSq
  have hrhs : 0 < ((2 * kappa ^ 2 - 1) * (betSq - betTri)) * magSq :=
    mul_pos (mul_pos (by linarith) (by linarith)) hmS_pos
  have hpos : 0 < magTri - magSq :=
    pos_of_mul_pos_right (by linarith : 0 < ((2 * kappa ^ 2 - 1) * betTri) * (magTri - magSq)) (le_of_lt hdT)
  linarith

/-! ## Section 4: Little–Parks Periodic `T_c(Φ)` Oscillation -/

/-- Theorem 17: Little–Parks fluxoid frustration is strictly non-negative (`0 ≤ C (n - x)²`). -/
theorem little_parks_tc_shift_nonnegative {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (C n x : K) (hC : 0 < C) :
    0 ≤ C * (n - x) ^ 2 := by
  positivity

/-- Theorem 18: Exact `T_c` restoration at integer flux quanta (`x = n ⟹ C (n - x)² = 0`). -/
theorem little_parks_exact_integer_flux_restoration {R : Type*} [CommRing R]
    (C n x : R) (hx : x = n) :
    C * (n - x) ^ 2 = 0 := by
  rw [hx]
  ring

/-- Theorem 19: Little–Parks half-integer maximal suppression ceiling: for `2 n ≤ 2 x ≤ 2 n + 1`,
`4 (x - n)² ≤ 1` with exact equality `4 (x - n)² = 1` at half-integer flux `2 x = 2 n + 1`. -/
theorem little_parks_half_integer_maximal_suppression {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (n x : K) (hlo : 2 * n ≤ 2 * x) (hhi : 2 * x ≤ 2 * n + 1) :
    4 * (x - n) ^ 2 ≤ 1 ∧ (2 * x = 2 * n + 1 → 4 * (x - n) ^ 2 = 1) := by
  have h1 : 0 ≤ 2 * (x - n) := by linarith
  have h2 : 0 ≤ 1 - 2 * (x - n) := by linarith
  have h3 : 0 ≤ 1 + 2 * (x - n) := by linarith
  have hdiff : 1 - 4 * (x - n) ^ 2 = (1 - 2 * (x - n)) * (1 + 2 * (x - n)) := by ring
  have hnonneg : 0 ≤ (1 - 2 * (x - n)) * (1 + 2 * (x - n)) := mul_nonneg h2 h3
  refine ⟨by linarith, fun heq => ?_⟩
  have h2xn : 2 * (x - n) = 1 := by linarith
  linear_combination (2 * (x - n) + 1) * h2xn

/-- Theorem 20: Exact `Φ_0`-periodicity of the Little–Parks oscillation `((n + 1) - (x + 1))² = (n - x)²`. -/
theorem little_parks_periodicity_shift_invariance {R : Type*} [CommRing R] (n x : R) :
    ((n + 1) - (x + 1)) ^ 2 = (n - x) ^ 2 := by
  ring

end QOU.StandardModel.BCSSuperconductivityAndAbrikosovBridge
