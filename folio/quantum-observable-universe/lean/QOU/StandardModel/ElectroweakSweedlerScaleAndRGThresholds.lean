import Mathlib.Tactic
import QOU.Nuclear.SweedlerWeakDegreeCount
import TwistedFrobeniusHopf.SweedlerFrobenius
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.StandardModel.ElectroweakVevGaps
import QOU.BraidsAndKnots.HiggsCategoricalMassFormula
import QOU.Core.CategoricalHiggsIdempotent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.StandardModel.ElectroweakSweedlerScaleAndRGThresholds — Sweedler `(q² - 1)^k` EWSB Scale
# Reconciliation, Split-Bundle Goldstone/Higgs Stability, and Exact 1- and 2-Loop SM RG Thresholds

Formalizes the mathematical core of Standard Model Package 3 (`qou-ewsb`, `Q-Gap-9`, epic
`qou-sm8w`, aggregating `qou-ukqh`, `qou-z3x8`, `qou-zd6l`, `qou-5iaz`, `qou-0whz`) with **zero
`sorry`**, **standard axioms only**, and **zero empirical or decimal literals**:

1. **Section 1 — Sweedler `(q² - 1)^k` Weak Suppression vs Fermi Constant `G_F` & VEV `v_EW`:**
   - Proves on `QOU.LiftingDescent.Sweedler R` (`SweedlerFrobenius.lean`) that while the single
     weak-differential generator `X` is odd under the Nakayama automorphism `ν` (`ν(X) = -X`), the
     Frobenius top-form generator `G · X` (`frob (G · X) = 1`) and every even-channel contraction
     are Nakayama-invariant (`sweedler_nakayama_X_odd_and_GX_even`).
   - Reconciles `#9204`'s `SweedlerWeakDegreeCount` (`multiChannelRate 2 q = (q² - 1)⁴`,
     `multiChannelRate 4 q = (q² - 1)⁸`) with the Fermi relation `2 (G_F m²)² (v / m)⁴ = 1`:
     * **Amplitude-from-rate bridge (`fermi_vev_scaling_of_fourHopSquaredRate`):** Identifying
       `#9204`'s 4-hop contraction `(q² - 1)⁸` with the squared weak decay rate
       `Γ / m⁵ ∝ (G_F m²)²` gives `G_F m_model² = (q² - 1)⁴` (`= multiChannelAmp 4 q =
       multiChannelRate 2 q`), which is algebraically equivalent to
       `2 · (v_EW / m_model · (q² - 1)²)⁴ = 1`, i.e. `v_EW / m_model ∝ (q² - 1)⁻²`.
     * **Direct Frobenius-norm bridge (`fermi_vev_scaling_of_fourHopDirectNorm`):** Identifying
       `G_F m_model² = (q² - 1)⁸` directly gives `2 · (v_EW / m_model · (q² - 1)⁴)⁴ = 1`, i.e.
       `v_EW / m_model ∝ (q² - 1)⁻⁴`.
   - Reconciles `ElectroweakBringSchwingerBridge` and `EwVevGaps.su2_coupling_not_selfConsistent`
     honestly:
     * For any ordered field element `1 < q` with `q² < 5 / 4`, the 4-hop inverse coupling
       `κ_S = (q² - 1)⁴` satisfies `0 < κ_S < 1 / 256 < 1 / 30` and `κ_S⁻¹ > 256 > 100`
       (`sweedler_fourHop_escapes_su2_wall_of_sq_lt_five_fourths`), avoiding the `α₂ > 1 / 30`
       contradiction of `su2_coupling_not_selfConsistent`.
     * For every `q > 1`, `ewDressedTreeComplexity q < ((q² - 1)⁴)⁻¹` exactly when
       `ewDressedTreeComplexity q * (q² - 1)⁴ < 1`, with equality exactly at product `1`
       (`ewDressedTreeComplexity_lt_sweedlerFourHopInv_iff`). Separately,
       inserting `κ_S` into the 1-loop Habiro slot shifts `N_v` by the exact bounded difference of
       `EwVevGaps.loopShift_identity` (`ewVev_sweedler_loop_shift_eq`).

2. **Section 2 — Electroweak Symmetry Breaking `su(2)_L ⊕ u(1)_Y → u(1)_EM`, Goldstone Rank `3`,
   and Tree-Level Higgs Scalar Potential Stability (`λ_H > 0`, `m_H² = 2 λ_H v²`):**
   - Formalizes the infinitesimal `su(2)_L ⊕ u(1)_Y` gauge orbit map `ewVacuumOrbit v0` around a
     neutral Higgs doublet VEV `(0, v0)` (`Y = +1/2`), proving that for `v0 ≠ 0` its kernel is the
     1-dimensional electromagnetic line `θ₁ = 0, θ₂ = 0, θ₃ = θ_Y` (`Q = T₃ + Y`) and its
     Goldstone image `(W⁺_L, W⁻_L, Z_L)` has exact dimension `3`
     (`ewVacuumOrbit_kernel_iff_photon`, `ewVacuumOrbit_rank_three_goldstones`).
   - Diagonalizes the quadratic gauge-boson mass form into two `W±` modes (`g₂² v² / 4`), one `Z`
     mode (`(g₂² + g_Y²) v² / 4`), and one strictly massless photon mode
     (`ewGaugeMassForm_orthogonal_split`, `ew_tree_weinberg_cos_sin_identities`).
   - Proves over any ordered field that `V(Φ†Φ) = -μ²(Φ†Φ) + λ_H(Φ†Φ)²` (`μ² = λ_H v²`) has a
     unique global minimum at `Φ†Φ = v² / 2` with `V_min = -λ_H v⁴ / 4 < 0` when `λ_H > 0` and
     `v ≠ 0` (`higgsPotential_unique_global_min_of_pos_quartic`), radial excitation mass-squared
     `m_H² = 2 λ_H v²` (`higgs_radial_expansion_mass_sq`), unboundedness below when `λ_H < 0`
     (`higgsPotential_unbounded_below_of_neg_quartic`), and positivity of the remediated
     `QOU.BraidKnot.scalarOverGaugeRatio h` for `|h| ≤ 1 / 2` from the rational Catalan bracket.

3. **Section 3 — Exact Rational 1-Loop & 2-Loop SM Beta Coefficients (`N_gen = 3, N_H = 1`):**
   - Derives `(b₁, b₂, b₃) = (41 / 10, -19 / 6, -7)`, `b_EM = (5 / 3) b₁ + b₂ = 11 / 3`, universal
     per-generation Weyl Dynkin index `2` (so `N_gen` cancels in every 1-loop difference `b_i - b_j`),
     and all 9 entries of the 2-loop Machacek–Vaughn rational matrix `b_{ij}` directly from the
     quantum numbers of `(Q_L, u_R^c, d_R^c, L_L, e_R^c, H)` over any `[Field K] [CharZero K]`.

4. **Section 4 — Algebraic & Ordered-Field Identities Linking `sin²θ_W⁰ = 3 / 8` to `sin²θ_W(μ)`
   and `α_s(μ)` Across UV-to-`M_Z` Thresholds:**
   - Proves the all-orders identity `3 / 8 - sin²θ_W = (5 / 8) α_EM (α₁⁻¹ - α₂⁻¹)`, the 1-loop
     Georgi–Quinn–Weinberg running identity `sin²θ_W(t) = 3 / 8 - (109 / 24) t / α_EM⁻¹(t)`, the
     exact 1-loop RG invariance of the minimal-SM coupling triangle
     `115 α₁⁻¹ - 333 α₂⁻¹ + 218 α₃⁻¹ = 69 α_EM⁻¹ - 402 α₂⁻¹ + 218 α₃⁻¹`, and honest ordered-field
     threshold bounds showing (i) single-step minimal-SM unification forces `α₃⁻¹(M_Z) > 13` on the
     rational `M_Z` window and (ii) a low `t ∈ (0, 1)` threshold (`μ_UV / M_Z = (q₀² - 1)⁻⁴`) keeps
     `sin²θ_W > 33 / 100`.

-- Ref: [leitner2026] beans qou-ewsb, qou-sm8w, qou-ukqh, qou-z3x8, qou-zd6l, qou-5iaz, qou-3nva
-- Ref: [kassel1995] Quantum Groups, Springer GTM 155, §III
-/

namespace QOU.StandardModel.EWSweedlerRG

open QOU.QBeta.SweedlerWeakDegreeCount (singlePassageAmp multiChannelAmp multiChannelRate
  singlePassageAmp_eq sweedler_weak_degree_ladder multiChannelAmpR multiChannelRateR
  sweedler_weak_degree_ladderR)
open QOU.LiftingDescent (Sweedler)
open QOU.QInteger (qIntBal)

/-! ## Section 1: Sweedler `(q² - 1)^k` Weak Ladder, Nakayama Parity, & `G_F` / `v_EW` Bridge -/

section SweedlerBridge

/-- On `Sweedler R`, the weak differential `X` is Nakayama-odd (`ν(X) = -X`), whereas the
Frobenius volume element `G · X` (`frob (G · X) = 1`) is Nakayama-even (`ν(G · X) = G · X`). -/
theorem sweedler_nakayama_X_odd_and_GX_even {R : Type*} [CommRing R] :
    Sweedler.nakayama R (Sweedler.X R) = -Sweedler.X R ∧
    Sweedler.nakayama R (Sweedler.G R * Sweedler.X R) = Sweedler.G R * Sweedler.X R ∧
    Sweedler.frob R (Sweedler.G R * Sweedler.X R) = 1 := by
  refine ⟨?_, ?_, Sweedler.frob_GX R⟩
  · simp [Sweedler.nakayama]
  · simp [Sweedler.nakayama, map_mul]

/-- **Amplitude-from-4-hop-rate Fermi/VEV bridge (`G_F m² ∝ (q² - 1)⁴ ⟺ v / m ∝ (q² - 1)⁻²`):**
When `#9204`'s 4-hop Sweedler contraction `multiChannelRate 4 q = (q² - 1)⁸` represents the squared
weak decay rate `Γ / m⁵ = gF_dimless²` so that the dimensionless Fermi coupling equals the 4-hop
amplitude (equivalently the 2-vertex `W`-exchange squared rate `multiChannelRate 2 q = (q² - 1)⁴`),
the cleared Fermi relation `2 · gF_dimless² · (v / m)⁴ = 1` (`G_F = 1 / (√2 v²)`) is equivalent to
`2 · ((v / m) · (q² - 1)²)⁴ = 1`. -/
theorem fermi_vev_scaling_of_fourHopSquaredRate {K : Type*} [CommRing K]
    (q gF_dimless v_over_m : K) (hq : IsUnit q)
    (hgF : gF_dimless = multiChannelAmpR 4 q) :
    gF_dimless = multiChannelRateR 2 q ∧
    gF_dimless ^ 2 = multiChannelRateR 4 q ∧
    (2 * gF_dimless ^ 2 * v_over_m ^ 4 = 1 ↔
      2 * (v_over_m * (q ^ 2 - 1) ^ 2) ^ 4 = 1) := by
  have hl := sweedler_weak_degree_ladderR q hq
  rcases hl with ⟨_, _, hr2, ha4, hr4⟩
  refine ⟨?_, ?_, ?_⟩
  · rw [hgF, ha4, hr2]
  · rw [hgF, ha4, hr4]; ring
  · rw [hgF, ha4]
    constructor <;> intro h <;> linear_combination h

