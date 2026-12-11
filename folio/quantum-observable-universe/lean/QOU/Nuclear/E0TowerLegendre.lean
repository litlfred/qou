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

## Ring-first form (2026-12-11)

The Legendre algebra is stated over a commutative ring `R`: the cone root `S = √(c² - v²)` is an
element with `S² = c² - v²` and an inverse `Si`, `c = c_q` has inverse `ci` (in the corpus
`ci = q - 1`), and `L = -m c S`, `p = m c v Si`, `E = p v - L` (`legL`, `legP`, `legE`). Every
identity below is then a ring identity. The one archimedean step, that the real worldline
functions of `QOU.Core.CategoricalHamiltonianLegendre` are this algebra at
`S = Real.sqrt (c_q² - v²)`, is the single theorem of
`QOU.Transcendental.Nuclear.E0TowerLegendreRealisation`. Inequalities are over an ordered
commutative ring. The geometric sums `Σ_{n≥1} β^{2n} = β²/(1-β²)` and `Σ_n (ℏ_q²)^n` are the
series of `E0TowerGeometricSeries` at `k = 0`, so they are not restated here.

## Proved here (sorry-free)

1. `spaceWeight_beta` — the Dirac operator's spatial weight `q⁻¹`, read as a
   velocity, has `β = v/c_q = 1 - q⁻¹ = ℏ_q`, the Dirac operator's Reeb (time) weight; and
   it lies inside the cone (`spaceWeight_in_cone`).
2. `energy_mul_one_sub_beta_sq` — `E(v)(1 - β²) = -L(v)`, i.e. `E/(-L) = 1/(1 - β²)`. The mass
   cancels, so no inertial-mass identification
   (`BraidBoostInertialEquivalence`, bean `qou-2k68`) is needed for the RATIO.
3. `spaceWeight_beta` with item 2 — at `v = q⁻¹` this is exactly the ruled factor
   `(1 - ℏ_q²)⁻¹`.
4. `momentum_velocity_mul_one_sub_beta_sq` — the Legendre split
   `E = (-L) + p v` is the tower split: `(-L)` is order zero (ratio `1`), and
   `p v/(-L) = β²/(1-β²) = Σ_{n≥1} β^{2n}`. At `β = ℏ_q` every jet level `n ≥ 1` has
   amplitude exactly `1` and ratio `ℏ_q²`, which are the two premises
   `E0TowerCandidateDefinitions.lean` had to put in by hand.
5. `legE_eq_rest_mul_gamma`, `legE_rest` — the boost alone gives `E(v)/E(0) = 1/√(1 - β²)`, which is NOT the
   ruled factor for `0 < β < 1` (`sqrtFactor_ne_ruled`). The ruled factor is its square,
   `(E(v)/E(0))² = 1/(1-β²)` (`gamma_sq_mul_one_sub_beta_sq`), i.e. the mass-shell `E²/(m c_q²)²`.
6. `LegendreTowerReading` (named hypothesis, NOT asserted) — if the tower `E₀` is the
   electron's Legendre energy at `v = q⁻¹` per PROPER Planck tick `t_P·√(1-β²)`, then
   `E₀^tower = E₀⁽⁰⁾/(1 - ℏ_q²)` (`LegendreTowerReading.tower_eq`). The variant with the
   coordinate tick (`LegendreCoordTickReading`) gives `E₀⁽⁰⁾/√(1-ℏ_q²)` instead.

## Upstream questions also settled here

* `no_rational_sqrt_hbar` — no rational function of `q` squares to `ℏ_q = (q-1)/q`. Every
  Reeb normalisation in the corpus (`ℏ_q`, `t_P`, `c_q`, `q⁻¹`, `h`, `[k]_q`, the unit circuit)
  lies in `ℚ(q)`, so none of them can be the filament length `L_q = √ℏ_q` that makes
  `λ₁ = ℏ_q/L_q² = 1` (bean `qou-mc6a`). In the Legendre reading no `L_q` occurs.
* With the Dirac split `D_∇ = q⁻¹∇_hor + ℏ_q ι_ξ∇`, a jet step along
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
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

namespace QOU.QBeta.E0TowerLegendre

/-! ## 0. The Legendre algebra of the cone -/

section Algebra

variable {R : Type*} [CommRing R]

/-- The worldline Lagrangian `L = -m c S`, `S` the cone root. -/
def legL (m c S : R) : R := -m * c * S

/-- The conjugate momentum `p = m c v / S`, with `Si` the inverse of `S`. -/
def legP (m c v Si : R) : R := m * c * v * Si

/-- The Legendre energy `E = p v - L`. -/
def legE (m c v S Si : R) : R := legP m c v Si * v - legL m c S

variable {m c v S Si ci : R}

/-- `E = m c³ / S`. -/
theorem legE_eq (hS : S ^ 2 = c ^ 2 - v ^ 2) (hSi : S * Si = 1) :
    legE m c v S Si = m * c ^ 3 * Si := by
  unfold legE legP legL
  linear_combination (m * c * Si) * hS - (m * c * S) * hSi

/-- **`E(1 - β²) = -L`, `β = v/c`:** `E/(-L) = 1/(1 - β²)`, whatever the mass. -/
theorem energy_mul_one_sub_beta_sq (hS : S ^ 2 = c ^ 2 - v ^ 2) (hSi : S * Si = 1)
    (hci : c * ci = 1) : legE m c v S Si * (1 - (v * ci) ^ 2) = -legL m c S := by
  rw [legE_eq hS hSi]
  unfold legL
  linear_combination (m * c * S) * hSi - (m * c * Si) * hS
    - (m * c * Si * v ^ 2 * (2 + (c * ci - 1))) * hci

/-- **The Legendre split is the tower split:** `p v (1 - β²) = β² (-L)`, so `p v/(-L) =
β²/(1-β²) = Σ_{n≥1} β^{2n}`: every jet level has amplitude `1` and ratio `β²`. -/
theorem momentum_velocity_mul_one_sub_beta_sq (hS : S ^ 2 = c ^ 2 - v ^ 2) (hSi : S * Si = 1)
    (hci : c * ci = 1) :
    legP m c v Si * v * (1 - (v * ci) ^ 2) = (v * ci) ^ 2 * -legL m c S := by
  have h := energy_mul_one_sub_beta_sq (m := m) hS hSi hci
  unfold legE at h
  linear_combination h

/-- At rest (`v = 0`, `S = c`): `E(0) = m c²`. -/
theorem legE_rest (ci : R) : legE m c 0 c ci = m * c ^ 2 := by
  unfold legE legP legL; ring

/-- **The boost alone gives `γ = c/S = 1/√(1-β²)`:** `E(v) = E(0)·γ`. -/
theorem legE_eq_rest_mul_gamma (hS : S ^ 2 = c ^ 2 - v ^ 2) (hSi : S * Si = 1) :
    legE m c v S Si = m * c ^ 2 * (c * Si) := by
  rw [legE_eq hS hSi]; ring

/-- **The ruled factor is `γ²`:** `γ²(1 - β²) = 1`, the mass shell `E²/(m c²)²`. -/
theorem gamma_sq_mul_one_sub_beta_sq (hS : S ^ 2 = c ^ 2 - v ^ 2) (hSi : S * Si = 1)
    (hci : c * ci = 1) : (c * Si) ^ 2 * (1 - (v * ci) ^ 2) = 1 := by
  linear_combination (S * Si + 1) * hSi - Si ^ 2 * hS - (Si ^ 2 * v ^ 2 * (c * ci + 1)) * hci

/-- **The Legendre construction is mass-blind:** `E(m₁) m₂ = E(m₂) m₁` at any common velocity.
So an energy-ratio route to `m_μ/m_e` returns the ratio of the inertial masses put in, i.e. it
needs `BraidBoostInertialEquivalence` (bean `qou-2k68`) and then reduces to the mass-trace
ratio `𝔪(σ₀⁴σ₁⁻¹)/𝔪(σ₀σ₁σ₀)`. -/
theorem energy_ratio_eq_mass_ratio (m₁ m₂ : R) :
    legE m₁ c v S Si * m₂ = legE m₂ c v S Si * m₁ := by
  unfold legE legP legL; ring

end Algebra

/-! ## 1. The Dirac space weight as a velocity -/

