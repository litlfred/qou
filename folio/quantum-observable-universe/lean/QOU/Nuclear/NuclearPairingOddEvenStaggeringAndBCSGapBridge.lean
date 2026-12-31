import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Nuclear Wave-19: Nuclear BCS Pairing Gap, 3-Point & 4-Point Odd–Even Mass Staggering,
# QOU Kramers `A^{-1/2}` Pairing Law, Magic-Shell Collapse & Even–Even `0⁺` Ground-State Bridge

Pure Stage-T2 (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
division-free, constructive ordered-ring) algebraic formalization of:

1. **Exact 3-Point & 4-Point Odd–Even Mass-Staggering Identities (`Δ^(3)`, `Δ^(4)`):**
   Proves exact annihilation of constant and linear binding terms in `Δ^(3)`, exact
   extraction of alternating pairing `Δ` for both even and odd nucleon numbers, exact
   isolation of the `-2 c₂` quadratic symmetry-curvature bias in `Δ^(3)`, and exact
   cancellation of quadratic curvature `c₂ N²` in the 4-point average `Δ^(4)`.
2. **BCS Quasiparticle Energy, Pair-Amplitude Ceiling & Even–Even `0⁺` Gap Theorem:**
   From `E_k² = (ε_k - λ)² + Δ²`, proves `Δ ≤ E_k` (strictly `Δ < E_k` off the Fermi
   level), the universal `2 Δ` two-quasiparticle excitation floor above every even–even
   `0⁺` ground state, the BCS occupation ceiling `4 u_k² v_k² ≤ 1`, and the magic-shell
   single-particle gap floor `4 E_k² ≥ δ_gap²`.
3. **QOU Kramers `A^{-1/2}` Pairing Law (`4 A Δ_Kram² = 9 w_tet²`):**
   Proves strict mass antitonicity (`A₁ < A₂ → Δ₂ < Δ₁`, ordering `⁴⁰Ca > ¹²⁰Sn > ²⁰⁸Pb`),
   strict tetrahedral-weight monotonicity, and mass-independent proportionality against
   the empirical Bohr–Mottelson `12 / √A` law (`64 Δ_Kram² = w_tet² Δ_BM²`).
4. **Even–Even / Odd-`A` / Odd–Odd Binding Hierarchy & Odd-Even `S_n` Staggering:**
   Proves `B_oo < B_eo < B_ee` with exact `2 Δ` isobaric-parabola separation and exact
   `S_n(even) - S_n(odd) = 2 Δ` neutron-separation staggering.
-/

namespace QOU.Nuclear.NuclearPairingOddEvenStaggeringAndBCSGapBridge

/-! ## §1. Exact 3-Point & 4-Point Odd–Even Mass-Staggering Identities -/

section StaggeringAlgebra

variable {R : Type*} [CommRing R]

/-- **3-Point Staggering Annihilates Any Linear Binding Trend:**
For `B(n) = c₀ + c₁ n`, the centered second difference `2 B(n) - B(n - 1) - B(n + 1)`
vanishes identically. -/
theorem delta3_annihilates_linear_binding (c0 c1 n : R) :
    2 * (c0 + c1 * n) - (c0 + c1 * (n - 1)) - (c0 + c1 * (n + 1)) = 0 := by
  ring

/-- **3-Point Staggering Extracts Pure Pairing for Even Nucleon Number:**
With `B(n) = c₀ + c₁ n + Δ` (even `n`) and `B(n ± 1) = c₀ + c₁ (n ± 1)` (odd neighbors),
the cleared 3-point estimator `2 Δ^(3) = 2 B(n) - B(n - 1) - B(n + 1)` equals `2 Δ`. -/
theorem delta3_extracts_even_pairing (c0 c1 n delta : R) :
    2 * (c0 + c1 * n + delta) - (c0 + c1 * (n - 1)) - (c0 + c1 * (n + 1)) = 2 * delta := by
  ring

/-- **3-Point Staggering Extracts Pure Pairing for Odd Nucleon Number:**
With `B(n) = c₀ + c₁ n` (odd `n`) and `B(n ± 1) = c₀ + c₁ (n ± 1) + Δ` (even neighbors),
the sign-flipped 3-point estimator `-(2 B(n) - B(n - 1) - B(n + 1))` also equals `2 Δ`. -/
theorem delta3_extracts_odd_pairing (c0 c1 n delta : R) :
    -(2 * (c0 + c1 * n) - (c0 + c1 * (n - 1) + delta) - (c0 + c1 * (n + 1) + delta)) =
    2 * delta := by
  ring

