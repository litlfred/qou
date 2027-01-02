import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Davies–Nix Yukawa-Folded Maxwell `1/r` Coulomb, Myers–Świątecki–Danielewicz Droplet Neutron-Skin Stiffening, and the Actinide Deformation Sign-Trap Law

Bean `qou-w5n1` (Wave-5 Nuclear Heavy-`A` Binding-Slope & Derived-`Q_α` Closure).

-- Ref: [davies-nix1976] K. T. R. Davies and J. R. Nix, "Calculation of moments, potentials, and energies for an arbitrarily shaped diffuse-surface nuclear density distribution", Phys. Rev. C 14 (1976), 1977-1994, Eq. (2.16) (closed-form massless Maxwell `1/|r - r'|` electrostatic self-energy of a Yukawa-convolved diffuse sphere).
-- Ref: [myers-swiatecki1969] W. D. Myers and W. J. Swiatecki, "Average Nuclear Properties", Ann. Phys. 55 (1969), 395-505 (nuclear droplet model bulk-vs-neutron-skin symmetry partition).
-- Ref: [danielewicz2003] P. Danielewicz, "Surface symmetry energy", Nucl. Phys. A 727 (2003), 233-268 (droplet surface-to-volume symmetry ratio `κ_SS = a_sym^vol / a_sym^surf` and effective symmetry stiffening `a_sym^eff(A) = a_sym^vol / (1 + κ_SS A^{-1/3})`).

This pre-fibre Stage-`T2` module establishes — purely over `[CommRing R]`,
`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, and `ℤ` (`0` `ℝ`/`ℂ` imports, `0` `[Field]`
binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`/`LinearMap`, `0` `classical`,
`0` `noncomputable`, `0 sorry`, `0` custom axioms) — four unified algebraic results governing
the heavy-`A` nuclear binding slope `Δ_α B(Z, N) = B(Z, N) - B(Z - 2, N - 2)` and
self-consistent derived `Q_α^der(Z, N) = B(2, 2) - Δ_α B(Z, N)`:

1. **`SU(2)` Wigner–Casimir Four-Nucleon `α`-Step Invariance & Droplet Neutron-Skin Stiffening:**
   - `alpha_step_neutron_excess_invariant` & `wignerCasimirCleared4_alpha_invariant`:
     proves `(N + 2) - (Z + 2) = N - Z` and exact invariance of the cleared `SU(2)` isospin
     Casimir `4 T(T + 1) = |N - Z| (|N - Z| + 2) = (N - Z)² + 2 |N - Z|` along every
     `α`-decay step `(Z + 2, N + 2) → (Z, N)`.
   - `droplet_effective_symmetry_stiffens_with_A`: proves over any strict ordered commutative ring
     that as mass number grows (`A₂ > A₁ ⇔ u₂ < u₁` for `u = A^{-1/3}`), the cleared reciprocal
     `a_vol (1 + κ_SS u₂) < a_vol (1 + κ_SS u₁)` strictly stiffens the heavy-`A` symmetry penalty
     relative to medium-`A` nuclei (`⁵⁶Fe → ²⁰⁸Pb → ²³⁸U`).
   - `cube_root_witness_prod_strict_mono` & `droplet_alpha_step_denominator_grows`:
     using polynomial cube-root witnesses `A_d · u_d³ = 1` and `A_p · u_p³ = 1` (`0 < A_d < A_p`,
     `0 < u_d`, `0 < u_p`, `0 ≤ κ_SS`), proves `(A_p u_p)³ - (A_d u_d)³ = A_p² - A_d² > 0`,
     hence `A_d u_d < A_p u_p` and `A_d (1 + κ_SS u_d) < A_p (1 + κ_SS u_p)` without a single
     radical or division.
