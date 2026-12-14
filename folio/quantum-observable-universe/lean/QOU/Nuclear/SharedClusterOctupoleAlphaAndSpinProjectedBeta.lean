import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Pre-Archimedean Shared-`(A - 4)` `α`-Peel, `2 × 2` Parity-Projected Octupole & `P_4` Hexadecapole Surface Harmonics, and Landé–Nordheim Spin-Projected Gallagher–Moszkowski `Q_{β⁻}` Algebra

Stage-`T2` pure ring and ordered-ring formalization for Wave-8 zero-fit nuclear decay
difference closure (`w8a1`), strictly respecting the three-calibration anti-fit discipline
(`0` fitted parameters, `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`,
`0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` `Float`, `0` decimal
literals, `0` division `/`, `0` `noncomputable`):

1. **Pre-Archimedean Shared-`(A - 4)` Discrete `(2, 2)` `α`-Peel & Virial Deformation Sign:**
   Along every `α`-decay step `(Z, N) → (Z - 2, N - 2)` (`2 ≤ Z, 2 ≤ N`), `(Z - 2) + (N - 2) + 4
   = Z + N`, canceling the shared `(A - 4) a_vol` linear core identically in `[CommRing R]`.
   Isospin excess `(N - 2) - (Z - 2) = N - Z` is strictly invariant while the discrete volume
   denominator step satisfies `A * (N - Z)^2 - (A - 4) * (N - Z)^2 = 4 * (N - Z)^2 > 0` for
   `N ≠ Z`, Coulomb proton-pair counts peel by `Z * (Z - 1) - (Z - 2) * (Z - 3) = 4 * Z - 6`,
   and variational equilibrium `α_L = C_L * β_eq` of linear Nilsson driving against Bohr–Wheeler
   restoring stiffness yields strictly positive binding gain `2 * α_L * β_eq - C_L * β_eq^2 =
   C_L * β_eq^2 > 0`.
2. **Smooth `2 × 2` Parity-Projected Octupole (`Δl = Δj = 3`, `Y_{30}`) Correlation:**
   On the lower branch `2 * E_gs ≤ ΔE_3` of the cleared `2 × 2` parity-doublet eigenvalue
   equation `E_gs * (E_gs - ΔE_3) = V_oct^2` (`0 < ΔE_3`), `E_gs ≤ 0` unconditionally,
   `E_gs = 0 ↔ V_oct = 0` (certifying exact spherical fixed points at doubly-magic `²⁰⁸Pb` and
   `N = 126` `²¹⁰Po`), `E_gs < 0` whenever `V_oct ≠ 0`, and rising octupole binding
   `B_oct_dau < B_oct_par` strictly lowers `Q_α` on transitional light actinides (`²²²Rn`, `²²⁶Ra`).
3. **Eight-Times-Cleared Axial Hexadecapole (`Y_{40}` / `P_4`) Polynomial Identities:**
   The homogeneous degree-4 cleared Legendre polynomial `P_{4,cl}(z, r^2) = 35 z^4 - 30 z^2 r^2 +
   3 (r^2)^2` satisfies polar normalization `P_{4,cl}(1, 1) = 8`, equatorial value
   `P_{4,cl}(0, 1) = 3`, reflection parity `P_{4,cl}(-z, r^2) = P_{4,cl}(z, r^2)`, closed-core
   subtraction vanishing, and zero-mean unit-interval antiderivative cancellation
   `(7 * 1^5 - 10 * 1^3 + 3 * 1) - (7 * 0^5 - 10 * 0^3 + 3 * 0) = 0`.
4. **Landé Clebsch–Gordan Spin-Projection, Nordheim Sign Dichotomy, & Gallagher–Moszkowski
   `ee → oo` vs. `oo → ee` Asymmetry Narrowing:**
   Clears the exact Landé `jj`-coupling spin expectation `(2l + 1) * (4 s·j) = ± 2 * (4 j(j+1))`
   across spin-orbit aligned (`2j = 2l + 1`) and anti-aligned (`2j = 2l - 1`) subshells, proves
   the Nordheim opposite-sign product law and doublet sum `(l + 1) + l = 2l + 1`, and certifies
   that `jj`-coupling attenuation of the odd-odd Gallagher–Moszkowski residual attraction
   symmetrically narrows the `ee → oo` versus `oo → ee` `Q_{β⁻}` spread while leaving odd-`A`
   isobaric pairing steps invariant.