/-- With `c = 1/(q-1)` (so `ci = q - 1`) and `v = q⁻¹ = qi`, `β = v ci = 1 - q⁻¹ = ℏ_q`: the
Dirac spatial weight read as a velocity has `β` equal to the Reeb (time) weight. -/
theorem spaceWeight_beta {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    qi * (q - 1) = 1 - qi := by
  linear_combination hq

/-- `q⁻¹ < c_q = 1/(q-1)` for `q > 1`: the velocity lies inside the cone. -/
theorem spaceWeight_in_cone {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi c : R} (h1 : 1 < q) (hq : q * qi = 1) (hc : c * (q - 1) = 1) : qi < c := by
  have hqi : 0 < qi := by
    by_contra hneg; push_neg at hneg; nlinarith
  have hc0 : 0 < c := by
    by_contra hneg; push_neg at hneg; nlinarith
  have e : c - qi = c * qi := by linear_combination (-c) * hq + qi * hc
  nlinarith [mul_pos hc0 hqi]

/-- `1/√(1-x) ≠ 1/(1-x)` for `0 < x < 1`: a positive square root `s` of `1 - x` is not `1 - x`. -/
theorem sqrtFactor_ne_ruled {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x s : R} (hx0 : 0 < x) (_hx1 : x < 1) (hs0 : 0 < s) (hs : s ^ 2 = 1 - x) : s ≠ 1 - x := by
  intro h
  have : s * (s - 1) = 0 := by linear_combination hs - h
  have hs1 : s = 1 := by
    rcases mul_eq_zero.mp this with h0 | h0
    · linarith
    · linarith
  linarith

/-! ## 2. The reading as a named hypothesis -/

section Reading

variable {R : Type*} [CommRing R]

/-- **Named hypothesis (not asserted).** The tower-summed `E₀` is the electron's Legendre
energy at velocity `v = q⁻¹` (the Dirac space weight) counted per proper Planck tick
`t_P·√(1-β²)`, with inertial mass `m_e` (CAL-1). The proper factor is `S1 = S·ci`. No instance
is given. -/
structure LegendreTowerReading (m c v S Si qi tP S1 E : R) : Prop where
  velocity_is_space_weight : v = qi
  per_proper_tick : E * (tP * S1) = legE m c v S Si

/-- Variant: the same energy per COORDINATE tick `t_P`. -/
structure LegendreCoordTickReading (m c v S Si qi tP E : R) : Prop where
  velocity_is_space_weight : v = qi
  per_coord_tick : E * tP = legE m c v S Si

variable {m q qi c v S Si tP S1 E : R}

/-- Under the proper-tick reading, `E · q(q-1) · (1 - ℏ_q²) = m_e`:
`E₀^tower = E₀⁽⁰⁾/(1 - ℏ_q²)`. Here `t_P = q c` and `S1 = S (q-1)`. -/
theorem LegendreTowerReading.tower_eq (hq : q * qi = 1) (hc : c * (q - 1) = 1)
    (hS : S ^ 2 = c ^ 2 - v ^ 2) (hSi : S * Si = 1) (htP : tP = q * c)
    (hS1 : S1 = S * (q - 1)) (h : LegendreTowerReading m c v S Si qi tP S1 E) :
    E * (q * (q - 1)) * (1 - (1 - qi) ^ 2) = m := by
  have per := h.per_proper_tick
  rw [htP, hS1, legE_eq hS hSi] at per
  have hv := h.velocity_is_space_weight
  subst hv
  have e1 : E * q * S = m * c ^ 3 * Si := by linear_combination per - (E * q * S) * hc
  have e2 : E * q * (c ^ 2 - v ^ 2) = m * c ^ 3 := by
    linear_combination S * e1 + (m * c ^ 3) * hSi - (E * q) * hS
  have e3 : E * q * (q - 1) * ((c * (q - 1)) ^ 2 - (v * (q - 1)) ^ 2) =
      m * (c * (q - 1)) ^ 3 := by
    linear_combination (q - 1) ^ 3 * e2
  have h3 : v * (q - 1) = 1 - v := by linear_combination hq
  rw [hc, h3] at e3
  linear_combination e3

/-- Under the coordinate-tick reading, `E · q(q-1) · √(1 - ℏ_q²) = m_e`:
`E₀ = E₀⁽⁰⁾/√(1 - ℏ_q²)`, with `S1 = S (q-1)` the root `√(1 - β²)`. -/
theorem LegendreCoordTickReading.tower_eq (hc : c * (q - 1) = 1)
    (hS : S ^ 2 = c ^ 2 - v ^ 2) (hSi : S * Si = 1) (htP : tP = q * c)
    (hS1 : S1 = S * (q - 1)) (h : LegendreCoordTickReading m c v S Si qi tP E) :
    E * (q * (q - 1)) * S1 = m := by
  have per := h.per_coord_tick
  rw [htP, legE_eq hS hSi] at per
  have e2 : E * q * c * S = m * c ^ 3 := by linear_combination S * per + (m * c ^ 3) * hSi
  have e3 : E * q * (q - 1) * (S * (q - 1)) * (c * (q - 1)) = m * (c * (q - 1)) ^ 3 := by
    linear_combination (q - 1) ^ 3 * e2
  rw [hc] at e3
  rw [hS1]
  linear_combination e3

end Reading

/-! ## 3. `L_q = √ℏ_q` is not in `Frac(R[q])` -/

open Polynomial in
/-- **No rational function of `q` squares to `ℏ_q = (q-1)/q`**: over a domain there are no
polynomials `P, Q` with `Q ≠ 0` and `P² · X = Q² · (X - 1)`. (Order of vanishing at `0` is odd
on the left, even on the right.) -/
theorem no_rational_sqrt_hbar {K : Type*} [CommRing K] [IsDomain K] (P Q : K[X]) (hQ : Q ≠ 0) :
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

/-! ## 4. Only the Reeb direction carries `ℏ_q²`

A jet direction of Dirac weight `w` costs `w²` per step; its geometric tower is `1/(1-w²)` (the
series of `E0TowerGeometricSeries` at `k = 0`). For the Reeb weight `w = ℏ_q` this is the ruled
factor. -/

/-- A horizontal direction (weight `q⁻¹`) contributes `a = 1/(1-q⁻²) > 5` at `1 < q ≤ 11/10`. -/
theorem horizontal_factor_gt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi a : R} (hq : 1 < q) (hq2 : 10 * q ≤ 11) (hqi : q * qi = 1)
    (ha : a * (1 - qi ^ 2) = 1) : 5 < a := by
  have e : a * (q ^ 2 - 1) = q ^ 2 := by
    linear_combination q ^ 2 * ha + a * (q * qi + 1) * hqi
  have hp : 0 < q ^ 2 - 1 := by nlinarith
  by_contra hle
  push_neg at hle
  nlinarith [mul_le_mul_of_nonneg_right hle hp.le]

end QOU.QBeta.E0TowerLegendre
