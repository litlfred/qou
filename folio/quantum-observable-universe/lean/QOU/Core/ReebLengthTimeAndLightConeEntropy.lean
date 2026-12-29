import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.InformationTheory.EnergyLengthMap
import CompactQuantumMetrics.FiniteRieffelQuantumMetric
import QOU.BringsSurface.PlanckStepAtomicity
import CompactQuantumMetrics.OqSU2ModularNakayama

/-!
# Reeb Length/Time Reconciliation, Causal Cone `c_q`, `L_cal` Boundary Torsor, and Light-Cone (`LCQ`) Horizon Channel Entropy

Generic base-ring / ordered-field (§7c, zero `ℝ`, zero empirical inputs) formalization for
bean `qou-slfm` (with upstream threads `qou-mumr`, `qou-5uj7`, `qou-jfx8`, `qou-apma`, and
`UnifiedClockScaleLayers` / `FiniteRieffelQuantumMetric`):

1. **Layer-I Reeb Length, Computation Time, Lieb–Robinson Causal Cone `c_q`, and `𝔈 = 𝔪 c_q²`:**
   - Reconciles the per-step Reeb share `hbarQ q = 1 - q⁻¹`, the full-circuit tick
     `planckTick q = (hbarQ q)⁻¹ = q / (q - 1)`, and the unit-normalised Reeb circuit
     `normalisedCircuitLength q = hbarQ q * planckTick q = 1` (`ℓ_P = 1`, `qou-mumr`).
   - Along `steps = d_Reeb(γ) ∈ ℕ` elementary `f_q`-iterations, Reeb computation time is
     `reebCompTime q steps = steps * hbarQ q`, horizontal `D_∇` reach is
     `horizConeRadius q steps = steps * q⁻¹`, and their ratio is the causal cone speed
     `causalSpeed q = (q - 1)⁻¹ = q⁻¹ / hbarQ q = planckTick q - 1`
     (`lieb_robinson_cone_slope`: `horizConeRadius q steps = causalSpeed q * reebCompTime q steps`).
   - Categorical energy `categoricalEnergy q m = m * (causalSpeed q) ^ 2 = m / (q - 1) ^ 2`
     (`qou-91w7`), operational/cell entropy `cellEntropyG q = (q - 1) ^ 2 / q ^ 3`, and
     gravitational coupling `gravCouplingG q = q ^ 2 / (q - 1) ^ 4` satisfy **both**
     `gravCouplingG q * (hbarQ q / causalSpeed q) ^ 2 = 1` (`G_Planck = 1` over any field `K`)
     **and** `hbarQ q * gravCouplingG q / (causalSpeed q) ^ 3 = q` (from `hbarQ q * causalSpeed q = q⁻¹`).

2. **KMS Modular Computation Time vs Traciality Obstruction (`kms-length-dynamics` & `OqSU2`):**
   - Any tracial state `φ(x y) = φ(y x)` satisfying the KMS grading swap on a unit `u` with
     `φ(1) = 1` forces trivial modular factor `ω = 1` (`tracial_kms_grading_trivial`), and
     the inhomogeneous Hecke quadratic `T_s² = h T_s + 1` (`h ≠ 0`) admits no non-trivial
     multiplicative length-grading character (`hecke_quadratic_grading_trivial`).
   - Conversely, a non-tracial density-weighted state `φ_D(x) = τ(D x)` (`D ∈ Aˣ`) satisfies
     the exact discrete KMS swap `φ_D(x * (D * y * D⁻¹)) = φ_D(y * x)` (`density_weighted_discrete_kms`),
     realized on Woronowicz's `O_q(SU(2))` by `nuAlgEquiv q` with modular step ratio `q²`
     (`oqsu2_haar_modular_clock`).

3. **Layer-II/III Rieffel Step-Cost Split & `L_cal` Boundary Unit-Conversion Invariance:**
   - Under `D_∇ = q⁻¹ ∇_hor + ℏ_q ι_ξ ∇`, `N` paired horizontal + Reeb steps accumulate
     exact dimensionless cost `N * q⁻¹ + N * hbarQ q = N` (`dirac_split_step_cost_identity`).
   - Laboratory calibration `L_cal > 0` enters **only** at the Layer-III comparison boundary:
     rescaling a `LipSeminorm` by `L_cal⁻¹` scales dual Rieffel–Kantorovich distance bounds
     linearly by `L_cal` (`rescaleInv_dualBound_iff`) while cancelling identically from all
     dimensionless ratios, `causalSpeed q`, and `A / (4 ℓ_P²)` (`calibration_cancels_in_observables`).

4. **Light-Cone (`LCQ`) Horizon Crossing Channel Counting & Honest Rule-13a Area Conjecture:**
   - On a discrete causal horizon cut pierced by `nPunct` minimal `TL_{nPunct}(q)` / spin-`1/2`
     punctures: odd `nPunct = 2m + 1` has zero singlet sector (`tlSingletDim_odd`), while even
     `nPunct = 2m` has exact singlet dimension `tlSingletDim (2 * m) = catalan m`, satisfying
     `(m + 2) * catalan (m + 1) = 2 * (2 * m + 1) * catalan m` and two-sided exponential bounds
     `4 ^ m ≤ (m + 1) ^ 2 * catalan m` and `catalan m ≤ 4 ^ m` (`catalan_two_sided_exponential_bounds`,
     pinning the combinatorial entropy rate to `ln 2` per puncture with the `-3/2 ln N_Σ`
     Kaul–Majumdar subleading term).
   - Over `[CommRing R]` (`q : Rˣ`), the `TL_n(q)` loop fugacity `qTwo q = q + q⁻¹` and Jones
     index `jonesSubfactorIndex q = [2]_q²` satisfy `[2]_q² = 1 + [3]_q` and the 4-puncture
     Clebsch–Gordan identity `[2]_q⁴ = catalan 2 * 1 + 3 * [3]_q + [5]_q` (`qTwo_fourth_clebsch_gordan`),
     alongside Woronowicz Haar single-puncture weights `q² / (1 + q²)` and `1 / (1 + q²)`.
   - **Honest Bekenstein–Hawking Lock Diagnosis:** `S = A / (4 ℓ_P²)` holds **iff** the
     dimensionless puncture area quantum satisfies `a0 = 4 * s_punct` (`horizon_quarter_area_lock_iff`),
     which **fails** for un-tuned `a0 = 1` whenever `s_punct ≠ 1 / 4` (`unit_puncture_area_misses_quarter_law`).
     The unproved Lorentzian CR / Light-Cone null-focusing bridge (Bisognano–Wichmann `2π`
     modular boost entropy + Einstein–Raychaudhuri `8π G / c³` null focusing) is isolated as
     the **zero-instance primary conjecture class** `LCQHorizonPunctureAreaConjecture` (Rule 13a,
     §3b-cond), from which both `S = A / (4 ℓ_{P,grav}²)` and `a0 = 4 * s_punct` are derived
     sorry-free (`bekenstein_hawking_and_puncture_lock_of_lcq`).