5. **Explicit `[Conditional]` Hypothesis Class:**
   `SharedClusterOctupoleAlphaAndSpinProjectedBetaClass` (`0` global instances, paired with
   constructive `ℤ` consistency witness `trivialModelSharedClusterOctupoleAlphaAndSpinProjectedBeta`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta

/-! ## §1. Pre-Archimedean Shared-`(A - 4)` Discrete `(2, 2)` `α`-Peel & Virial Deformation Sign -/

/-- Along an `α`-decay step `(Z, N) → (Z - 2, N - 2)` with `2 ≤ Z` and `2 ≤ N`, the daughter
mass number plus `4` recovers the parent mass number `Z + N` identically. -/
theorem alpha_cluster_core_mass_split (Z N : ℕ) (hZ : 2 ≤ Z) (hN : 2 ≤ N) :
    (Z - 2) + (N - 2) + 4 = Z + N := by
  omega

/-- Pre-Archimedean shared-`(A - 4)` bulk linear core cancellation over arbitrary `[CommRing R]`:
for any binding decomposition `B(Z', N') = a_vol * (Z' + N') + B_res(Z' + N', Z', N')`,
evaluating the discrete `(2, 2)` difference `B(Z, N) - B(Z - 2, N - 2)` cancels the common
`(A - 4) * a_vol` volume core identically prior to Archimedean evaluation, leaving `4 * a_vol`
plus the residual difference. -/
theorem shared_a_minus_four_core_cancellation
    {R : Type*} [CommRing R]
    (a_vol : R)
    (B_res : ℕ → ℕ → ℕ → R)
    (Z N : ℕ) (hZ : 2 ≤ Z) (hN : 2 ≤ N) :
    let B := fun z n : ℕ => a_vol * ((z + n : ℕ) : R) + B_res (z + n) z n
    B Z N - B (Z - 2) (N - 2) =
      4 * a_vol + (B_res (Z + N) Z N - B_res ((Z - 2) + (N - 2)) (Z - 2) (N - 2)) := by
  intro B
  dsimp only [B]
  have h_mass : ((Z + N : ℕ) : R) = (((Z - 2) + (N - 2) : ℕ) : R) + 4 := by
    have h_nat : Z + N = ((Z - 2) + (N - 2)) + 4 := by omega
    rw [h_nat, Nat.cast_add]
    norm_num
  rw [h_mass]
  ring

/-- Exact discrete `(2, 2)` `α`-peel isospin excess invariance, cleared symmetry-denominator step
`A * (N - Z)^2 - (A - 4) * (N - Z)^2 = 4 * (N - Z)^2`, and discrete Coulomb proton-pair peel
`Z * (Z - 1) - (Z - 2) * (Z - 3) = 4 * Z - 6` (exhibiting the `-6` finite-step curvature missed
by naive `-4 * Z` first-order differentiation). -/
theorem alpha_peel_isospin_and_coulomb_identities
    {R : Type*} [CommRing R] (A Z N : R) :
    ((N - 2) - (Z - 2) = N - Z) ∧
    (A * ((N - Z) ^ 2) - (A - 4) * ((N - Z) ^ 2) = 4 * ((N - Z) ^ 2)) ∧
    (Z * (Z - 1) - (Z - 2) * (Z - 3) = 4 * Z - 6) ∧
    ((Z * (Z - 1) - (Z - 2) * (Z - 3)) - 4 * Z = -6) := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Strict positivity of the cleared symmetry-denominator step `4 * (N - Z)^2` whenever `N ≠ Z`
over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`. -/
theorem alpha_peel_symmetry_cleared_step_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A Z N : R) (hNZ : N ≠ Z) :
    0 < A * ((N - Z) ^ 2) - (A - 4) * ((N - Z) ^ 2) := by
  have h_eq : A * ((N - Z) ^ 2) - (A - 4) * ((N - Z) ^ 2) = 4 * ((N - Z) ^ 2) := by ring
  rw [h_eq]
  have h_sub : N - Z ≠ 0 := sub_ne_zero.mpr hNZ
  have h_sq : 0 < (N - Z) ^ 2 := by
    rcases lt_or_gt_of_ne h_sub with h_neg | h_pos
    · have h2 : (N - Z) ^ 2 = (-(N - Z)) * (-(N - Z)) := by ring
      rw [h2]
      exact mul_pos (neg_pos.mpr h_neg) (neg_pos.mpr h_neg)
    · have h2 : (N - Z) ^ 2 = (N - Z) * (N - Z) := by ring
      rw [h2]
      exact mul_pos h_pos h_pos
  linarith

/-- Twice-cleared multipole deformation binding gain `2 * α_L * β_L - C_L * β_L^2`: linear
Nilsson driving `2 * α_L * β_L` minus Bohr–Wheeler liquid-drop restoring stiffness `C_L * β_L^2`. -/
def deltaBDefCleared2 {R : Type*} [CommRing R] (α_L C_L β_L : R) : R :=
  2 * α_L * β_L - C_L * (β_L ^ 2)

/-- **Equilibrium Virial Deformation Sign Theorem:** At variational equilibrium `α_L = C_L * β_eq`,
the net twice-cleared binding shift equals `+C_L * β_eq^2` (strictly positive whenever `0 < C_L`
and `β_eq ≠ 0`), whereas omitting the `2 * α_L * β_eq` linear Nilsson gain inverts the sign to
`-C_L * β_eq^2`. -/
theorem virial_multipole_equilibrium_stabilization
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (C_L β_eq : R) (hC : 0 < C_L) (hβ : β_eq ≠ 0) :
    deltaBDefCleared2 (C_L * β_eq) C_L β_eq = C_L * (β_eq ^ 2) ∧
    0 < deltaBDefCleared2 (C_L * β_eq) C_L β_eq ∧
    deltaBDefCleared2 0 C_L β_eq = -(C_L * (β_eq ^ 2)) := by
  have h_eq : deltaBDefCleared2 (C_L * β_eq) C_L β_eq = C_L * (β_eq ^ 2) := by
    unfold deltaBDefCleared2
    ring
  have h_zero : deltaBDefCleared2 0 C_L β_eq = -(C_L * (β_eq ^ 2)) := by
    unfold deltaBDefCleared2
    ring
  have h_sq : 0 < β_eq ^ 2 := by
    rcases lt_or_gt_of_ne hβ with h_neg | h_pos
    · have h2 : β_eq ^ 2 = (-β_eq) * (-β_eq) := by ring
      rw [h2]
      exact mul_pos (neg_pos.mpr h_neg) (neg_pos.mpr h_neg)
    · have h2 : β_eq ^ 2 = β_eq * β_eq := by ring
      rw [h2]
      exact mul_pos h_pos h_pos
  refine ⟨h_eq, ?_, h_zero⟩
  rw [h_eq]
  exact mul_pos hC h_sq

/-! ## §2. Smooth `2 × 2` Parity-Projected Octupole (`Δl = Δj = 3`) Correlation & Magic Fixed Point -/

/-- Trace-and-determinant identity for the `2 × 2` parity-doublet octupole Hamiltonian
`[[0, V_oct], [V_oct, ΔE_3]]`: if `E_lo + E_hi = ΔE_3` and `E_lo * E_hi = -(V_oct^2)`, then
`E_lo` satisfies the cleared quadratic secular equation `E_lo * (E_lo - ΔE_3) = V_oct^2`. -/
theorem octupole_parity_doublet_secular_from_trace_det
    {R : Type*} [CommRing R] (E_lo E_hi ΔE_3 V_oct : R)
    (h_tr : E_lo + E_hi = ΔE_3) (h_det : E_lo * E_hi = -(V_oct ^ 2)) :
    E_lo * (E_lo - ΔE_3) = V_oct ^ 2 := by
  have h_hi : E_hi = ΔE_3 - E_lo := by
    calc
      E_hi = (E_lo + E_hi) - E_lo := by ring
      _ = ΔE_3 - E_lo := by rw [h_tr]
  rw [h_hi] at h_det
  calc
    E_lo * (E_lo - ΔE_3) = -(E_lo * (ΔE_3 - E_lo)) := by ring
    _ = -(-(V_oct ^ 2)) := by rw [h_det]
    _ = V_oct ^ 2 := by ring

/-- **Lower-Branch `2 × 2` Parity-Projected Octupole Stabilization & Closed-Shell Fixed Point:**
For any solution `E_gs` of `E_gs * (E_gs - ΔE_3) = V_oct^2` on the lower branch `2 * E_gs ≤ ΔE_3`
with `0 < ΔE_3`:
1. `E_gs ≤ 0` unconditionally (`B_oct = -E_gs ≥ 0`);
2. `E_gs = 0 ↔ V_oct = 0` (exact vanishing at closed-shell `²⁰⁸Pb` and `N = 126` `²¹⁰Po`);
3. `V_oct ≠ 0 → E_gs < 0` (strict ground-state lowering / extra octupole binding `0 < -E_gs`). -/
theorem octupole_lower_branch_stabilization
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_gs ΔE_3 V_oct : R)
    (h_eq : E_gs * (E_gs - ΔE_3) = V_oct ^ 2)
    (h_gap : 0 < ΔE_3)
    (h_branch : 2 * E_gs ≤ ΔE_3) :
    E_gs ≤ 0 ∧ (E_gs = 0 ↔ V_oct = 0) ∧ (V_oct ≠ 0 → E_gs < 0) := by
  have h_v2_nonneg : 0 ≤ V_oct ^ 2 := sq_nonneg V_oct
  have h_le_zero : E_gs ≤ 0 := by
    by_contra h_not
    push_neg at h_not
    have h_diff_neg : E_gs - ΔE_3 < 0 := by linarith
    have h_prod_neg : E_gs * (E_gs - ΔE_3) < 0 := mul_neg_of_pos_of_neg h_not h_diff_neg
    linarith
  have h_iff : E_gs = 0 ↔ V_oct = 0 := by
    constructor
    · intro h0
      rw [h0] at h_eq
      have hv2 : V_oct ^ 2 = 0 := by linarith
      exact sq_eq_zero_iff.mp hv2
    · intro hv0
      rw [hv0] at h_eq
      have h_prod0 : E_gs * (E_gs - ΔE_3) = 0 := by
        simpa using h_eq
      rcases mul_eq_zero.mp h_prod0 with h0 | h_hi
      · exact h0
      · exfalso
        linarith
  have h_strict : V_oct ≠ 0 → E_gs < 0 := by
    intro hv_ne
    have h_ne0 : E_gs ≠ 0 := fun h0 => hv_ne (h_iff.mp h0)
    exact lt_of_le_of_ne h_le_zero h_ne0
  exact ⟨h_le_zero, h_iff, h_strict⟩

/-- Whenever parent octupole correlation binding `B_oct_par` strictly exceeds daughter octupole
correlation binding `B_oct_dau` (as on the rising slope into the `Z ≈ 88, N ≈ 136` `²²²Rn / ²²⁶Ra`
octupole island), adding octupole binding strictly lowers derived `Q_α`. -/
theorem octupole_rising_slope_lowers_qalpha
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B_par B_dau B_alpha B_oct_par B_oct_dau : R)
    (h_rise : B_oct_dau < B_oct_par) :
    (B_dau + B_oct_dau) + B_alpha - (B_par + B_oct_par) < B_dau + B_alpha - B_par := by
  linarith

/-! ## §3. Eight-Times-Cleared Axial Hexadecapole (`Y_{40}` / `P_4`) Polynomial Identities -/

/-- Eight-times-cleared homogeneous degree-4 Legendre hexadecapole polynomial
`P_{4,cl}(z, r^2) = 35 * z^4 - 30 * z^2 * r^2 + 3 * r^2^2` (`= 8 r^4 P_4(z / r)`). -/
def legendreP4Cleared8 {R : Type*} [CommRing R] (z r2 : R) : R :=
  35 * (z ^ 4) - 30 * (z ^ 2) * r2 + 3 * (r2 ^ 2)

/-- Forty-times-cleared unit-sphere 1D antiderivative `7 * x^5 - 10 * x^3 + 3 * x` of
`5 * legendreP4Cleared8 x 1 = 175 * x^4 - 150 * x^2 + 15`. -/
def legendreP4AntiderivCleared40 {R : Type*} [CommRing R] (x : R) : R :=
  7 * (x ^ 5) - 10 * (x ^ 3) + 3 * x

/-- Algebraic properties of `legendreP4Cleared8`: polar value `8`, equatorial value `3`,
reflection parity `P_{4,cl}(-z, r^2) = P_{4,cl}(z, r^2)`, closed-core baseline cancellation,
and zero-mean unit-interval antiderivative vanishing `F(1) - F(0) = 0 = F(1) - F(-1)`. -/
theorem legendreP4Cleared8_identities
    {R : Type*} [CommRing R] (z r2 p_core : R) :
    legendreP4Cleared8 (1 : R) (1 : R) = 8 ∧
    legendreP4Cleared8 (0 : R) (1 : R) = 3 ∧
    legendreP4Cleared8 (-z) r2 = legendreP4Cleared8 z r2 ∧
    (p_core - p_core = 0) ∧
    (legendreP4AntiderivCleared40 (1 : R) - legendreP4AntiderivCleared40 (0 : R) = 0) ∧
    (legendreP4AntiderivCleared40 (1 : R) - legendreP4AntiderivCleared40 (-1 : R) = 0) := by
  unfold legendreP4Cleared8 legendreP4AntiderivCleared40
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-! ## §4. Landé Clebsch–Gordan Spin-Projection, Nordheim Sign Law, & GM `Q_{β⁻}` Narrowing -/

/-- Cleared `(2l + 1)`-multiplied Landé `jj`-coupling intrinsic spin projection
`(2l + 1) ⟨j = l ± 1/2, Ω | 2 s_z | j, Ω⟩ = ± 2Ω`. -/
def landeSpinProjCleared {R : Type*} [CommRing R] (twoOmega : R) (aligned : Bool) : R :=
  match aligned with
  | true => twoOmega
  | false => -twoOmega

/-- **Exact Cleared Landé Spin-Orbit Projection & Nordheim Sign Dichotomy over `[CommRing R]`:**
1. For spin-aligned `2j = 2l + 1`, `(2l + 1) * [4 j(j+1) + 3 - 4 l(l+1)] = +2 * [4 j(j+1)]`;
2. For spin-antialigned `2j = 2l - 1`, `(2l + 1) * [4 j(j+1) + 3 - 4 l(l+1)] = -2 * [4 j(j+1)]`;
3. Subshell-averaged numerator sum `(l + 1) + l = 2l + 1`;
4. Nordheim opposite-alignment proton–neutron product carries negative `jj` sign
   `-(twoOm_p * twoOm_n)`, while equal-alignment carries `+(twoOm_p * twoOm_n)`. -/
theorem lande_clebsch_gordan_and_nordheim_dichotomy
    {R : Type*} [CommRing R] (l twoOm_p twoOm_n : R) :
    ((2 * l + 1) * ((2 * l + 1) * (2 * l + 3) + 3 - 4 * l * (l + 1)) =
      2 * ((2 * l + 1) * (2 * l + 3))) ∧
    ((2 * l + 1) * ((2 * l - 1) * (2 * l + 1) + 3 - 4 * l * (l + 1)) =
      -(2 * ((2 * l - 1) * (2 * l + 1)))) ∧
    ((l + 1) + l = 2 * l + 1) ∧
    (landeSpinProjCleared twoOm_p true * landeSpinProjCleared twoOm_n false =
      -(twoOm_p * twoOm_n)) ∧
    (landeSpinProjCleared twoOm_p false * landeSpinProjCleared twoOm_n false =
      twoOm_p * twoOm_n) := by
  unfold landeSpinProjCleared
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Four-parity nuclear pairing energy cleared by spin denominator `den_σ`:
`+den_σ * Δ_LN` on `ee`, `0` on odd-`A` (`eo`, `oe`), and `-den_σ * Δ_LN + num_σ * V_GM` on `oo`. -/
def pairFourSpinProjected {R : Type*} [CommRing R]
    (den_σ num_σ Δ_LN V_GM : R) (zEven nEven : Bool) : R :=
  match zEven, nEven with
  | true, true => den_σ * Δ_LN
  | false, false => -(den_σ * Δ_LN) + num_σ * V_GM
  | _, _ => 0

/-- **Gallagher–Moszkowski `jj`-Attenuation Narrows `ee → oo` vs. `oo → ee` `Q_{β⁻}` Spread
While Preserving Odd-`A` Pairing Steps:**
Replacing unattenuated `num_σ = den_σ` (`|2⟨s_z⟩| = 1`) by spherical-to-Nilsson spin projection
`0 < num_σ < den_σ` (`0 < V_GM`) leaves odd-`A` (`eo → oe` and `oe → eo`) pairing steps
identically `0`, lowers `ee → oo` by `(den_σ - num_σ) * V_GM`, raises `oo → ee` by
`(den_σ - num_σ) * V_GM`, and strictly narrows their difference by `2 * (den_σ - num_σ) * V_GM > 0`. -/
theorem gm_spin_attenuation_narrows_ee_oo_asymmetry
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (den_σ num_σ Δ_LN V_GM : R)
    (h_num_pos : 0 < num_σ)
    (h_att : num_σ < den_σ)
    (h_vgm : 0 < V_GM) :
    let step_ee_oo := fun n_s : R =>
      pairFourSpinProjected den_σ n_s Δ_LN V_GM false false -
        pairFourSpinProjected den_σ n_s Δ_LN V_GM true true
    let step_oo_ee := fun n_s : R =>
      pairFourSpinProjected den_σ n_s Δ_LN V_GM true true -
        pairFourSpinProjected den_σ n_s Δ_LN V_GM false false
    let step_eo_oe :=
      pairFourSpinProjected den_σ num_σ Δ_LN V_GM false true -
        pairFourSpinProjected den_σ num_σ Δ_LN V_GM true false
    let step_oe_eo :=
      pairFourSpinProjected den_σ num_σ Δ_LN V_GM true false -
        pairFourSpinProjected den_σ num_σ Δ_LN V_GM false true
    step_eo_oe = 0 ∧
    step_oe_eo = 0 ∧
    (step_ee_oo den_σ - step_ee_oo num_σ = (den_σ - num_σ) * V_GM) ∧
    (step_oo_ee num_σ - step_oo_ee den_σ = (den_σ - num_σ) * V_GM) ∧
    ((step_oo_ee den_σ - step_ee_oo den_σ) - (step_oo_ee num_σ - step_ee_oo num_σ) =
      -(2 * (den_σ - num_σ) * V_GM)) ∧
    0 < 2 * (den_σ - num_σ) * V_GM := by
  intro step_ee_oo step_oo_ee step_eo_oe step_oe_eo
  dsimp only [step_ee_oo, step_oo_ee, step_eo_oe, step_oe_eo, pairFourSpinProjected]
  have h_pos : 0 < 2 * (den_σ - num_σ) * V_GM := by
    have hd : 0 < den_σ - num_σ := sub_pos.mpr h_att
    have h2d : 0 < 2 * (den_σ - num_σ) := by linarith
    exact mul_pos h2d h_vgm
  have _ := h_num_pos
  refine ⟨by ring, by ring, by ring, by ring, by ring, h_pos⟩

/-! ## §5. Explicit `[Conditional]` Hypothesis Class & Master Stage-`T2` Package Theorem -/

/-- Explicit `[Conditional]` hypothesis carrier (`0` global instances) packaging the physical
identifications evaluated in `computations/nuclear/shared_alpha_octupole_and_gm_spin_qbeta_probe.py`
(`conj:shared-cluster-octupole-alpha-and-gm-qbeta`): the parity-doublet splitting scale
`ΔE_3 = 3 E_TD(q_0)`, the cooperative `Y_{30}` octupole coupling `V_3^{(0)} = (21 / 4π) w_tet(q_0)`,
the polar-FCC `Y_{40}` hexadecapole `L = 4` Bohr–Wheeler stiffness, and the Clebsch–Gordan-to-Nilsson
Gallagher–Moszkowski spin-projection scale. -/
class SharedClusterOctupoleAlphaAndSpinProjectedBetaClass
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Unperturbed `ΔN_osc = 1, Δl = Δj = 3` parity-doublet splitting `ΔE_3`. -/
  deltaE3 : R
  /-- Lower-branch `2 × 2` octupole ground-state eigenvalue `E_gs ≤ 0` at a reference active pair. -/
  eGsSample : R
  /-- Reference octupole coupling `V_oct` satisfying `E_gs * (E_gs - ΔE_3) = V_oct^2`. -/
  vOctSample : R
  /-- Equilibrium multipole stiffness `C_L > 0`. -/
  cStiffSample : R
  /-- Cleared spin-projection denominator `den_σ` and attenuated numerator `num_σ`. -/
  denSigma : R
  numSigma : R
  /-- Odd-odd Gallagher–Moszkowski coupling `V_GM > 0`. -/
  vGmSample : R
  h_gap_pos : 0 < deltaE3
  h_branch : 2 * eGsSample ≤ deltaE3
  h_secular : eGsSample * (eGsSample - deltaE3) = vOctSample ^ 2
  h_v_oct_ne : vOctSample ≠ 0
  h_stiff_pos : 0 < cStiffSample
  h_num_pos : 0 < numSigma
  h_num_lt_den : numSigma < denSigma
  h_vgm_pos : 0 < vGmSample

/-- Constructive `ℤ` consistency witness (`def`, NOT a global `instance`) certifying non-vacuity of
`SharedClusterOctupoleAlphaAndSpinProjectedBetaClass` (taking `ΔE_3 = 3`, `V_oct = 2`,
`E_gs = -1` so `(-1) * (-4) = 4 = 2^2` and `2 * (-1) ≤ 3`). -/
def trivialModelSharedClusterOctupoleAlphaAndSpinProjectedBeta :
    SharedClusterOctupoleAlphaAndSpinProjectedBetaClass ℤ where
  deltaE3 := 3
  eGsSample := -1
  vOctSample := 2
  cStiffSample := 5
  denSigma := 5
  numSigma := 3
  vGmSample := 2
  h_gap_pos := by decide
  h_branch := by decide
  h_secular := by decide
  h_v_oct_ne := by decide
  h_stiff_pos := by decide
  h_num_pos := by decide
  h_num_lt_den := by decide
  h_vgm_pos := by decide

/-- **Master Stage-`T2` Package Theorem (`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`):**
Bundles shared-`(A - 4)` bulk linear core cancellation, discrete `(2, 2)` isospin invariance and
symmetry-denominator positivity, discrete `4 Z - 6` Coulomb pair peeling, equilibrium virial
multipole stabilization, lower-branch `2 × 2` parity-projected octupole stabilization and magic
fixed-point vanishing, `P_4` hexadecapole polynomial identities, and Landé–Nordheim
spin-projected Gallagher–Moszkowski `ee → oo` vs. `oo → ee` asymmetry narrowing. -/
theorem shared_cluster_octupole_alpha_and_spin_projected_beta_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a_vol : R) (B_res : ℕ → ℕ → ℕ → R)
    (Z N : ℕ) (hZ : 2 ≤ Z) (hN : 2 ≤ N)
    (A_r Z_r N_r : R) (hNZ : N_r ≠ Z_r)
    (C_L β_eq : R) (hC : 0 < C_L) (hβ : β_eq ≠ 0)
    (E_gs ΔE_3 V_oct : R)
    (h_eq : E_gs * (E_gs - ΔE_3) = V_oct ^ 2) (h_gap : 0 < ΔE_3) (h_branch : 2 * E_gs ≤ ΔE_3)
    (l_orb twoOm_p twoOm_n : R)
    (den_σ num_σ Δ_LN V_GM : R)
    (h_num_pos : 0 < num_σ) (h_att : num_σ < den_σ) (h_vgm : 0 < V_GM) :
    ((a_vol * ((Z + N : ℕ) : R) + B_res (Z + N) Z N) -
        (a_vol * (((Z - 2) + (N - 2) : ℕ) : R) + B_res ((Z - 2) + (N - 2)) (Z - 2) (N - 2)) =
      4 * a_vol + (B_res (Z + N) Z N - B_res ((Z - 2) + (N - 2)) (Z - 2) (N - 2))) ∧
    (((N_r - 2) - (Z_r - 2) = N_r - Z_r) ∧
      (Z_r * (Z_r - 1) - (Z_r - 2) * (Z_r - 3) = 4 * Z_r - 6) ∧
      (0 < A_r * ((N_r - Z_r) ^ 2) - (A_r - 4) * ((N_r - Z_r) ^ 2))) ∧
    (deltaBDefCleared2 (C_L * β_eq) C_L β_eq = C_L * (β_eq ^ 2) ∧
      0 < deltaBDefCleared2 (C_L * β_eq) C_L β_eq) ∧
    (E_gs ≤ 0 ∧ (E_gs = 0 ↔ V_oct = 0) ∧ (V_oct ≠ 0 → E_gs < 0)) ∧
    (legendreP4Cleared8 (1 : R) (1 : R) = 8 ∧
      legendreP4AntiderivCleared40 (1 : R) - legendreP4AntiderivCleared40 (-1 : R) = 0) ∧
    (((2 * l_orb + 1) * ((2 * l_orb + 1) * (2 * l_orb + 3) + 3 - 4 * l_orb * (l_orb + 1)) =
        2 * ((2 * l_orb + 1) * (2 * l_orb + 3))) ∧
      ((2 * l_orb + 1) * ((2 * l_orb - 1) * (2 * l_orb + 1) + 3 - 4 * l_orb * (l_orb + 1)) =
        -(2 * ((2 * l_orb - 1) * (2 * l_orb + 1)))) ∧
      ((pairFourSpinProjected den_σ den_σ Δ_LN V_GM false false -
          pairFourSpinProjected den_σ den_σ Δ_LN V_GM true true) -
        (pairFourSpinProjected den_σ num_σ Δ_LN V_GM false false -
          pairFourSpinProjected den_σ num_σ Δ_LN V_GM true true) =
        (den_σ - num_σ) * V_GM) ∧
      0 < 2 * (den_σ - num_σ) * V_GM) := by
  have h_core := shared_a_minus_four_core_cancellation a_vol B_res Z N hZ hN
  have h_peel := alpha_peel_isospin_and_coulomb_identities A_r Z_r N_r
  have h_sym_pos := alpha_peel_symmetry_cleared_step_pos A_r Z_r N_r hNZ
  have h_vir := virial_multipole_equilibrium_stabilization C_L β_eq hC hβ
  have h_oct := octupole_lower_branch_stabilization E_gs ΔE_3 V_oct h_eq h_gap h_branch
  have h_p4 := legendreP4Cleared8_identities (1 : R) (1 : R) (0 : R)
  have h_lande := lande_clebsch_gordan_and_nordheim_dichotomy l_orb twoOm_p twoOm_n
  have h_gm := gm_spin_attenuation_narrows_ee_oo_asymmetry den_σ num_σ Δ_LN V_GM h_num_pos h_att h_vgm
  refine ⟨h_core, ⟨h_peel.1, h_peel.2.2.1, h_sym_pos⟩, ⟨h_vir.1, h_vir.2.1⟩, h_oct, ⟨h_p4.1, h_p4.2.2.2.2.2⟩, ?_⟩
  exact ⟨h_lande.1, h_lande.2.1, h_gm.2.2.1, h_gm.2.2.2.2.2⟩

end QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta
