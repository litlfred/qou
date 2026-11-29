/-
# The E₀ tower factor from the worldline Legendre transform

Bean `qou-y3bm`. **Owner choice 2026-11-29 (option A):** the tower factor `1/(1 - ℏ_q²)` in
`qbeta_e0.canonical` stays canonical BY RULING; the derivation routes "fibre iterate (P)" and
"tangent algebra on O(U(1))" (`E0TowerCandidateDefinitions.lean`) are recorded, not adopted.
Owner steer, same day, verbatim: *"Go back to the lagrangian definition of energy through th
legondra transformation"*. This file is that route.

## The corpus's Legendre energy (on main, `QOU.Core.CategoricalHamiltonianLegendre`)

The worldline Lagrangian on the `D_∇` causal cone is `L(v) = -m c_q √(c_q² - v²)`,
`c_q = 1/(q-1)` (derived from the cone, `AffineCausalityCone`, PR #9402), with momentum
`p = ∂L/∂v` and Legendre energy `E(v) = p v - L(v) = m c_q²/√(1 - v²/c_q²)`. At rest
`E(0) = m c_q²`, and `E₀⁽⁰⁾ = E(0)·ℏ_q = E(0)/t_P` with `t_P = q/(q-1)` the Planck tick
(`three_unit_chart_bridge`): order-zero `E₀` is the rest Legendre energy per Planck tick.

## Proved here (sorry-free)

1. `spaceWeight_beta_eq_timeWeight` — the Dirac operator's spatial weight `q⁻¹`, read as a
   velocity, has `β = v/c_q = 1 - q⁻¹ = ℏ_q`, the Dirac operator's Reeb (time) weight; and
   it lies inside the cone (`spaceWeight_in_cone`).
2. `energy_div_neg_lagrangian` — for every `|v| < c_q` and `m ≠ 0`,
   `E(v)/(-L(v)) = 1/(1 - β²)`. The mass cancels, so no inertial-mass identification
   (`BraidBoostInertialEquivalence`, bean `qou-2k68`) is needed for the RATIO.
3. `towerFactor_eq_energy_div_neg_lagrangian` — at `v = q⁻¹` this is exactly the ruled factor
   `(1 - ℏ_q²)⁻¹`.
4. `momentum_velocity_div_neg_lagrangian` and `jetLevels_tsum` — the Legendre split
   `E = (-L) + p v` is the tower split: `(-L)` is order zero (ratio `1`), and
   `p v/(-L) = β²/(1-β²) = Σ_{n≥1} β^{2n}`. At `β = ℏ_q` every jet level `n ≥ 1` has
   amplitude exactly `1` and ratio `ℏ_q²`, which are the two premises
   `E0TowerCandidateDefinitions.lean` had to put in by hand.
5. `energy_ratio_rest` — the boost alone gives `E(v)/E(0) = 1/√(1 - β²)`, which is NOT the
   ruled factor for `0 < β < 1` (`sqrtFactor_ne_ruled`). The ruled factor is its square,
   `(E(v)/E(0))² = 1/(1-β²)` (`energy_ratio_rest_sq`), i.e. the mass-shell `E²/(m c_q²)²`.
6. `LegendreTowerReading` (named hypothesis, NOT asserted) — if the tower `E₀` is the
   electron's Legendre energy at `v = q⁻¹` per PROPER Planck tick `t_P·√(1-β²)`, then
   `E₀^tower = E₀⁽⁰⁾/(1 - ℏ_q²)` (`LegendreTowerReading.tower_eq`). The variant with the
   coordinate tick (`LegendreCoordTickReading`) gives `E₀⁽⁰⁾/√(1-ℏ_q²)` instead.

## Upstream questions also settled here

* `no_rational_sqrt_hbar` — no rational function of `q` squares to `ℏ_q = (q-1)/q`. Every
  Reeb normalisation in the corpus (`ℏ_q`, `t_P`, `c_q`, `q⁻¹`, `h`, `[k]_q`, the unit circuit)
  lies in `ℚ(q)`, so none of them can be the filament length `L_q = √ℏ_q` that makes
  `λ₁ = ℏ_q/L_q² = 1` (bean `qou-mc6a`). In the Legendre reading no `L_q` occurs.
* `reebDirection_factor` — with the Dirac split `D_∇ = q⁻¹∇_hor + ℏ_q ι_ξ∇`, a jet step along
  the Reeb direction costs `ℏ_q²` and along a horizontal one `q⁻²`. The Reeb direction alone
  gives the ruled factor; each horizontal direction contributes `1/(1-q⁻²)` (`horizontal_factor_gt`,
  `> 5` at `q ≤ 1.1`), so the ruled factor is the rank-one Reeb part, not `O(SU(2))`'s rank three.

## Scope

Items 1–5 and the two `no_*`/factor lemmas are mathematics. What is NOT derived: that the
electron's worldline moves at `v = q⁻¹` (one horizontal step per Reeb circuit) and that the
energy is counted per proper tick. Both are fields of `LegendreTowerReading`, a named
hypothesis with no instance here. Choosing them because they reproduce the ruled factor would
be selection against the target; they are recorded so the owner can rule on them.
-/
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.Polynomial.RingDivision

namespace QOU.QBeta.E0TowerLegendre

open QOU.Core.CategoricalHamiltonianLegendre

/-! ## 1. The Dirac space weight as a velocity -/

theorem spaceWeight_beta_eq_timeWeight {K : Type*} [Field K] {q : K} (hq0 : q ≠ 0)
    (hq1 : q ≠ 1) : diracSpaceWeight q / lightconeSpeed q = diracTimeWeight q := by
  have hsub : q - 1 ≠ 0 := sub_ne_zero.mpr hq1
  unfold diracSpaceWeight lightconeSpeed diracTimeWeight
  field_simp

theorem spaceWeight_in_cone {q : ℝ} (hq : 1 < q) : |q⁻¹| < lightconeSpeed q := by
  have hq0 : 0 < q := by linarith
  have hs : 0 < q - 1 := by linarith
  rw [abs_of_pos (inv_pos.mpr hq0)]
  unfold lightconeSpeed
  rw [one_div]
  exact inv_strictAnti₀ hs (by linarith)

/-! ## 2. `E/(-L) = 1/(1 - β²)` -/

theorem energy_div_neg_lagrangian (m q v : ℝ) (hm : m ≠ 0) (hq : 1 < q)
    (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m q v / (-worldlineLagrangian m q v)
      = 1 / (1 - (v / lightconeSpeed q) ^ 2) := by
  have hc : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hrt : 0 < Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) := Real.sqrt_pos.mpr hcone
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.sq_sqrt hcone.le
  rw [worldlineEnergy_eq m q v hq hv]
  unfold worldlineLagrangian
  have hc' : lightconeSpeed q ≠ 0 := hc.ne'
  have h1 : 1 - (v / lightconeSpeed q) ^ 2 = (lightconeSpeed q ^ 2 - v ^ 2) / lightconeSpeed q ^ 2 := by
    field_simp
  rw [h1]
  generalize Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) = S at hrt hsq ⊢
  rw [← hsq]
  field_simp

/-- **The ruled tower factor is `E/(-L)` at `v = q⁻¹`.** -/
theorem towerFactor_eq_energy_div_neg_lagrangian (m q : ℝ) (hm : m ≠ 0) (hq : 1 < q) :
    worldlineEnergy m q q⁻¹ / (-worldlineLagrangian m q q⁻¹) = (1 - (1 - 1 / q) ^ 2)⁻¹ := by
  rw [energy_div_neg_lagrangian m q q⁻¹ hm hq (spaceWeight_in_cone hq)]
  have hq0 : q ≠ 0 := by positivity
  have hb := spaceWeight_beta_eq_timeWeight hq0 (ne_of_gt hq)
  unfold diracSpaceWeight diracTimeWeight at hb
  rw [hb, one_div, one_div]

/-! ## 3. The Legendre split is the tower split -/

theorem momentum_velocity_div_neg_lagrangian (m q v : ℝ) (hm : m ≠ 0) (hq : 1 < q)
    (hv : |v| < lightconeSpeed q) :
    worldlineMomentum m q v * v / (-worldlineLagrangian m q v)
      = (v / lightconeSpeed q) ^ 2 / (1 - (v / lightconeSpeed q) ^ 2) := by
  have h := energy_div_neg_lagrangian m q v hm hq hv
  have hc : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hrt : 0 < Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) := Real.sqrt_pos.mpr hcone
  have hL : -worldlineLagrangian m q v ≠ 0 := by
    unfold worldlineLagrangian
    have : m * lightconeSpeed q * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 :=
      mul_ne_zero (mul_ne_zero hm hc.ne') hrt.ne'
    intro h0; apply this; linarith
  have hb : (v / lightconeSpeed q) ^ 2 < 1 := by
    rw [div_pow, div_lt_one (by positivity)]; linarith
  have hE : worldlineEnergy m q v = worldlineMomentum m q v * v + -worldlineLagrangian m q v := by
    unfold worldlineEnergy; ring
  have hsplit : worldlineMomentum m q v * v / (-worldlineLagrangian m q v)
      = worldlineEnergy m q v / (-worldlineLagrangian m q v) - 1 := by
    rw [hE, add_div, div_self hL]; ring
  rw [hsplit, h]
  have : 1 - (v / lightconeSpeed q) ^ 2 ≠ 0 := by linarith
  field_simp
  ring

/-- `Σ_{n≥1} x^n = x/(1 - x)` with `x = β²`: every jet level has amplitude `1`. -/
theorem jetLevels_tsum {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    ∑' n : ℕ, x ^ (n + 1) = x / (1 - x) := by
  have e : ∀ n : ℕ, x ^ (n + 1) = x * x ^ n := fun n => by ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one hx0 hx1]
  ring

/-! ## 4. The boost alone gives the square root -/

theorem energy_ratio_rest (m q v : ℝ) (hm : m ≠ 0) (hq : 1 < q)
    (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m q v / worldlineEnergy m q 0
      = 1 / Real.sqrt (1 - v ^ 2 / lightconeSpeed q ^ 2) := by
  have hc : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  rw [worldlineEnergy_lorentz_gamma m q v hq hv, (worldlineEnergy_rest m q hq).1]
  have : m * lightconeSpeed q ^ 2 ≠ 0 := mul_ne_zero hm (by positivity)
  field_simp

theorem energy_ratio_rest_sq (m q v : ℝ) (hm : m ≠ 0) (hq : 1 < q)
    (hv : |v| < lightconeSpeed q) :
    (worldlineEnergy m q v / worldlineEnergy m q 0) ^ 2
      = 1 / (1 - (v / lightconeSpeed q) ^ 2) := by
  rw [energy_ratio_rest m q v hm hq hv]
  have hc : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hpos : 0 ≤ 1 - v ^ 2 / lightconeSpeed q ^ 2 := by
    rw [sub_nonneg, div_le_one (by positivity)]; linarith
  rw [div_pow, Real.sq_sqrt hpos, div_pow, one_pow]

/-- `1/√(1-x) ≠ 1/(1-x)` for `0 < x < 1`. -/
theorem sqrtFactor_ne_ruled {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    1 / Real.sqrt (1 - x) ≠ 1 / (1 - x) := by
  intro h
  have hp : 0 < 1 - x := by linarith
  have hs : 0 < Real.sqrt (1 - x) := Real.sqrt_pos.mpr hp
  have e : Real.sqrt (1 - x) = 1 - x := by
    have := h; rw [div_eq_div_iff hs.ne' hp.ne'] at this; linarith
  have e2 : (1 - x) = (1 - x) ^ 2 := by rw [← e, Real.sq_sqrt hp.le, e]
  nlinarith

/-! ## 5. The reading as a named hypothesis -/

/-- **Named hypothesis (not asserted).** The tower-summed `E₀` is the electron's Legendre
energy at velocity `v = q⁻¹` (the Dirac space weight) counted per proper Planck tick
`t_P·√(1-β²)`, with inertial mass `m_e` (CAL-1). No instance is given. -/
structure LegendreTowerReading (m_e q v E0tower : ℝ) : Prop where
  velocity_is_space_weight : v = diracSpaceWeight q
  per_proper_tick :
    E0tower = worldlineEnergy m_e q v
      / (planckTickChart q * Real.sqrt (1 - (v / lightconeSpeed q) ^ 2))

/-- Variant: the same energy per COORDINATE tick `t_P`. -/
structure LegendreCoordTickReading (m_e q v E0tower : ℝ) : Prop where
  velocity_is_space_weight : v = diracSpaceWeight q
  per_coord_tick : E0tower = worldlineEnergy m_e q v / planckTickChart q

theorem LegendreTowerReading.tower_eq {m_e q v E : ℝ} (hq : 1 < q)
    (h : LegendreTowerReading m_e q v E) :
    E = m_e / (q * (q - 1)) / (1 - (1 - 1 / q) ^ 2) := by
  have hq0 : q ≠ 0 := by positivity
  have hs : q - 1 ≠ 0 := by linarith
  have hb : q⁻¹ / lightconeSpeed q = 1 - 1 / q := by
    have := spaceWeight_beta_eq_timeWeight hq0 (ne_of_gt hq)
    unfold diracSpaceWeight diracTimeWeight at this; rw [this, one_div]
  have hx0 : 0 < (1 - 1 / q) ^ 2 := by
    have : 0 < 1 - 1 / q := by rw [sub_pos, div_lt_one (by linarith)]; exact hq
    positivity
  have hx1 : (1 - 1 / q) ^ 2 < 1 := by
    have a : 0 < 1 - 1 / q := by rw [sub_pos, div_lt_one (by linarith)]; exact hq
    have b : 1 - 1 / q < 1 := by linarith [(by positivity : (0:ℝ) < 1 / q)]
    nlinarith
  have hp : 0 < 1 - (1 - 1 / q) ^ 2 := by linarith
  have hv := spaceWeight_in_cone hq
  have hv' : v = q⁻¹ := h.velocity_is_space_weight
  rw [h.per_proper_tick, hv', worldlineEnergy_lorentz_gamma m_e q q⁻¹ hq hv, ← div_pow, hb]
  have hrt : 0 < Real.sqrt (1 - (1 - 1 / q) ^ 2) := Real.sqrt_pos.mpr hp
  have hsq : Real.sqrt (1 - (1 - 1 / q) ^ 2) * Real.sqrt (1 - (1 - 1 / q) ^ 2)
      = 1 - (1 - 1 / q) ^ 2 := Real.mul_self_sqrt hp.le
  unfold planckTickChart lightconeSpeed
  generalize Real.sqrt (1 - (1 - 1 / q) ^ 2) = S at hrt hsq ⊢
  rw [div_div, show S * (q / (q - 1) * S) = q / (q - 1) * (S * S) by ring, hsq]
  field_simp

theorem LegendreCoordTickReading.tower_eq {m_e q v E : ℝ} (hq : 1 < q)
    (h : LegendreCoordTickReading m_e q v E) :
    E = m_e / (q * (q - 1)) / Real.sqrt (1 - (1 - 1 / q) ^ 2) := by
  have hq0 : q ≠ 0 := by positivity
  have hs : q - 1 ≠ 0 := by linarith
  have hb : q⁻¹ ^ 2 / lightconeSpeed q ^ 2 = (1 - 1 / q) ^ 2 := by
    rw [← div_pow]
    have := spaceWeight_beta_eq_timeWeight hq0 (ne_of_gt hq)
    unfold diracSpaceWeight diracTimeWeight at this; rw [this, one_div]
  have hv' : v = q⁻¹ := h.velocity_is_space_weight
  rw [h.per_coord_tick, hv', worldlineEnergy_lorentz_gamma m_e q q⁻¹ hq (spaceWeight_in_cone hq), hb]
  unfold planckTickChart lightconeSpeed
  field_simp

/-- **The Legendre construction is mass-blind.** At any common velocity, the ratio of two
Legendre energies is the ratio of the inertial masses put in; every kinematic factor cancels.
So an energy-ratio route to `m_μ/m_e` through this transform returns `m_in(μ)/m_in(e)`, i.e.
it needs `BraidBoostInertialEquivalence` (bean `qou-2k68`) and then reduces to the mass-trace
ratio `𝔪(σ₀⁴σ₁⁻¹)/𝔪(σ₀σ₁σ₀)`. -/
theorem energy_ratio_eq_mass_ratio (m₁ m₂ q v : ℝ) (hm₂ : m₂ ≠ 0) (hq : 1 < q)
    (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m₁ q v / worldlineEnergy m₂ q v = m₁ / m₂ := by
  rw [worldlineEnergy_eq m₁ q v hq hv, worldlineEnergy_eq m₂ q v hq hv]
  have hc : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hrt : 0 < Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) :=
    Real.sqrt_pos.mpr (lightcone_cone_interior_pos hq hv)
  field_simp

/-! ## 6. `L_q = √ℏ_q` is not in `ℚ(q)` -/

open Polynomial in
/-- **No rational function of `q` squares to `ℏ_q = (q-1)/q`**: there are no polynomials
`P, Q` with `Q ≠ 0` and `P² · X = Q² · (X - 1)`. (Order of vanishing at `0` is odd on the left,
even on the right.) -/
theorem no_rational_sqrt_hbar {K : Type*} [Field K] (P Q : K[X]) (hQ : Q ≠ 0) :
    P ^ 2 * X ≠ Q ^ 2 * (X - 1) := by
  intro h
  have hX1 : (X - 1 : K[X]) ≠ 0 := X_sub_C_ne_zero 1
  have hR : Q ^ 2 * (X - 1) ≠ 0 := mul_ne_zero (pow_ne_zero 2 hQ) hX1
  have hP : P ≠ 0 := by
    rintro rfl; apply hR; rw [← h]; simp
  have hL : P ^ 2 * X ≠ 0 := mul_ne_zero (pow_ne_zero 2 hP) X_ne_zero
  have e := congrArg (rootMultiplicity (0 : K)) h
  rw [rootMultiplicity_mul hL, rootMultiplicity_mul hR, pow_two, pow_two,
    rootMultiplicity_mul (mul_ne_zero hP hP), rootMultiplicity_mul (mul_ne_zero hQ hQ)] at e
  have hx : rootMultiplicity (0 : K) (X : K[X]) = 1 := by
    simpa using (rootMultiplicity_X_sub_C_self (x := (0 : K)))
  have hx1 : rootMultiplicity (0 : K) (X - 1 : K[X]) = 0 :=
    rootMultiplicity_eq_zero (by simp)
  rw [hx, hx1] at e
  omega

/-! ## 7. Only the Reeb direction carries `ℏ_q²` -/

/-- A jet direction of Dirac weight `w` costs `w²` per step; its geometric tower is `1/(1-w²)`.
For the Reeb weight `w = ℏ_q` this is the ruled factor. -/
theorem reebDirection_factor {q : ℝ} (hq : 1 < q) :
    ∑' n : ℕ, (diracTimeWeight q ^ 2) ^ n = (1 - (1 - 1 / q) ^ 2)⁻¹ := by
  have a : 0 < 1 - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have b : 1 - q⁻¹ < 1 := by linarith [inv_pos.mpr (by linarith : (0:ℝ) < q)]
  unfold diracTimeWeight
  rw [tsum_geometric_of_lt_one (by positivity) (by nlinarith), one_div]

/-- A horizontal direction (weight `q⁻¹`) contributes `1/(1-q⁻²) > 5` at `1 < q ≤ 1.1`. -/
theorem horizontal_factor_gt {q : ℝ} (hq : 1 < q) (hq2 : q ≤ 11 / 10) :
    5 < 1 / (1 - (diracSpaceWeight q) ^ 2) := by
  unfold diracSpaceWeight
  have hq0 : 0 < q := by linarith
  have e : 1 - (q⁻¹) ^ 2 = (q ^ 2 - 1) / q ^ 2 := by field_simp
  have hp : 0 < q ^ 2 - 1 := by nlinarith
  rw [e, one_div_div, lt_div_iff₀ hp]
  nlinarith

end QOU.QBeta.E0TowerLegendre