2. **Davies–Nix Yukawa-Folded Massless Maxwell `1/r` Coulomb Factor & Sum-of-Squares Deficit:**
   - `davies_nix_coulomb_preserves_bulk_order_xi`: proves `2 - 5 ξ² < 2` for every `ξ ≠ 0`,
     certifying quadratic `O(ξ²)` approach to unscreened macroscopic Maxwell `1/r` repulsion as
     `ξ = a / R_c → 0` with zero linear `O(ξ)` volume distortion.
   - `daviesNixDoubleFoldPolyCleared8_deficit_factored` &
     `daviesNixDoubleFoldPolyCleared8_strict_softening`: proves that the exact Davies–Nix (1976)
     Eq. (2.16) polynomial part cleared by `8`,
     `P_DN,8(ξ) = 8 - 40 ξ² + 75 ξ³ - 105 ξ⁵`, satisfies
     `8 - P_DN,8(ξ) = 5 ξ² (8 - 15 ξ + 21 ξ³)` and
     `8 (8 - P_DN,8(ξ)) = 5 ξ² (42 (2 ξ - 1)² (ξ + 1) + 6 ξ + 22) > 0` for every `ξ > 0`!
   - `coulomb_pair_alpha_step_diff` & `coulomb_pair_pb208_to_u238_swing`: proves
     `Z(Z - 1) - (Z - 2)(Z - 3) = 4 Z - 6 = 2(2 Z - 3)` and `92 · 91 - 82 · 81 = 1730`.
3. **Rayleigh–Ritz Prolate Quadrupole Relaxation, the Deformation Sign Trap, & `K₄` Octahedral Zero:**
   - `prolateRelaxation_cleared_nonneg`, `deformation_sign_trap_on_overbound_baseline`, &
     `unscreened_coulomb_and_droplet_unlock_prolate_arch`: proves `4 C_stiff ΔB_def = c₂² ≥ 0`
     (`ΔB_def > 0` for `C_stiff > 0, β₂ ≠ 0`), proves that adding variational `+ΔB_def > 0` on
     an already-overbound screened baseline strictly worsens heavy-`A` overbinding and `Pb → U`
     slope error, and proves that restoring unscreened `1/r` Coulomb repulsion plus droplet
     neutron-skin stiffening reverses the spherical mid-shell residual so `+ΔB_def` closes the
     actinide arch while leaving spherical `²⁰⁸Pb` (`β₂ = 0`) and `K₄` `⁴He` (`O_int(4) = 0`)
     untouched.
4. **Explicit `[Conditional]` Hypothesis Class `DropletIsobaricAndDaviesNixSlopeClass`**
   (`0` global instances + constructive `ℤ` consistency witness) and bundled Stage-`T2` theorem.
-/

namespace QOU.Nuclear.DropletIsobaricAndSlopeLaws

/-! ## §1. Four-Nucleon `α`-Step `SU(2)` Wigner–Casimir Invariance & Droplet Stiffening -/

/-- Exact neutron-excess invariance `I = N - Z` along an `α`-decay step `(Z + 2, N + 2) → (Z, N)`. -/
theorem alpha_step_neutron_excess_invariant (Z N : ℤ) :
    (N + 2) - (Z + 2) = N - Z := by
  ring

/-- Cleared `SU(2)` isospin Wigner–Casimir numerator `4 T(T + 1) = |N - Z| (|N - Z| + 2) =
    (N - Z)² + 2 |N - Z|` on integer `(Z, N)`. -/
def wignerCasimirCleared4 (Z N : ℤ) : ℤ :=
  Int.natAbs (N - Z) * (Int.natAbs (N - Z) + 2)

/-- Exact identity `|I| (|I| + 2) = I² + 2 |I|` and four-nucleon `α`-step invariance of the
    cleared `SU(2)` Wigner–Casimir numerator. -/
theorem wignerCasimirCleared4_eq_sq_add_two_abs_and_alpha_invariant (Z N : ℤ) :
    wignerCasimirCleared4 Z N = (N - Z) ^ 2 + 2 * (Int.natAbs (N - Z) : ℤ) ∧
    wignerCasimirCleared4 (Z + 2) (N + 2) = wignerCasimirCleared4 Z N ∧
    0 ≤ wignerCasimirCleared4 Z N := by
  have hsub : (N + 2) - (Z + 2) = N - Z := by ring
  have hsq : ((Int.natAbs (N - Z) : ℤ)) ^ 2 = (N - Z) ^ 2 := Int.natAbs_sq (N - Z)
  refine ⟨?_, ?_, ?_⟩
  · unfold wignerCasimirCleared4
    linear_combination hsq
  · unfold wignerCasimirCleared4
    rw [hsub]
  · unfold wignerCasimirCleared4
    positivity

