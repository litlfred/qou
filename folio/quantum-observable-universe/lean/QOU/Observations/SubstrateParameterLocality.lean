import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Substrate Parameter Locality and Varying-Constants Co-Variation (`qou-1u7x`, `qou-cweq`, `ovud`, `i5p0`, `qou-cgbd`)

Formalizes the algebraic identities underlying:
1. **`qou-1u7x` (`conj:substrate-parameter-locality`)**: The substrate parameter
   `q₀` is an observed-local calibration parameter (pinned by CAL-2 / proton mass),
   not derived from a parameter-free equation. Under any slow spatial or cosmological
   perturbation `δ(ln q₀)`, all `q`-dependent dimensionless observables `O_i(q)`
   co-vary with locked logarithmic sensitivities `κ_i(q₀) := d ln O_i / d ln q |_{q₀}`:
   * Leading mass-ratio scaling `O_μ(q) ∝ ℏ_q⁻² = (1 − q⁻¹)⁻²` has logarithmic
     sensitivity `κ_μ(q) = −2 / (q − 1) = −2 c_q(q)` (`≈ −18.185` at `q₀`).
   * Quantum-integer fine-structure channel `O_α(q) ∝ [3]_q⁻¹ = (q² + 1 + q⁻²)⁻¹`
     has logarithmic sensitivity `κ_α^{[3]}(q) = −2(q² − q⁻²) / (q² + 1 + q⁻²)`
     (`≈ −0.276` at `q₀`), and for `[2]_q⁻¹ = (q + q⁻¹)⁻¹`,
     `κ_α^{[2]}(q) = −(q − q⁻¹) / (q + q⁻¹)` (`≈ −0.104` at `q₀`).
   * Eliminating the unobservable perturbation `δ(ln q₀)` yields a parameter-free,
     falsifiable co-variation slope `R_{μ/α} = κ_μ(q₀) / κ_α(q₀)` (`+65.83` for `[3]_q`,
     `+174.92` for `[2]_q`) testable against Webb et al. quasar `Δα/α` and `H₂/NH₃`
     `Δμ/μ` bounds.
2. **`qou-cweq`**: The contact-affine speed-of-light ratio `c_q = q⁻¹ / (1 − q⁻¹)`
   equals `1 / (q − 1)`, and its relative shift between two anchors `q_p, q_μ`
   satisfies `(c_q(q_p) − c_q(q_μ)) / c_q(q_p) = (q_μ − q_p) / (q_μ − 1)`.
3. **`ovud`**: Algebraically, `[3]_q! / q³` in `F_Bor(q)` satisfies the exact
   Laurent-polynomial identity `[3]_q [2]_q [1]_q = q³ (1 + 2 q⁻² + 2 q⁻⁴ + q⁻⁶)`
   over any commutative ring with `q · qi = 1` (while selecting `k = -3` among
   admissible `q^k [3]_q!` normalisers is stated as asserted, not derived, per
   owner ruling 2026-11-21 in `docs/coordination/owner-rulings.md`).
4. **`i5p0`**: Any homogeneous `1 / ℏ_q` enhancement `F̃_q(K) = ℏ_q⁻¹ · F_0(K)`
   (such as `log Φ_q(z) ~ Li₂(z) / ℏ_q`) cancels identically in a homogeneous
   per-braid lepton ratio `F̃_q(K_μ) / F̃_q(K_e) = F_0(K_μ) / F_0(K_e)`.

-- Ref: [leitner2026] conj:substrate-parameter-locality
-/

namespace QOU.Observations

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- **Bean `ovud`: `/q³` in `F_Bor` is an exact Laurent-polynomial balancing.**
Over any commutative ring `R` with `q * qi = 1` (`qi = q⁻¹`), the balanced
quantum factorial `[3]_q! = (q² + 1 + qi²) * (q + qi) * 1` satisfies
`[3]_q! = q³ * (1 + 2 * qi² + 2 * qi⁴ + qi⁶)` identically. -/
theorem qfact3_eq_q3_mul_laurent_balancing (q qi : R) (hqi : q * qi = 1) :
    (q ^ 2 + 1 + qi ^ 2) * (q + qi) =
      q ^ 3 * (1 + 2 * qi ^ 2 + 2 * qi ^ 4 + qi ^ 6) := by
  linear_combination
    (-q ^ 2 * qi ^ 5 - 2 * q ^ 2 * qi ^ 3 - 2 * q ^ 2 * qi
      - q * qi ^ 4 - 2 * q * qi ^ 2 - q - qi ^ 3 - qi) * hqi