-/

-- Ref: [leitner2026] information-theory, rem:spacetime-length-distance-layers
-- Ref: [leitner2026] gravity-spacetime, cr-structure-lorentzian-lift
-- Ref: [bekenstein1973] Bekenstein, Phys. Rev. D 7 (1973), 2333–2346.
-- Ref: [hawking1975] Hawking, Commun. Math. Phys. 43 (1975), 199–220.
-- Ref: [jacobson1995] Jacobson, Phys. Rev. Lett. 75 (1995), 1260–1263.
-- Ref: [temperley-lieb1971] Temperley & Lieb, Proc. R. Soc. Lond. A 322 (1971), 251–280.
-- Ref: [woronowicz1987-twisted-su2] Woronowicz, Publ. RIMS 23 (1987), 117–181.
namespace QOU.GravitySpacetime.ReebLengthTimeAndLightConeEntropy

open scoped BigOperators
open QOU.InformationTheory.UnifiedClockScaleLayers
open QOU.InformationTheory.FiniteRieffelQuantumMetric
open QOU.AlgebraicSubstrate.SubstrateClock
open QOU.AlgebraicSubstrate

/-! ## 1. Layer-I Reeb Length, Computation Time, Causal Cone `c_q`, `𝔈 = 𝔪 c_q²`, and `G_Planck` -/

section ReebLengthTimeAndCausalCone

variable {K : Type*} [CommRing K]

/-- Normalised full-circuit Reeb/Planck displacement `ℓ_P(q) = ℏ_q · t_P(q)`. -/
noncomputable def normalisedCircuitLength (q : K) : K :=
  hbarQ q * planckTick q

/-- Where `q` and `q - 1` are units, one full Reeb circuit has unit normalised length
`ℓ_P(q) = 1`. -/
theorem normalisedCircuitLength_eq_one {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    normalisedCircuitLength q = 1 :=
  hbarQ_mul_planckTick hq hq1

/-- Reeb phase / modular computation time `Δt_comp(N, q) = N · ℏ_q` accumulated over
`steps = d_Reeb(γ) ∈ ℕ` elementary `f_q`-iterations. -/
noncomputable def reebCompTime (q : K) (steps : ℕ) : K :=
  (steps : K) * hbarQ q

/-- Horizontal `D_∇` causal cone radius `Δx_cone(N, q) = N · q⁻¹` reached over `steps`
elementary `f_q`-iterations. -/
noncomputable def horizConeRadius (q : K) (steps : ℕ) : K :=
  (steps : K) * Ring.inverse q

/-- Causal / Lieb–Robinson cone speed `c_q(q) = (q - 1)⁻¹`. -/
noncomputable def causalSpeed (q : K) : K :=
  Ring.inverse (q - 1)

/-- Product of Reeb share and causal speed in native `q`-connection units:
`ℏ_q · c_q(q) = q⁻¹` (approaching `1` only in the classical limit `q → 1`). -/
theorem hbarQ_mul_causalSpeed {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    hbarQ q * causalSpeed q = Ring.inverse q :=
  QOU.InformationTheory.EnergyLengthMap.hbarQ_mul_causalSpeed hq hq1

/-- `c_q(q)` is the exact ratio of the horizontal `D_∇` coupling `q⁻¹` to the vertical
Reeb share `ℏ_q = 1 - q⁻¹`. -/
theorem causalSpeed_eq_ratio {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    causalSpeed q = Ring.inverse q * Ring.inverse (hbarQ q) := by
  linear_combination Ring.inverse (hbarQ q) * hbarQ_mul_causalSpeed hq hq1
    - causalSpeed q * Ring.mul_inverse_cancel _ (hbarQ_isUnit hq hq1)

/-- Exact Layer-I relation `c_q(q) + 1 = t_P(q)` (`1 / (q - 1) + 1 = q / (q - 1)`). -/
theorem causalSpeed_add_one_eq_planckTick {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    causalSpeed q + 1 = planckTick q := by
  rw [planckTick_eq_div hq hq1]
  unfold causalSpeed
  linear_combination -Ring.mul_inverse_cancel _ hq1

/-- **Lieb–Robinson / Braid Causal Cone Reconciliation:**
After `steps = d_Reeb(γ) ∈ ℕ` discrete iterations, the horizontal cone radius equals
`causalSpeed q` times the Reeb computation time: `Δx_cone(N, q) = c_q(q) · Δt_comp(N, q)`. -/
theorem lieb_robinson_cone_slope {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) (steps : ℕ) :
    horizConeRadius q steps = causalSpeed q * reebCompTime q steps := by
  unfold horizConeRadius reebCompTime
  linear_combination -(steps : K) * hbarQ_mul_causalSpeed hq hq1

/-- Categorical mass-energy relation `𝔈(q, 𝔪) = 𝔪 · c_q(q)²` (`def:mass-energy`, `qou-91w7`). -/
noncomputable def categoricalEnergy (q m : K) : K :=
  m * (causalSpeed q) ^ 2

/-- Cleared form `𝔈(q, 𝔪) · (q - 1)² = 𝔪` and share-scaled identity
`𝔈(q, 𝔪) · ℏ_q² = 𝔪 · (q⁻¹)²` where `q` and `q - 1` are units. -/
theorem categoricalEnergy_identities {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) (m : K) :
    categoricalEnergy q m * (q - 1) ^ 2 = m ∧
      categoricalEnergy q m * (hbarQ q) ^ 2 = m * (Ring.inverse q) ^ 2 := by
  unfold categoricalEnergy
  refine ⟨?_, ?_⟩
  · unfold causalSpeed
    linear_combination m * ((q - 1) * Ring.inverse (q - 1) + 1) * Ring.mul_inverse_cancel _ hq1
  · rw [← hbarQ_mul_causalSpeed hq hq1]; ring

/-- Operational entropy `η_q = (2q - 1) / q³`. -/
noncomputable def operationalEntropyG (q : K) : K :=
  (2 * q - 1) * Ring.inverse q ^ 3

/-- Cumulative jet-tower cell entropy `S_cell(q) = η_q · ℏ_q² / (1 - ℏ_q²)`. -/
noncomputable def cellEntropyG (q : K) : K :=
  operationalEntropyG q * (hbarQ q) ^ 2 * Ring.inverse (1 - (hbarQ q) ^ 2)

/-- Gravitational coupling `G_q = c_q³ · ℏ_q / S_cell(q)`. -/
noncomputable def gravCouplingG (q : K) : K :=
  (causalSpeed q) ^ 3 * hbarQ q * Ring.inverse (cellEntropyG q)

/-- `S_cell(q) = q⁻¹ · ℏ_q²` where `q` and `2q - 1` are units. -/
theorem cellEntropyG_eq {q : K} (hq : IsUnit q) (h2q : IsUnit (2 * q - 1)) :
    cellEntropyG q = Ring.inverse q * hbarQ q ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have hh : hbarQ q = 1 - Ring.inverse q := rfl
  have h : 1 - hbarQ q ^ 2 = (2 * q - 1) * Ring.inverse q ^ 2 := by
    rw [hh]; linear_combination -2 * Ring.inverse q * e
  have hu : IsUnit (1 - hbarQ q ^ 2) := by
    rw [h]; exact h2q.mul (hq.ringInverse.pow 2)
  unfold cellEntropyG operationalEntropyG
  linear_combination Ring.inverse q * hbarQ q ^ 2 * Ring.mul_inverse_cancel _ hu
    - Ring.inverse q * hbarQ q ^ 2 * Ring.inverse (1 - hbarQ q ^ 2) * h

/-- Exact algebraic simplification `S_cell(q) = (q - 1)² / q³` where `q` and `2q - 1` are
units. -/
theorem cellEntropyG_closed_form {q : K} (hq : IsUnit q) (h2q : IsUnit (2 * q - 1)) :
    cellEntropyG q = (q - 1) ^ 2 * Ring.inverse q ^ 3 := by
  rw [cellEntropyG_eq hq h2q, ← mul_hbarQ hq]
  have e := Ring.mul_inverse_cancel q hq
  linear_combination -(Ring.inverse q * hbarQ q ^ 2 * (q * Ring.inverse q + 1)) * e

/-- Exact closed form `G_q = q² / (q - 1)⁴` where `q`, `q - 1` and `2q - 1` are units. -/
theorem gravCouplingG_closed_form {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (h2q : IsUnit (2 * q - 1)) :
    gravCouplingG q = q ^ 2 * Ring.inverse (q - 1) ^ 4 := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ hq1
  have hinv : Ring.inverse (cellEntropyG q) = q ^ 3 * Ring.inverse (q - 1) ^ 2 := by
    rw [cellEntropyG_closed_form hq h2q]
    apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
    linear_combination (q ^ 3 * Ring.inverse q ^ 3) * ((q - 1) * Ring.inverse (q - 1) + 1) * e1
      + ((q * Ring.inverse q) ^ 2 + q * Ring.inverse q + 1) * e
  unfold gravCouplingG
  rw [hinv]
  unfold causalSpeed
  linear_combination q ^ 2 * Ring.inverse (q - 1) ^ 5 * mul_hbarQ hq
    + q ^ 2 * Ring.inverse (q - 1) ^ 4 * e1

/-- **Dual Substrate Gravitational Normalisations (`G_Planck = 1` vs `ℏ_q G_q / c_q³ = q`):**
where `q`, `q - 1` and `2q - 1` are units,
1. `G_q · (ℏ_q / c_q)² = 1` (the `def:gravitational-constant` Planck identity), and
2. `ℏ_q · G_q / c_q³ = ℏ_q² / S_cell(q) = q` (differing from `1` by `(ℏ_q · c_q)⁻¹ = q`). -/
theorem gravCoupling_planck_units_and_newton_area {q : K}
    (hq : IsUnit q) (hq1 : IsUnit (q - 1)) (h2q : IsUnit (2 * q - 1)) :
    gravCouplingG q * (hbarQ q * Ring.inverse (causalSpeed q)) ^ 2 = 1 ∧
      hbarQ q * gravCouplingG q * Ring.inverse (causalSpeed q) ^ 3 = q ∧
      (hbarQ q) ^ 2 * Ring.inverse (cellEntropyG q) = q := by
  have e1 := Ring.mul_inverse_cancel _ hq1
  have hc : Ring.inverse (causalSpeed q) = q - 1 :=
    QOU.Core.RingInverse.inverse_inverse_of_isUnit hq1
  have hm := mul_hbarQ hq
  have hS : (hbarQ q) ^ 2 * Ring.inverse (cellEntropyG q) = q := by
    have hu := (hbarQ_isUnit hq hq1).pow 2
    rw [cellEntropyG_eq hq h2q, Ring.mul_inverse_rev,
      QOU.Core.RingInverse.inverse_inverse_of_isUnit hq]
    linear_combination q * Ring.mul_inverse_cancel _ hu
  rw [hc, gravCouplingG_closed_form hq hq1 h2q]
  generalize Ring.inverse (q - 1) = u at *
  refine ⟨?_, ?_, hS⟩
  · linear_combination (u ^ 4 * (q - 1) ^ 2) * (q * hbarQ q + (q - 1)) * hm
      + (((q - 1) * u) ^ 3 + ((q - 1) * u) ^ 2 + (q - 1) * u + 1) * e1
  · linear_combination (q * u ^ 4 * (q - 1) ^ 3) * hm
      + q * (((q - 1) * u) ^ 3 + ((q - 1) * u) ^ 2 + (q - 1) * u + 1) * e1

end ReebLengthTimeAndCausalCone

/-! ## 2. KMS Modular Computation Time vs Traciality Obstruction -/

section KMSModularClockVsTraciality

/-- **Tomita–Takesaki Traciality Obstruction (`kms-length-dynamics`):**
Over any commutative ring `R` and `R`-algebra `A`, if a linear functional `φ : A →ₗ[R] R`
is normalized (`φ 1 = 1`), then any scalar KMS factor `ω : R` satisfying
`φ(u⁻¹ * (ω • u)) = φ(u * u⁻¹)` on a unit `u : Aˣ` (as forced by traciality
`φ(u⁻¹ * u) = φ(u * u⁻¹)`) must equal `1` (zero modular inverse temperature `β = 0`). -/
theorem tracial_kms_grading_trivial {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (φ : A →ₗ[R] R) (h1 : φ 1 = 1)
    (u : Aˣ) (ω : R)
    (hkms : φ ((↑u⁻¹ : A) * (ω • (u : A))) = φ ((u : A) * (↑u⁻¹ : A))) :
    ω = 1 := by
  have lhs : φ ((↑u⁻¹ : A) * (ω • (u : A))) = ω := by
    rw [mul_smul_comm, Units.inv_mul, LinearMap.map_smul, h1, smul_eq_mul, mul_one]
  have rhs : φ ((u : A) * (↑u⁻¹ : A)) = 1 := by
    rw [Units.mul_inv, h1]
  exact lhs.symm.trans (hkms.trans rhs)

/-- **Hecke Inhomogeneous Quadratic Grading Obstruction:**
Over any commutative ring in which the Hecke deformation parameter `h = q - q⁻¹` is not a zero
divisor,
no scalar grading factor `ω ≠ 1` can simultaneously scale `T_s ↦ ω T_s` and preserve the
inhomogeneous quadratic relation `T_s² = h T_s + 1` (`ω² * h = ω * h` and `ω² = 1`). -/
theorem hecke_quadratic_grading_trivial {K : Type*} [CommRing K]
    {h ω : K} (hh : IsRegular h) (hlin : ω ^ 2 * h = ω * h) (hconst : ω ^ 2 = 1) :
    ω = 1 := by
  have hmul : ω * h = 1 * h := by
    rw [← hlin, hconst]
  exact hh.right hmul

/-- **Non-Tracial Density-Weighted Discrete KMS Clock:**
For any tracial `R`-linear functional `τ : A →ₗ[R] R` (`∀ a b, τ(a * b) = τ(b * a)`) and
any invertible modular density element `D : Aˣ`, the non-tracial state
`φ_D(x) := τ((D : A) * x)` and inner modular step `σ_mod(y) := D * y * D⁻¹` satisfy the
exact discrete KMS swap `φ_D(x * σ_mod(y)) = φ_D(y * x)` for all `x, y : A`. -/
theorem density_weighted_discrete_kms {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (τ : A →ₗ[R] R) (htr : ∀ a b : A, τ (a * b) = τ (b * a))
    (D : Aˣ) (x y : A) :
    τ ((D : A) * (x * ((D : A) * y * (↑D⁻¹ : A)))) = τ ((D : A) * (y * x)) := by
  calc τ ((D : A) * (x * ((D : A) * y * (↑D⁻¹ : A))))
      = τ ((((D : A) * x * ((D : A) * y)) * (↑D⁻¹ : A))) := by simp only [mul_assoc]
    _ = τ ((↑D⁻¹ : A) * ((D : A) * x * ((D : A) * y))) := htr _ (↑D⁻¹ : A)
    _ = τ ((((↑D⁻¹ : A) * (D : A)) * x) * ((D : A) * y)) := by simp only [mul_assoc]
    _ = τ (x * ((D : A) * y)) := by rw [Units.inv_mul, one_mul]
    _ = τ (((D : A) * y) * x) := htr x ((D : A) * y)
    _ = τ ((D : A) * (y * x)) := by simp only [mul_assoc]

/-- **Woronowicz `O_q(SU(2))` Modular Clock Step (`OqSU2ModularNakayama` Bridge):**
Iterating Woronowicz's modular automorphism `nuAlgEquiv q` `n` times scales generator
`α q` by `((q : R) ^ 2) ^ n` (`n` discrete modular clock ticks of factor `q²`). -/
theorem oqsu2_modular_clock_iterate {R : Type*} [CommRing R] (q : Rˣ) (n : ℕ) :
    ((OqSU2.nuAlgEquiv (R := R) q)^[n]) (OqSU2.α q) =
      (((q : R) ^ 2) ^ n) • OqSU2.α (R := R) q := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, map_smul, OqSU2.nuAlgEquiv_alpha, smul_smul, ← pow_succ]

end KMSModularClockVsTraciality

/-! ## 3. Layer-II/III Rieffel Step-Cost Split & `L_cal` Boundary Unit-Conversion Torsor -/

section RieffelStepCostAndBoundaryCalibration

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {A : Type*} [Ring A] [Algebra K A]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Under `D_∇ = q⁻¹ ∇_hor + ℏ_q ι_ξ ∇`, `steps` paired horizontal + Reeb transitions
have combined cost `steps * q⁻¹ + steps * hbarQ q = steps`, reconciling the unit step count
with the `q⁻¹ / ℏ_q` convex split. -/
theorem dirac_split_step_cost_identity {q : K} (steps : ℕ) :
    horizConeRadius q steps + reebCompTime q steps = (steps : K) := by
  unfold horizConeRadius reebCompTime hbarQ
  ring

/-- Rescaling a `LipSeminorm K A` by `L_cal⁻¹` (`L_cal` a positive unit), modeling conversion
from dimensionless Layer-II substrate distance to laboratory length units `L_cal`. -/
noncomputable def rescaleLipInv (L : LipSeminorm K A) (L_cal : K) (hL : 0 < L_cal)
    (hu : IsUnit L_cal) : LipSeminorm K A where
  toFun a := Ring.inverse L_cal * L.toFun a
  nonneg a := mul_nonneg (QOU.Core.RingInverse.inverse_pos_of_pos hL hu).le (L.nonneg a)
  map_one := by rw [L.map_one, mul_zero]
  homog c a := by rw [L.homog]; ring
  subadd a b := by
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left (L.subadd a b)
      (QOU.Core.RingInverse.inverse_pos_of_pos hL hu).le

/-- **Rieffel Distance Equivariance under `L_cal`:**
`L_cal * d` is a dual Rieffel–Kantorovich distance bound for `rescaleLipInv L L_cal hL hu`
iff `d` is a dual distance bound for the dimensionless substrate seminorm `L`. -/
theorem rescaleLipInv_dualBound_iff (L : LipSeminorm K A) {L_cal : K} (hL : 0 < L_cal)
    (hu : IsUnit L_cal) (φ ψ : UnitalState K A) (d : K) :
    IsDualBound (rescaleLipInv L L_cal hL hu) φ ψ (L_cal * d) ↔ IsDualBound L φ ψ d := by
  have e := Ring.mul_inverse_cancel _ hu
  have hi := QOU.Core.RingInverse.inverse_pos_of_pos hL hu
  constructor
  · intro hcal a ha
    have ha' : IsLipOne (rescaleLipInv L L_cal hL hu) (L_cal • a) := by
      unfold IsLipOne rescaleLipInv
      dsimp only
      rw [L.homog, abs_of_pos hL, ← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]
      exact ha
    have hbd := hcal (L_cal • a) ha'
    simp only [LinearMap.map_smul, smul_eq_mul, ← mul_sub, abs_mul, abs_of_pos hL] at hbd
    exact le_of_mul_le_mul_left hbd hL
  · intro hsub b hb
    have hb' : IsLipOne L (Ring.inverse L_cal • b) := by
      unfold IsLipOne
      rw [L.homog, abs_of_pos hi]
      exact hb
    have hbd := hsub _ hb'
    simp only [LinearMap.map_smul, smul_eq_mul, ← mul_sub, abs_mul, abs_of_pos hi] at hbd
    have hmul := mul_le_mul_of_nonneg_left hbd hL.le
    rwa [← mul_assoc, e, one_mul] at hmul

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- A unit factor cancels from a ratio: `(u x) / (u y) = x / y`. -/
theorem mul_inverse_mul_left {u : K} (hu : IsUnit u) (x y : K) :
    (u * x) * Ring.inverse (u * y) = x * Ring.inverse y := by
  rw [Ring.mul_inverse_rev]
  linear_combination x * Ring.inverse y * Ring.mul_inverse_cancel _ hu

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **`L_cal` Cancels Identically from All Comparison-Boundary Dimensionless Observables:**
For any calibration length `L_cal` that is a unit:
1. Length ratios `(L_cal * x) / (L_cal * y) = x / y`,
2. Calibrated causal cone slope `(L_cal * horizConeRadius q N) / (L_cal * reebCompTime q N) = causalSpeed q` (`N` a unit),
3. Calibrated Bekenstein–Hawking area ratio `(L_cal ^ 2 * A_sub) / (4 * (L_cal * ellP_sub) ^ 2) = A_sub / (4 * ellP_sub ^ 2)`. -/
theorem calibration_cancels_in_observables {L_cal q x y A_sub ellP_sub : K}
    (hL : IsUnit L_cal) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) {N : ℕ} (hN : IsUnit (N : K)) :
    (L_cal * x) * Ring.inverse (L_cal * y) = x * Ring.inverse y ∧
      (L_cal * horizConeRadius q N) * Ring.inverse (L_cal * reebCompTime q N) =
        causalSpeed q ∧
      (L_cal ^ 2 * A_sub) * Ring.inverse (4 * (L_cal * ellP_sub) ^ 2) =
        A_sub * Ring.inverse (4 * ellP_sub ^ 2) := by
  refine ⟨mul_inverse_mul_left hL x y, ?_, ?_⟩
  · rw [mul_inverse_mul_left hL, lieb_robinson_cone_slope hq hq1 N, mul_assoc,
      Ring.mul_inverse_cancel _ (show IsUnit (reebCompTime q N) from
        hN.mul (hbarQ_isUnit hq hq1)), mul_one]
  · rw [show 4 * (L_cal * ellP_sub) ^ 2 = L_cal ^ 2 * (4 * ellP_sub ^ 2) by ring]
    exact mul_inverse_mul_left (hL.pow 2) _ _

end RieffelStepCostAndBoundaryCalibration

/-! ## 4. Light-Cone (`LCQ`) Horizon Channel Counting & Rule-13a Area Conjecture -/

section LightConeHorizonChannelCountingAndConjecture

/-- Exact `U_q(𝔰𝔩₂)` / Temperley–Lieb singlet state-space dimension `dim ℋ_singlet(N_Σ)`
on a causal horizon cut pierced by `nPunct` spin-`1/2` punctures (at non-root-of-unity `q`):
`0` for odd `nPunct` (weight parity obstruction) and `catalan (nPunct / 2)` for even `nPunct`. -/
def tlSingletDim (nPunct : ℕ) : ℕ :=
  if nPunct % 2 = 0 then catalan (nPunct / 2) else 0

/-- Odd puncture count `2m + 1` admits zero `U_q(𝔰𝔩₂)` singlets. -/
theorem tlSingletDim_odd (m : ℕ) : tlSingletDim (2 * m + 1) = 0 := by
  unfold tlSingletDim
  have hmod : (2 * m + 1) % 2 = 1 := by omega
  simp [hmod]

/-- Even puncture count `2m` has exact singlet dimension `catalan m`. -/
theorem tlSingletDim_even (m : ℕ) : tlSingletDim (2 * m) = catalan m := by
  unfold tlSingletDim
  have hmod : (2 * m) % 2 = 0 := by omega
  have hdiv : (2 * m) / 2 = m := by omega
  simp [hmod, hdiv]

/-- Exact multiplicative recurrence `(m + 2) * catalan (m + 1) = 2 * (2 * m + 1) * catalan m`. -/
theorem catalan_step_recurrence (m : ℕ) :
    (m + 2) * catalan (m + 1) = 2 * (2 * m + 1) * catalan m := by
  have hc1 : (m + 2) * catalan (m + 1) = (m + 1).centralBinom :=
    succ_mul_catalan_eq_centralBinom (m + 1)
  have hc0 : (m + 1) * catalan m = m.centralBinom :=
    succ_mul_catalan_eq_centralBinom m
  have hstep : (m + 1) * ((m + 2) * catalan (m + 1)) =
      (m + 1) * (2 * (2 * m + 1) * catalan m) := by
    rw [hc1, Nat.succ_mul_centralBinom_succ m, ← hc0]
    ring
  exact Nat.eq_of_mul_eq_mul_left (Nat.succ_pos m) hstep

/-- Central binomial upper bound `m.centralBinom ≤ 4 ^ m` (the `U(1)` zero-magnetization
slice inside `2 ^ (2m) = 4 ^ m`). -/
theorem centralBinom_le_four_pow (m : ℕ) : m.centralBinom ≤ 4 ^ m := by
  induction m with
  | zero => simp
  | succ k ih =>
    have hmul : (k + 1) * (k + 1).centralBinom ≤ (k + 1) * 4 ^ (k + 1) := by
      rw [Nat.succ_mul_centralBinom_succ k, pow_succ]
      have hcoef : 2 * (2 * k + 1) ≤ (k + 1) * 4 := by omega
      calc 2 * (2 * k + 1) * k.centralBinom
          ≤ ((k + 1) * 4) * 4 ^ k := Nat.mul_le_mul hcoef ih
        _ = (k + 1) * (4 ^ k * 4) := by ring
    exact Nat.le_of_mul_le_mul_left hmul (Nat.succ_pos k)

/-- **Two-Sided Exponential Catalan Squeeze (`4^m / (m+1)² ≤ C_m ≤ 4^m`):**
Proves purely over `ℕ` that `tlSingletDim (2 * m) = catalan m` satisfies
`4 ^ m ≤ (m + 1) ^ 2 * catalan m` and `catalan m ≤ 4 ^ m` for every `m : ℕ`, pinning
the asymptotic microcanonical entropy per puncture to `(1/2) ln 4 = ln 2` with polynomial
prefactor deficit (sharpened by Stirling to Kaul–Majumdar's `-3/2 ln N_Σ`). -/
theorem catalan_two_sided_exponential_bounds (m : ℕ) :
    4 ^ m ≤ (m + 1) ^ 2 * catalan m ∧ catalan m ≤ 4 ^ m := by
  refine ⟨?_, ?_⟩
  · induction m with
    | zero => simp [catalan_zero]
    | succ k ih =>
      have hstep : (k + 1) * 4 ^ (k + 1) ≤ (k + 1) * ((k + 2) ^ 2 * catalan (k + 1)) := by
        calc (k + 1) * 4 ^ (k + 1)
            = 4 * (k + 1) * 4 ^ k := by rw [pow_succ]; ring
          _ ≤ 4 * (k + 1) * ((k + 1) ^ 2 * catalan k) :=
              Nat.mul_le_mul_left (4 * (k + 1)) ih
          _ = (4 * (k + 1) ^ 2) * ((k + 1) * catalan k) := by ring
          _ ≤ (2 * (k + 2) * (2 * k + 1)) * ((k + 1) * catalan k) := by
              apply Nat.mul_le_mul_right
              nlinarith
          _ = (k + 1) * ((k + 2) * (2 * (2 * k + 1) * catalan k)) := by ring
          _ = (k + 1) * ((k + 2) * ((k + 2) * catalan (k + 1))) := by
              rw [← catalan_step_recurrence k]
          _ = (k + 1) * ((k + 2) ^ 2 * catalan (k + 1)) := by ring
      exact Nat.le_of_mul_le_mul_left hstep (Nat.succ_pos k)
  · have hle : catalan m ≤ (m + 1) * catalan m :=
      Nat.le_mul_of_pos_left (catalan m) (Nat.succ_pos m)
    rw [succ_mul_catalan_eq_centralBinom] at hle
    exact le_trans hle (centralBinom_le_four_pow m)

/-- Balanced spin-`1/2` quantum dimension / `TL_n(q)` loop fugacity `[2]_q = q + q⁻¹`. -/
def qTwo {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) + ((q⁻¹ : Rˣ) : R)

/-- Balanced spin-`1` / adjoint quantum dimension `[3]_q = q² + 1 + q⁻²`. -/
def qThree {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2

/-- Jones subfactor index `[M : N] = [2]_q²` of a minimal Temperley–Lieb strand inclusion. -/
def jonesSubfactorIndex {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (qTwo q) ^ 2

/-- Two-puncture Clebsch–Gordan quantum-dimension identity `[2]_q² = 1 + [3]_q`
(`V_{1/2} ⊗ V_{1/2} ≅ V_0 ⊕ V_1`, singlet multiplicity `C_1 = 1`). -/
theorem qTwo_sq_eq_one_add_qThree {R : Type*} [CommRing R] (q : Rˣ) :
    jonesSubfactorIndex q = 1 + qThree q := by
  unfold jonesSubfactorIndex qTwo qThree
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  linear_combination 2 * hqq

/-- Four-puncture Clebsch–Gordan quantum-dimension decomposition:
`[2]_q⁴ = catalan 2 · 1 + 3 · [3]_q + [5]_q` (`V_{1/2}^{⊗ 4} ≅ 2 V_0 ⊕ 3 V_1 ⊕ V_2`),
exhibiting the Catalan singlet multiplicity `catalan 2 = 2` inside `[2]_q⁴` over any `[CommRing R]`. -/
theorem qTwo_fourth_clebsch_gordan {R : Type*} [CommRing R] (q : Rˣ) :
    (qTwo q) ^ 4 =
      (catalan 2 : R) * 1 + 3 * qThree q +
        ((q : R) ^ 4 + (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 4) := by
  have hc2 : catalan 2 = 2 := by
    have h := catalan_step_recurrence 1
    rw [catalan_one] at h
    change 3 * catalan 2 = 6 at h
    omega
  rw [hc2]
  push_cast
  unfold qTwo qThree
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hqq2 : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2 = 1 := by
    calc (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2
        = ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 2 := by ring
      _ = 1 := by rw [hqq]; ring
  linear_combination (4 * (q : R) ^ 2 + 4 * ((q⁻¹ : Rˣ) : R) ^ 2) * hqq + 6 * hqq2

/-- Woronowicz Haar single-puncture modular spin-`1/2` weights `p_+ = q² / (1 + q²)` and
`p_- = 1 / (1 + q²)` satisfy `p_+ + p_- = 1`, `p_+ - p_- = (q - q⁻¹) / (q + q⁻¹)`, and
modular ratio `p_+ / p_- = q²` over any commutative ring in which `q` and `1 + q²` are units
(then `q + q⁻¹ = q⁻¹ (1 + q²)` is a unit too). -/
theorem woronowicz_haar_puncture_weights {K : Type*} [CommRing K] {q : K}
    (hq : IsUnit q) (h1q2 : IsUnit (1 + q ^ 2)) :
    let pPlus := q ^ 2 * Ring.inverse (1 + q ^ 2)
    let pMinus := Ring.inverse (1 + q ^ 2)
    pPlus + pMinus = 1 ∧
      pPlus - pMinus = (q - Ring.inverse q) * Ring.inverse (q + Ring.inverse q) ∧
      pPlus * Ring.inverse pMinus = q ^ 2 := by
  dsimp only
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1q2
  have hs : Ring.inverse (q + Ring.inverse q) = q * Ring.inverse (1 + q ^ 2) := by
    apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
    linear_combination Ring.inverse (1 + q ^ 2) * e + e1
  refine ⟨by linear_combination e1, ?_, ?_⟩
  · rw [hs]; linear_combination Ring.inverse (1 + q ^ 2) * e
  · rw [QOU.Core.RingInverse.inverse_inverse_of_isUnit h1q2]
    linear_combination q ^ 2 * e1

/-- **Exact Bekenstein–Hawking Puncture Area Lock Equivalence:**
Over any commutative ring in which `4` is a unit, for `nPunct` (not a zero divisor) horizon
punctures of elementary area `ΔA = a0 * ellP²` (`A = nPunct * a0 * ellP²`, `ellP` a unit) and
extensive channel entropy `S = nPunct * s_punct`, the Bekenstein–Hawking quarter-area law
`S = A / (4 * ellP²)` holds **if and only if** `a0 = 4 * s_punct`. -/
theorem horizon_quarter_area_lock_iff {K : Type*} [CommRing K] (h4 : IsUnit (4 : K))
    {nPunct a0 ellP s_punct : K} (hN : IsRegular nPunct) (hell : IsUnit ellP) :
    nPunct * s_punct = (nPunct * a0 * ellP ^ 2) * Ring.inverse (4 * ellP ^ 2) ↔
      a0 = 4 * s_punct := by
  have e := Ring.mul_inverse_cancel _ (h4.mul (hell.pow 2))
  constructor
  · intro h
    apply hN.left
    dsimp only
    linear_combination -4 * h - nPunct * a0 * e
  · rintro rfl
    linear_combination -(nPunct * s_punct) * e

/-- **Honest Non-Tautology Refutation (`a0 = 1` Fails Quarter-Area Law Without Lock):**
If the elementary puncture area is set to the naive unit cell `a0 = 1`, then for every
channel entropy rate `s_punct ≠ 1 / 4` (including `ln 2`, `ln [2]_{q_0}`, and `ln [3]_{q_0}`),
`nPunct * s_punct ≠ (nPunct * 1 * ellP²) / (4 * ellP²)`. -/
theorem unit_puncture_area_misses_quarter_law {K : Type*} [CommRing K] (h4 : IsUnit (4 : K))
    {nPunct ellP s_punct : K} (hN : IsRegular nPunct) (hell : IsUnit ellP)
    (hs : s_punct ≠ Ring.inverse 4) :
    nPunct * s_punct ≠ (nPunct * 1 * ellP ^ 2) * Ring.inverse (4 * ellP ^ 2) := by
  intro heq
  have hlock := (horizon_quarter_area_lock_iff h4 hN hell).mp heq
  apply hs
  linear_combination -Ring.inverse 4 * hlock - s_punct * Ring.mul_inverse_cancel _ h4

/-- **Primary Conjecture Class (OPEN — ZERO instances; Rule 13a & §3b-cond):**
Isolates the two unproved Lorentzian CR / Light-Cone (`LCQ`) geometric premises required
to derive `S = A / (4 ℓ_{P,grav}²)` and fix `a0 = 4 * s_punct` without parameter tuning:
1. `modular_boost_entropy`: Bisognano–Wichmann / Unruh light-cone modular relation
   `S_hor(N) = (twoPi / hbar) * K_boost(N)` across the Rindler/null horizon cut (where
   `twoPi` denotes the Euclidean modular circle period `2π`), alongside microscopic
   puncture channel extensivity `S_hor(N) = N * s_punct`;
2. `raychaudhuri_null_focusing`: Einstein–Raychaudhuri null-sheet focusing on the Lorentzian
   lift of the CR structure (`cr-structure-lorentzian-lift`), `A_hor(N) = (4 * twoPi * G_grav / c³) * K_boost(N)`
   (where `4 * twoPi = 8π`).

Neither premise states the conclusion `S = A / (4 ℓ_P²)` or `a0 = 4 * s_punct`; both
conclusions are derived below by cancelling `twoPi` and `K_boost(N)`. -/
-- @conjecture: primary
class LCQHorizonPunctureAreaConjecture {K : Type*} [CommRing K]
    (twoPi hbar c G_grav s_punct : K)
    (S_hor A_hor K_boost : K → K) : Prop where
  /-- Microscopic extensive puncture channel count `S_hor(N) = N * s_punct`. -/
  microscopic_channel_entropy : ∀ nPunct : K, S_hor nPunct = nPunct * s_punct
  /-- Bisognano–Wichmann / Unruh modular horizon boost law `S_hor(N) = (2π / ℏ) K_boost(N)`. -/
  modular_boost_entropy : ∀ nPunct : K, S_hor nPunct = (twoPi * Ring.inverse hbar) * K_boost nPunct
  /-- Einstein–Raychaudhuri null-sheet focusing law `A_hor(N) = (8π G / c³) K_boost(N)`. -/
  raychaudhuri_null_focusing : ∀ nPunct : K,
    A_hor nPunct = (4 * twoPi * G_grav * Ring.inverse c ^ 3) * K_boost nPunct

/-- **Conditional Theorem (`§3b-cond` — derived from `LCQHorizonPunctureAreaConjecture`):**
Assuming `LCQHorizonPunctureAreaConjecture`, the modular boost period `twoPi` and boost
energy `K_boost(N)` cancel identically between `modular_boost_entropy` and
`raychaudhuri_null_focusing`, yielding:
1. `S_hor(N) = A_hor(N) / (4 * (hbar * G_grav / c³))` (`S = A / (4 ℓ_{P,grav}²)`), and
2. whenever `A_hor(N) = N * a0 * (hbar * G_grav / c³)` for `N` not a zero divisor, the
   elementary puncture area quantum is uniquely locked to `a0 = 4 * s_punct`.

The ring is commutative with `4`, `hbar`, `c` and `G_grav` units; nothing is asked of `twoPi`. -/
theorem bekenstein_hawking_and_puncture_lock_of_lcq {K : Type*} [CommRing K]
    (h4 : IsUnit (4 : K)) {twoPi hbar c G_grav s_punct : K} {S_hor A_hor K_boost : K → K}
    [hLCQ : LCQHorizonPunctureAreaConjecture twoPi hbar c G_grav s_punct S_hor A_hor K_boost]
    (hhbar : IsUnit hbar) (hc : IsUnit c) (hG : IsUnit G_grav) :
    let ellP_sq := hbar * G_grav * Ring.inverse c ^ 3
    (∀ nPunct : K, S_hor nPunct = A_hor nPunct * Ring.inverse (4 * ellP_sq)) ∧
      (∀ nPunct a0 : K, IsRegular nPunct → A_hor nPunct = nPunct * a0 * ellP_sq →
        a0 = 4 * s_punct) := by
  dsimp only
  have hell : IsUnit (4 * (hbar * G_grav * Ring.inverse c ^ 3)) :=
    h4.mul ((hhbar.mul hG).mul (hc.ringInverse.pow 3))
  have e := Ring.mul_inverse_cancel _ hell
  have eh := Ring.mul_inverse_cancel _ hhbar
  have hquarter : ∀ nPunct : K,
      S_hor nPunct = A_hor nPunct * Ring.inverse (4 * (hbar * G_grav * Ring.inverse c ^ 3)) := by
    intro nPunct
    rw [hLCQ.modular_boost_entropy nPunct, hLCQ.raychaudhuri_null_focusing nPunct]
    generalize Ring.inverse (4 * (hbar * G_grav * Ring.inverse c ^ 3)) = u at *
    linear_combination -(twoPi * Ring.inverse hbar * K_boost nPunct) * e
      + (4 * twoPi * G_grav * Ring.inverse c ^ 3 * K_boost nPunct * u) * eh
  refine ⟨hquarter, ?_⟩
  intro nPunct a0 hN hA
  have hS := hquarter nPunct
  rw [hLCQ.microscopic_channel_entropy nPunct, hA] at hS
  apply hN.left
  dsimp only
  linear_combination -4 * hS - nPunct * a0 * e

end LightConeHorizonChannelCountingAndConjecture

end QOU.GravitySpacetime.ReebLengthTimeAndLightConeEntropy