/-- **Exact Quadratic-Curvature Bias in `Δ^(3)`:**
On a quadratic smooth background `B_sm(n) = c₀ + c₁ n + c₂ n²` plus pairing offsets
`p_m, p_0, p_p`, the centered second difference picks up an exact curvature bias `-2 c₂`. -/
theorem delta3_quadratic_curvature_bias (c0 c1 c2 n pm p0 pp : R) :
    2 * (c0 + c1 * n + c2 * n ^ 2 + p0)
    - (c0 + c1 * (n - 1) + c2 * (n - 1) ^ 2 + pm)
    - (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2 + pp) =
    -2 * c2 + (2 * p0 - pm - pp) := by
  ring

/-- **4-Point Staggering Annihilates Quadratic Symmetry-Energy Curvature:**
Averaging consecutive sign-alternated 3-point estimators (`4 Δ^(4) = 2 Δ^(3)(n) + 2 Δ^(3)(n+1)`)
cancels `-2 c₂` against `+2 c₂`, vanishing identically on any quadratic binding curve
`c₀ + c₁ n + c₂ n²`. -/
theorem delta4_annihilates_quadratic_binding (c0 c1 c2 n : R) :
    (2 * (c0 + c1 * n + c2 * n ^ 2)
      - (c0 + c1 * (n - 1) + c2 * (n - 1) ^ 2)
      - (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2))
    - (2 * (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2)
      - (c0 + c1 * n + c2 * n ^ 2)
      - (c0 + c1 * (n + 2) + c2 * (n + 2) ^ 2)) = 0 := by
  ring

/-- **4-Point Staggering Isolates Pure Pairing `4 Δ^(4) = 4 Δ` on Quadratic Background:**
With even sites shifted by `+Δ` and odd sites by `0` atop an arbitrary quadratic smooth
binding energy `c₀ + c₁ k + c₂ k²`, the cleared 4-point sum equals `4 Δ` identically
(zero curvature contamination). -/
theorem delta4_extracts_pure_pairing_with_quadratic_background (c0 c1 c2 n delta : R) :
    (2 * (c0 + c1 * n + c2 * n ^ 2 + delta)
      - (c0 + c1 * (n - 1) + c2 * (n - 1) ^ 2)
      - (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2))
    - (2 * (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2)
      - (c0 + c1 * n + c2 * n ^ 2 + delta)
      - (c0 + c1 * (n + 2) + c2 * (n + 2) ^ 2 + delta)) = 4 * delta := by
  ring

/-- **Magic-Shell Pairing Collapse (`Δ = 0 → Δ^(3) = 0`):**
When the pairing gap collapses (`Δ = 0`) on a linear binding trend, the 3-point estimator
vanishes identically. -/
theorem delta3_vanishes_at_magic_pairing_collapse (c0 c1 n : R) :
    2 * (c0 + c1 * n + 0) - (c0 + c1 * (n - 1)) - (c0 + c1 * (n + 1)) = 0 := by
  ring

end StaggeringAlgebra

/-! ## §2. BCS Quasiparticle Energy, Pair-Amplitude Ceiling & Even–Even `0⁺` Gap -/

section BCSOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **BCS Quasiparticle Squared-Energy Floor (`Δ² ≤ E_k²`):** -/
theorem bcs_quasiparticle_sq_ge_gap_sq (ek eps lam delta : R)
    (hBCS : ek ^ 2 = (eps - lam) ^ 2 + delta ^ 2) :
    delta ^ 2 ≤ ek ^ 2 := by
  have hsq : 0 ≤ (eps - lam) ^ 2 := sq_nonneg (eps - lam)
  linarith

/-- **BCS Quasiparticle Energy Lower Bound (`Δ ≤ E_k`):**
Every positive-energy BCS quasiparticle satisfies `E_k ≥ Δ`. -/
theorem bcs_quasiparticle_ge_gap (ek eps lam delta : R)
    (hek : 0 < ek) (hdel : 0 ≤ delta)
    (hBCS : ek ^ 2 = (eps - lam) ^ 2 + delta ^ 2) :
    delta ≤ ek := by
  have hsq := bcs_quasiparticle_sq_ge_gap_sq ek eps lam delta hBCS
  by_contra hLt
  push_neg at hLt
  have hmul : ek ^ 2 < delta ^ 2 := by
    rw [sq, sq]; exact mul_lt_mul hLt (le_of_lt hLt) hek (le_trans hdel (le_refl delta))
  exact not_lt_of_ge hsq hmul