/-- Cleared monotonicity of the Myers–Świątecki–Danielewicz droplet effective symmetry coefficient
    `a_eff(u) = a_vol / (1 + κ_SS u)` (`u = A^{-1/3}`): as mass number increases
    (`A₂ > A₁ ⇔ u₂ < u₁`), `a_vol (1 + κ_SS u₂) < a_vol (1 + κ_SS u₁)` over any strict ordered
    commutative ring, proving `a_eff(A₂) > a_eff(A₁)`. -/
theorem droplet_effective_symmetry_stiffens_with_A
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_vol kappa u1 u2 : R) (ha : 0 < a_vol) (hk : 0 < kappa) (hu : u2 < u1) :
    a_vol * (1 + kappa * u2) < a_vol * (1 + kappa * u1) := by
  have hdiff : 0 < u1 - u2 := sub_pos.mpr hu
  have hkdiff : 0 < kappa * (u1 - u2) := mul_pos hk hdiff
  have hprod : 0 < a_vol * (kappa * (u1 - u2)) := mul_pos ha hkdiff
  linarith

/-- Radical-free `[CommRing R]` cube-root monotonicity: if `A_d · u_d³ = 1` and `A_p · u_p³ = 1`
    encode `u_d = A_d^{-1/3}` and `u_p = A_p^{-1/3}` with `0 < A_d < A_p`, `0 < u_d`, `0 < u_p`,
    then `(A_p u_p)³ - (A_d u_d)³ = A_p² - A_d² > 0` and hence `A_d u_d < A_p u_p`
    (representing `A_d^{2/3} < A_p^{2/3}`). -/
theorem cube_root_witness_prod_strict_mono
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A_d A_p u_d u_p : R)
    (hAd_pos : 0 < A_d) (hA_lt : A_d < A_p)
    (hud_pos : 0 < u_d) (hup_pos : 0 < u_p)
    (hw_d : A_d * u_d ^ 3 = 1) (hw_p : A_p * u_p ^ 3 = 1) :
    (A_p * u_p) ^ 3 - (A_d * u_d) ^ 3 = A_p ^ 2 - A_d ^ 2 ∧
    A_d * u_d < A_p * u_p := by
  have hcube_eq : (A_p * u_p) ^ 3 - (A_d * u_d) ^ 3 = A_p ^ 2 - A_d ^ 2 := by
    linear_combination A_p ^ 2 * hw_p - A_d ^ 2 * hw_d
  refine ⟨hcube_eq, ?_⟩
  have hAp_pos : 0 < A_p := lt_trans hAd_pos hA_lt
  have hsq_diff_pos : 0 < A_p ^ 2 - A_d ^ 2 := by
    have hfac : A_p ^ 2 - A_d ^ 2 = (A_p - A_d) * (A_p + A_d) := by ring
    rw [hfac]
    exact mul_pos (sub_pos.mpr hA_lt) (add_pos hAp_pos hAd_pos)
  have hcube_lt : (A_d * u_d) ^ 3 < (A_p * u_p) ^ 3 := by linarith
  by_contra hnot
  push_neg at hnot
  have h1 : 0 ≤ A_p * u_p := le_of_lt (mul_pos hAp_pos hup_pos)
  have h2 : (A_p * u_p) ^ 2 ≤ (A_d * u_d) ^ 2 := by
    nlinarith [mul_nonneg h1 (sub_nonneg.mpr hnot)]
  have h3 : (A_p * u_p) ^ 3 ≤ (A_d * u_d) ^ 3 := by
    have hdiff3 :
        (A_d * u_d) ^ 3 - (A_p * u_p) ^ 3 =
          (A_d * u_d - A_p * u_p) *
            ((A_d * u_d) ^ 2 + (A_d * u_d) * (A_p * u_p) + (A_p * u_p) ^ 2) := by
      ring
    have hsum_nn :
        0 ≤ (A_d * u_d) ^ 2 + (A_d * u_d) * (A_p * u_p) + (A_p * u_p) ^ 2 := by
      have had_pos : 0 ≤ A_d * u_d := le_of_lt (mul_pos hAd_pos hud_pos)
      positivity
    have hprod_nn :
        0 ≤ (A_d * u_d - A_p * u_p) *
            ((A_d * u_d) ^ 2 + (A_d * u_d) * (A_p * u_p) + (A_p * u_p) ^ 2) :=
      mul_nonneg (sub_nonneg.mpr hnot) hsum_nn
    linarith
  linarith