/-- **Direct Frobenius-norm Fermi/VEV bridge (`G_F m² = (q² - 1)⁸ ⟺ v / m ∝ (q² - 1)⁻⁴`):**
Under `#9204`'s direct identification `gF_dimless = multiChannelRate 4 q = (q² - 1)⁸`, the cleared
Fermi relation `2 · gF_dimless² · (v / m)⁴ = 1` is equivalent to
`2 · ((v / m) · (q² - 1)⁴)⁴ = 1`. -/
theorem fermi_vev_scaling_of_fourHopDirectNorm {K : Type*} [CommRing K]
    (q gF_dimless v_over_m : K) (hq : IsUnit q)
    (hgF : gF_dimless = multiChannelRateR 4 q) :
    gF_dimless = (q ^ 2 - 1) ^ 8 ∧
    (2 * gF_dimless ^ 2 * v_over_m ^ 4 = 1 ↔
      2 * (v_over_m * (q ^ 2 - 1) ^ 4) ^ 4 = 1) := by
  have hr4 := (sweedler_weak_degree_ladderR q hq).2.2.2.2
  refine ⟨hgF.trans hr4, ?_⟩
  rw [hgF, hr4]
  constructor <;> intro h <;> linear_combination h

/-- `Ring.inverse` of a positive unit in a strictly ordered commutative ring is positive. -/
private theorem ringInverse_pos {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {x : F} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel x hu
  by_contra h
  push_neg at h
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le h
  linarith

/-- `Ring.inverse` reverses strict order on positive units. -/
private theorem ringInverse_lt_ringInverse {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] {a b : F} (ha : 0 < a) (hb : 0 < b) (hua : IsUnit a) (hub : IsUnit b)
    (hab : a < b) : Ring.inverse b < Ring.inverse a := by
  have ea : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a hua
  have eb : b * Ring.inverse b = 1 := Ring.mul_inverse_cancel b hub
  have hp : 0 < Ring.inverse a * Ring.inverse b * (b - a) :=
    mul_pos (mul_pos (ringInverse_pos ha hua) (ringInverse_pos hb hub)) (sub_pos.mpr hab)
  have hd : Ring.inverse a - Ring.inverse b = Ring.inverse a * Ring.inverse b * (b - a) := by
    linear_combination (-Ring.inverse a) * eb + Ring.inverse b * ea
  linarith

/-- **Strict hierarchy of `(q² - 1)` powers in the sub-unit window `1 < q` and `q² < 2`:**
`0 < (q² - 1)⁸ < (q² - 1)⁴ < (q² - 1)² < 1` and `((q² - 1)²)⁻¹ < ((q² - 1)⁴)⁻¹`, over any strictly
ordered commutative ring in which `q² - 1` is a unit (automatic over an ordered field), with the
inverses written `Ring.inverse`. -/
theorem sweedler_degree_strict_hierarchy_of_sub_unit
    {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (q : F) (hq1 : 1 < q) (hq2 : q ^ 2 < 2) (hu : IsUnit (q ^ 2 - 1)) :
    0 < (q ^ 2 - 1) ^ 8 ∧
    (q ^ 2 - 1) ^ 8 < (q ^ 2 - 1) ^ 4 ∧
    (q ^ 2 - 1) ^ 4 < (q ^ 2 - 1) ^ 2 ∧
    Ring.inverse ((q ^ 2 - 1) ^ 2) < Ring.inverse ((q ^ 2 - 1) ^ 4) := by
  have hu_pos : 0 < q ^ 2 - 1 := by nlinarith
  have hu_lt1 : q ^ 2 - 1 < 1 := by linarith
  have hu2_pos : 0 < (q ^ 2 - 1) ^ 2 := pow_pos hu_pos 2
  have hu2_lt1 : (q ^ 2 - 1) ^ 2 < 1 := by nlinarith
  have hu4_pos : 0 < (q ^ 2 - 1) ^ 4 := pow_pos hu_pos 4
  have hu4_lt_u2 : (q ^ 2 - 1) ^ 4 < (q ^ 2 - 1) ^ 2 := by
    have heq : (q ^ 2 - 1) ^ 4 = (q ^ 2 - 1) ^ 2 * (q ^ 2 - 1) ^ 2 := by ring
    rw [heq]
    nlinarith
  have hu8_lt_u4 : (q ^ 2 - 1) ^ 8 < (q ^ 2 - 1) ^ 4 := by
    have hu4_lt1 : (q ^ 2 - 1) ^ 4 < 1 := lt_trans hu4_lt_u2 hu2_lt1
    have heq : (q ^ 2 - 1) ^ 8 = (q ^ 2 - 1) ^ 4 * (q ^ 2 - 1) ^ 4 := by ring
    rw [heq]
    nlinarith
  refine ⟨pow_pos hu_pos 8, hu8_lt_u4, hu4_lt_u2, ?_⟩
  exact ringInverse_lt_ringInverse hu4_pos hu2_pos (hu.pow 4) (hu.pow 2) hu4_lt_u2

/-- **Reconciliation with `EwVevGaps.su2_coupling_not_selfConsistent`:**
Whereas a gauge coupling `α₂ > 1 / 30` cannot satisfy `α₂ · N_v = 1` with `N_v > 100`, any
`q` in a strictly ordered commutative ring satisfying `1 < q` and `4 q² < 5` (that is
`q² < 5 / 4`, which includes the rational interval `1 < q ≤ 111 / 100`), with `q² - 1` a unit
(automatic over an ordered field), gives a Sweedler 4-hop inverse coupling `κ_S = (q² - 1)⁴`
satisfying `0 < κ_S`, `256 κ_S < 1` and `30 κ_S < 1` (`κ_S < 1 / 256 < 1 / 30`),
`κ_S⁻¹ > 256 > 100`, and `κ_S · κ_S⁻¹ = 1` (inverse written `Ring.inverse`). -/
theorem sweedler_fourHop_escapes_su2_wall_of_sq_lt_five_fourths
    {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (q : F) (hq1 : 1 < q) (hq54 : 4 * q ^ 2 < 5) (hu : IsUnit (q ^ 2 - 1)) :
    0 < (q ^ 2 - 1) ^ 4 ∧
    256 * (q ^ 2 - 1) ^ 4 < 1 ∧
    30 * (q ^ 2 - 1) ^ 4 < 1 ∧
    256 < Ring.inverse ((q ^ 2 - 1) ^ 4) ∧
    (q ^ 2 - 1) ^ 4 * Ring.inverse ((q ^ 2 - 1) ^ 4) = 1 := by
  have hu_pos : 0 < q ^ 2 - 1 := by nlinarith
  have hu_lt : 4 * (q ^ 2 - 1) < 1 := by linarith
  have hu2_pos : 0 < (q ^ 2 - 1) ^ 2 := pow_pos hu_pos 2
  have hu2_lt : 16 * (q ^ 2 - 1) ^ 2 < 1 := by nlinarith
  have hu4_pos : 0 < (q ^ 2 - 1) ^ 4 := pow_pos hu_pos 4
  have hu4_lt : 256 * (q ^ 2 - 1) ^ 4 < 1 := by
    have heq : (q ^ 2 - 1) ^ 4 = ((q ^ 2 - 1) ^ 2) ^ 2 := by ring
    rw [heq]
    nlinarith
  have h_inv_mul : (q ^ 2 - 1) ^ 4 * Ring.inverse ((q ^ 2 - 1) ^ 4) = 1 :=
    Ring.mul_inverse_cancel _ (hu.pow 4)
  have h_inv_pos : 0 < Ring.inverse ((q ^ 2 - 1) ^ 4) := ringInverse_pos hu4_pos (hu.pow 4)
  have h_gt256 : 256 < Ring.inverse ((q ^ 2 - 1) ^ 4) := by
    have hmul := mul_lt_mul_of_pos_right hu4_lt h_inv_pos
    have : 256 * (q ^ 2 - 1) ^ 4 * Ring.inverse ((q ^ 2 - 1) ^ 4) = 256 := by
      linear_combination 256 * h_inv_mul
    linarith
  exact ⟨hu4_pos, hu4_lt, by linarith, h_gt256, h_inv_mul⟩

/-- **When the dressed tree lies below the Sweedler inverse.** For every real `q > 1`, the dressed
Bring–Schwinger tree complexity `q · ([2]_q / 2) · [4]_q · [6]_q · [8]_q` is less than
`((q² - 1)⁴)⁻¹` exactly when its product with `(q² - 1)⁴` is less than `1`, and the two are equal
exactly when that product is `1`. -/
theorem ewDressedTreeComplexity_lt_sweedlerFourHopInv_iff (q : ℝ) (hq : 1 < q) :
    (ewDressedTreeComplexity q < ((q ^ 2 - 1) ^ 4)⁻¹ ↔
      ewDressedTreeComplexity q * (q ^ 2 - 1) ^ 4 < 1) ∧
    (ewDressedTreeComplexity q = ((q ^ 2 - 1) ^ 4)⁻¹ ↔
      ewDressedTreeComplexity q * (q ^ 2 - 1) ^ 4 = 1) := by
  have hu : 0 < (q ^ 2 - 1) ^ 4 :=
    pow_pos (sub_pos.mpr (one_lt_pow₀ hq (by decide))) 4
  rw [← one_div]
  exact ⟨lt_div_iff₀ hu, eq_div_iff hu.ne'⟩

/-- Exact 1-loop Habiro shift when replacing a symbolic self-consistent root `α_v`
(`IsElectroweakVevFixedPointP p q α_v`, loop sign `σ = ewLoopSign`) by the parameter-free Sweedler
coupling `κ_S = (q² - 1)⁴` inside the `EwVevGaps` loop assembly, over any commutative ring
(`α_v⁻¹` written `Ring.inverse`, as in `IsElectroweakVevFixedPointP`). -/
theorem ewVev_sweedler_loop_shift_eq {K : Type*} [CommRing K]
    (p q α_v : K) (hfp : IsElectroweakVevFixedPointP p q α_v) :
    (ewFixedPointConstP p q + ewLoopSign * ((q ^ 2 - 1) ^ 4 * ewHabiroNormP p q *
        (1 - ewLoopContraction q * (q ^ 2 - 1) ^ 4))) - Ring.inverse α_v =
      ewLoopSign * ewHabiroNormP p q * ((q ^ 2 - 1) ^ 4 - α_v) *
        (1 - ewLoopContraction q * ((q ^ 2 - 1) ^ 4 + α_v)) := by
  rw [hfp]
  ring

end SweedlerBridge

/-! ## Section 2: `su(2)_L ⊕ u(1)_Y → u(1)_EM` Goldstone Rank `3` & Higgs Potential Stability -/

section CategoricalHiggsAndStability

/-- Infinitesimal real-4D `su(2)_L ⊕ u(1)_Y` gauge variation `(θ₁, θ₂, θ₃, θ_Y) ↦ δΦ` around a
neutral Higgs doublet vacuum `⟨Φ⟩ = (0, v0)` of hypercharge `Y = +1/2` (`Q = T₃ + Y`):
`δΦ = (½ v0 θ₂, ½ v0 θ₁, 0, ½ v0 (θ_Y - θ₃))` in `(Re φ⁺, Im φ⁺, Re φ⁰, Im φ⁰)`, over any
commutative ring with `2` invertible (`½ = ⅟2`). -/
def ewVacuumOrbit {K : Type*} [CommRing K] [Invertible (2 : K)] (v0 : K) :
    (K × K × K × K) →ₗ[K] (K × K × K × K) where
  toFun θ :=
    (⅟(2 : K) * v0 * θ.2.1,
     ⅟(2 : K) * v0 * θ.1,
     0,
     ⅟(2 : K) * v0 * (θ.2.2.2 - θ.2.2.1))
  map_add' a b := by ext <;> simp <;> ring
  map_smul' c a := by ext <;> simp <;> ring

/-- **Unbroken `u(1)_EM` photon stabilizer:** For any unit VEV `v0` (over a field: `v0 ≠ 0`),
`(θ₁, θ₂, θ₃, θ_Y)` annihilates the vacuum iff `θ₁ = 0 ∧ θ₂ = 0 ∧ θ₃ = θ_Y` (the exact
1-parameter electromagnetic subgroup generated by `Q = T₃ + Y`). -/
theorem ewVacuumOrbit_kernel_iff_photon {K : Type*} [CommRing K] [Invertible (2 : K)]
    (v0 : K) (hv : IsUnit v0) (θ : K × K × K × K) :
    ewVacuumOrbit v0 θ = 0 ↔ θ.1 = 0 ∧ θ.2.1 = 0 ∧ θ.2.2.1 = θ.2.2.2 := by
  have h2 : IsUnit (⅟(2 : K) * v0) := (isUnit_of_invertible _).mul hv
  simp only [ewVacuumOrbit, LinearMap.coe_mk, AddHom.coe_mk, Prod.ext_iff, Prod.fst_zero,
    Prod.snd_zero, h2.mul_right_eq_zero, true_and]
  constructor
  · rintro ⟨hθ2, hθ1, hdiff⟩
    exact ⟨hθ1, hθ2, by linear_combination -hdiff⟩
  · rintro ⟨hθ1, hθ2, heq⟩
    exact ⟨hθ2, hθ1, by linear_combination -heq⟩

/-- **Exact 3-Goldstone surjectivity (`W⁺_L, W⁻_L, Z_L`) and zero radial Higgs gauge shift:**
For a unit `v0` (over a field: `v0 ≠ 0`), `ewVacuumOrbit v0` always has zero radial (`Re φ⁰`)
component, and hits **every** 3-Goldstone vector `(g₁, g₂, 0, g₃)` (`dim Im = 3`, eaten by `W±`
and `Z`). -/
theorem ewVacuumOrbit_goldstone_three_space {K : Type*} [CommRing K] [Invertible (2 : K)]
    (v0 : K) (hv : IsUnit v0) (g₁ g₂ g₃ : K) :
    (∀ θ, (ewVacuumOrbit v0 θ).2.2.1 = 0) ∧
    ∃ θ : K × K × K × K, ewVacuumOrbit v0 θ = (g₁, g₂, 0, g₃) := by
  have e1 : v0 * Ring.inverse v0 = 1 := Ring.mul_inverse_cancel v0 hv
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  refine ⟨fun _ => rfl, ?_⟩
  refine ⟨(2 * g₂ * Ring.inverse v0, 2 * g₁ * Ring.inverse v0, 0, 2 * g₃ * Ring.inverse v0), ?_⟩
  ext <;> simp only [ewVacuumOrbit, LinearMap.coe_mk, AddHom.coe_mk] <;>
    first
    | ring1
    | linear_combination g₁ * (v0 * Ring.inverse v0) * e2 + g₁ * e1
    | linear_combination g₂ * (v0 * Ring.inverse v0) * e2 + g₂ * e1
    | linear_combination g₃ * (v0 * Ring.inverse v0) * e2 + g₃ * e1

/-- Quadratic gauge-boson mass form `(v² / 4) · (g₂² (W₁² + W₂²) + (g₂ W₃ - g_Y B)²)` after EWSB,
and orthogonal Weinberg rotation `(Z, A) = ((g₂ W₃ - g_Y B), (g_Y W₃ + g₂ B))`:
the photon combination `A` decouples completely (mass `0`), while `(W₁, W₂, Z)` acquire masses
`M_W² = g₂² v² / 4` and `M_Z² = (g₂² + g_Y²) v² / 4`. -/
theorem ewGaugeMassForm_orthogonal_split {R : Type*} [CommRing R]
    (vSq g2 gY W1 W2 W3 B : R) :
    vSq * (g2 ^ 2 * (W1 ^ 2 + W2 ^ 2) + (g2 * W3 - gY * B) ^ 2) * (g2 ^ 2 + gY ^ 2) =
      vSq * g2 ^ 2 * (g2 ^ 2 + gY ^ 2) * (W1 ^ 2 + W2 ^ 2) +
      vSq * (g2 ^ 2 + gY ^ 2) * (g2 * W3 - gY * B) ^ 2 +
      0 * (gY * W3 + g2 * B) ^ 2 ∧
    (g2 * W3 - gY * B) ^ 2 + (gY * W3 + g2 * B) ^ 2 =
      (g2 ^ 2 + gY ^ 2) * (W3 ^ 2 + B ^ 2) := by
  exact ⟨by ring, by ring⟩

/-- `Ring.inverse x = y` as soon as `x * y = 1`. -/
private theorem ringInverse_eq_of_mul_eq_one {K : Type*} [CommRing K] {x y : K}
    (h : x * y = 1) : Ring.inverse x = y := by
  have hu : IsUnit x := IsUnit.of_mul_eq_one (a := x) y h
  calc Ring.inverse x = Ring.inverse x * (x * y) := by rw [h, mul_one]
    _ = (Ring.inverse x * x) * y := by ring
    _ = y := by rw [Ring.inverse_mul_cancel x hu, one_mul]

/-- **Tree-level custodial `M_W² / M_Z² = cos²θ_W` and `1 / e² = 1 / g₂² + 1 / g_Y²` identities:**
With `mW_sq = g2² vSq / 4`, `mZ_sq = (g2² + gY²) vSq / 4`, `cosSq = g2² / (g2² + gY²)`,
`sinSq = gY² / (g2² + gY²)`, and `eSq = g2² gY² / (g2² + gY²)`, over any commutative ring in which
`2`, `vSq`, `g2`, `gY` and `g2² + gY²` are units (over a characteristic-zero field: nonzero), with
every quotient written via `Ring.inverse`. -/
theorem ew_tree_weinberg_cos_sin_identities {K : Type*} [CommRing K]
    (vSq g2 gY : K) (h2 : IsUnit (2 : K)) (hv : IsUnit vSq) (hg2 : IsUnit g2) (hgY : IsUnit gY)
    (hsum : IsUnit (g2 ^ 2 + gY ^ 2)) :
    (g2 ^ 2 * vSq * Ring.inverse 4) * Ring.inverse ((g2 ^ 2 + gY ^ 2) * vSq * Ring.inverse 4) =
      g2 ^ 2 * Ring.inverse (g2 ^ 2 + gY ^ 2) ∧
    g2 ^ 2 * Ring.inverse (g2 ^ 2 + gY ^ 2) + gY ^ 2 * Ring.inverse (g2 ^ 2 + gY ^ 2) = 1 ∧
    Ring.inverse (g2 ^ 2 * gY ^ 2 * Ring.inverse (g2 ^ 2 + gY ^ 2)) =
      Ring.inverse (g2 ^ 2) + Ring.inverse (gY ^ 2) := by
  have h4 : IsUnit (4 : K) := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact h2.mul h2
  have e4 : (4 : K) * Ring.inverse 4 = 1 := Ring.mul_inverse_cancel _ h4
  have ev : vSq * Ring.inverse vSq = 1 := Ring.mul_inverse_cancel _ hv
  have eS : (g2 ^ 2 + gY ^ 2) * Ring.inverse (g2 ^ 2 + gY ^ 2) = 1 :=
    Ring.mul_inverse_cancel _ hsum
  have eg : g2 ^ 2 * Ring.inverse (g2 ^ 2) = 1 := Ring.mul_inverse_cancel _ (hg2.pow 2)
  have eY : gY ^ 2 * Ring.inverse (gY ^ 2) = 1 := Ring.mul_inverse_cancel _ (hgY.pow 2)
  refine ⟨?_, ?_, ?_⟩
  · have hZ : Ring.inverse ((g2 ^ 2 + gY ^ 2) * vSq * Ring.inverse 4) =
        4 * Ring.inverse vSq * Ring.inverse (g2 ^ 2 + gY ^ 2) := by
      apply ringInverse_eq_of_mul_eq_one
      linear_combination (4 * Ring.inverse 4 * vSq * Ring.inverse vSq) * eS +
        (4 * Ring.inverse 4) * ev + e4
    rw [hZ]
    linear_combination (g2 ^ 2 * Ring.inverse (g2 ^ 2 + gY ^ 2) * 4 * Ring.inverse 4) * ev +
      (g2 ^ 2 * Ring.inverse (g2 ^ 2 + gY ^ 2)) * e4
  · linear_combination eS
  · have hE : Ring.inverse (g2 ^ 2 * gY ^ 2 * Ring.inverse (g2 ^ 2 + gY ^ 2)) =
        (g2 ^ 2 + gY ^ 2) * Ring.inverse (g2 ^ 2) * Ring.inverse (gY ^ 2) := by
      apply ringInverse_eq_of_mul_eq_one
      linear_combination (g2 ^ 2 * Ring.inverse (g2 ^ 2) * gY ^ 2 * Ring.inverse (gY ^ 2)) * eS +
        (gY ^ 2 * Ring.inverse (gY ^ 2)) * eg + eY
    rw [hE]
    linear_combination Ring.inverse (gY ^ 2) * eg + Ring.inverse (g2 ^ 2) * eY

/-- Renormalizable tree-level Higgs potential `V(Φ†Φ) = -μ² (Φ†Φ) + λ_H (Φ†Φ)²` written in terms
of `phiSq = Φ†Φ`. -/
def higgsPotential {R : Type*} [CommRing R] (muSq lam phiSq : R) : R :=
  -muSq * phiSq + lam * phiSq ^ 2

/-- **Completing the square on the Higgs potential (`μ² = λ_H v²`), integer units:**
`4 · V(Φ†Φ) = λ_H (2 Φ†Φ - v²)² - λ_H v⁴`, that is `V = λ_H (Φ†Φ - v²/2)² - λ_H v⁴/4`, over any
commutative ring (no fractions, owner ruling 2026-12-07). -/
theorem higgsPotential_complete_square {R : Type*} [CommRing R]
    (lam vSq phiSq : R) :
    4 * higgsPotential (lam * vSq) lam phiSq =
      lam * (2 * phiSq - vSq) ^ 2 - lam * vSq ^ 2 := by
  unfold higgsPotential
  ring

/-- **Tree-level vacuum stability & spontaneous symmetry breaking (`λ_H > 0, v² > 0`), over any
strictly ordered commutative ring:** for every `φ₀` with `2 φ₀ = v²` (that is `φ₀ = v² / 2`),
1. `4 · V(φ₀) = -λ_H v⁴ < 0 = V(0)` (broken phase strictly lowers vacuum energy);
2. for every `phiSq`, `V(φ₀) ≤ V(phiSq)`;
3. `V(phiSq) = V(φ₀)` iff `phiSq = φ₀` (unique global minimum on `Φ†Φ`). -/
theorem higgsPotential_unique_global_min_of_pos_quartic_ring
    {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (lam vSq φ₀ : F) (hlam : 0 < lam) (hv : 0 < vSq) (hφ₀ : 2 * φ₀ = vSq) :
    4 * higgsPotential (lam * vSq) lam φ₀ = -lam * vSq ^ 2 ∧
    higgsPotential (lam * vSq) lam φ₀ < higgsPotential (lam * vSq) lam 0 ∧
    (∀ phiSq : F, higgsPotential (lam * vSq) lam φ₀ ≤ higgsPotential (lam * vSq) lam phiSq) ∧
    (∀ phiSq : F, higgsPotential (lam * vSq) lam phiSq =
      higgsPotential (lam * vSq) lam φ₀ ↔ phiSq = φ₀) := by
  have hv_min : 4 * higgsPotential (lam * vSq) lam φ₀ = -lam * vSq ^ 2 := by
    unfold higgsPotential
    linear_combination (lam * (2 * φ₀ + vSq) - 2 * lam * vSq) * hφ₀
  have hv0 : higgsPotential (lam * vSq) lam 0 = 0 := by unfold higgsPotential; ring
  refine ⟨hv_min, ?_, ?_, ?_⟩
  · rw [hv0]
    have hv2 : 0 < vSq ^ 2 := pow_pos hv 2
    nlinarith
  · intro phiSq
    have h4 := higgsPotential_complete_square lam vSq phiSq
    have hsq : 0 ≤ lam * (2 * phiSq - vSq) ^ 2 := mul_nonneg hlam.le (sq_nonneg _)
    linarith
  · intro phiSq
    have h4 := higgsPotential_complete_square lam vSq phiSq
    constructor
    · intro h
      have hsq0 : lam * (2 * phiSq - vSq) ^ 2 = 0 := by linarith
      rcases mul_eq_zero.mp hsq0 with h0 | h0
      · exact absurd h0 hlam.ne'
      · have hd : 2 * phiSq - vSq = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h0
        linarith
    · intro h
      rw [h]

/-- **Tree-level vacuum stability, ordered-field form** (`ℝ`-facing corollary of
`higgsPotential_unique_global_min_of_pos_quartic_ring` at `φ₀ = v² / 2`):
1. At `Φ†Φ = v² / 2`, `V = -λ_H v⁴ / 4 < 0 = V(0)`;
2. For every `phiSq`, `V(v² / 2) ≤ V(phiSq)`;
3. `V(phiSq) = V(v² / 2)` iff `phiSq = v² / 2`. -/
theorem higgsPotential_unique_global_min_of_pos_quartic
    {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (lam vSq : F) (hlam : 0 < lam) (hv : 0 < vSq) :
    higgsPotential (lam * vSq) lam (vSq / 2) = -lam * vSq ^ 2 / 4 ∧
    higgsPotential (lam * vSq) lam (vSq / 2) < higgsPotential (lam * vSq) lam 0 ∧
    (∀ phiSq : F, higgsPotential (lam * vSq) lam (vSq / 2) ≤
      higgsPotential (lam * vSq) lam phiSq) ∧
    (∀ phiSq : F, higgsPotential (lam * vSq) lam phiSq =
      higgsPotential (lam * vSq) lam (vSq / 2) ↔ phiSq = vSq / 2) := by
  obtain ⟨h1, h2, h3, h4⟩ :=
    higgsPotential_unique_global_min_of_pos_quartic_ring lam vSq (vSq / 2) hlam hv (by ring)
  refine ⟨?_, h2, h3, h4⟩
  linear_combination h1 / 4

/-- **Physical radial Higgs mass identity (`m_H² = 2 λ_H v²`), integer units:**
Expanding `Φ†Φ = (v + H)² / 2` around the VEV `v`: whenever `2 φ₁ = (v + H)²` and `2 φ₀ = v²`,
`4 · (V(φ₁) - V(φ₀)) = 2 (2 λ_H v²) H² + 4 λ_H v H³ + λ_H H⁴`, that is
`V(φ₁) - V(φ₀) = (1/2)(2 λ_H v²) H² + λ_H v H³ + (λ_H/4) H⁴`, identifying the physical scalar
mass-squared `m_H² = 2 λ_H v²`. Over any commutative ring (no fractions, owner ruling
2026-12-07). -/
theorem higgs_radial_expansion_mass_sq {R : Type*} [CommRing R]
    (lam v H φ₁ φ₀ : R) (h₁ : 2 * φ₁ = (v + H) ^ 2) (h₀ : 2 * φ₀ = v ^ 2) :
    4 * (higgsPotential (lam * v ^ 2) lam φ₁ - higgsPotential (lam * v ^ 2) lam φ₀) =
      2 * (2 * lam * v ^ 2) * H ^ 2 + 4 * (lam * v * H ^ 3) + lam * H ^ 4 := by
  unfold higgsPotential
  linear_combination (-2 * lam * v ^ 2 + lam * (2 * φ₁ + (v + H) ^ 2)) * h₁
    - (-2 * lam * v ^ 2 + lam * (2 * φ₀ + v ^ 2)) * h₀

/-- **Converse vacuum instability (`λ_H < 0`):** If `λ_H < 0`, the potential is unbounded below on
`Φ†Φ ≥ 0`. -/
theorem higgsPotential_unbounded_below_of_neg_quartic
    {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (muSq lam B : F) (hlam : lam < 0) :
    ∃ phiSq : F, 0 ≤ phiSq ∧ higgsPotential muSq lam phiSq < B := by
  -- Choose `phiSq = max 1 ((|muSq| + |B| + 1) / (-lam))`
  have hneg_pos : 0 < -lam := neg_pos.mpr hlam
  set M : F := max 1 ((|muSq| + |B| + 1) / (-lam))
  have hM1 : 1 ≤ M := le_max_left _ _
  have hM0 : 0 ≤ M := by linarith
  have hM_bound : (|muSq| + |B| + 1) / (-lam) ≤ M := le_max_right _ _
  have hmul : |muSq| + |B| + 1 ≤ (-lam) * M := by
    have hm := (div_le_iff₀ hneg_pos).mp hM_bound
    linarith
  refine ⟨M, hM0, ?_⟩
  unfold higgsPotential
  have hM2 : M ≤ M ^ 2 := by nlinarith
  have hlamM2 : (-lam) * M ≤ (-lam) * M ^ 2 := mul_le_mul_of_nonneg_left hM2 hneg_pos.le
  have hmu : -|muSq| ≤ muSq := neg_abs_le muSq
  have hmuM : -(|muSq| * M) ≤ muSq * M := by nlinarith
  have hB : -|B| ≤ B := neg_abs_le B
  have h1M : |muSq| ≤ |muSq| * M := by
    have habs : 0 ≤ |muSq| := abs_nonneg muSq
    nlinarith
  -- Bound `-muSq * M + lam * M^2 ≤ |muSq| * M - ((-lam) * M) * M`
  have hmu_le : -muSq ≤ |muSq| := neg_le_abs muSq
  have hterm1 : (-muSq) * M ≤ |muSq| * M := mul_le_mul_of_nonneg_right hmu_le hM0
  have hkey : (|muSq| + |B| + 1) * M ≤ (-lam) * M ^ 2 := by
    have := mul_le_mul_of_nonneg_right hmul hM0
    linarith [show (-lam) * M * M = (-lam) * M ^ 2 by ring]
  have hB1 : 0 ≤ |B| := abs_nonneg B
  have hBM : |B| ≤ |B| * M := by nlinarith
  have hleB : B ≤ |B| := le_abs_self B
  nlinarith

/-- Bridge to `CategoricalHiggsIdempotent`: `(m_H_GeV)² = 2 · higgs_self_coupling · (vev_v_GeV)²`
and `0 < (m_H_GeV)²`. -/
theorem categoricalHiggs_mH_sq_eq_two_lam_v_sq
    [inst : QOU.QuantumObservableUniverses.CategoricalHiggsIdempotent] :
    (QOU.QuantumObservableUniverses.CategoricalHiggsIdempotent.m_H_GeV) ^ 2 =
      2 * inst.higgs_self_coupling * inst.vev_v_GeV ^ 2 ∧
    0 < (QOU.QuantumObservableUniverses.CategoricalHiggsIdempotent.m_H_GeV) ^ 2 := by
  unfold QOU.QuantumObservableUniverses.CategoricalHiggsIdempotent.m_H_GeV
  have hlam : 0 < 2 * inst.higgs_self_coupling := by linarith [inst.higgs_self_coupling_pos]
  have hv : 0 < inst.vev_v_GeV := inst.vev_v_pos
  refine ⟨?_, ?_⟩
  · rw [mul_pow, inst.higgs_root_sq]
  · have := inst.higgs_root_pos
    positivity

/-- Bridge to remediated `QOU.BraidKnot.scalarOverGaugeRatio` (`catalanG = Cl_2 (π / 2)`):
for every `|h| ≤ 1 / 2`, the `h⁴` Borromean-Catalan scalar/gauge factor `(6 / 5)(1 - 2 G h⁴)` is
strictly positive (`> 1`), proved purely from `catalanG_in_open_rational_interval` without any
decimal literal. -/
theorem braidKnot_scalarOverGaugeRatio_gt_one_of_abs_le_half
    (h : ℝ) (hh : |h| ≤ 1 / 2) :
    1 < QOU.BraidKnot.scalarOverGaugeRatio h := by
  unfold QOU.BraidKnot.scalarOverGaugeRatio QOU.BraidKnot.h4StructuralCorrection
  rw [QOU.BraidKnot.vol_borromean_over_four_eq_two_catalan]
  have hG := QOU.BraidKnot.catalanG_in_open_rational_interval
  have hh2 : h ^ 2 ≤ 1 / 4 := by
    have habs := abs_le.mp hh
    nlinarith
  have hh4_nonneg : 0 ≤ h ^ 4 := by positivity
  have hh4_le : h ^ 4 ≤ 1 / 16 := by
    have : h ^ 4 = (h ^ 2) ^ 2 := by ring
    rw [this]
    have h2_0 : 0 ≤ h ^ 2 := sq_nonneg h
    nlinarith
  nlinarith [hG.1, hG.2]

end CategoricalHiggsAndStability

/-! ## Section 3: Exact Rational 1-Loop & 2-Loop SM `SU(3)_c × SU(2)_L × U(1)_Y` Beta Functions -/

section SMBetaFunctions

/-- Quantum-number record `(dim3, dim2, hypercharge)` for a chiral Weyl or complex scalar multiplet of
`SU(3)_c × SU(2)_L × U(1)_Y`, with electric charge `Q = T₃ + hypercharge` and canonical `SU(5)` /
split-bundle `F = V₂ ⊕ W₃*` normalization `C₂^(1) = (3 / 5) hypercharge²`. -/
structure SMMultiplet (K : Type*) where
  dim3 : K
  dim2 : K
  c2_su3 : K
  c2_su2 : K
  s2_su3_per_su2 : K
  s2_su2_per_su3 : K
  hypercharge : K

section SMData

variable {K : Type*} [CommRing K] [Invertible (2 : K)] [Invertible (3 : K)] [Invertible (5 : K)]

/-- Canonical `U(1)₁` quadratic Casimir `(3 / 5) · Y²` (`Q = T₃ + Y`) and Dynkin index on a multiplet. -/
def c2U1 (m : SMMultiplet K) : K := 3 * ⅟(5 : K) * m.hypercharge ^ 2
def s2U1 (m : SMMultiplet K) : K := m.dim3 * m.dim2 * c2U1 m
def s2SU2 (m : SMMultiplet K) : K := m.dim3 * m.s2_su2_per_su3
def s2SU3 (m : SMMultiplet K) : K := m.dim2 * m.s2_su3_per_su2

/-- The five chiral Weyl multiplets of one Standard Model fermion generation:
`Q_L = (3, 2, +1/6)`, `u_R^c = (3̄, 1, -2/3)`, `d_R^c = (3̄, 1, +1/3)`, `L_L = (1, 2, -1/2)`,
`e_R^c = (1, 1, +1)`. -/
def smQL : SMMultiplet K := ⟨3, 2, 4 * ⅟(3 : K), 3 * ⅟(2 : K) ^ 2, ⅟(2 : K), ⅟(2 : K), ⅟(2 : K) * ⅟(3 : K)⟩
def smURc : SMMultiplet K := ⟨3, 1, 4 * ⅟(3 : K), 0, ⅟(2 : K), 0, -(2 * ⅟(3 : K))⟩
def smDRc : SMMultiplet K := ⟨3, 1, 4 * ⅟(3 : K), 0, ⅟(2 : K), 0, ⅟(3 : K)⟩
def smLL : SMMultiplet K := ⟨1, 2, 0, 3 * ⅟(2 : K) ^ 2, 0, ⅟(2 : K), -⅟(2 : K)⟩
def smERc : SMMultiplet K := ⟨1, 1, 0, 0, 0, 0, 1⟩

/-- The complex Higgs scalar doublet `H = (1, 2, +1/2)`. -/
def smHiggs : SMMultiplet K := ⟨1, 2, 0, 3 * ⅟(2 : K) ^ 2, 0, ⅟(2 : K), ⅟(2 : K)⟩

def smGenFermions : List (SMMultiplet K) := [smQL, smURc, smDRc, smLL, smERc]

/-- **Universal single-generation Weyl Dynkin index (`= 2` in all three gauge factors):**
Because `(Q_L, u_R^c, d_R^c, L_L, e_R^c)` fills complete `SU(5)`-compatible representations
`5̄ ⊕ 10`, the total Weyl Dynkin index per generation equals `2` simultaneously for `U(1)₁`,
`SU(2)_L`, and `SU(3)_c`. -/
theorem sm_gen_dynkin_universal :
    (smGenFermions (K := K)).foldr (fun m acc => s2U1 m + acc) 0 = 2 ∧
    (smGenFermions (K := K)).foldr (fun m acc => s2SU2 m + acc) 0 = 2 ∧
    (smGenFermions (K := K)).foldr (fun m acc => s2SU3 m + acc) 0 = 2 := by
  simp only [smGenFermions, smQL, smURc, smDRc, smLL, smERc, s2U1, s2SU2, s2SU3, c2U1,
    List.foldr]
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at e2 ⊢
  generalize ⅟(3 : K) = i_b at e3 ⊢
  generalize ⅟(5 : K) = i_c at e5 ⊢
  refine ⟨?_, ?_, ?_⟩
  · linear_combination ((2*i_a + 1)*(54*i_a^2*i_b^2*i_c - 6*i_a^2*i_c - 45*i_b^2*i_c - 3*i_c
      + 2)) * e2 + (-4*i_a^2*(3*i_b + 1)*(6*i_a^2*i_c + 3*i_c - 2)) * e3 + (72*i_a^2*i_b^2) * e5
  · linear_combination (2) * e2
  · linear_combination (2) * e2

/-- 1-loop gauge beta coefficients `(b₁, b₂, b₃)` as functions of `(N_gen, N_H)` derived from
`-(11 / 3) C_A + (2 / 3) ∑_Weyl S₂ + (1 / 3) ∑_scalar S₂` (convention `d(α_i⁻¹)/d(ln μ) = -b_i/(2π)`). -/
def smBeta1 (nGen nH : K) : K :=
  -(11 * ⅟(3 : K)) * 0 +
  (2 * ⅟(3 : K)) * nGen * ((smGenFermions (K := K)).foldr (fun m acc => s2U1 m + acc) 0) +
  ⅟(3 : K) * nH * s2U1 (smHiggs (K := K))

def smBeta2 (nGen nH : K) : K :=
  -(11 * ⅟(3 : K)) * 2 +
  (2 * ⅟(3 : K)) * nGen * ((smGenFermions (K := K)).foldr (fun m acc => s2SU2 m + acc) 0) +
  ⅟(3 : K) * nH * s2SU2 (smHiggs (K := K))

def smBeta3 (nGen nH : K) : K :=
  -(11 * ⅟(3 : K)) * 3 +
  (2 * ⅟(3 : K)) * nGen * ((smGenFermions (K := K)).foldr (fun m acc => s2SU3 m + acc) 0) +
  ⅟(3 : K) * nH * s2SU3 (smHiggs (K := K))

/-- **Generation-independence of 1-loop differences `b_i - b_j`:**
For arbitrary `(nGen, nH)`, `nGen` cancels identically out of `b₁ - b₂`, `b₂ - b₃`, and `b₃ - b₁`;
only pure-gauge Casimirs and the Higgs doublet `nH` contribute to differential 1-loop running. -/
theorem sm_oneLoop_differences_independent_of_nGen (nGen nH : K) :
    smBeta1 nGen nH - smBeta2 nGen nH = 22 * ⅟(3 : K) - ⅟(3 : K) * ⅟(5 : K) * nH ∧
    smBeta2 nGen nH - smBeta3 nGen nH = 11 * ⅟(3 : K) + ⅟(2 : K) * ⅟(3 : K) * nH ∧
    smBeta3 nGen nH - smBeta1 nGen nH = -11 - ⅟(2 : K) * ⅟(5 : K) * nH := by
  unfold smBeta1 smBeta2 smBeta3
  rw [sm_gen_dynkin_universal.1, sm_gen_dynkin_universal.2.1, sm_gen_dynkin_universal.2.2]
  simp only [smHiggs, s2U1, s2SU2, s2SU3, c2U1]
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at e2 ⊢
  generalize ⅟(3 : K) = i_b at e3 ⊢
  generalize ⅟(5 : K) = i_c at e5 ⊢
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (-nH*i_b*(10*i_a^2*i_c - 2*i_a^2 + 2*i_a*i_c - i_a + i_c)) * e2
      + (-4*nH*i_a^3*i_b*(5*i_c - 1)) * e3 + (12*nH*i_a^3*i_b^2) * e5
  · ring
  · linear_combination (6*nH*i_a^2*i_b*i_c - 2*nH*i_a^2*i_c - nH*i_a*i_c + 66*i_a*i_b - 22*i_a
      + 33*i_b - 11) * e2 + (-4*i_a^2*(nH*i_a*i_c + 165*i_b*i_c - 33*i_b + 11)) * e3
      + (132*i_a^2*i_b*(3*i_b - 1)) * e5

/-- **Exact Standard Model 1-loop beta triple at `(N_gen, N_H) = (3, 1)`:**
`(b₁, b₂, b₃) = (41 / 10, -19 / 6, -7)`, electromagnetic slope `(5 / 3) b₁ + b₂ = 11 / 3`, and
Weinberg slope difference `b₁ - b₂ = 109 / 15`. -/
theorem sm_oneLoop_betas_three_gen :
    smBeta1 (3 : K) 1 = 41 * ⅟(2 : K) * ⅟(5 : K) ∧
    smBeta2 (3 : K) 1 = -(19 * ⅟(2 : K) * ⅟(3 : K)) ∧
    smBeta3 (3 : K) 1 = -7 ∧
    5 * ⅟(3 : K) * smBeta1 (3 : K) 1 + smBeta2 (3 : K) 1 = 11 * ⅟(3 : K) ∧
    smBeta1 (3 : K) 1 - smBeta2 (3 : K) 1 = 109 * ⅟(3 : K) * ⅟(5 : K) := by
  unfold smBeta1 smBeta2 smBeta3
  rw [sm_gen_dynkin_universal.1, sm_gen_dynkin_universal.2.1, sm_gen_dynkin_universal.2.2]
  simp only [smHiggs, s2U1, s2SU2, s2SU3, c2U1]
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at e2 ⊢
  generalize ⅟(3 : K) = i_b at e3 ⊢
  generalize ⅟(5 : K) = i_c at e5 ⊢
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (-246*i_a^2*i_b*i_c + 82*i_a^2*i_c - 24*i_a*i_b
      + 41*i_a*i_c - 12*i_b) * e2 + (4*i_a^2*(41*i_a*i_c + 60*i_b*i_c - 12*i_b)) * e3
      + (-144*i_a^2*i_b^2) * e5
  · linear_combination (10*i_b) * e2
  · linear_combination (-7) * e3
  · linear_combination (i_b*(30*i_a^2*i_b*i_c - 2*i_a^2 - 120*i_a*i_b + 41*i_a - 60*i_b
      + 21)) * e2 + (4*i_a^2*i_b*(15*i_a*i_b*i_c - 3*i_a*i_b - i_a
      + 900*i_b^2*i_c - 180*i_b^2 - 15*i_b*i_c + 3*i_b + 21)) * e3 + (-36*i_a^2*i_b^3*(i_a
      + 60*i_b - 21)) * e5
  · linear_combination (-i_b*(10*i_a^2*i_c - 2*i_a^2 - 218*i_a*i_c + 43*i_a - 109*i_c + 22)) * e2
      + (-4*i_a^2*i_b*(i_a - 22)*(5*i_c - 1)) * e3 + (12*i_a^2*i_b^2*(i_a - 22)) * e5

noncomputable local instance invertibleFiveReal : Invertible (5 : ℝ) :=
  invertibleOfNonzero (by norm_num)

/-- Consistency bridge with `EwVevGaps.oneLoopB0`: `smBeta2 3 1 = EwVevGaps.oneLoopB0 2 6 (1/2)`. -/
theorem smBeta2_eq_ewVevGaps_oneLoopB0 :
    smBeta2 (3 : ℝ) 1 = QOU.StandardModel.EwVevGaps.oneLoopB0 (2 : ℝ) (12 * (1 / 2)) (1 / 2) := by
  rw [sm_oneLoop_betas_three_gen.2.1, QOU.StandardModel.EwVevGaps.b0_su2_sm]
  simp only [invOf_eq_inv]
  norm_num

/-- General Machacek–Vaughn 2-loop gauge-matter rational matrix entry `b_{ij}(nGen, nH)` (`i, j ∈ Fin 3`):
`- (34 / 3) C₂(G_i)² δ_{ij} + nGen ∑_f S₂^(i)(f) ((10 / 3) C₂(G_i) δ_{ij} + 2 C₂^(j)(f))
 + nH · S₂^(i)(H) ((2 / 3) C₂(G_i) δ_{ij} + 4 C₂^(j)(H))`. -/
def smC2Adjoint : ℕ → K
  | 0 => 0
  | 1 => 2
  | _ => 3

def multipletS2 : ℕ → SMMultiplet K → K
  | 0, m => s2U1 m
  | 1, m => s2SU2 m
  | _, m => s2SU3 m

def multipletC2 : ℕ → SMMultiplet K → K
  | 0, m => c2U1 m
  | 1, m => m.c2_su2
  | _, m => m.c2_su3

def smKron : ℕ → ℕ → K
  | 0, 0 => 1
  | 1, 1 => 1
  | 2, 2 => 1
  | _, _ => 0

def smTwoLoopTerm (i j : ℕ) (m : SMMultiplet K) : K :=
  multipletS2 i m * ((10 * ⅟(3 : K)) * smC2Adjoint i * smKron i j + 2 * multipletC2 j m)

def smTwoLoopBeta (nGen nH : K) (i j : ℕ) : K :=
  (-(34 * ⅟(3 : K))) * (smC2Adjoint i) ^ 2 * smKron i j +
    nGen * (smTwoLoopTerm i j (smQL (K := K)) +
      smTwoLoopTerm i j (smURc (K := K)) +
      smTwoLoopTerm i j (smDRc (K := K)) +
      smTwoLoopTerm i j (smLL (K := K)) +
      smTwoLoopTerm i j (smERc (K := K))) +
    nH * (multipletS2 i (smHiggs (K := K)) *
      ((2 * ⅟(3 : K)) * smC2Adjoint i * smKron i j + 4 * multipletC2 j (smHiggs (K := K))))

/-- **Exact 2-loop Machacek–Vaughn rational matrix `b_{ij}` of the Standard Model (`N_gen = 3, N_H = 1`):**
Derived directly from the Casimir/Dynkin data of `(Q_L, u_R^c, d_R^c, L_L, e_R^c, H)`:
`[[199/50, 27/10, 44/5], [9/10, 35/6, 12], [11/10, 9/2, -26]]`. -/
theorem sm_twoLoop_matrix_three_gen :
    smTwoLoopBeta (3 : K) 1 0 0 = 199 * ⅟(2 : K) * ⅟(5 : K) ^ 2 ∧
    smTwoLoopBeta (3 : K) 1 0 1 = 27 * ⅟(2 : K) * ⅟(5 : K) ∧
    smTwoLoopBeta (3 : K) 1 0 2 = 44 * ⅟(5 : K) ∧
    smTwoLoopBeta (3 : K) 1 1 0 = 9 * ⅟(2 : K) * ⅟(5 : K) ∧
    smTwoLoopBeta (3 : K) 1 1 1 = 35 * ⅟(2 : K) * ⅟(3 : K) ∧
    smTwoLoopBeta (3 : K) 1 1 2 = 12 ∧
    smTwoLoopBeta (3 : K) 1 2 0 = 11 * ⅟(2 : K) * ⅟(5 : K) ∧
    smTwoLoopBeta (3 : K) 1 2 1 = 9 * ⅟(2 : K) ∧
    smTwoLoopBeta (3 : K) 1 2 2 = -26 := by
  dsimp only [smTwoLoopBeta, smTwoLoopTerm, smC2Adjoint, smKron, smQL, smURc, smDRc, smLL, smERc,
    smHiggs, multipletS2, multipletC2, s2U1, s2SU2, s2SU3, c2U1]
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at e2 ⊢
  generalize ⅟(3 : K) = i_b at e3 ⊢
  generalize ⅟(5 : K) = i_c at e5 ⊢
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (i_c^2*(116640*i_a^7*i_b^4 - 1440*i_a^7 + 58320*i_a^6*i_b^4 - 720*i_a^6
      + 29160*i_a^5*i_b^4 - 360*i_a^5 - 114372*i_a^4*i_b^4 + 1412*i_a^4 - 22032*i_a^3*i_b^4
      + 364*i_a^3 - 11016*i_a^2*i_b^4 + 182*i_a^2 - 5508*i_a*i_b^4
      + 91*i_a - 2754*i_b^4 - 54)) * e2 + (-16*i_a^4*i_c^2*(3*i_b + 1)*(9*i_b^2
      + 1)*(180*i_a^4 - 199*i_a + 54)) * e3
  · linear_combination (9*i_a*i_c*(1440*i_a^6*i_b^2 - 160*i_a^6 + 720*i_a^5*i_b^2 - 80*i_a^5
      + 360*i_a^4*i_b^2 - 40*i_a^4 - 36*i_a^3*i_b^2 + 4*i_a^3 + 12*i_a^2 + 6*i_a + 3)) * e2
      + (-144*i_a^5*i_c*(20*i_a^3 - 3)*(3*i_b + 1)) * e3
  · linear_combination (-4*i_c*(2*i_a + 1)*(270*i_b^3 - 11)) * e2 + (176*i_a^2*i_c*(9*i_b^2
      + 3*i_b + 1)) * e3
  · linear_combination (3*i_a*i_c*(360*i_a^4*i_b^2 - 40*i_a^4
      + 180*i_a^3*i_b^2 - 20*i_a^3 - 18*i_a^2*i_b^2 + 2*i_a^2 + 6*i_a + 3)) * e2
      + (-24*i_a^4*i_c*(10*i_a^2 - 3)*(3*i_b + 1)) * e3
  · linear_combination (1008*i_a^5*i_b - 336*i_a^5 + 504*i_a^4*i_b - 168*i_a^4
      + 252*i_a^3*i_b - 84*i_a^3 + 126*i_a^2*i_b + 63*i_a*i_b + 136*i_b) * e2 + (-672*i_a^6) * e3
  · linear_combination (12) * e2 + (24*i_a) * e3
  · linear_combination (-i_a*i_c*(396*i_a^2*i_b^2 - 44*i_a^2 + 180*i_a*i_b^2 - 22*i_a
      + 90*i_b^2 - 11)) * e2 + (88*i_a^4*i_c*(3*i_b + 1)) * e3
  · linear_combination (9*i_a*(2*i_a + 1)) * e2
  · linear_combination (2*(153*i_b - 13)) * e2 + (-52*i_a) * e3

end SMData

end SMBetaFunctions

/-! ## Section 4: Tree-Level `sin²θ_W⁰ = 3 / 8` to `sin²θ_W(μ)` & `α_s(μ)` RG Identities -/

section WeinbergAndRGThresholds

section AlgebraicIdentities

variable {K : Type*} [CommRing K] [Invertible (2 : K)] [Invertible (3 : K)] [Invertible (5 : K)]

/-- Inverse electromagnetic coupling `(5 / 3) α₁⁻¹ + α₂⁻¹` in canonical `SU(5)` / `F = V₂ ⊕ W₃*`
normalization (`α_Y⁻¹ = (5 / 3) α₁⁻¹`), over any commutative ring with `2, 3, 5` invertible. -/
def invAlphaEMOf (invA1 invA2 : K) : K := 5 * ⅟(3 : K) * invA1 + invA2

/-- Weak mixing observable `sin²θ_W = α_EM / α₂ = α₂⁻¹ / α_EM⁻¹` (quotient via `Ring.inverse`). -/
noncomputable def sinSqThetaWOf (invA1 invA2 : K) : K :=
  invA2 * Ring.inverse (invAlphaEMOf invA1 invA2)

/-- **Tree-level / UV boundary identity (`#9216`):** When `α₁⁻¹ = α₂⁻¹` is a unit,
`sin²θ_W = 3 / 8` (`= 3 · ⅟2³`). -/
theorem weinberg_uv_three_eighths (invAUV : K) (hUV : IsUnit invAUV) :
    sinSqThetaWOf invAUV invAUV = 3 * ⅟(2 : K) ^ 3 := by
  unfold sinSqThetaWOf invAlphaEMOf
  have hU : IsUnit (5 * ⅟(3 : K) * invAUV + invAUV) := by
    have h : 5 * ⅟(3 : K) * invAUV + invAUV = ((2 : K) ^ 3 * ⅟(3 : K)) * invAUV := by
      have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
      linear_combination (-invAUV) * e3
    rw [h]
    exact (((isUnit_of_invertible (2 : K)).pow 3).mul (isUnit_of_invertible _)).mul hUV
  have ed := Ring.mul_inverse_cancel _ hU
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize Ring.inverse (5 * ⅟(3 : K) * invAUV + invAUV) = i_d at ed ⊢
  generalize ⅟(2 : K) = i_a at *
  generalize ⅟(3 : K) = i_b at *
  generalize ⅟(5 : K) = i_c at *
  · linear_combination (-(4*i_a^2 + 2*i_a + 1)*(15*invAUV*i_a^3*i_b*i_d + 3*invAUV*i_a^3*i_d
      + invAUV*i_d - 3*i_a^3)) * e2 + (-5*invAUV*i_a^3*i_d) * e3 + (24*i_a^6) * ed

/-- **All-orders Weinberg shift identity (holds at any loop order):**
`3 / 8 - sin²θ_W = (5 / 8) · (α₁⁻¹ - α₂⁻¹) / α_EM⁻¹`, for a unit `α_EM⁻¹`. -/
theorem weinberg_universal_shift_from_three_eighths (invA1 invA2 : K)
    (hEM : IsUnit (invAlphaEMOf invA1 invA2)) :
    3 * ⅟(2 : K) ^ 3 - sinSqThetaWOf invA1 invA2 =
      5 * ⅟(2 : K) ^ 3 * ((invA1 - invA2) * Ring.inverse (invAlphaEMOf invA1 invA2)) := by
  unfold sinSqThetaWOf
  have ed := Ring.mul_inverse_cancel _ hEM
  unfold invAlphaEMOf at ed ⊢
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize Ring.inverse (5 * ⅟(3 : K) * invA1 + invA2) = i_d at ed ⊢
  generalize ⅟(2 : K) = i_a at *
  generalize ⅟(3 : K) = i_b at *
  generalize ⅟(5 : K) = i_c at *
  · linear_combination ((4*i_a^2 + 2*i_a + 1)*(15*invA1*i_a^3*i_b*i_d + 3*invA2*i_a^3*i_d
      + invA2*i_d - 3*i_a^3)) * e2 + (5*invA1*i_a^3*i_d) * e3 + (-24*i_a^6) * ed

/-- 1-loop evolved inverse couplings `α_i⁻¹(t) = α_i⁻¹(0) + b_i · t` (`t = ln(μ_UV / μ) / (2π)`). -/
def runOneLoop1 (invA1_0 t : K) : K := invA1_0 + smBeta1 (3 : K) 1 * t
def runOneLoop2 (invA2_0 t : K) : K := invA2_0 + smBeta2 (3 : K) 1 * t
def runOneLoop3 (invA3_0 t : K) : K := invA3_0 + smBeta3 (3 : K) 1 * t

/-- **Georgi–Quinn–Weinberg 1-loop running identity from `sin²θ_W⁰ = 3 / 8`:**
Starting from `α₁⁻¹(0) = α₂⁻¹(0) = invAUV`, for every RG log-step `t` with `α_EM⁻¹(t)` a unit:
1. `α_EM⁻¹(t) = (8 / 3) invAUV + (11 / 3) t`;
2. `sin²θ_W(t) = 3 / 8 - (109 / 24) · t / α_EM⁻¹(t)`. -/
theorem georgi_quinn_weinberg_oneLoop_identity (invAUV t : K)
    (hEM : IsUnit (invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t))) :
    invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t) =
      8 * ⅟(3 : K) * invAUV + 11 * ⅟(3 : K) * t ∧
    sinSqThetaWOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t) =
      3 * ⅟(2 : K) ^ 3 - 109 * (⅟(2 : K) ^ 3 * ⅟(3 : K)) * t *
        Ring.inverse (invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t)) := by
  have hb := sm_oneLoop_betas_three_gen (K := K)
  have hem_eq : invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t) =
      8 * ⅟(3 : K) * invAUV + 11 * ⅟(3 : K) * t := by
    unfold invAlphaEMOf runOneLoop1 runOneLoop2
    rw [hb.1, hb.2.1]
    clear hb
    have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
    have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
    have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
    generalize ⅟(2 : K) = i_a at *
    generalize ⅟(3 : K) = i_b at *
    generalize ⅟(5 : K) = i_c at *
    · linear_combination (3*invAUV*i_b - invAUV - 95*t*i_a*i_b*i_c + 19*t*i_a*i_b
        + 11*t*i_b) * e2 + (-2*i_a*(15*invAUV*i_b*i_c - 3*invAUV*i_b + invAUV
        + 95*t*i_a*i_b*i_c - 19*t*i_a*i_b + 55*t*i_b*i_c - 11*t*i_b)) * e3
        + (6*i_a*i_b*(3*invAUV*i_b - invAUV + 19*t*i_a*i_b + 11*t*i_b)) * e5
  refine ⟨hem_eq, ?_⟩
  have hshift := weinberg_universal_shift_from_three_eighths
    (runOneLoop1 invAUV t) (runOneLoop2 invAUV t) hEM
  have hdiff : runOneLoop1 invAUV t - runOneLoop2 invAUV t = 109 * (⅟(3 : K) * ⅟(5 : K)) * t := by
    unfold runOneLoop1 runOneLoop2
    rw [hb.1, hb.2.1]
    clear hb hshift
    have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
    have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
    have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
    generalize ⅟(2 : K) = i_a at *
    generalize ⅟(3 : K) = i_b at *
    generalize ⅟(5 : K) = i_c at *
    · linear_combination (t*(218*i_a*i_b*i_c - 19*i_a*i_b - 41*i_a*i_c + 109*i_b*i_c)) * e2
        + (2*t*i_a^2*(95*i_b*i_c - 19*i_b - 41*i_c)) * e3 + (-114*t*i_a^2*i_b^2) * e5
  rw [hdiff] at hshift
  clear hb hdiff hem_eq
  generalize Ring.inverse (invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t)) = d at hshift ⊢
  generalize sinSqThetaWOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t) = S at hshift ⊢
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at *
  generalize ⅟(3 : K) = i_b at *
  generalize ⅟(5 : K) = i_c at *
  · linear_combination (-(S + 1635*t*d*i_a^3*i_b^2*i_c - 3*i_a^3)*(4*i_a^2 + 2*i_a + 1)) * e2
      + (-i_a^3*(8*S + 545*t*d*i_b*i_c - 24*i_a^3)) * e3 + (-109*t*d*i_a^3*i_b) * e5
      + (-24*i_a^3*i_b) * hshift

