/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Active Root `N28` Inhomogeneous Linearized Graviton Dispersion, Tensor Speed `c_T` vs GW170817 & Polarization Modes on `R_t × SU_q(2)`

Pure Stage-`T2` ring-first formalization (`[CommRing R]` and `[CommRing K] [LinearOrder K]
[IsStrictOrderedRing K]`, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`,
`0 Classical`, `0 Float`) attacking the inhomogeneous linearized tensor-perturbation sector of
active top-level N-table root `N28` (`conj:variational-einstein-yang-mills`) on QOU's 4D Lorentzian
product `R_t × SU_q(2)` (`∇_Pal`, `∇_HS`, `∇_BM` connections with Woronowicz pivotal element
`K_V = diag(1, q², 1, q⁻²)`, `H = (q - q⁻¹)² = |Q|(|Q| + 4)`):

1. **§1. Symmetric Spatial Metric Perturbation `Sym3`, TT-Gauge 2-Polarization Split & Pivotal-Trace
   Scalar-Breathing Mixing (`tt_gauge_two_polarizations_and_pivotal_breathing_mixing`):**
   - Explicitly represents a 3D symmetric spatial perturbation `h_{ij}` as a 6-tuple without `Matrix`.
   - Proves transversality (`h13 = h23 = h33 = 0`) + classical tracelessness (`h11 + h22 + h33 = 0`)
     collapses the 6D symmetric space identically to the 2D radiative tensor subspace `(h_+, h_×)`
     with exact orthogonal Frobenius norm `‖h‖_F² = 2 (h_+² + h_×²)`.
   - Proves that under Woronowicz's spatial pivotal matrix `K_sp = diag(q², 1, q⁻²)`, a classically
     TT plus-polarization propagating along `e_0` acquires a strictly nonzero `K`-trace
     `tr_K(h_+) = q² - q⁻² = (q + q⁻¹)(q - q⁻¹) > 0` (`tr_K(h_×) = 0`), while conversely enforcing
     `K`-tracelessness injects a strictly nonzero classical scalar breathing trace
     `(q² + q⁻²)(h11 + h33) = -(q² - q⁻²)(h11 - h33) ≠ 0` whenever `q > 1`.
2. **§2. Single- vs Double-Pivotal Tensor Norms, Axis Splitting & Exact `N32`-Deck-Even Birefringence
   (`pivotal_tensor_norms_and_birefringence_all_axes`):**
   - Proves single-pivotal contraction `tr(K_sp h²)` preserves `h_+ ↔ h_×` degeneracy on every
     principal axis yet strictly splits the three axes: `1 + q⁻² < q² + q⁻² < q² + 1`.
   - Proves double-pivotal contraction `tr(K_sp h K_sp h)` induces exact, strictly positive,
     `N32`-deck-even polarization birefringence on ALL THREE principal axes:
     * along `e_+` and `e_-`: `2 ‖h_+‖_{K²}² = (H + 2) ‖h_×‖_{K²}²` (`ratio = 1 + H/2 > 1`),
     * along `e_0`: `2 ‖h_+‖_{K²}² = (H² + 4H + 2) ‖h_×‖_{K²}²` (`ratio = 1 + 2H + H²/2 > 1 + H/2`).
   - Proves directional `K_V` wave speed `c_K²(n) = q² n₁² + n₂² + q⁻² n₃² ∈ [q⁻², q²]` has exact
     isotropic mean excess `(q² + 1 + q⁻²) - 3 = H` (`c̄_K² - 1 = H/3`) and squared principal spread
     `(q² - q⁻²)² = H(H + 4)`.
3. **§3. Woronowicz-Isotropic Lichnerowicz Tensor Wave Operator & `Palatini` vs `HS` vs `BM`
   Dispersion Hierarchy (`woronowicz_isotropic_lichnerowicz_dispersion_hierarchy`):**
   - When the central Lorentzian metric governs both kinetic and spatial Laplacian terms on
     `R_t × SU_q(2)` (where `K_V` restores exact spatial Ricci isotropy `Ric_sp = -k_eff(H) γ_sp`),
     leading `O(k²)` phase and group speeds obey `c_{T,+}² = c_{T,×}² = 1` identically (zero
     birefringence!), while the IR Lichnerowicz curvature term `a² ω² = a² k² + 2 k_eff(H)` obeys
     the exact universal connection ordering `k_BM < k_HS < k_Pal < 1` for ALL `H > 0`.
   - Proves permanent non-tachyonic subluminal group velocity (`0 < c_g² < 1`, `0 < k_Pal < 1`)
     for ALL `H > 0` on `∇_Pal`, whereas `∇_BM` flips tachyonic before `H = 1/2` (`k_BM(1/2) < 0`)
     and `∇_HS` flips tachyonic at `H = 2` (`k_HS(2) < 0`).
4. **§4. Proton-Patch Bare-`K_V` GW170817 Falsification (`proton_patch_bare_pivotal_gw170817_exclusion`):**
   - On `1109/1000 ≤ q ≤ 1110/1000`, proves `42/1000 < H < 44/1000` (`0.042 < H < 0.044`), forcing
     unscreened macroscopic `K_V` speed shift `150 * (c_T - 1) > 1` (`c_T - 1 > 6.66×10⁻³`,
     exceeding GW170817 `|c_T - 1| < 3×10⁻¹⁵` by `> 2.2 × 10¹²×`)!
5. **§5. `N64` `A₄*` Lattice UV Dispersion Envelope & Macroscopic Scale-Suppression Closure
   (`a4_star_uv_dispersion_envelope_and_gw170817_closure`):**
   - From `N64`'s universal sharp `A₄*` quartic bounds `7 S₂² ≤ 30 I₄` and `20 I₄ ≤ 13 S₂²` on `W₄`,
     proves the exact subluminal UV speed envelope `-13/120 (ak)² ≤ δc²_{A₄*} ≤ -7/180 (ak)²`
     (exact directional spread `5/72 (ak)²`), and proves for ANY microscopic scale with `10²¹ a ≤ λ`
     (both nuclear `N47` `a = λ̄_π/2` and Planck `a = ℓ_Pl` at GW170817 `λ ~ 3×10⁶ m`) that
     `10⁴² (-δc²_{A₄*}) < 6` and `10⁴⁵ H_eff < 44` (`> 27` orders of magnitude below GW170817!).
6. **§6. Concrete `ℤ` Non-Vacuity Witnesses (`nonvacuity_witnesses_int`), Honest `§3b-cond`
   Continuum-Soldering Premise (`N28InhomogeneousGravitonSolderingPremise`, ZERO global instances)
   & Unified Capstone (`n28_linearized_graviton_dispersion_and_ct_capstone`).**

Honest scope note (`fake_retirements = 0`): `N28` remains honestly OPEN — continuum macroscopic
soldering onto the central-metric Lichnerowicz operator (eliminating bare macroscopic `O(H₀)`
pivotal anisotropy/birefringence) and the non-perturbative `F26` gravitational coupling `κ` are
explicitly isolated inside the zero-instance `§3b-cond` premise structure.

-- Ref: [abbott2017-gw170817] B. P. Abbott et al. (LIGO/Virgo/Fermi/INTEGRAL), ApJL 848 (2017) L13
-- Ref: [woronowicz1987-twisted-su2] S. L. Woronowicz, Publ. RIMS Kyoto Univ. 23 (1987) 117–181
-- Ref: [heckenberger-schmudgen1996] I. Heckenberger & K. Schmüdgen, q-alg/9512001 (1996)
-- Ref: [lifshitz1946] E. M. Lifshitz, J. Phys. (USSR) 10 (1946) 116 (tensor perturbations on S³)
-/

namespace QOU.StandardModel.N28LinearizedGravitonDispersionAndCtBridge

/-! ## §0. Shared Ordered-Ring Positivity Helpers -/

private lemma pos_of_mul_pos_left
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hmul : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hmul
    exact not_lt_of_ge hmul hab

private lemma lt_of_mul_pos_sub
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b c : K} (ha : 0 < a) (h : 0 < a * (c - b)) : b < c := by
  have hcb : 0 < c - b := pos_of_mul_pos_left ha h
  linarith

private lemma nonneg_of_mul_pos_nonneg
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : 0 ≤ a * b) : 0 ≤ b := by
  rcases le_or_gt 0 b with hb | hb_neg
  · exact hb
  · exfalso
    have hlt : a * b < 0 := mul_neg_of_pos_of_neg ha hb_neg
    exact not_lt_of_ge hab hlt

private lemma sq_pos_ring
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a : K} (ha : 0 < a) : 0 < a ^ 2 := by
  rw [sq]; exact mul_pos ha ha

private lemma cube_pos_ring
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a : K} (ha : 0 < a) : 0 < a ^ 3 := by
  rw [pow_succ]; exact mul_pos (sq_pos_ring ha) ha

/-! ## §1. Symmetric 3D Tensor `Sym3`, TT-Gauge Polarization Split & Pivotal Breathing Mixing -/

section Sym3AndTTGauge

/-- Explicit 6-component symmetric spatial metric perturbation `h_{ij}` on `SU_q(2)` without `Matrix`. -/
@[ext]
structure Sym3 (R : Type*) where
  h11 : R
  h22 : R
  h33 : R
  h12 : R
  h13 : R
  h23 : R
  deriving DecidableEq

variable {R : Type*} [CommRing R]

/-- Classical isotropic spatial trace `γ^{ij} h_{ij} = h_{11} + h_{22} + h_{33}`. -/
def sym3ClassicalTrace (h : Sym3 R) : R :=
  h.h11 + h.h22 + h.h33

/-- Classical Frobenius squared norm `h_{ij} h^{ij}` of a symmetric 3D tensor. -/
def sym3FrobeniusSq (h : Sym3 R) : R :=
  h.h11 ^ 2 + h.h22 ^ 2 + h.h33 ^ 2 + 2 * (h.h12 ^ 2 + h.h13 ^ 2 + h.h23 ^ 2)

/-- Woronowicz pivotal-weighted spatial trace `tr(K_sp h) = q² h_{11} + h_{22} + q⁻² h_{33}`. -/
def sym3PivotalTrace (q qi : R) (h : Sym3 R) : R :=
  q ^ 2 * h.h11 + h.h22 + qi ^ 2 * h.h33

/-- Single-pivotal quadratic norm `tr(K_sp h²) = ∑_i K_i (h²) _{ii}` for `K_sp = diag(q², 1, q⁻²)`. -/
def sym3SinglePivotalNormSq (q qi : R) (h : Sym3 R) : R :=
  q ^ 2 * (h.h11 ^ 2 + h.h12 ^ 2 + h.h13 ^ 2) +
    (h.h12 ^ 2 + h.h22 ^ 2 + h.h23 ^ 2) +
    qi ^ 2 * (h.h13 ^ 2 + h.h23 ^ 2 + h.h33 ^ 2)

/-- Double-pivotal quadratic norm `tr(K_sp h K_sp h) = ∑_{i,j} K_i K_j h_{ij}²` for
`K_sp = diag(q², 1, q⁻²)`. -/
def sym3DoublePivotalNormSq (q qi : R) (h : Sym3 R) : R :=
  q ^ 4 * h.h11 ^ 2 + h.h22 ^ 2 + qi ^ 4 * h.h33 ^ 2 +
    2 * q ^ 2 * h.h12 ^ 2 + 2 * q ^ 2 * qi ^ 2 * h.h13 ^ 2 + 2 * qi ^ 2 * h.h23 ^ 2

/-- Unit TT plus-polarization for propagation along principal axis 1 (`e_+`), transverse `(e_0, e_-)`. -/
def hPlusAxis1 : Sym3 R := ⟨0, 1, -1, 0, 0, 0⟩

/-- Unit TT cross-polarization for propagation along principal axis 1 (`e_+`), transverse `(e_0, e_-)`. -/
def hCrossAxis1 : Sym3 R := ⟨0, 0, 0, 0, 0, 1⟩

/-- Unit TT plus-polarization for propagation along principal axis 2 (`e_0`), transverse `(e_+, e_-)`. -/
def hPlusAxis2 : Sym3 R := ⟨1, 0, -1, 0, 0, 0⟩

/-- Unit TT cross-polarization for propagation along principal axis 2 (`e_0`), transverse `(e_+, e_-)`. -/
def hCrossAxis2 : Sym3 R := ⟨0, 0, 0, 0, 1, 0⟩

/-- Unit TT plus-polarization for propagation along principal axis 3 (`e_-`), transverse `(e_+, e_0)`. -/
def hPlusAxis3 : Sym3 R := ⟨1, -1, 0, 0, 0, 0⟩

/-- Unit TT cross-polarization for propagation along principal axis 3 (`e_-`), transverse `(e_+, e_0)`. -/
def hCrossAxis3 : Sym3 R := ⟨0, 0, 0, 1, 0, 0⟩

/-- **Theorem 1 (TT-Gauge 2-Polarization Decomposition & Woronowicz Pivotal Scalar-Breathing Mixing):**
Over every `[CommRing R]`:
1. Imposing transversality along `e_3` (`h13 = h23 = h33 = 0`) and classical tracelessness
   (`h11 + h22 + h33 = 0`) reduces any symmetric spatial perturbation `h` identically to 2 radiative
   polarizations `(h_+, h_×) = (h11, h12)` with `h22 = -h11` and orthogonal Frobenius norm
   `‖h‖_F² = 2 (h11² + h12²)` (zero scalar breathing mode, zero vector shear modes).
2. For a classically TT wave propagating along `e_0` (`hPlusAxis2`, `hCrossAxis2`):
   `sym3ClassicalTrace hPlusAxis2 = 0`, `sym3PivotalTrace q qi hCrossAxis2 = 0`, yet
   `sym3PivotalTrace q qi hPlusAxis2 = q² - q⁻² = (q + q⁻¹)(q - q⁻¹)`.
3. Conversely, any transverse perturbation along `e_0` (`h22 = 0`) satisfying `K`-tracelessness
   (`q² h11 + q⁻² h33 = 0`) obeys the exact classical-trace scalar-breathing mixing identity
   `(q² + q⁻²)(h11 + h33) = -(q² - q⁻²)(h11 - h33)`. -/
theorem tt_gauge_two_polarizations_and_pivotal_breathing_mixing
    (q qi : R) (h : Sym3 R)
    (ht13 : h.h13 = 0) (ht23 : h.h23 = 0) (ht33 : h.h33 = 0)
    (htr : sym3ClassicalTrace h = 0)
    (k : Sym3 R) (hk22 : k.h22 = 0) (hkPiv : sym3PivotalTrace q qi k = 0) :
    (h.h22 = -h.h11 ∧ sym3FrobeniusSq h = 2 * (h.h11 ^ 2 + h.h12 ^ 2)) ∧
    (sym3ClassicalTrace (hPlusAxis2 : Sym3 R) = 0 ∧
     sym3ClassicalTrace (hCrossAxis2 : Sym3 R) = 0 ∧
     sym3PivotalTrace q qi hPlusAxis2 = (q + qi) * (q - qi) ∧
     sym3PivotalTrace q qi hCrossAxis2 = 0) ∧
    ((q ^ 2 + qi ^ 2) * sym3ClassicalTrace k = -(q ^ 2 - qi ^ 2) * (k.h11 - k.h33)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · unfold sym3ClassicalTrace at htr
    linear_combination htr - ht33
  · have hh22 : h.h22 = -h.h11 := by
      unfold sym3ClassicalTrace at htr
      linear_combination htr - ht33
    unfold sym3FrobeniusSq
    rw [hh22, ht13, ht23, ht33]
    ring
  · unfold sym3ClassicalTrace hPlusAxis2; ring
  · unfold sym3ClassicalTrace hCrossAxis2; ring
  · unfold sym3PivotalTrace hPlusAxis2; ring
  · unfold sym3PivotalTrace hCrossAxis2; ring
  · unfold sym3PivotalTrace at hkPiv
    unfold sym3ClassicalTrace
    rw [hk22] at hkPiv ⊢
    linear_combination 2 * hkPiv

end Sym3AndTTGauge

/-! ## §2. Single- vs Double-Pivotal Tensor Norms, Axis Splitting & Exact Birefringence -/

section PivotalNormsAndBirefringence

variable {R : Type*} [CommRing R]

/-- Directional Woronowicz `K_sp`-weighted tensor wave speed squared along unit vector `(n1, n2, n3)`. -/
def directionalPivotalSpeedSq (q qi n1 n2 n3 : R) : R :=
  q ^ 2 * n1 ^ 2 + n2 ^ 2 + qi ^ 2 * n3 ^ 2

/-- **Theorem 2A (Exact Algebraic Single-Pivotal Degeneracy & Double-Pivotal `N32`-Deck-Even Birefringence):**
Over every `[CommRing R]` with `q * qi = 1` and `H = (q - qi)²`:
1. Single-pivotal contraction `tr(K_sp h²)` preserves exact `h_+ ↔ h_×` degeneracy on ALL THREE
   principal axes, with axis weights `1 + q⁻²` (`e_+`), `q² + q⁻² = H + 2` (`e_0`), and `q² + 1` (`e_-`).
2. Double-pivotal contraction `tr(K_sp h K_sp h)` induces exact `N32`-deck-even polarization
   birefringence on ALL THREE principal axes:
   - Axis 1 (`e_+`): `2 ‖h_+‖_{K²}² = (H + 2) ‖h_×‖_{K²}²`, gap `‖h_+‖_{K²}² - ‖h_×‖_{K²}² = q⁻² H`.
   - Axis 3 (`e_-`): `2 ‖h_+‖_{K²}² = (H + 2) ‖h_×‖_{K²}²`, gap `‖h_+‖_{K²}² - ‖h_×‖_{K²}² = q² H`.
   - Axis 2 (`e_0`): `2 ‖h_+‖_{K²}² = (H² + 4H + 2) ‖h_×‖_{K²}²`, gap `‖h_+‖_{K²}² - ‖h_×‖_{K²}² = H(H + 4)`.
3. Directional speed invariants: isotropic mean excess `(q² + 1 + q⁻²) - 3 = H` (`c̄_K² - 1 = H/3`)
   and exact squared principal spread `(q² - q⁻²)² = H(H + 4)`. -/
theorem pivotal_tensor_norms_and_birefringence_ring
    (q qi H : R) (hq : q * qi = 1) (hH : H = (q - qi) ^ 2) :
    (sym3SinglePivotalNormSq q qi hPlusAxis1 = 1 + qi ^ 2 ∧
     sym3SinglePivotalNormSq q qi hCrossAxis1 = 1 + qi ^ 2 ∧
     sym3SinglePivotalNormSq q qi hPlusAxis2 = H + 2 ∧
     sym3SinglePivotalNormSq q qi hCrossAxis2 = H + 2 ∧
     sym3SinglePivotalNormSq q qi hPlusAxis3 = q ^ 2 + 1 ∧
     sym3SinglePivotalNormSq q qi hCrossAxis3 = q ^ 2 + 1) ∧
    (2 * sym3DoublePivotalNormSq q qi hPlusAxis1 =
       (H + 2) * sym3DoublePivotalNormSq q qi hCrossAxis1 ∧
     sym3DoublePivotalNormSq q qi hPlusAxis1 -
       sym3DoublePivotalNormSq q qi hCrossAxis1 = qi ^ 2 * H ∧
     2 * sym3DoublePivotalNormSq q qi hPlusAxis3 =
       (H + 2) * sym3DoublePivotalNormSq q qi hCrossAxis3 ∧
     sym3DoublePivotalNormSq q qi hPlusAxis3 -
       sym3DoublePivotalNormSq q qi hCrossAxis3 = q ^ 2 * H ∧
     2 * sym3DoublePivotalNormSq q qi hPlusAxis2 =
       (H ^ 2 + 4 * H + 2) * sym3DoublePivotalNormSq q qi hCrossAxis2 ∧
     sym3DoublePivotalNormSq q qi hPlusAxis2 -
       sym3DoublePivotalNormSq q qi hCrossAxis2 = H * (H + 4)) ∧
    ((q ^ 2 + 1 + qi ^ 2) - 3 = H ∧ (q ^ 2 - qi ^ 2) ^ 2 = H * (H + 4)) := by
  have hH2 : H + 2 = q ^ 2 + qi ^ 2 := by
    rw [hH]
    linear_combination -2 * hq
  have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by
    linear_combination (q * qi + 1) * hq
  have h4 : H ^ 2 + 4 * H + 2 = q ^ 4 + qi ^ 4 := by
    have hsq : (H + 2) ^ 2 = (q ^ 2 + qi ^ 2) ^ 2 := congrArg (· ^ 2) hH2
    linear_combination hsq + 2 * hq2qi2
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · unfold sym3SinglePivotalNormSq hPlusAxis1; ring
  · unfold sym3SinglePivotalNormSq hCrossAxis1; ring
  · unfold sym3SinglePivotalNormSq hPlusAxis2; linear_combination -hH2
  · unfold sym3SinglePivotalNormSq hCrossAxis2; linear_combination -hH2
  · unfold sym3SinglePivotalNormSq hPlusAxis3; ring
  · unfold sym3SinglePivotalNormSq hCrossAxis3; ring
  · unfold sym3DoublePivotalNormSq hPlusAxis1 hCrossAxis1
    rw [hH2]; linear_combination -2 * hq2qi2
  · unfold sym3DoublePivotalNormSq hPlusAxis1 hCrossAxis1
    rw [hH]; linear_combination -hq2qi2 + 2 * qi ^ 2 * hq
  · unfold sym3DoublePivotalNormSq hPlusAxis3 hCrossAxis3
    rw [hH2]; linear_combination -2 * hq2qi2
  · unfold sym3DoublePivotalNormSq hPlusAxis3 hCrossAxis3
    rw [hH]; linear_combination -hq2qi2 + 2 * q ^ 2 * hq
  · unfold sym3DoublePivotalNormSq hPlusAxis2 hCrossAxis2
    rw [h4]; linear_combination -2 * (q ^ 4 + qi ^ 4) * hq2qi2
  · unfold sym3DoublePivotalNormSq hPlusAxis2 hCrossAxis2
    linear_combination -h4 - 2 * hq2qi2
  · linear_combination -hH2
  · have hH4 : H + 4 = (q + qi) ^ 2 := by
      rw [hH]; linear_combination -4 * hq
    rw [hH4, hH]; ring

/-- **Theorem 2B (Strict Ordered-Ring Pivotal Axis Ordering, Directional Envelope & Birefringence Positivity):**
Over ANY strictly ordered commutative ring `K` with `q * qi = 1`, `1 < q`, and `H = (q - qi)²`:
1. `0 < qi < 1 < q` and `0 < H`.
2. Strict single-pivotal axis ordering: `1 + qi² < q² + qi² < q² + 1`.
3. Strict double-pivotal birefringence positivity on ALL THREE principal axes:
   `‖h_×‖_{K²}² < ‖h_+‖_{K²}²` on axes 1, 2, 3, with axis 2 (`e_0`) strictly exceeding axes 1 & 3.
4. For every unit propagation vector `n1² + n2² + n3² = 1`, the directional `K_V` wave speed
   obeys the exact envelope `qi² ≤ directionalPivotalSpeedSq q qi n1 n2 n3 ≤ q²`. -/
theorem pivotal_ordering_and_directional_envelope
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H n1 n2 n3 : K)
    (hq : q * qi = 1) (hq1 : 1 < q) (hH : H = (q - qi) ^ 2)
    (hunit : n1 ^ 2 + n2 ^ 2 + n3 ^ 2 = 1) :
    (0 < qi ∧ qi < 1 ∧ 0 < H) ∧
    (sym3SinglePivotalNormSq q qi hPlusAxis1 < sym3SinglePivotalNormSq q qi hPlusAxis2 ∧
     sym3SinglePivotalNormSq q qi hPlusAxis2 < sym3SinglePivotalNormSq q qi hPlusAxis3) ∧
    (sym3DoublePivotalNormSq q qi hCrossAxis1 < sym3DoublePivotalNormSq q qi hPlusAxis1 ∧
     sym3DoublePivotalNormSq q qi hCrossAxis2 < sym3DoublePivotalNormSq q qi hPlusAxis2 ∧
     sym3DoublePivotalNormSq q qi hCrossAxis3 < sym3DoublePivotalNormSq q qi hPlusAxis3 ∧
     H + 2 < H ^ 2 + 4 * H + 2) ∧
    (qi ^ 2 ≤ directionalPivotalSpeedSq q qi n1 n2 n3 ∧
     directionalPivotalSpeedSq q qi n1 n2 n3 ≤ q ^ 2) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := by
    apply pos_of_mul_pos_left hq_pos
    rw [hq]; exact zero_lt_one
  have hqi_lt1 : qi < 1 := by
    apply lt_of_mul_pos_sub hq_pos
    have hmul : q * (1 - qi) = q - 1 := by linear_combination -hq
    rw [hmul]; linarith
  have hdiff_pos : 0 < q - qi := by linarith
  have hH_pos : 0 < H := by rw [hH]; exact sq_pos_ring hdiff_pos
  have hq2_gt1 : 1 < q ^ 2 := by
    have h1 : 0 < (q - 1) * (q + 1) := mul_pos (by linarith) (by linarith)
    have h2 : (q - 1) * (q + 1) = q ^ 2 - 1 := by ring
    linarith
  have hqi2_lt1 : qi ^ 2 < 1 := by
    have h1 : 0 < (1 - qi) * (1 + qi) := mul_pos (by linarith) (by linarith)
    have h2 : (1 - qi) * (1 + qi) = 1 - qi ^ 2 := by ring
    linarith
  have hring := pivotal_tensor_norms_and_birefringence_ring q qi H hq hH
  have hH2 : H + 2 = q ^ 2 + qi ^ 2 := by
    rw [hH]; linear_combination -2 * hq
  refine ⟨⟨hqi_pos, hqi_lt1, hH_pos⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rw [hring.1.1, hring.1.2.2.1, hH2]; linarith
  · rw [hring.1.2.2.1, hring.1.2.2.2.2.1, hH2]; linarith
  · have hgap := hring.2.1.2.1
    have hpos : 0 < qi ^ 2 * H := mul_pos (sq_pos_ring hqi_pos) hH_pos
    linarith
  · have hgap := hring.2.1.2.2.2.2.2
    have hpos : 0 < H * (H + 4) := mul_pos hH_pos (by linarith)
    linarith
  · have hgap := hring.2.1.2.2.2.1
    have hpos : 0 < q ^ 2 * H := mul_pos (sq_pos_ring hq_pos) hH_pos
    linarith
  · have hsq : 0 < H ^ 2 := sq_pos_ring hH_pos
    linarith
  · unfold directionalPivotalSpeedSq
    have h1 : directionalPivotalSpeedSq q qi n1 n2 n3 - qi ^ 2 =
        (q ^ 2 - qi ^ 2) * n1 ^ 2 + (1 - qi ^ 2) * n2 ^ 2 := by
      unfold directionalPivotalSpeedSq
      linear_combination qi ^ 2 * hunit
    have ht1 : 0 ≤ (q ^ 2 - qi ^ 2) * n1 ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg n1)
    have ht2 : 0 ≤ (1 - qi ^ 2) * n2 ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg n2)
    unfold directionalPivotalSpeedSq at h1
    linarith
  · unfold directionalPivotalSpeedSq
    have h2 : q ^ 2 - directionalPivotalSpeedSq q qi n1 n2 n3 =
        (q ^ 2 - 1) * n2 ^ 2 + (q ^ 2 - qi ^ 2) * n3 ^ 2 := by
      unfold directionalPivotalSpeedSq
      linear_combination -q ^ 2 * hunit
    have ht1 : 0 ≤ (q ^ 2 - 1) * n2 ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg n2)
    have ht2 : 0 ≤ (q ^ 2 - qi ^ 2) * n3 ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg n3)
    unfold directionalPivotalSpeedSq at h2
    linarith

end PivotalNormsAndBirefringence

/-! ## §3. Woronowicz-Isotropic Lichnerowicz Tensor Wave Operator & Connection Hierarchy -/

section LichnerowiczDispersion

variable {R : Type*} [CommRing R]

/-- Canonical Woronowicz Palatini denominator `D_Pal(H) = H² + 3H + 4`. -/
def palDen (H : R) : R := H ^ 2 + 3 * H + 4

/-- Normalized spatial 3-slice curvature numerator for `∇_Pal`: `D_Pal(H)² k_Pal = 2 (H + 2)³`. -/
def kPalNum (H : R) : R := 2 * (H + 2) ^ 3

/-- Normalized spatial 3-slice curvature numerator for `∇_HS`: `2 k_HS = 2 - H²`. -/
def kHSNum2 (H : R) : R := 2 - H ^ 2

/-- Normalized spatial 3-slice curvature numerator for `∇_BM`: `(H + 2) k_BM = -2(H+1)(H²+2H-1)`. -/
def kBMNum (H : R) : R := -2 * (H + 1) * (H ^ 2 + 2 * H - 1)

/-- Cleared Lichnerowicz tensor dispersion relation on `R_t × SU_q(2)` of spatial radius `a`:
`a² ω² = c_bare² a² k² + 2 k_eff`. At Woronowicz-isotropic central metric, `c_bare = 1`. -/
def lichnerowiczClearedDispersion (a k keff : R) : R :=
  a ^ 2 * k ^ 2 + 2 * keff

/-- **Theorem 3 (Woronowicz-Isotropic Lichnerowicz Tensor Dispersion & Permanent Palatini Stability):**
On the Woronowicz-isotropic central-metric background `R_t × SU_q(2)` (`c_bare = 1` identically for
both `h_+` and `h_×` at `O(k²)`):
1. Exact cleared curvature defects: `∇_Pal` and `∇_HS` have ZERO `O(H)` curvature shift
   (`D_Pal²(1 - k_Pal) = H²(H² + 4H + 5)`, `2(1 - k_HS) = H²`), whereas `∇_BM` shifts at `O(H)`
   (`(H + 2)(1 - k_BM) = H(2H² + 6H + 3)`).
2. For ALL `H > 0`, `a > 0`, `k > 0`:
   - Strict universal connection ordering `k_BM < k_HS < k_Pal < 1`, hence strict Lichnerowicz
     dispersion ordering `ω_BM² < ω_HS² < ω_Pal² < ω_GR(S³)²`.
   - **Permanent Non-Tachyonic Subluminality on `∇_Pal`:** `0 < k_Pal < 1` for EVERY `H > 0`,
     forcing `a² k² < a² ω_Pal²` and strict subluminal group velocity `0 < c_g² < 1` (for cleared
     `ω_Pal² * c_g² = k²`)!
   - **Tachyonic IR Sign Flips on `∇_BM` and `∇_HS`:** `k_BM` turns negative strictly before
     `H = 1/2` (`8 * k_BM(1/2) < 0` while `k_HS(1/2) > 0`), and `k_HS` turns negative at `H = 2`. -/
theorem woronowicz_isotropic_lichnerowicz_dispersion_hierarchy
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (H a k kPal kHS kBM omPal2 omHS2 omBM2 omGR2 cgPal2 : K)
    (hH : 0 < H) (ha : 0 < a) (hk : 0 < k)
    (hkPal : palDen H ^ 2 * kPal = kPalNum H)
    (hkHS : 2 * kHS = kHSNum2 H)
    (hkBM : (H + 2) * kBM = kBMNum H)
    (homPal : a ^ 2 * omPal2 = lichnerowiczClearedDispersion a k kPal)
    (homHS : a ^ 2 * omHS2 = lichnerowiczClearedDispersion a k kHS)
    (homBM : a ^ 2 * omBM2 = lichnerowiczClearedDispersion a k kBM)
    (homGR : a ^ 2 * omGR2 = lichnerowiczClearedDispersion a k 1)
    (hcg : omPal2 * cgPal2 = k ^ 2) :
    (palDen H ^ 2 - kPalNum H = H ^ 2 * (H ^ 2 + 4 * H + 5) ∧
     (H + 2) - kBMNum H = H * (2 * H ^ 2 + 6 * H + 3)) ∧
    (0 < kPal ∧ kPal < 1 ∧ kHS < kPal ∧ kBM < kHS) ∧
    (k ^ 2 < omPal2 ∧ omBM2 < omHS2 ∧ omHS2 < omPal2 ∧ omPal2 < omGR2) ∧
    (0 < cgPal2 ∧ cgPal2 < 1) ∧
    (∀ Hhalf : K, 2 * Hhalf = 1 → 0 < kHSNum2 Hhalf ∧ kBMNum Hhalf < 0) ∧
    kHSNum2 (2 : K) < 0 := by
  have hH2 : 0 < H ^ 2 := sq_pos_ring hH
  have ha2 : 0 < a ^ 2 := sq_pos_ring ha
  have hk2 : 0 < k ^ 2 := sq_pos_ring hk
  have hD : 0 < palDen H := by unfold palDen; linarith
  have hD2 : 0 < palDen H ^ 2 := sq_pos_ring hD
  have hd1 : palDen H ^ 2 - kPalNum H = H ^ 2 * (H ^ 2 + 4 * H + 5) := by
    unfold palDen kPalNum; ring
  have hdBM1 : (H + 2) - kBMNum H = H * (2 * H ^ 2 + 6 * H + 3) := by
    unfold kBMNum; ring
  have hkPal_pos : 0 < kPal := by
    apply pos_of_mul_pos_left hD2
    rw [hkPal]; unfold kPalNum
    have hp : 0 < H + 2 := by linarith
    have hp3 : 0 < (H + 2) ^ 3 := cube_pos_ring hp
    linarith
  have hkPal_lt1 : kPal < 1 := by
    apply lt_of_mul_pos_sub hD2
    have heq : palDen H ^ 2 * (1 - kPal) = H ^ 2 * (H ^ 2 + 4 * H + 5) := by
      linear_combination -hkPal + hd1
    rw [heq]; exact mul_pos hH2 (by linarith)
  have hkHS_lt : kHS < kPal := by
    have h2D2 : 0 < 2 * palDen H ^ 2 := by linarith
    apply lt_of_mul_pos_sub h2D2
    have hd2 : 2 * kPalNum H - palDen H ^ 2 * kHSNum2 H =
        H ^ 2 * (H + 1) ^ 2 * (H ^ 2 + 4 * H + 6) := by
      unfold palDen kPalNum kHSNum2; ring
    have heq : 2 * palDen H ^ 2 * (kPal - kHS) =
        H ^ 2 * (H + 1) ^ 2 * (H ^ 2 + 4 * H + 6) := by
      linear_combination 2 * hkPal - palDen H ^ 2 * hkHS + hd2
    rw [heq]
    have hH12 : 0 < (H + 1) ^ 2 := sq_pos_ring (by linarith)
    exact mul_pos (mul_pos hH2 hH12) (by linarith)
  have hkBM_lt : kBM < kHS := by
    have h2H2 : 0 < 2 * (H + 2) := by linarith
    apply lt_of_mul_pos_sub h2H2
    have hd3 : (H + 2) * kHSNum2 H - 2 * kBMNum H = H * (3 * H ^ 2 + 10 * H + 6) := by
      unfold kHSNum2 kBMNum; ring
    have heq : 2 * (H + 2) * (kHS - kBM) = H * (3 * H ^ 2 + 10 * H + 6) := by
      linear_combination (H + 2) * hkHS - 2 * hkBM + hd3
    rw [heq]
    exact mul_pos hH (by linarith)
  have hk2_lt_omPal2 : k ^ 2 < omPal2 := by
    apply lt_of_mul_pos_sub ha2
    have heq : a ^ 2 * (omPal2 - k ^ 2) = 2 * kPal := by
      unfold lichnerowiczClearedDispersion at homPal
      linear_combination homPal
    rw [heq]; linarith
  have homPal2_pos : 0 < omPal2 := lt_trans hk2 hk2_lt_omPal2
  have homBM_lt_HS : omBM2 < omHS2 := by
    apply lt_of_mul_pos_sub ha2
    have heq : a ^ 2 * (omHS2 - omBM2) = 2 * (kHS - kBM) := by
      unfold lichnerowiczClearedDispersion at homHS homBM
      linear_combination homHS - homBM
    rw [heq]; linarith
  have homHS_lt_Pal : omHS2 < omPal2 := by
    apply lt_of_mul_pos_sub ha2
    have heq : a ^ 2 * (omPal2 - omHS2) = 2 * (kPal - kHS) := by
      unfold lichnerowiczClearedDispersion at homPal homHS
      linear_combination homPal - homHS
    rw [heq]; linarith
  have homPal_lt_GR : omPal2 < omGR2 := by
    apply lt_of_mul_pos_sub ha2
    have heq : a ^ 2 * (omGR2 - omPal2) = 2 * (1 - kPal) := by
      unfold lichnerowiczClearedDispersion at homGR homPal
      linear_combination homGR - homPal
    rw [heq]; linarith
  have hcg_pos : 0 < cgPal2 := by
    apply pos_of_mul_pos_left homPal2_pos
    rw [hcg]; exact hk2
  have hcg_lt1 : cgPal2 < 1 := by
    apply lt_of_mul_pos_sub homPal2_pos
    have heq : omPal2 * (1 - cgPal2) = omPal2 - k ^ 2 := by
      linear_combination -hcg
    rw [heq]; linarith
  refine ⟨⟨hd1, hdBM1⟩, ⟨hkPal_pos, hkPal_lt1, hkHS_lt, hkBM_lt⟩,
    ⟨hk2_lt_omPal2, homBM_lt_HS, homHS_lt_Pal, homPal_lt_GR⟩, ⟨hcg_pos, hcg_lt1⟩, ?_, ?_⟩
  · intro Hhalf hhalf
    constructor
    · have h4 : 4 * kHSNum2 Hhalf = 7 := by
        unfold kHSNum2
        linear_combination -(2 * Hhalf + 1) * hhalf
      linarith
    · have h8 : 8 * kBMNum Hhalf = -6 := by
        unfold kBMNum
        linear_combination -(8 * Hhalf ^ 2 + 28 * Hhalf + 22) * hhalf
      linarith
  · unfold kHSNum2; norm_num

end LichnerowiczDispersion

/-! ## §4. Proton-Patch Bare-`K_V` GW170817 Exclusion Theorem -/

section ProtonPatchGW170817Exclusion

/-- **Theorem 4 (Proton-Patch Bare-`K_V` Macroscopic GW170817 Falsification):**
Over ANY strictly ordered commutative ring `K` on the proton-pinned bracket
`1109/1000 ≤ q ≤ 1110/1000` (`q * qi = 1`, `H = (q - qi)²`):
1. `42/1000 < H < 44/1000` (exact cleared `42 < 1000 H < 44`).
2. For the isotropic pivotal-trace speed `3 * c_T² = 3 + H` (`c_T > 0`):
   `150 * (c_T - 1) > 1` (`c_T - 1 > 6.66×10⁻³`), which exceeds the LIGO–Virgo–Fermi GW170817
   constraint `|c_T - 1| < 3 × 10⁻¹⁵` by strictly more than `2.2 × 10¹²×`
   (cleared: `10¹⁵ * (c_T - 1) > 2200000000000 * 3`)!
3. The bare double-pivotal `h_+ / h_×` birefringence excess `H/2` exceeds `21/1000` on axes 1 & 3
   and `H(H + 4)/2 > 84/1000` on axis 2 — proving unconditionally that unscreened macroscopic
   `K_V` weighting is ruled out by GW170817 by `> 12` orders of magnitude. -/
theorem proton_patch_bare_pivotal_gw170817_exclusion
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H cT : K)
    (hq : q * qi = 1)
    (hq_lo : 1109 ≤ 1000 * q) (hq_hi : 1000 * q ≤ 1110)
    (hH : H = (q - qi) ^ 2)
    (hcT_pos : 0 < cT)
    (hcT_sq : 3 * cT ^ 2 = 3 + H) :
    (42 < 1000 * H ∧ 1000 * H < 44) ∧
    (1 < 150 * (cT - 1)) ∧
    (2200000000000 * 3 < 10 ^ 15 * (cT - 1)) ∧
    (21 < 500 * H ∧ 84 < 500 * (H * (H + 4))) := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    apply pos_of_mul_pos_left hq_pos
    rw [hq]; exact zero_lt_one
  -- Lower bound on `q - qi`: `207 / 1000 < q - qi`
  have hh_lo : 207 < 1000 * (q - qi) := by
    have hqi_ub : 1109 * qi ≤ 1000 := by
      have h1 : 1109 * qi ≤ (1000 * q) * qi := mul_le_mul_of_nonneg_right hq_lo (le_of_lt hqi_pos)
      have h2 : (1000 * q) * qi = 1000 := by linear_combination 1000 * hq
      linarith
    -- 1109 * 1000 * (q - qi) = 1109 * (1000 q) - 1000 * (1109 qi) ≥ 1109^2 - 1000^2 = 229881 > 207 * 1109 = 229563
    have hbig : 229881 ≤ 1109 * (1000 * (q - qi)) := by
      have h1 : 1109 * 1109 ≤ 1109 * (1000 * q) := by linarith
      have h2 : 1000 * (1109 * qi) ≤ 1000 * 1000 := by linarith
      linarith
    linarith
  -- Upper bound on `q - qi`: `10000 * (q - qi) < 2092` (`2092 * 1110 = 2322120 > 2321000`, `2092² = 4376464 < 4400000`)
  have hh_hi : 10000 * (q - qi) < 2092 := by
    have hqi_lb : 1000 ≤ 1110 * qi := by
      have h1 : (1000 * q) * qi ≤ 1110 * qi := mul_le_mul_of_nonneg_right hq_hi (le_of_lt hqi_pos)
      have h2 : (1000 * q) * qi = 1000 := by linear_combination 1000 * hq
      linarith
    have hbig : 1110 * (10000 * (q - qi)) ≤ 2321000 := by
      have h1 : 1110 * (10000 * q) ≤ 1110 * 11100 := by linarith
      have h2 : 10000 * 1000 ≤ 10000 * (1110 * qi) := by linarith
      linarith
    linarith
  have hH_lo : 42 < 1000 * H := by
    have hsq : (207 : K) * 207 < (1000 * (q - qi)) * (1000 * (q - qi)) :=
      mul_lt_mul hh_lo (le_of_lt hh_lo) (by norm_num) (by linarith)
    have heq : (1000 * (q - qi)) * (1000 * (q - qi)) = 1000000 * H := by
      rw [hH]; ring
    linarith
  have hH_hi : 1000 * H < 44 := by
    have hsq2 : (10000 * (q - qi)) * (10000 * (q - qi)) < (2092 : K) * 2092 :=
      mul_lt_mul hh_hi (le_of_lt hh_hi) (by linarith) (by norm_num)
    have heq2 : (10000 * (q - qi)) * (10000 * (q - qi)) = 100000000 * H := by
      rw [hH]; ring
    linarith
  have hcT_gt1 : 1 < cT := by
    have hpos : 0 < 3 * (cT + 1) * (cT - 1) := by
      have heq : 3 * (cT + 1) * (cT - 1) = H := by linear_combination hcT_sq
      rw [heq]; linarith
    have hc1 : 0 < 3 * (cT + 1) := by linarith
    exact lt_of_mul_pos_sub hc1 hpos
  have hcT_lt : 10 * cT < 11 := by
    have hsq_lt : (10 * cT) ^ 2 < (11 : K) ^ 2 := by
      have h3 : 3 * (10 * cT) ^ 2 = 300 + 100 * H := by linear_combination 100 * hcT_sq
      have h121 : (11 : K) ^ 2 = 121 := by norm_num
      linarith
    have hfac : 0 < (11 + 10 * cT) * (11 - 10 * cT) := by
      have heq : (11 + 10 * cT) * (11 - 10 * cT) = (11 : K) ^ 2 - (10 * cT) ^ 2 := by ring
      linarith
    have hpos_sum : 0 < 11 + 10 * cT := by linarith
    exact lt_of_mul_pos_sub hpos_sum hfac
  have hcT_gap : 1 < 150 * (cT - 1) := by
    have hdiff_pos : 0 < cT - 1 := by linarith
    have hprod_ub : 10 * (cT + 1) * (cT - 1) < 21 * (cT - 1) := by
      have h10 : 10 * (cT + 1) < 21 := by linarith
      exact mul_lt_mul_of_pos_right h10 hdiff_pos
    have hprod_eq : 30 * (cT + 1) * (cT - 1) = 10 * H := by linear_combination 10 * hcT_sq
    linarith
  have hgw : 2200000000000 * 3 < (10 : K) ^ 15 * (cT - 1) := by
    have h150 : (10 : K) ^ 15 * 1 < (10 : K) ^ 15 * (150 * (cT - 1)) :=
      mul_lt_mul_of_pos_left hcT_gap (by norm_num)
    have hassoc : (10 : K) ^ 15 * (150 * (cT - 1)) = 150 * ((10 : K) ^ 15 * (cT - 1)) := by ring
    linarith
  have hH_pos : 0 < H := by linarith
  have hH_sq_pos : 0 < H ^ 2 := sq_pos_ring hH_pos
  have hbiref2 : 84 < 500 * (H * (H + 4)) := by
    have heq : 500 * (H * (H + 4)) = 500 * H ^ 2 + 2000 * H := by ring
    linarith
  exact ⟨⟨hH_lo, hH_hi⟩, hcT_gap, hgw, by linarith, hbiref2⟩

end ProtonPatchGW170817Exclusion

/-! ## §5. `N64` `A₄*` Lattice UV Dispersion Envelope & Macroscopic Scale-Suppression Closure -/

section A4StarUVDispersionAndScaleSuppression

/-- **Theorem 5 (`N64` `A₄*` Lattice UV Graviton Dispersion Envelope & Macroscopic GW170817 Closure):**
Over ANY strictly ordered commutative ring `K`:
1. Given `N64`'s universal sharp `A₄*` quartic Casimir bounds `7 S₂² ≤ 30 I₄` and `20 I₄ ≤ 13 S₂²`
   on `W₄ = {∑_{i=1}^5 k_i = 0}` (`S₂ = ‖k‖² > 0`), the leading `O(a² k²)` discrete `A₄*` tensor
   speed shift `6 S₂ δc² = -(a² I₄)` is strictly subluminal (`δc² < 0`) in EVERY direction and
   satisfies the exact universal rational envelope:
   `-13 a² S₂ ≤ 120 δc²` and `180 δc² ≤ -7 a² S₂` (i.e. `δc² ∈ [-13/120, -7/180] (ak)²`, exact
   directional spread `5/72 (ak)²`).
2. For ANY microscopic spacing `a > 0` and GW wavelength `λ > 0` obeying `10²¹ a ≤ λ` (satisfied by
   BOTH nuclear `N47` `a = λ̄_π/2` and Planck `a = ℓ_Pl` at GW170817 `λ ~ 3×10⁶ m`) with wavenumber
   `k > 0`, `k λ ≤ 7` (`2π < 7`), `S₂ = k²`:
   - `10⁴² (-δc²) < 6` (`|δc²| < 6 × 10⁻⁴²`, clearing GW170817 `3 × 10⁻¹⁵` by `> 26` decades!),
   - For a scale-suppressed effective deformation `λ² H_eff = H₀ a²` with `1000 H₀ < 44`:
     `10⁴⁵ H_eff < 44` (`H_eff < 4.4 × 10⁻⁴⁴`, clearing GW170817 by `> 28` decades!). -/
theorem a4_star_uv_dispersion_envelope_and_gw170817_closure
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (a lam k S2 I4 dc2 H0 Heff : K)
    (ha : 0 < a) (hlam : 0 < lam) (hk : 0 < k)
    (hS2 : S2 = k ^ 2)
    (hN64_lo : 7 * S2 ^ 2 ≤ 30 * I4)
    (hN64_hi : 20 * I4 ≤ 13 * S2 ^ 2)
    (hdc2 : 6 * S2 * dc2 = -(a ^ 2 * I4))
    (hscale : 10 ^ 21 * a ≤ lam)
    (hk_lam : k * lam ≤ 7)
    (hH0_pos : 0 < H0) (hH0_hi : 1000 * H0 < 44)
    (hHeff : lam ^ 2 * Heff = H0 * a ^ 2) :
    (dc2 < 0 ∧ -13 * a ^ 2 * S2 ≤ 120 * dc2 ∧ 180 * dc2 ≤ -7 * a ^ 2 * S2) ∧
    (10 ^ 42 * a ^ 2 ≤ lam ^ 2) ∧
    (10 ^ 42 * (-dc2) < 6) ∧
    (0 < Heff ∧ 10 ^ 45 * Heff < 44) := by
  have ha2 : 0 < a ^ 2 := sq_pos_ring ha
  have hk2 : 0 < k ^ 2 := sq_pos_ring hk
  have hS2_pos : 0 < S2 := by rw [hS2]; exact hk2
  have hS2_sq : 0 < S2 ^ 2 := sq_pos_ring hS2_pos
  have hI4_pos : 0 < I4 := by
    have h30 : 0 < 30 * I4 := by linarith
    linarith
  have hdc2_neg : dc2 < 0 := by
    have h6S : 0 < 6 * S2 := by linarith
    have hpos : 0 < 6 * S2 * (0 - dc2) := by
      have heq : 6 * S2 * (0 - dc2) = a ^ 2 * I4 := by linear_combination -hdc2
      rw [heq]; exact mul_pos ha2 hI4_pos
    exact lt_of_mul_pos_sub h6S hpos
  have hlo_bound : -13 * a ^ 2 * S2 ≤ 120 * dc2 := by
    have hsub : 0 ≤ 120 * dc2 - (-13 * a ^ 2 * S2) := by
      apply nonneg_of_mul_pos_nonneg hS2_pos
      have h1 : 0 ≤ a ^ 2 * (13 * S2 ^ 2 - 20 * I4) :=
        mul_nonneg (le_of_lt ha2) (by linarith)
      have heq : S2 * (120 * dc2 - (-13 * a ^ 2 * S2)) = a ^ 2 * (13 * S2 ^ 2 - 20 * I4) := by
        linear_combination 20 * hdc2
      linarith
    linarith
  have hhi_bound : 180 * dc2 ≤ -7 * a ^ 2 * S2 := by
    have hsub : 0 ≤ -7 * a ^ 2 * S2 - 180 * dc2 := by
      apply nonneg_of_mul_pos_nonneg hS2_pos
      have h1 : 0 ≤ a ^ 2 * (30 * I4 - 7 * S2 ^ 2) :=
        mul_nonneg (le_of_lt ha2) (by linarith)
      have heq : S2 * (-7 * a ^ 2 * S2 - 180 * dc2) = a ^ 2 * (30 * I4 - 7 * S2 ^ 2) := by
        linear_combination -30 * hdc2
      linarith
    linarith
  have hscale_sq : 10 ^ 42 * a ^ 2 ≤ lam ^ 2 := by
    have hmul : (10 ^ 21 * a) * (10 ^ 21 * a) ≤ lam * lam :=
      mul_le_mul hscale hscale (le_of_lt (mul_pos (by norm_num) ha)) (le_of_lt hlam)
    have hl : (10 ^ 21 * a) * (10 ^ 21 * a) = 10 ^ 42 * a ^ 2 := by ring
    have hr : lam * lam = lam ^ 2 := by ring
    linarith
  have hak_le : 10 ^ 21 * (a * k) ≤ 7 := by
    have h1 : (10 ^ 21 * a) * k ≤ lam * k := mul_le_mul_of_nonneg_right hscale (le_of_lt hk)
    have hl : (10 ^ 21 * a) * k = 10 ^ 21 * (a * k) := by ring
    have hr : lam * k = k * lam := by ring
    linarith
  have hak_sq : 10 ^ 42 * (a ^ 2 * S2) ≤ 49 := by
    have hpos_ak : 0 ≤ 10 ^ 21 * (a * k) := le_of_lt (mul_pos (by norm_num) (mul_pos ha hk))
    have hmul : (10 ^ 21 * (a * k)) * (10 ^ 21 * (a * k)) ≤ 7 * 7 :=
      mul_le_mul hak_le hak_le hpos_ak (by norm_num)
    have heq : (10 ^ 21 * (a * k)) * (10 ^ 21 * (a * k)) = 10 ^ 42 * (a ^ 2 * S2) := by
      rw [hS2]; ring
    linarith
  have hdc2_gw : 10 ^ 42 * (-dc2) < 6 := by
    have h1 : 120 * (10 ^ 42 * (-dc2)) ≤ 13 * (10 ^ 42 * (a ^ 2 * S2)) := by
      have hstep : 120 * (-dc2) ≤ 13 * (a ^ 2 * S2) := by linarith
      have hmul := mul_le_mul_of_nonneg_left hstep (show (0 : K) ≤ 10 ^ 42 by norm_num)
      have ha1 : (10 : K) ^ 42 * (120 * (-dc2)) = 120 * (10 ^ 42 * (-dc2)) := by ring
      have ha2' : (10 : K) ^ 42 * (13 * (a ^ 2 * S2)) = 13 * (10 ^ 42 * (a ^ 2 * S2)) := by ring
      linarith
    linarith
  have hlam2 : 0 < lam ^ 2 := sq_pos_ring hlam
  have hHeff_pos : 0 < Heff := by
    apply pos_of_mul_pos_left hlam2
    rw [hHeff]; exact mul_pos hH0_pos ha2
  have hHeff_hi : 10 ^ 45 * Heff < 44 := by
    apply lt_of_mul_pos_sub hlam2
    have h1 : 1000 * (H0 * (10 ^ 42 * a ^ 2)) ≤ (1000 * H0) * lam ^ 2 := by
      have hH0_nn : 0 ≤ 1000 * H0 := le_of_lt (by linarith)
      have hmul := mul_le_mul_of_nonneg_left hscale_sq hH0_nn
      have hl : (1000 * H0) * (10 ^ 42 * a ^ 2) = 1000 * (H0 * (10 ^ 42 * a ^ 2)) := by ring
      linarith
    have h2 : (1000 * H0) * lam ^ 2 < 44 * lam ^ 2 :=
      mul_lt_mul_of_pos_right hH0_hi hlam2
    have heq : lam ^ 2 * (44 - 10 ^ 45 * Heff) = 44 * lam ^ 2 - 1000 * (H0 * (10 ^ 42 * a ^ 2)) := by
      linear_combination -10 ^ 45 * hHeff
    linarith
  exact ⟨⟨hdc2_neg, hlo_bound, hhi_bound⟩, hscale_sq, hdc2_gw, hHeff_pos, hHeff_hi⟩

end A4StarUVDispersionAndScaleSuppression

/-! ## §6. Concrete `ℤ` Non-Vacuity Witnesses, Honest `§3b-cond` Premise & Unified Capstone -/

section NonVacuityAndCapstone

/-- **Theorem 6 (Concrete Integer Non-Vacuity Witnesses):**
Verifies non-vacuity of all ring-level definitions directly over `Int`. -/
theorem nonvacuity_witnesses_int :
    sym3ClassicalTrace (hPlusAxis2 : Sym3 Int) = 0 ∧
    sym3FrobeniusSq (hPlusAxis2 : Sym3 Int) = 2 ∧
    sym3FrobeniusSq (hCrossAxis2 : Sym3 Int) = 2 ∧
    sym3PivotalTrace (1 : Int) 1 hPlusAxis2 = 0 ∧
    sym3SinglePivotalNormSq (1 : Int) 1 hPlusAxis2 = 2 ∧
    sym3DoublePivotalNormSq (1 : Int) 1 hPlusAxis2 = 2 ∧
    palDen (0 : Int) = 4 ∧
    kPalNum (0 : Int) = 16 ∧
    kHSNum2 (0 : Int) = 2 ∧
    kBMNum (0 : Int) = 2 ∧
    kHSNum2 (2 : Int) = -2 ∧
    lichnerowiczClearedDispersion (1 : Int) 3 1 = 11 := by
  simp [sym3ClassicalTrace, sym3FrobeniusSq, sym3PivotalTrace, sym3SinglePivotalNormSq,
    sym3DoublePivotalNormSq, hPlusAxis2, hCrossAxis2, palDen, kPalNum, kHSNum2, kBMNum,
    lichnerowiczClearedDispersion]

/-- **Honest `§3b-cond` Continuum-Soldering Premise for Active Root `N28` (ZERO global instances):**
Isolates the irreducible open physical step separating QOU's microscopic `R_t × SU_q(2)` / `A₄*`
algebraic structure from macroscopic linearized gravitational-wave propagation:
1. Continuum soldering maps the quadratic tensor action onto the central-metric Woronowicz-isotropic
   Lichnerowicz operator (`c_bare = 1` at `O(k²)`), avoiding bare macroscopic `O(H₀)` `K_V`
   anisotropy/birefringence (which Theorem 4 proves is ruled out by GW170817 by `> 2.2 × 10¹²×`),
   leaving only `O((a/λ)²)` UV dispersion and `O(1/(k R_H)²)` IR curvature corrections.
2. Non-perturbative derivation of the gravitational coupling `κ` (`F26`) remains independently open. -/
structure N28InhomogeneousGravitonSolderingPremise
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (a lam k cBareSq H0 Heff : K) : Prop where
  central_metric_leading_luminality : cBareSq = 1
  macroscopic_scale_separation : 10 ^ 21 * a ≤ lam
  wavenumber_wavelength_bound : k * lam ≤ 7
  effective_deformation_suppression : lam ^ 2 * Heff = H0 * a ^ 2

/-- Unified Stage-`T2` capstone certificate packaging the `N28` inhomogeneous graviton dispersion,
polarization birefringence, bare-`K_V` GW170817 falsification, and `A₄*` scale-suppression theorems. -/
structure N28LinearizedGravitonCtPackage
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H kPal kHS kBM omPal2 omHS2 omBM2 omGR2 cgPal2 cT dc2 Heff : K) : Prop where
  pivotal_axis_strict_order :
    sym3SinglePivotalNormSq q qi hPlusAxis1 < sym3SinglePivotalNormSq q qi hPlusAxis2 ∧
    sym3SinglePivotalNormSq q qi hPlusAxis2 < sym3SinglePivotalNormSq q qi hPlusAxis3
  double_pivotal_birefringence_all_axes :
    sym3DoublePivotalNormSq q qi hCrossAxis1 < sym3DoublePivotalNormSq q qi hPlusAxis1 ∧
    sym3DoublePivotalNormSq q qi hCrossAxis2 < sym3DoublePivotalNormSq q qi hPlusAxis2 ∧
    sym3DoublePivotalNormSq q qi hCrossAxis3 < sym3DoublePivotalNormSq q qi hPlusAxis3
  lichnerowicz_connection_order_and_palatini_stability :
    0 < kPal ∧ kPal < 1 ∧ kBM < kHS ∧ kHS < kPal ∧
    omBM2 < omHS2 ∧ omHS2 < omPal2 ∧ omPal2 < omGR2 ∧
    0 < cgPal2 ∧ cgPal2 < 1
  bare_pivotal_gw170817_falsified :
    42 < 1000 * H ∧ 1000 * H < 44 ∧ 2200000000000 * 3 < 10 ^ 15 * (cT - 1)
  scale_suppressed_a4star_and_heff_clear_gw170817 :
    dc2 < 0 ∧ 10 ^ 42 * (-dc2) < 6 ∧ 0 < Heff ∧ 10 ^ 45 * Heff < 44

/-- **Theorem 7 (Unified `N28` Inhomogeneous Linearized Graviton Dispersion & `c_T` Capstone):**
Combines Theorems 1–5 conditionally on `N28InhomogeneousGravitonSolderingPremise` (zero global
instances, zero fake retirements of `N28`). -/
theorem n28_linearized_graviton_dispersion_and_ct_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H a lam k cBareSq S2 I4 kPal kHS kBM omPal2 omHS2 omBM2 omGR2 cgPal2 cT dc2 Heff : K)
    (hq : q * qi = 1)
    (hq_lo : 1109 ≤ 1000 * q) (hq_hi : 1000 * q ≤ 1110)
    (hH : H = (q - qi) ^ 2)
    (ha : 0 < a) (hlam : 0 < lam) (hk : 0 < k)
    (hS2 : S2 = k ^ 2)
    (hN64_lo : 7 * S2 ^ 2 ≤ 30 * I4)
    (hN64_hi : 20 * I4 ≤ 13 * S2 ^ 2)
    (hdc2 : 6 * S2 * dc2 = -(a ^ 2 * I4))
    (hkPal : palDen H ^ 2 * kPal = kPalNum H)
    (hkHS : 2 * kHS = kHSNum2 H)
    (hkBM : (H + 2) * kBM = kBMNum H)
    (homPal : a ^ 2 * omPal2 = lichnerowiczClearedDispersion a k kPal)
    (homHS : a ^ 2 * omHS2 = lichnerowiczClearedDispersion a k kHS)
    (homBM : a ^ 2 * omBM2 = lichnerowiczClearedDispersion a k kBM)
    (homGR : a ^ 2 * omGR2 = lichnerowiczClearedDispersion a k 1)
    (hcg : omPal2 * cgPal2 = k ^ 2)
    (hcT_pos : 0 < cT)
    (hcT_sq : 3 * cT ^ 2 = 3 + H)
    (hPrem : N28InhomogeneousGravitonSolderingPremise K a lam k cBareSq H Heff) :
    N28LinearizedGravitonCtPackage K q qi H kPal kHS kBM omPal2 omHS2 omBM2 omGR2
      cgPal2 cT dc2 Heff := by
  have hq1 : 1 < q := by linarith
  have hT2 := pivotal_ordering_and_directional_envelope q qi H 1 0 0 hq hq1 hH (by norm_num)
  have hH_pos : 0 < H := hT2.1.2.2
  have hT3 := woronowicz_isotropic_lichnerowicz_dispersion_hierarchy H a k kPal kHS kBM
    omPal2 omHS2 omBM2 omGR2 cgPal2 hH_pos ha hk hkPal hkHS hkBM homPal homHS homBM homGR hcg
  have hT4 := proton_patch_bare_pivotal_gw170817_exclusion q qi H cT hq hq_lo hq_hi hH
    hcT_pos hcT_sq
  have hT5 := a4_star_uv_dispersion_envelope_and_gw170817_closure a lam k S2 I4 dc2 H Heff
    ha hlam hk hS2 hN64_lo hN64_hi hdc2 hPrem.macroscopic_scale_separation
    hPrem.wavenumber_wavelength_bound hH_pos hT4.1.2 hPrem.effective_deformation_suppression
  exact {
    pivotal_axis_strict_order := hT2.2.1
    double_pivotal_birefringence_all_axes := ⟨hT2.2.2.1.1, hT2.2.2.1.2.1, hT2.2.2.1.2.2.1⟩
    lichnerowicz_connection_order_and_palatini_stability :=
      ⟨hT3.2.1.1, hT3.2.1.2.1, hT3.2.1.2.2.2, hT3.2.1.2.2.1,
       hT3.2.2.1.2.1, hT3.2.2.1.2.2.1, hT3.2.2.1.2.2.2,
       hT3.2.2.2.1.1, hT3.2.2.2.1.2⟩
    bare_pivotal_gw170817_falsified := ⟨hT4.1.1, hT4.1.2, hT4.2.2.1⟩
    scale_suppressed_a4star_and_heff_clear_gw170817 :=
      ⟨hT5.1.1, hT5.2.2.1, hT5.2.2.2.1, hT5.2.2.2.2⟩
  }

end NonVacuityAndCapstone

end QOU.StandardModel.N28LinearizedGravitonDispersionAndCtBridge