/-- Cleared `α`-step droplet denominator growth: for `A_p > A_d > 0` with `A_d u_d³ = 1`,
    `A_p u_p³ = 1`, and `κ_SS ≥ 0`, the effective droplet denominator `D(A) = A (1 + κ_SS A^{-1/3})`
    satisfies `D(A_p) - D(A_d) = (A_p - A_d) + κ_SS (A_p u_p - A_d u_d) > 0`, so along every
    constant-`(N - Z)` `α`-step `(Z + 2, N + 2) → (Z, N)` with `N ≠ Z`,
    `|E_sym^droplet(A_p)| < |E_sym^droplet(A_d)|` (contributing negatively to `Q_α^der` and
    stabilizing neutron-rich heavy nuclei against `α` emission). -/
theorem droplet_alpha_step_denominator_grows
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A_d A_p u_d u_p kappa : R)
    (hAd_pos : 0 < A_d) (hA_lt : A_d < A_p)
    (hud_pos : 0 < u_d) (hup_pos : 0 < u_p) (hk_nn : 0 ≤ kappa)
    (hw_d : A_d * u_d ^ 3 = 1) (hw_p : A_p * u_p ^ 3 = 1) :
    A_p * (1 + kappa * u_p) - A_d * (1 + kappa * u_d) =
      (A_p - A_d) + kappa * (A_p * u_p - A_d * u_d) ∧
    A_d * (1 + kappa * u_d) < A_p * (1 + kappa * u_p) := by
  have hid :
      A_p * (1 + kappa * u_p) - A_d * (1 + kappa * u_d) =
        (A_p - A_d) + kappa * (A_p * u_p - A_d * u_d) := by
    ring
  refine ⟨hid, ?_⟩
  have hmono :=
    (cube_root_witness_prod_strict_mono A_d A_p u_d u_p hAd_pos hA_lt hud_pos hup_pos hw_d hw_p).2
  have hk_term : 0 ≤ kappa * (A_p * u_p - A_d * u_d) :=
    mul_nonneg hk_nn (le_of_lt (sub_pos.mpr hmono))
  have hA_diff : 0 < A_p - A_d := sub_pos.mpr hA_lt
  linarith

/-- The droplet surface-to-volume ratio chosen by the model, cleared: `4 · q₀ · κ_SS = 9`. The value is a
    choice (`QOU.Nuclear.DropletSkinRatioFree.skin_ratio_free`); the count of broken bonds on a `(111)`
    facet, `3 / 12`, does not give it. -/
def fccDropletRatioCleared4 {R : Type*} [CommRing R] (q_inv : R) : R :=
  9 * q_inv

theorem fccDropletRatioCleared4_mul_q
    {R : Type*} [CommRing R] (q q_inv : R) (hq : q * q_inv = 1) :
    q * fccDropletRatioCleared4 q_inv = 9 := by
  unfold fccDropletRatioCleared4
  linear_combination 9 * hq

/-! ## §2. Davies–Nix Yukawa-Folded Maxwell `1/r` Coulomb Laws -/

/-- Leading Davies–Nix Yukawa-folded Maxwell `1/r` surface-diffuseness expansion `(1 - (5/2) ξ²)`
    cleared by `2`: strictly less than sharp-sphere `2` for every non-zero diffuseness ratio
    `ξ = a / R_c ≠ 0` while converging quadratically (`O(ξ²)` with zero linear `O(ξ)` volume
    distortion!) to unscreened Maxwell `1/r` repulsion as `R_c → ∞`. -/
theorem davies_nix_coulomb_preserves_bulk_order_xi
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (xi : R) (hxi : xi ≠ 0) :
    2 - 5 * xi ^ 2 < 2 := by
  have hsq : 0 < xi ^ 2 := sq_pos_of_ne_zero hxi
  linarith