/-- **Strict Quasiparticle Energy Separation Off the Fermi Surface (`ε_k ≠ λ → Δ < E_k`):** -/
theorem bcs_quasiparticle_strict_gt_gap_off_fermi (ek eps lam delta : R)
    (hek : 0 < ek) (hdel : 0 ≤ delta) (hne : eps ≠ lam)
    (hBCS : ek ^ 2 = (eps - lam) ^ 2 + delta ^ 2) :
    delta < ek := by
  have hdiff_ne : eps - lam ≠ 0 := sub_ne_zero.mpr hne
  have hpos : 0 < (eps - lam) ^ 2 := sq_pos_of_ne_zero hdiff_ne
  have hsq_lt : delta ^ 2 < ek ^ 2 := by linarith
  by_contra hGe
  push_neg at hGe
  have hle : ek ^ 2 ≤ delta ^ 2 := by
    rw [sq, sq]; exact mul_le_mul hGe hGe (le_of_lt hek) hdel
  exact not_lt_of_ge hle hsq_lt

/-- **Even–Even `0⁺` Two-Quasiparticle Excitation Gap (`2 Δ ≤ E₁ + E₂`):**
Breaking a time-reversed Kramers pair in an even–even nucleus creates two quasiparticles,
enforcing a strict minimum intrinsic excitation energy of `2 Δ` above the `0⁺` ground state. -/
theorem bcs_two_quasiparticle_even_even_gap (e1 e2 eps1 eps2 lam delta : R)
    (he1 : 0 < e1) (he2 : 0 < e2) (hdel : 0 ≤ delta)
    (h1 : e1 ^ 2 = (eps1 - lam) ^ 2 + delta ^ 2)
    (h2 : e2 ^ 2 = (eps2 - lam) ^ 2 + delta ^ 2) :
    2 * delta ≤ e1 + e2 := by
  have hg1 := bcs_quasiparticle_ge_gap e1 eps1 lam delta he1 hdel h1
  have hg2 := bcs_quasiparticle_ge_gap e2 eps2 lam delta he2 hdel h2
  linarith

/-- **BCS Pair-Amplitude Occupation Ceiling (`4 u_k² v_k² ≤ 1`):**
From normalization `u_k² + v_k² = 1`, `1 - 4 u_k² v_k² = (u_k² - v_k²)² ≥ 0`, with equality
iff `u_k² = v_k²` (maximum pairing correlation right at the Fermi surface `ε_k = λ`). -/
theorem bcs_uv_pair_amplitude_ceiling (u2 v2 : R) (hNorm : u2 + v2 = 1) :
    4 * u2 * v2 ≤ 1 := by
  have hdiff : 1 - 4 * u2 * v2 = (u2 - v2) ^ 2 := by
    linear_combination (u2 + v2 + 1) * hNorm.symm
  have hsq : 0 ≤ (u2 - v2) ^ 2 := sq_nonneg (u2 - v2)
  linarith

/-- **Magic-Shell Single-Particle Gap Floor (`δ_gap² ≤ 4 E_k²`):**
At a closed magic shell where every orbital lies at least `δ_gap / 2` from the Fermi level
(`δ_gap² ≤ 4 (ε_k - λ)²`), even in the normal limit `Δ = 0` every quasiparticle satisfies
`δ_gap² ≤ 4 E_k²`, bounding the BCS kernel below `G_crit` and enforcing pairing collapse. -/
theorem bcs_magic_shell_gap_floor (ek eps lam delta dGap : R)
    (hShell : dGap ^ 2 ≤ 4 * (eps - lam) ^ 2)
    (hBCS : ek ^ 2 = (eps - lam) ^ 2 + delta ^ 2) :
    dGap ^ 2 ≤ 4 * ek ^ 2 := by
  have hd2 : 0 ≤ delta ^ 2 := sq_nonneg delta
  linarith

end BCSOrder

/-! ## §3. Exact QOU Kramers `A^{-1/2}` Pairing Law (`4 A Δ_Kram² = 9 w_tet²`) -/

section KramersAlgebra

variable {R : Type*} [CommRing R]

/-- **Cleared Kramers Mass-Scaling Identity (`4 A₁ Δ₁² = 4 A₂ Δ₂²`):** -/
theorem kramers_gap_ratio_cleared (a1 a2 d1 d2 wTet : R)
    (h1 : 4 * a1 * d1 ^ 2 = 9 * wTet ^ 2)
    (h2 : 4 * a2 * d2 ^ 2 = 9 * wTet ^ 2) :
    4 * a1 * d1 ^ 2 = 4 * a2 * d2 ^ 2 := by
  rw [h1, h2]

/-- **Cleared Proportionality Between QOU Kramers & Bohr–Mottelson `12 / √A` Law:**
From `4 A Δ_Kram² = 9 w_tet²` and `A Δ_BM² = 144` (`12²`), eliminating `A` yields
`A * (64 Δ_Kram²) = A * (w_tet² Δ_BM²)`. -/
theorem kramers_vs_bohr_mottelson_cleared (a dKram dBM wTet : R)
    (hK : 4 * a * dKram ^ 2 = 9 * wTet ^ 2)
    (hBM : a * dBM ^ 2 = 144) :
    a * (64 * dKram ^ 2) = a * (wTet ^ 2 * dBM ^ 2) := by
  linear_combination 16 * hK - wTet ^ 2 * hBM

end KramersAlgebra

section KramersOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Mass Antitonicity of QOU Kramers Pairing (`A₁ < A₂ → Δ₂ < Δ₁`):**
Proves `Δ_Kram(⁴⁰Ca) > Δ_Kram(¹²⁰Sn) > Δ_Kram(²⁰⁸Pb)` directly from `4 A Δ² = 9 w_tet²`. -/
theorem kramers_gap_strict_antitone_in_mass (a1 a2 d1 d2 wTet : R)
    (ha1 : 0 < a1) (hLt : a1 < a2) (hd1 : 0 < d1) (hd2 : 0 < d2)
    (h1 : 4 * a1 * d1 ^ 2 = 9 * wTet ^ 2)
    (h2 : 4 * a2 * d2 ^ 2 = 9 * wTet ^ 2) :
    d2 < d1 := by
  have heq : 4 * a1 * d1 ^ 2 = 4 * a2 * d2 ^ 2 := kramers_gap_ratio_cleared a1 a2 d1 d2 wTet h1 h2
  have h4pos : (0 : R) < 4 := by linarith
  have h4a1 : (0 : R) < 4 * a1 := mul_pos h4pos ha1
  have hd2_sq : (0 : R) < d2 ^ 2 := pow_pos hd2 2
  have h4lt : 4 * a1 < 4 * a2 := mul_lt_mul_of_pos_left hLt h4pos
  have hmul : 4 * a1 * d2 ^ 2 < 4 * a2 * d2 ^ 2 := mul_lt_mul_of_pos_right h4lt hd2_sq
  have hmul2 : 4 * a1 * d2 ^ 2 < 4 * a1 * d1 ^ 2 := by rw [heq]; exact hmul
  have hsq_lt : d2 ^ 2 < d1 ^ 2 := lt_of_mul_lt_mul_left hmul2 (le_of_lt h4a1)
  by_contra hGe
  push_neg at hGe
  have hle : d1 ^ 2 ≤ d2 ^ 2 := by
    rw [sq, sq]; exact mul_le_mul hGe hGe (le_of_lt hd1) (le_of_lt hd2)
  exact not_lt_of_ge hle hsq_lt