/-- **1-loop strong coupling `α₃⁻¹(t)` from unified boundary `α₁(0) = α₂(0) = α₃(0)`:**
`α₃⁻¹(t) = (3 / 8) α_EM⁻¹(t) - (67 / 8) t`. -/
theorem strong_coupling_oneLoop_from_unification (invAUV t : K) :
    runOneLoop3 invAUV t =
      3 * ⅟(2 : K) ^ 3 * invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t) -
        67 * ⅟(2 : K) ^ 3 * t := by
  have hb := sm_oneLoop_betas_three_gen (K := K)
  unfold runOneLoop3 runOneLoop1 runOneLoop2 invAlphaEMOf
  rw [hb.1, hb.2.1, hb.2.2.1]
  clear hb
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at *
  generalize ⅟(3 : K) = i_b at *
  generalize ⅟(5 : K) = i_c at *
  · linear_combination (-960*invAUV*i_a^6*i_b*i_c + 120*invAUV*i_a^6*i_b
      + 24*invAUV*i_a^6 - 480*invAUV*i_a^5*i_b*i_c + 60*invAUV*i_a^5*i_b
      + 12*invAUV*i_a^5 - 240*invAUV*i_a^4*i_b*i_c + 30*invAUV*i_a^4*i_b + 6*invAUV*i_a^4
      + 15*invAUV*i_a^3*i_b - 5*invAUV*i_a^3 - 4*invAUV*i_a^2 - 2*invAUV*i_a - invAUV
      + 2280*t*i_a^7*i_b*i_c - 456*t*i_a^7*i_b
      + 9180*t*i_a^6*i_b*i_c - 228*t*i_a^6*i_b - 536*t*i_a^6
      + 4590*t*i_a^5*i_b*i_c - 114*t*i_a^5*i_b - 268*t*i_a^5
      + 2295*t*i_a^4*i_b*i_c - 57*t*i_a^4*i_b - 134*t*i_a^4 - 11*t*i_a^3 + 28*t*i_a^2 + 14*t*i_a
      + 7*t) * e2 + (-16*i_a^4*(75*invAUV*i_a^3*i_b*i_c - 15*invAUV*i_a^3*i_b - 3*invAUV*i_a^3
      + invAUV - 285*t*i_a^4*i_b*i_c + 57*t*i_a^4*i_b + 67*t*i_a^3 - 7*t)) * e3
      + (48*i_a^4*i_b*(15*invAUV*i_a^3*i_b
      + 3*invAUV*i_a^3 - invAUV - 57*t*i_a^4*i_b - 67*t*i_a^3 + 7*t)) * e5