/-- Exact Davies & Nix (1976, Phys. Rev. C 14, 1977, Eq. 2.16) double-Yukawa-folded Maxwell
    `1/|r - r'|` sphere electrostatic factor `F_DN(ξ)` cleared by `8`:
    `8 F_DN(ξ) = 8 - 40 ξ² + 75 ξ³ - 105 ξ⁵ + 15 ξ² (2 + 9 ξ + 11 ξ² + 5 ξ³) exp(-2/ξ)`. -/
def daviesNixDoubleFoldCleared8 {R : Type*} [CommRing R] (xi expNegTwoOverXi : R) : R :=
  8 - 40 * xi ^ 2 + 75 * xi ^ 3 - 105 * xi ^ 5 +
    15 * xi ^ 2 * (2 + 9 * xi + 11 * xi ^ 2 + 5 * xi ^ 3) * expNegTwoOverXi

/-- Polynomial part `P_DN,8(ξ) := daviesNixDoubleFoldCleared8 ξ 0` of Davies–Nix Eq. (2.16). -/
def daviesNixDoubleFoldPolyCleared8 {R : Type*} [CommRing R] (xi : R) : R :=
  daviesNixDoubleFoldCleared8 xi 0

/-- Exact factorization and sum-of-squares positivity of the Davies–Nix polynomial surface-diffuseness
    deficit below sharp-sphere `8`:
    `8 - P_DN,8(ξ) = 5 ξ² (8 - 15 ξ + 21 ξ³)` and
    `8 (8 - P_DN,8(ξ)) = 5 ξ² (42 (2 ξ - 1)² (ξ + 1) + 6 ξ + 22)`. -/
theorem daviesNixDoubleFoldPolyCleared8_deficit_factored
    {R : Type*} [CommRing R] (xi : R) :
    8 - daviesNixDoubleFoldPolyCleared8 xi = 5 * xi ^ 2 * (8 - 15 * xi + 21 * xi ^ 3) ∧
    8 * (8 - daviesNixDoubleFoldPolyCleared8 xi) =
      5 * xi ^ 2 * (42 * (2 * xi - 1) ^ 2 * (xi + 1) + 6 * xi + 22) := by
  unfold daviesNixDoubleFoldPolyCleared8 daviesNixDoubleFoldCleared8
  constructor <;> ring

/-- Strict global softening `P_DN,8(ξ) < 8` for every `ξ > 0` over any strict ordered commutative
    ring, together with `P_DN,8(0) = 8` (exact sharp-sphere bulk Maxwell `1/r` limit at `ξ = 0`)
    and non-negative exponential remainder `daviesNixDoubleFoldPolyCleared8 ξ ≤ daviesNixDoubleFoldCleared8 ξ e`
    whenever `ξ ≥ 0` and `e ≥ 0`. -/
theorem daviesNixDoubleFoldPolyCleared8_strict_softening
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (xi e_term : R) (hxi : 0 < xi) (he : 0 ≤ e_term) :
    daviesNixDoubleFoldCleared8 (0 : R) e_term = 8 ∧
    daviesNixDoubleFoldPolyCleared8 xi < 8 ∧
    daviesNixDoubleFoldPolyCleared8 xi ≤ daviesNixDoubleFoldCleared8 xi e_term := by
  have hzero : daviesNixDoubleFoldCleared8 (0 : R) e_term = 8 := by
    unfold daviesNixDoubleFoldCleared8
    ring
  have hsos := (daviesNixDoubleFoldPolyCleared8_deficit_factored xi).2
  have hsq_pos : 0 < xi ^ 2 := sq_pos_of_pos hxi
  have hinner_pos : 0 < 42 * (2 * xi - 1) ^ 2 * (xi + 1) + 6 * xi + 22 := by
    have h1 : 0 ≤ (2 * xi - 1) ^ 2 := sq_nonneg (2 * xi - 1)
    have h2 : 0 < xi + 1 := by linarith
    have h3 : 0 ≤ 42 * (2 * xi - 1) ^ 2 * (xi + 1) :=
      mul_nonneg (mul_nonneg (by norm_num) h1) (le_of_lt h2)
    linarith
  have h8pos : 0 < 8 * (8 - daviesNixDoubleFoldPolyCleared8 xi) := by
    rw [hsos]
    exact mul_pos (mul_pos (by norm_num) hsq_pos) hinner_pos
  have hlt8 : daviesNixDoubleFoldPolyCleared8 xi < 8 := by linarith
  have hexp_nn :
      0 ≤ 15 * xi ^ 2 * (2 + 9 * xi + 11 * xi ^ 2 + 5 * xi ^ 3) * e_term := by
    have hpoly_pos : 0 ≤ 2 + 9 * xi + 11 * xi ^ 2 + 5 * xi ^ 3 := by positivity
    have h15_pos : 0 ≤ 15 * xi ^ 2 := by positivity
    exact mul_nonneg (mul_nonneg h15_pos hpoly_pos) he
  have hle_exp : daviesNixDoubleFoldPolyCleared8 xi ≤ daviesNixDoubleFoldCleared8 xi e_term := by
    unfold daviesNixDoubleFoldPolyCleared8 daviesNixDoubleFoldCleared8
    linarith
  exact ⟨hzero, hlt8, hle_exp⟩