/-- **Strict Monotonicity of Kramers Gap in Tetrahedral Overlap `w_tet`:** -/
theorem kramers_gap_strict_mono_in_wtet (a d1 d2 w1 w2 : R)
    (ha : 0 < a) (hd1 : 0 < d1) (hd2 : 0 < d2) (hw1 : 0 < w1) (hLt : w1 < w2)
    (h1 : 4 * a * d1 ^ 2 = 9 * w1 ^ 2)
    (h2 : 4 * a * d2 ^ 2 = 9 * w2 ^ 2) :
    d1 < d2 := by
  have hw2 : 0 < w2 := lt_trans hw1 hLt
  have hwsq : w1 ^ 2 < w2 ^ 2 := by
    rw [sq, sq]; exact mul_lt_mul hLt (le_of_lt hLt) hw1 (le_of_lt hw2)
  have h9pos : (0 : R) < 9 := by linarith
  have h4a : (0 : R) < 4 * a := by linarith
  have hmul : 4 * a * d1 ^ 2 < 4 * a * d2 ^ 2 := by
    rw [h1, h2]; exact mul_lt_mul_of_pos_left hwsq h9pos
  have hsq_lt : d1 ^ 2 < d2 ^ 2 := lt_of_mul_lt_mul_left hmul (le_of_lt h4a)
  by_contra hGe
  push_neg at hGe
  have hle : d2 ^ 2 ≤ d1 ^ 2 := by
    rw [sq, sq]; exact mul_le_mul hGe hGe (le_of_lt hd2) (le_of_lt hd1)
  exact not_lt_of_ge hle hsq_lt

/-- **Exact Mass-Independent Kramers-to-Bohr–Mottelson Ratio (`64 Δ_Kram² = w_tet² Δ_BM²`):** -/
theorem kramers_vs_bohr_mottelson_law (a dKram dBM wTet : R)
    (ha : 0 < a)
    (hK : 4 * a * dKram ^ 2 = 9 * wTet ^ 2)
    (hBM : a * dBM ^ 2 = 144) :
    64 * dKram ^ 2 = wTet ^ 2 * dBM ^ 2 := by
  have hcl := kramers_vs_bohr_mottelson_cleared a dKram dBM wTet hK hBM
  exact mul_left_cancel₀ (ne_of_gt ha) hcl

end KramersOrder

/-! ## §4. Even–Even / Odd-`A` / Odd–Odd Binding Hierarchy & `S_n` Staggering -/

section ParityHierarchyOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Binding Hierarchy `B_oo < B_eo < B_ee`:**
For positive pairing gap `Δ > 0`, even–even nuclei sit strictly `+Δ` above odd-`A` and
`+2 Δ` above odd–odd nuclei on the same smooth binding surface. -/
theorem binding_hierarchy_ee_gt_eo_gt_oo (b0 delta : R) (hdel : 0 < delta) :
    (b0 - delta < b0) ∧ (b0 < b0 + delta) ∧ ((b0 + delta) - (b0 - delta) = 2 * delta) := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- **Isobaric Mass-Parabola Splitting (`M_oo - M_ee = 2 Δ`):**
For an even-`A` isobaric chain, the even–even mass parabola `M_ee = M_sm - Δ` lies strictly
`2 Δ` below the odd–odd parabola `M_oo = M_sm + Δ`, driving β-instability of odd–odd nuclei. -/
theorem isobaric_parabola_splitting (mSmooth delta : R) (hdel : 0 < delta) :
    mSmooth - delta < mSmooth + delta ∧ (mSmooth + delta) - (mSmooth - delta) = 2 * delta := by
  constructor <;> linarith

/-- **Exact Odd–Even Neutron-Separation Energy Staggering (`S_n(even) - S_n(odd) = 2 Δ`):**
On a linear background `c₀ + c₁ k` with pairing `+Δ` on even `N`, the 1-neutron separation
energy of an even-`N` nucleus (`B(N) - B(N - 1) = c₁ + Δ`) strictly exceeds that of its
odd-`(N + 1)` neighbor (`B(N + 1) - B(N) = c₁ - Δ`) by exactly `2 Δ`. -/
theorem neutron_separation_odd_even_staggering (c0 c1 n delta : R) (hdel : 0 < delta) :
    let snEven := (c0 + c1 * n + delta) - (c0 + c1 * (n - 1))
    let snOdd := (c0 + c1 * (n + 1)) - (c0 + c1 * n + delta)
    snOdd < snEven ∧ snEven - snOdd = 2 * delta := by
  dsimp only
  constructor <;> linarith