/-- **Minimal-SM 1-loop coupling-triangle RG invariant:**
`smTriangleInv = 115 α₁⁻¹ - 333 α₂⁻¹ + 218 α₃⁻¹` (`= 30 · ((b₂ - b₃)α₁⁻¹ + (b₃ - b₁)α₂⁻¹ + (b₁ - b₂)α₃⁻¹)`). -/
def smTriangleInv (invA1 invA2 invA3 : K) : K :=
  115 * invA1 - 333 * invA2 + 218 * invA3

private theorem smTriangleInv_run_aux (invA1_0 invA2_0 invA3_0 t : K) :
    smTriangleInv (runOneLoop1 invA1_0 t) (runOneLoop2 invA2_0 t) (runOneLoop3 invA3_0 t) =
      smTriangleInv invA1_0 invA2_0 invA3_0 := by
  have hb := sm_oneLoop_betas_three_gen (K := K)
  unfold smTriangleInv runOneLoop1 runOneLoop2 runOneLoop3
  rw [hb.1, hb.2.1, hb.2.2.1]
  clear hb
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(2 : K) = i_a at *
  generalize ⅟(3 : K) = i_b at *
  generalize ⅟(5 : K) = i_c at *
  · linear_combination (t*(45780*i_a*i_b*i_c - 6327*i_a*i_b - 4715*i_a*i_c + 1526)) * e2
      + (2*t*i_a*(31635*i_a*i_b*i_c - 6327*i_a*i_b - 4715*i_a*i_c + 1526)) * e3
      + (-6*t*i_a*i_b*(6327*i_a*i_b - 1526)) * e5