/-- Expanded symmetric Laurent form of `[3]_q! = q³ + 2q + 2q⁻¹ + q⁻³`. -/
theorem qfact3_expanded_laurent (q qi : R) (hqi : q * qi = 1) :
    (q ^ 2 + 1 + qi ^ 2) * (q + qi) = q ^ 3 + 2 * q + 2 * qi + qi ^ 3 := by
  linear_combination (q + qi) * hqi

/-- Division-free form of the contact-affine ratio identity `c_q = q⁻¹ / (1 − q⁻¹) = 1 / (q − 1)`:
`qi * (q - 1) = 1 * (1 - qi)` whenever `q * qi = 1`. -/
theorem cq_hbarQ_cross_identity (q qi : R) (hqi : q * qi = 1) :
    qi * (q - 1) = 1 - qi := by
  linear_combination hqi

end CommRingIdentities

section RingIdentities

/-! The sensitivities below are stated over any commutative ring, with `1 / x` read as
`Ring.inverse x` and unit hypotheses in place of `≠ 0` (over a field the two agree:
`Ring.inverse_eq_inv'`, `IsUnit ↔ ≠ 0`). -/

variable {F : Type*} [CommRing F]

/-- The ring inverse is an involution on units. -/
private theorem inverse_inverse' {a : F} (ha : IsUnit a) : Ring.inverse (Ring.inverse a) = a := by
  obtain ⟨u, rfl⟩ := ha
  simp [Ring.inverse_unit]

/-- `Ring.inverse` commutes with negation (both sides are `0` off the units). -/
private theorem inverse_neg' (x : F) : Ring.inverse (-x) = -Ring.inverse x := by
  by_cases hx : IsUnit x
  · obtain ⟨u, rfl⟩ := hx
    rw [← Units.val_neg, Ring.inverse_unit, Ring.inverse_unit]
    simp
  · rw [Ring.inverse_non_unit _ hx, Ring.inverse_non_unit _ (by rwa [IsUnit.neg_iff]), neg_zero]

/-- Contact-affine speed-of-light ratio `c_q(q) = 1 / (q − 1)`. -/
noncomputable def cq (q : F) : F := Ring.inverse (q - 1)

/-- Leading mass-ratio logarithmic sensitivity `κ_μ(q) = d ln(ℏ_q⁻²) / d ln q = −2 / (q − 1)`. -/
noncomputable def kappaMu (q : F) : F := -2 * Ring.inverse (q - 1)

/-- Fine-structure logarithmic sensitivity for `[3]_q = q² + 1 + q⁻²`:
`κ_α^{[3]}(q) = −2(q² − q⁻²) / (q² + 1 + q⁻²)`. -/
noncomputable def kappaAlpha3 (q qi : F) : F :=
  -2 * (q ^ 2 - qi ^ 2) * Ring.inverse (q ^ 2 + 1 + qi ^ 2)

/-- Fine-structure logarithmic sensitivity for `[2]_q = q + q⁻¹`:
`κ_α^{[2]}(q) = −(q − q⁻¹) / (q + q⁻¹)`. -/
noncomputable def kappaAlpha2 (q qi : F) : F :=
  -(q - qi) * Ring.inverse (q + qi)