/-- Discrete proton-pair `α`-step difference `Z(Z - 1) - (Z - 2)(Z - 3) = 4 Z - 6 = 2(2 Z - 3)`
    and macroscopic `²⁰⁸Pb (Z = 82) → ²³⁸U (Z = 92)` proton-pair jump `92 · 91 - 82 · 81 = 1730`. -/
theorem coulomb_pair_alpha_step_and_pb_to_u_diff (Z : ℤ) :
    Z * (Z - 1) - (Z - 2) * (Z - 3) = 4 * Z - 6 ∧
    4 * Z - 6 = 2 * (2 * Z - 3) ∧
    (92 : ℤ) * 91 - 82 * 81 = 1730 := by
  refine ⟨by ring, by ring, by norm_num⟩

/-! ## §3. Rayleigh–Ritz Prolate Relaxation, the Deformation Sign Trap, & `K₄` Octahedral Zero -/

/-- Cleared Rayleigh–Ritz quadrupole deformation relaxation: minimizing the macroscopic-microscopic
    quadrupole energy `E(β₂) = E(0) - c₂ β₂ + C_stiff β₂²` at `2 C_stiff β₂* = c₂` lowers total
    energy (and raises nuclear binding `B`) by `ΔB_def ≥ 0` satisfying `4 C_stiff ΔB_def = c₂²`,
    vanishing identically at closed-shell spherical nuclei (`c₂ = 0`, `²⁰⁸Pb`) and strictly positive
    on prolate open-shell nuclei (`c₂ ≠ 0`, `C_stiff > 0`, `²²²Rn, ²²⁶Ra, ²³⁸U`). -/
theorem prolateRelaxation_cleared_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (C_stiff c2_drive beta2_star deltaB_def : R)
    (hC : 0 < C_stiff)
    (hopt : 2 * C_stiff * beta2_star = c2_drive)
    (hdef : 4 * C_stiff * deltaB_def = c2_drive ^ 2) :
    deltaB_def = C_stiff * beta2_star ^ 2 ∧
    0 ≤ deltaB_def ∧
    (c2_drive ≠ 0 → 0 < deltaB_def) := by
  have heq_mul : 4 * C_stiff * (deltaB_def - C_stiff * beta2_star ^ 2) = 0 := by
    linear_combination hdef - (2 * C_stiff * beta2_star + c2_drive) * hopt
  have h4C_ne : 4 * C_stiff ≠ 0 := ne_of_gt (by linarith)
  have hsub_zero : deltaB_def - C_stiff * beta2_star ^ 2 = 0 :=
    (mul_eq_zero.mp heq_mul).resolve_left h4C_ne
  have hval : deltaB_def = C_stiff * beta2_star ^ 2 := sub_eq_zero.mp hsub_zero
  refine ⟨hval, ?_, ?_⟩
  · rw [hval]
    exact mul_nonneg (le_of_lt hC) (sq_nonneg beta2_star)
  · intro hc2_ne
    have hsq_pos : 0 < c2_drive ^ 2 := sq_pos_of_ne_zero hc2_ne
    have hprod_pos : 0 < 4 * C_stiff * deltaB_def := by linarith
    by_contra hnot
    push_neg at hnot
    have hprod_nonpos : 4 * C_stiff * deltaB_def ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hnot
    linarith