/-- `smTriangleInv` is **identically constant along every 1-loop SM RG trajectory** (regardless of
boundary conditions), equals `69 α_EM⁻¹ - 402 α₂⁻¹ + 218 α₃⁻¹`, and vanishes if and only if the
three 1-loop lines meet at a common scale `t*`. -/
theorem smTriangleInv_oneLoop_rg_invariant (invA1_0 invA2_0 invA3_0 t : K) :
    smTriangleInv (runOneLoop1 invA1_0 t) (runOneLoop2 invA2_0 t) (runOneLoop3 invA3_0 t) =
      smTriangleInv invA1_0 invA2_0 invA3_0 ∧
    smTriangleInv invA1_0 invA2_0 invA3_0 =
      69 * invAlphaEMOf invA1_0 invA2_0 - 402 * invA2_0 + 218 * invA3_0 := by
  refine ⟨smTriangleInv_run_aux invA1_0 invA2_0 invA3_0 t, ?_⟩
  unfold smTriangleInv invAlphaEMOf
  linear_combination (-115 * invA1_0) * (mul_invOf_self (3 : K))

private theorem unification_aux12 [Invertible (109 : K)] (invA1 invA2 : K) :
    runOneLoop1 invA1 ((invA2 - invA1) * (15 * ⅟(109 : K))) =
      runOneLoop2 invA2 ((invA2 - invA1) * (15 * ⅟(109 : K))) := by
  have hb := sm_oneLoop_betas_three_gen (K := K)
  unfold runOneLoop1 runOneLoop2
  rw [hb.1, hb.2.1]
  clear hb
  have e9 : (109 : K) * ⅟(109 : K) = 1 := mul_invOf_self _
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(109 : K) = i_e at *
  generalize ⅟(2 : K) = i_a at *
  generalize ⅟(3 : K) = i_b at *
  generalize ⅟(5 : K) = i_c at *
  · linear_combination (-(invA1 - invA2)*(3270*i_e*i_a*i_b*i_c - 285*i_e*i_a*i_b
      - 615*i_e*i_a*i_c + 1)) * e9
      + (-109*i_e*(invA1 - invA2)*(3270*i_e*i_a*i_b*i_c - 285*i_e*i_a*i_b - 615*i_e*i_a*i_c
      + 1)) * e2 + (-218*i_e*i_a*(invA1 - invA2)*(1425*i_e*i_a*i_b*i_c - 285*i_e*i_a*i_b
      - 615*i_e*i_a*i_c + 1)) * e3 + (654*i_e*i_a*i_b*(invA1 - invA2)*(285*i_e*i_a*i_b - 1)) * e5