/-- **Bean `qou-cweq`: Exact anchor-shift identity for `c_q`.**
Between any two substrate pins `q_p, q_μ` with `q_p − 1`, `q_μ − 1` units, the relative shift in
`c_q` is `(c_q(q_p) − c_q(q_μ)) / c_q(q_p) = (q_μ − q_p) / (q_μ − 1)`. -/
theorem cq_anchor_relative_shift (qp qmu : F) (hp : IsUnit (qp - 1)) (hmu : IsUnit (qmu - 1)) :
    (cq qp - cq qmu) * Ring.inverse (cq qp) = (qmu - qp) * Ring.inverse (qmu - 1) := by
  unfold cq
  rw [inverse_inverse' hp]
  have e1 := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ hmu
  grind

/-- **Bean `qou-1u7x`: Mass-ratio sensitivity equals `−2 · c_q(q)`.** -/
theorem kappaMu_eq_neg_two_cq (q : F) :
    kappaMu q = -2 * cq q := by
  unfold kappaMu cq
  ring

/-- **Bean `qou-1u7x`: Parameter-free linear-response co-variation law.**
If two observables respond to a local perturbation `δq = δ(ln q₀)` via
`δO₁ = κ₁ · δq` and `δO₂ = κ₂ · δq` with `δq` a unit, then the unobservable
perturbation `δq` cancels identically: `δO₁ / δO₂ = κ₁ / κ₂`. -/
theorem linear_response_covariation_eliminates_dq
    (kappa1 kappa2 dq : F) (hdq : IsUnit dq) :
    (kappa1 * dq) * Ring.inverse (kappa2 * dq) = kappa1 * Ring.inverse kappa2 := by
  rw [Ring.mul_inverse_rev]
  have e := Ring.mul_inverse_cancel _ hdq
  grind

/-- **Bean `qou-1u7x`: Closed-form co-variation slope `R_{μ/α}^{[3]}(q)`.** -/
theorem covariation_ratio_alpha3 (q qi : F)
    (h2 : IsUnit (2 : F)) (hq1 : IsUnit (q - 1)) (hdiff : IsUnit (q ^ 2 - qi ^ 2))
    (hq3 : IsUnit (q ^ 2 + 1 + qi ^ 2)) :
    kappaMu q * Ring.inverse (kappaAlpha3 q qi) =
      (q ^ 2 + 1 + qi ^ 2) * Ring.inverse ((q - 1) * (q ^ 2 - qi ^ 2)) := by
  unfold kappaMu kappaAlpha3
  simp only [Ring.mul_inverse_rev, inverse_neg', inverse_inverse' hq3]
  have e1 := Ring.mul_inverse_cancel _ hq1
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ hdiff
  grind

/-- **Bean `qou-1u7x`: Closed-form co-variation slope `R_{μ/α}^{[2]}(q)`.** -/
theorem covariation_ratio_alpha2 (q qi : F)
    (hq1 : IsUnit (q - 1)) (hdiff : IsUnit (q - qi)) (hq2 : IsUnit (q + qi)) :
    kappaMu q * Ring.inverse (kappaAlpha2 q qi) =
      2 * (q + qi) * Ring.inverse ((q - 1) * (q - qi)) := by
  unfold kappaMu kappaAlpha2
  simp only [Ring.mul_inverse_rev, inverse_neg', inverse_inverse' hq2]
  have e1 := Ring.mul_inverse_cancel _ hq1
  have e3 := Ring.mul_inverse_cancel _ hdiff
  grind

/-- **Bean `i5p0`: Homogeneous `1 / ℏ_q` enhancement cancels in lepton mass ratios.**
If a per-braid tower functional scales homogeneously as `F̃_q(K) = h⁻¹ · F_0(K)`
with `h` a unit, then `F̃_q(K_μ) / F̃_q(K_e) = F_0(K_μ) / F_0(K_e)`.
Hence a `1 / ℏ_q` prefactor shared by both numerator and denominator cannot
generate the `1 / ℏ_q² ≈ 101.86` scale separation between `m_μ` and `m_e`. -/
theorem homogeneous_hbar_scaling_cancels (h F_mu F_e : F) (hh : IsUnit h) :
    (Ring.inverse h * F_mu) * Ring.inverse (Ring.inverse h * F_e) = F_mu * Ring.inverse F_e := by
  rw [Ring.mul_inverse_rev, inverse_inverse' hh]
  have e := Ring.mul_inverse_cancel _ hh
  grind

end RingIdentities

section RealBounds

/-- **Bean `qou-1u7x`: Same-sign positive co-variation slope on `q > 1`.**
In the QOU regime `1 < q`, both `κ_μ(q) < 0` and `κ_α^{[2]}(q, q⁻¹) < 0`, so
their co-variation ratio `R_{μ/α}^{[2]}(q) = κ_μ(q) / κ_α^{[2]}(q, q⁻¹)` is
strictly positive: any spatial or cosmological drift `δq₀` shifts `m_μ/m_e`
(and `m_p/m_e`) and `α_EM` with the **same sign**. -/
theorem covariation_ratio_alpha2_pos_of_gt_one (q : ℝ) (hq : 1 < q) :
    0 < kappaMu q / kappaAlpha2 q q⁻¹ := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq1 : 0 < q - 1 := sub_pos.mpr hq
  have hqi_lt_one : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hdiff : 0 < q - q⁻¹ := by linarith
  have hsum : 0 < q + q⁻¹ := by positivity
  have h_eq := covariation_ratio_alpha2 q q⁻¹ (ne_of_gt hq1).isUnit (ne_of_gt hdiff).isUnit
    (ne_of_gt hsum).isUnit
  simp only [Ring.inverse_eq_inv'] at h_eq
  rw [div_eq_mul_inv, h_eq]
  positivity

end RealBounds

end QOU.Observations