/-- **Bundled Monograph Package (Nuclear BCS Pairing Gap, Odd–Even Mass Staggering, & Kramers Law):**
Single Stage-`T2` (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`) theorem packaging all
four sections of this module with zero `[Field]` or `Matrix` binders:
1. Exact 3-point & 4-point odd–even mass-staggering identities (`Δ^(3)` linear annihilation,
   even/odd pairing extraction, `-2 c₂` quadratic curvature bias, magic-shell collapse, and
   `Δ^(4)` quadratic-curvature annihilation & pure `4 Δ` extraction);
2. BCS quasiparticle energy bounds (`Δ² ≤ E_k²`, `Δ ≤ E_k`, strict `Δ < E_k` off Fermi level),
   even–even `0⁺` two-quasiparticle `2 Δ` excitation floor, pair-amplitude ceiling
   `4 u² v² ≤ 1`, and magic-shell gap floor `δ_gap² ≤ 4 E_k²`;
3. QOU Kramers `A^{-1/2}` pairing law (`4 A Δ_Kram² = 9 w_tet²`): strict mass antitonicity,
   strict tetrahedral-weight monotonicity, and exact mass-independent Bohr–Mottelson relation
   `64 Δ_Kram² = w_tet² Δ_BM²`;
4. Even–even / odd-`A` / odd–odd binding hierarchy (`B_oo < B_eo < B_ee`), `2 Δ` isobaric
   mass-parabola splitting, and `2 Δ` odd–even neutron-separation staggering. -/
theorem nuclear_pairing_odd_even_staggering_and_bcs_gap_package :
    ((∀ c0 c1 n delta : R,
        2 * (c0 + c1 * n) - (c0 + c1 * (n - 1)) - (c0 + c1 * (n + 1)) = 0 ∧
        2 * (c0 + c1 * n + delta) - (c0 + c1 * (n - 1)) - (c0 + c1 * (n + 1)) = 2 * delta ∧
        -(2 * (c0 + c1 * n) - (c0 + c1 * (n - 1) + delta) - (c0 + c1 * (n + 1) + delta)) = 2 * delta ∧
        2 * (c0 + c1 * n + 0) - (c0 + c1 * (n - 1)) - (c0 + c1 * (n + 1)) = 0)
      ∧ (∀ c0 c1 c2 n pm p0 pp : R,
        2 * (c0 + c1 * n + c2 * n ^ 2 + p0)
          - (c0 + c1 * (n - 1) + c2 * (n - 1) ^ 2 + pm)
          - (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2 + pp) =
          -2 * c2 + (2 * p0 - pm - pp))
      ∧ (∀ c0 c1 c2 n delta : R,
        ((2 * (c0 + c1 * n + c2 * n ^ 2)
            - (c0 + c1 * (n - 1) + c2 * (n - 1) ^ 2)
            - (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2))
          - (2 * (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2)
            - (c0 + c1 * n + c2 * n ^ 2)
            - (c0 + c1 * (n + 2) + c2 * (n + 2) ^ 2)) = 0) ∧
        ((2 * (c0 + c1 * n + c2 * n ^ 2 + delta)
            - (c0 + c1 * (n - 1) + c2 * (n - 1) ^ 2)
            - (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2))
          - (2 * (c0 + c1 * (n + 1) + c2 * (n + 1) ^ 2)
            - (c0 + c1 * n + c2 * n ^ 2 + delta)
            - (c0 + c1 * (n + 2) + c2 * (n + 2) ^ 2 + delta)) = 4 * delta)))
    ∧ ((∀ ek eps lam delta : R, ek ^ 2 = (eps - lam) ^ 2 + delta ^ 2 →
          delta ^ 2 ≤ ek ^ 2 ∧
          (0 < ek → 0 ≤ delta → delta ≤ ek) ∧
          (0 < ek → 0 ≤ delta → eps ≠ lam → delta < ek))
      ∧ (∀ e1 e2 eps1 eps2 lam delta : R,
          0 < e1 → 0 < e2 → 0 ≤ delta →
          e1 ^ 2 = (eps1 - lam) ^ 2 + delta ^ 2 →
          e2 ^ 2 = (eps2 - lam) ^ 2 + delta ^ 2 →
          2 * delta ≤ e1 + e2)
      ∧ (∀ u2 v2 : R, u2 + v2 = 1 → 4 * u2 * v2 ≤ 1)
      ∧ (∀ ek eps lam delta dGap : R,
          dGap ^ 2 ≤ 4 * (eps - lam) ^ 2 →
          ek ^ 2 = (eps - lam) ^ 2 + delta ^ 2 →
          dGap ^ 2 ≤ 4 * ek ^ 2))
    ∧ ((∀ a1 a2 d1 d2 wTet : R,
          0 < a1 → a1 < a2 → 0 < d1 → 0 < d2 →
          4 * a1 * d1 ^ 2 = 9 * wTet ^ 2 →
          4 * a2 * d2 ^ 2 = 9 * wTet ^ 2 →
          d2 < d1)
      ∧ (∀ a d1 d2 w1 w2 : R,
          0 < a → 0 < d1 → 0 < d2 → 0 < w1 → w1 < w2 →
          4 * a * d1 ^ 2 = 9 * w1 ^ 2 →
          4 * a * d2 ^ 2 = 9 * w2 ^ 2 →
          d1 < d2)
      ∧ (∀ a dKram dBM wTet : R,
          0 < a →
          4 * a * dKram ^ 2 = 9 * wTet ^ 2 →
          a * dBM ^ 2 = 144 →
          64 * dKram ^ 2 = wTet ^ 2 * dBM ^ 2))
    ∧ ((∀ b0 delta : R, 0 < delta →
          (b0 - delta < b0) ∧ (b0 < b0 + delta) ∧ ((b0 + delta) - (b0 - delta) = 2 * delta))
      ∧ (∀ mSmooth delta : R, 0 < delta →
          mSmooth - delta < mSmooth + delta ∧ (mSmooth + delta) - (mSmooth - delta) = 2 * delta)
      ∧ (∀ c0 c1 n delta : R, 0 < delta →
          let snEven := (c0 + c1 * n + delta) - (c0 + c1 * (n - 1))
          let snOdd := (c0 + c1 * (n + 1)) - (c0 + c1 * n + delta)
          snOdd < snEven ∧ snEven - snOdd = 2 * delta)) := by
  refine ⟨⟨fun c0 c1 n delta =>
      ⟨delta3_annihilates_linear_binding c0 c1 n,
       delta3_extracts_even_pairing c0 c1 n delta,
       delta3_extracts_odd_pairing c0 c1 n delta,
       delta3_vanishes_at_magic_pairing_collapse c0 c1 n⟩,
     fun c0 c1 c2 n pm p0 pp => delta3_quadratic_curvature_bias c0 c1 c2 n pm p0 pp,
     fun c0 c1 c2 n delta =>
      ⟨delta4_annihilates_quadratic_binding c0 c1 c2 n,
       delta4_extracts_pure_pairing_with_quadratic_background c0 c1 c2 n delta⟩⟩,
    ⟨fun ek eps lam delta hBCS =>
      ⟨bcs_quasiparticle_sq_ge_gap_sq ek eps lam delta hBCS,
       fun hek hdel => bcs_quasiparticle_ge_gap ek eps lam delta hek hdel hBCS,
       fun hek hdel hne => bcs_quasiparticle_strict_gt_gap_off_fermi ek eps lam delta hek hdel hne hBCS⟩,
     fun e1 e2 eps1 eps2 lam delta he1 he2 hdel h1 h2 =>
       bcs_two_quasiparticle_even_even_gap e1 e2 eps1 eps2 lam delta he1 he2 hdel h1 h2,
     fun u2 v2 hNorm => bcs_uv_pair_amplitude_ceiling u2 v2 hNorm,
     fun ek eps lam delta dGap hShell hBCS =>
       bcs_magic_shell_gap_floor ek eps lam delta dGap hShell hBCS⟩,
    ⟨fun a1 a2 d1 d2 wTet ha1 hLt hd1 hd2 h1 h2 =>
       kramers_gap_strict_antitone_in_mass a1 a2 d1 d2 wTet ha1 hLt hd1 hd2 h1 h2,
     fun a d1 d2 w1 w2 ha hd1 hd2 hw1 hLt h1 h2 =>
       kramers_gap_strict_mono_in_wtet a d1 d2 w1 w2 ha hd1 hd2 hw1 hLt h1 h2,
     fun a dKram dBM wTet ha hK hBM =>
       kramers_vs_bohr_mottelson_law a dKram dBM wTet ha hK hBM⟩,
    ⟨fun b0 delta hdel => binding_hierarchy_ee_gt_eo_gt_oo b0 delta hdel,
     fun mSmooth delta hdel => isobaric_parabola_splitting mSmooth delta hdel,
     fun c0 c1 n delta hdel => neutron_separation_odd_even_staggering c0 c1 n delta hdel⟩⟩

end ParityHierarchyOrder

end QOU.Nuclear.NuclearPairingOddEvenStaggeringAndBCSGapBridge