private theorem unification_aux23 [Invertible (109 : K)] (invA1 invA2 invA3 : K)
    (htri : smTriangleInv invA1 invA2 invA3 = 0) :
    runOneLoop2 invA2 ((invA2 - invA1) * (15 * ⅟(109 : K))) =
      runOneLoop3 invA3 ((invA2 - invA1) * (15 * ⅟(109 : K))) := by
  have hb := sm_oneLoop_betas_three_gen (K := K)
  unfold runOneLoop2 runOneLoop3
  rw [hb.2.1, hb.2.2.1]
  clear hb
  unfold smTriangleInv at htri
  have e9 : (109 : K) * ⅟(109 : K) = 1 := mul_invOf_self _
  have e2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self _
  have e3 : (3 : K) * ⅟(3 : K) = 1 := mul_invOf_self _
  have e5 : (5 : K) * ⅟(5 : K) = 1 := mul_invOf_self _
  generalize ⅟(109 : K) = i_e at *
  generalize ⅟(2 : K) = i_a at *
  generalize ⅟(3 : K) = i_b at *
  generalize ⅟(5 : K) = i_c at *
  · linear_combination (-3*i_e*i_a*i_b) * htri + (-630*invA1*i_e*i_a*i_b + 105*invA1*i_e
      + 630*invA2*i_e*i_a*i_b - 105*invA2*i_e - invA2 + invA3) * e9
      + (109*i_e*(105*invA1*i_e - 105*invA2*i_e - invA2 + invA3)) * e2
      + (218*i_e*i_a*(105*invA1*i_e - 105*invA2*i_e - invA2 + invA3)) * e3