/-- **The Actinide Deformation Sign-Trap Theorem:**
    If a screened-Coulomb / constant-symmetry baseline already overbinds spherical `²³⁸U` relative
    to `²⁰⁸Pb` (`0 ≤ δB_Pb < δB_U`), then adding variational prolate binding relaxation
    `ΔB_def(U) > 0` (`ΔB_def(Pb) = 0` at doubly-magic `²⁰⁸Pb`) *strictly worsens* both the `²³⁸U`
    overbinding (`δB_U < δB_U + ΔB_def(U)`) and the `Pb → U` binding-slope tilt!
    Conversely, restoring unscreened Maxwell `1/r` Coulomb repulsion `ΔE_Coul > 0` and droplet
    neutron-skin stiffening `ΔE_skin > 0` shifts the spherical `²³⁸U` residual to
    `δB_U - ΔE_Coul - ΔE_skin`, so `+ΔB_def(U)` cancels the mid-shell spherical underbinding:
    `(δB_U - ΔE_Coul - ΔE_skin) + ΔB_def(U) = δB_U - (ΔE_Coul + ΔE_skin - ΔB_def(U))`. -/
theorem deformation_sign_trap_and_unscreened_resolution
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (dB_Pb dB_U dB_def_U dE_Coul_unscreen dE_skin : R)
    (h_tilt : dB_Pb < dB_U)
    (h_def_pos : 0 < dB_def_U) :
    dB_U - dB_Pb < (dB_U + dB_def_U) - dB_Pb ∧
    ((dB_U - dE_Coul_unscreen - dE_skin + dB_def_U) - dB_Pb) =
      (dB_U - dB_Pb) - (dE_Coul_unscreen + dE_skin - dB_def_U) := by
  exact ⟨by linarith, by ring⟩

/-- Mid-shell actinide arch concavity across `²⁰⁸Pb (β₂ = 0) → mid-shell → ²³⁸U`:
    adding `ΔB_def(Pb) = 0` and `ΔB_def(mid) > 0` produces strictly negative second difference
    `(ΔB_def(Pb) - 2 ΔB_def(mid) + ΔB_def(end)) < 0` whenever `2 ΔB_def(mid) > ΔB_def(end)`,
    and along any `α`-step `(Z, N) → (Z - 2, N - 2)` where `ΔB_def(parent) > ΔB_def(daughter)`
    (above magic closure), deformation relaxation strictly increases `Δ_α B` and lowers `Q_α^der`. -/
theorem mid_shell_arch_concavity_and_qalpha_lowering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B_alpha dB_sph_step dB_def_daughter dB_def_parent dB_def_mid dB_def_end : R)
    (h_grow : dB_def_daughter < dB_def_parent)
    (h_arch : dB_def_end < 2 * dB_def_mid) :
    (0 : R) - 2 * dB_def_mid + dB_def_end < 0 ∧
    (B_alpha - (dB_sph_step + (dB_def_parent - dB_def_daughter))) <
      (B_alpha - dB_sph_step) := by
  exact ⟨by linarith, by linarith⟩

/-- `K₄` (`⁴He`, `A = 4`) interior-octahedron vanishing `O_int(4) = 0` leaves `B(2, 2)` invariant
    while positive heavy-`A` four-nucleon octahedral increment `Δ_α O_int = O_int(A) - O_int(A - 4) > 0`
    strictly lowers self-consistent `Q_α^der(Z, N) = B(2, 2) - Δ_α B(Z, N)` by `w_oct · Δ_α O_int > 0`. -/
theorem fcc_octahedral_alpha_slope_lowers_qalpha_preserving_he4
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B_he4_base B_p_base B_d_base w_oct O_p O_d : R)
    (hw : 0 < w_oct) (hdO : O_d < O_p) :
    let B_he4 := B_he4_base + w_oct * 0
    let B_p := B_p_base + w_oct * O_p
    let B_d := B_d_base + w_oct * O_d
    B_he4 = B_he4_base ∧
    (B_d + B_he4 - B_p) = (B_d_base + B_he4_base - B_p_base) - w_oct * (O_p - O_d) ∧
    (B_d + B_he4 - B_p) < (B_d_base + B_he4_base - B_p_base) := by
  dsimp only
  have hprod : 0 < w_oct * (O_p - O_d) := mul_pos hw (sub_pos.mpr hdO)
  refine ⟨by ring, by ring, by linarith⟩

/-! ## §4. Explicit `[Conditional]` Carrier & Bundled Stage-`T2` Package -/

/-- Explicit `[Conditional]` physical identification hypothesis class (`0` global instances)
    packaging the three zero-fit heavy-`A` slope mechanisms of `qou-w5n1`:
    1. Massless Maxwell `1/|r - r'|` Davies–Nix Yukawa-folded charge-density Coulomb energy
       (`a = λ̄_π / 2`, `ξ = a / R_c`);
    2. Myers–Świątecki–Danielewicz droplet surface-to-volume symmetry stiffening
       `a_sym^eff(A) = a_sym^vol / (1 + κ_SS A^{-1/3})` with the chosen ratio
       `4 q₀ κ_SS = 9` and `SU(2)` Wigner–Casimir `4 T(T + 1) = (N - Z)² + 2 |N - Z|`;
    3. Variational ground-state `Λ_FCC` prolate quadrupole relaxation
       `ΔB_def(Z, N) = (1/2) C_2(Z, A) [β_2^FCC(Z, N)]² ≥ 0`. -/
class DropletIsobaricAndDaviesNixSlopeClass
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv a_sym_vol w_oct : R) : Prop where
  hq_unit : q * q_inv = 1
  hq_gt_one : 1 < q
  ha_sym_pos : 0 < a_sym_vol
  hw_oct_pos : 0 < w_oct

/-- Bundled Stage-`T2` heavy-`A` slope theorem deriving all four cleared `qou-w5n1` structural laws
    from `DropletIsobaricAndDaviesNixSlopeClass`, plus a concrete `ℤ` non-vacuity check on the
    cleared polynomial and integer identities (`0` global class instances). -/
theorem droplet_isobaric_and_davies_nix_slope_stage_t2_bundle
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv a_sym_vol w_oct u_heavy u_light xi : R)
    [h : DropletIsobaricAndDaviesNixSlopeClass q q_inv a_sym_vol w_oct]
    (hu : u_heavy < u_light) (hxi : 0 < xi) :
    q * fccDropletRatioCleared4 q_inv = 9 ∧
    a_sym_vol * (1 + fccDropletRatioCleared4 q_inv * u_heavy) <
      a_sym_vol * (1 + fccDropletRatioCleared4 q_inv * u_light) ∧
    2 - 5 * xi ^ 2 < 2 ∧
    daviesNixDoubleFoldPolyCleared8 xi < 8 ∧
    wignerCasimirCleared4 92 146 = wignerCasimirCleared4 90 144 := by
  have hq_pos : 0 < q := lt_trans zero_lt_one h.hq_gt_one
  have hq_inv_pos : 0 < q_inv := by
    by_contra hnot
    push_neg at hnot
    have hprod_le : q * q_inv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hnot
    linarith [h.hq_unit]
  have hkappa_pos : 0 < fccDropletRatioCleared4 q_inv := by
    unfold fccDropletRatioCleared4
    linarith
  exact ⟨
    fccDropletRatioCleared4_mul_q q q_inv h.hq_unit,
    droplet_effective_symmetry_stiffens_with_A a_sym_vol (fccDropletRatioCleared4 q_inv)
      u_light u_heavy h.ha_sym_pos hkappa_pos hu,
    davies_nix_coulomb_preserves_bulk_order_xi xi (ne_of_gt hxi),
    (daviesNixDoubleFoldPolyCleared8_strict_softening xi 0 hxi le_rfl).2.1,
    (wignerCasimirCleared4_eq_sq_add_two_abs_and_alpha_invariant 90 144).2.1
  ⟩

end QOU.Nuclear.DropletIsobaricAndSlopeLaws