/-- **Exact criterion for single-step 1-loop SM gauge unification:**
There exists a log-scale `t` at which `runOneLoop1 invA1 t = runOneLoop2 invA2 t = runOneLoop3 invA3 t`
if and only if `smTriangleInv invA1 invA2 invA3 = 0`.
Over any commutative ring in which `2, 3, 5, 109` are invertible (the meeting scale is
`t* = (15 / 109)(α₂⁻¹ - α₁⁻¹)`). -/
theorem sm_oneLoop_unification_iff_triangle_zero [Invertible (109 : K)] (invA1 invA2 invA3 : K) :
    (∃ t : K, runOneLoop1 invA1 t = runOneLoop2 invA2 t ∧
      runOneLoop2 invA2 t = runOneLoop3 invA3 t) ↔
      smTriangleInv invA1 invA2 invA3 = 0 := by
  constructor
  · rintro ⟨t, h12, h23⟩
    have hinv := smTriangleInv_run_aux invA1 invA2 invA3 t
    rw [← hinv, h12, h23]
    unfold smTriangleInv
    ring
  · intro htri
    exact ⟨_, unification_aux12 invA1 invA2, unification_aux23 invA1 invA2 invA3 htri⟩

end AlgebraicIdentities

section OrderedThresholdBounds

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

noncomputable local instance invertibleFiveOfOrdered : Invertible (5 : F) :=
  invertibleOfNonzero (by norm_num)

/-- **Honest minimal-SM single-step `α_s(M_Z)` bound:**
Whenever `23862 α_EM⁻¹ > 2834000` (that is `α_EM⁻¹ > 2834000 / 23862 ≈ 118.8`, a threshold derived
from the one-loop coefficients), `(231 / 1000) α_EM⁻¹ < α₂⁻¹`, and single-step 1-loop unification
holds (`smTriangleInv = 0`), `α₃⁻¹ > 13` (so `α_s = 1 / α₃⁻¹ < 1 / 13`), proving algebraically why
single-step minimal-SM running without intermediate thresholds undershoots `α_s(M_Z) ≈ 3 / 25`.
No measured value enters the statement; the measured `α_EM⁻¹(M_Z)` is compared against the
threshold outside the proof (owner ruling 2026-12-13, bean `qou-r127`). -/
theorem sm_oneLoop_invAlpha3_gt_thirteen_of_msbar_window
    (invA1 invA2 invA3 : F)
    (hEM_lo : 2834000 < 23862 * invAlphaEMOf invA1 invA2)
    (hW_lo : (231 / 1000 : F) * invAlphaEMOf invA1 invA2 < invA2)
    (htri : smTriangleInv invA1 invA2 invA3 = 0) :
    13 < invA3 := by
  have hrel := (smTriangleInv_oneLoop_rg_invariant invA1 invA2 invA3 0).2
  rw [htri] at hrel
  -- `0 = 69 * invEM - 402 * invA2 + 218 * invA3`, so `218 * invA3 = 402 * invA2 - 69 * invEM`
  linarith

/-- **Honest low-threshold Weinberg bound (`t ∈ (0, 1)`, covering `μ_UV / M_Z = (q₀² - 1)⁻⁴`):**
Since `-4 ln(q₀² - 1) < 2π` corresponds to `0 < t < 1`, starting from `sin²θ_W⁰ = 3 / 8` with
`108 α_EM⁻¹(t) ≥ 10900` (that is `α_EM⁻¹(t) ≥ 10900 / 108 ≈ 100.9`, a threshold derived from the
one-loop coefficients) keeps `sin²θ_W(t) > 33 / 100`, proving that a single 4-hop ratio
`(q₀² - 1)⁻⁴` cannot reach `sin²θ_W ≈ 231 / 1000` without higher-power UV/Bring running (`t > 5`).
No measured value enters the statement (owner ruling 2026-12-13, bean `qou-r127`). -/
theorem sweedler_low_threshold_weinberg_gt_thirtyThree_hundredths_of_unit_log
    (invAUV t : F) (ht_pos : 0 < t) (ht_lt1 : t < 1)
    (hEM_lo : 10900 ≤ 108 * invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t)) :
    (33 / 100 : F) < sinSqThetaWOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t) := by
  set invEM := invAlphaEMOf (runOneLoop1 invAUV t) (runOneLoop2 invAUV t)
  have hEM_pos : 0 < invEM := by linarith
  have hgqw := (georgi_quinn_weinberg_oneLoop_identity invAUV t
    (isUnit_iff_ne_zero.mpr hEM_pos.ne')).2
  rw [hgqw]
  simp only [invOf_eq_inv, Ring.inverse_eq_inv']
  have hform : 109 * ((2 : F)⁻¹ ^ 3 * (3 : F)⁻¹) * t * invEM⁻¹ = (109 / 24 : F) * t / invEM := by
    ring
  -- `(109/24) t / α⁻¹ < 9/200 = 3/8 - 33/100`, since `(9/200) α⁻¹ ≥ (9/200)(10900/108) = 109/24`
  have hdiv : (109 / 24 : F) * t / invEM < 9 / 200 := by
    rw [div_lt_iff₀ hEM_pos]
    linarith
  linarith

end OrderedThresholdBounds

end WeinbergAndRGThresholds

end QOU.StandardModel.EWSweedlerRG
