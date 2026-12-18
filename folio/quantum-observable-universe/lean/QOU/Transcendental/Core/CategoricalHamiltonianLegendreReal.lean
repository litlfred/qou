import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Relativistic Worldline Legendre Derivation of `E = m_in c_q²` on the Causal Cone

Archimedean worldline calculus companion to `QOU.Core.CategoricalHamiltonianLegendre`
(`prop:mass-energy`, [leitner2026] Ch. 2 & Ch. 20), establishing over `ℝ` (`1 < q`, `|v| < c_q`):
- `worldlineLagrangian_hasDerivAt_momentum`: exact conjugate momentum `p = ∂L/∂v`;
- `worldlineLagrangian_newtonian_kinetic_identity`: Newtonian kinetic limit recovery;
- `worldlineEnergy_eq`, `worldlineEnergy_lorentz_gamma`, & `worldlineEnergy_rest`:
  Legendre energy `E(v) = m_in c_q² / √(1 - v² / c_q²)` and rest energy `E(0) = m_in c_q² = m_in / (q - 1)²`;
- `worldline_mass_shell_identity`: relativistic dispersion `E(v)² - p(v)² c_q² = (m_in c_q²)²`;
- `braidRestEnergy_eq_holonomyMass_div_sq_of_boost_equiv` & `braidWorldline_mass_shell_of_boost_equiv`:
  conditional corollaries under `[BraidBoostInertialEquivalence]`.
-/

set_option autoImplicit false

namespace QOU.Core.CategoricalHamiltonianLegendre

/-- Relativistic worldline Lagrangian `L(v) = -m_in c_q √(c_q² - v²)` on the `D_∇` causal cone
`|v| < c_q`, normalized so `L(v) - L(0) = (1/2) m_in v² + O(v⁴ / c_q²)`. -/
noncomputable def worldlineLagrangian (m_in q v : ℝ) : ℝ :=
  -m_in * lightconeSpeed q * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)

/-- Canonical worldline conjugate momentum `p(v) = ∂L/∂v = m_in c_q v / √(c_q² - v²)`. -/
noncomputable def worldlineMomentum (m_in q v : ℝ) : ℝ :=
  m_in * lightconeSpeed q * v / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)

/-- Relativistic worldline Hamiltonian / energy `E(v) := p(v) · v - L(v)` via the Legendre transform. -/
noncomputable def worldlineEnergy (m_in q v : ℝ) : ℝ :=
  worldlineMomentum m_in q v * v - worldlineLagrangian m_in q v

/-- **Exact Calculus Conjugate-Momentum Derivative (`∂L/∂v = p`):**
For `1 < q` and `|v| < lightconeSpeed q`, `worldlineLagrangian m_in q` has exact scalar
derivative `worldlineMomentum m_in q v` at `v`. -/
theorem worldlineLagrangian_hasDerivAt_momentum (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    HasDerivAt (worldlineLagrangian m_in q) (worldlineMomentum m_in q v) v := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hid : HasDerivAt (fun x : ℝ => x) 1 v := hasDerivAt_id v
  have hsq : HasDerivAt (fun x : ℝ => x ^ 2) (2 * v) v := by
    simpa using hasDerivAt_pow 2 v
  have hinner : HasDerivAt (fun x : ℝ => lightconeSpeed q ^ 2 - x ^ 2) (0 - 2 * v) v :=
    (hasDerivAt_const v (lightconeSpeed q ^ 2)).sub hsq
  have hsqrt : HasDerivAt (fun x : ℝ => Real.sqrt (lightconeSpeed q ^ 2 - x ^ 2))
      ((0 - 2 * v) / (2 * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))) v :=
    hinner.sqrt (ne_of_gt hcone)
  have hmul := hsqrt.const_mul (-m_in * lightconeSpeed q)
  have hval : (-m_in * lightconeSpeed q) *
      ((0 - 2 * v) / (2 * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))) =
      worldlineMomentum m_in q v := by
    unfold worldlineMomentum
    have hrt : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 :=
      ne_of_gt (Real.sqrt_pos.mpr hcone)
    field_simp [hrt]
    ring
  rw [hval] at hmul
  exact hmul

/-- **Exact Newtonian Kinetic Recovery Identity (`L(v) - L(0)`):**
`(L(v) - L(0)) * (√(c_q² - v²) + c_q) = m_in * c_q * v²`, confirming that as `v → 0`
(`√(c_q² - v²) + c_q → 2 c_q`), `L(v) - L(0) = (1/2) m_in v² + O(v⁴ / c_q²)`. -/
theorem worldlineLagrangian_newtonian_kinetic_identity (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    (worldlineLagrangian m_in q v - worldlineLagrangian m_in q 0) *
        (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) + lightconeSpeed q) =
      m_in * lightconeSpeed q * v ^ 2 := by
  have hcq : 0 ≤ lightconeSpeed q := le_of_lt (lightconeSpeed_pos hq)
  have hcone : 0 ≤ lightconeSpeed q ^ 2 - v ^ 2 :=
    le_of_lt (lightcone_cone_interior_pos hq hv)
  unfold worldlineLagrangian
  have h0 : Real.sqrt (lightconeSpeed q ^ 2 - 0 ^ 2) = lightconeSpeed q := by
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero,
      Real.sqrt_sq hcq]
  rw [h0]
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) *
      Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.mul_self_sqrt hcone
  linear_combination -m_in * lightconeSpeed q * hsq

/-- **Exact Worldline Legendre Transform (`E(v) = m_in c_q³ / √(c_q² - v²)`):**
Inside the causal cone (`1 < q`, `|v| < c_q`),
`worldlineEnergy m_in q v = m_in * lightconeSpeed q ^ 3 / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)`. -/
theorem worldlineEnergy_eq (m_in q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m_in q v =
      m_in * lightconeSpeed q ^ 3 / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hrt : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr hcone)
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.sq_sqrt (le_of_lt hcone)
  unfold worldlineEnergy worldlineMomentum worldlineLagrangian
  rw [eq_div_iff hrt]
  have hmul : (m_in * lightconeSpeed q * v / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) * v -
      -m_in * lightconeSpeed q * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) *
      Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) =
      m_in * lightconeSpeed q * v ^ 2 +
      m_in * lightconeSpeed q * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 := by
    field_simp [hrt]
    ring
  rw [hmul, hsq]
  ring

/-- **Standard Lorentz-Factor Form (`E(v) = m_in c_q² / √(1 - v² / c_q²)`):** -/
theorem worldlineEnergy_lorentz_gamma (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m_in q v =
      m_in * lightconeSpeed q ^ 2 / Real.sqrt (1 - v ^ 2 / lightconeSpeed q ^ 2) := by
  have hcq_pos : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hcq_ne : lightconeSpeed q ≠ 0 := ne_of_gt hcq_pos
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have h1mv : 0 < 1 - v ^ 2 / lightconeSpeed q ^ 2 := by
    have hdiv : (lightconeSpeed q ^ 2 - v ^ 2) / lightconeSpeed q ^ 2 =
        1 - v ^ 2 / lightconeSpeed q ^ 2 := by
      field_simp [hcq_ne]
    rw [← hdiv]
    exact div_pos hcone (sq_pos_of_pos hcq_pos)
  have hsplit : lightconeSpeed q ^ 2 - v ^ 2 =
      lightconeSpeed q ^ 2 * (1 - v ^ 2 / lightconeSpeed q ^ 2) := by
    field_simp [hcq_ne]
  rw [worldlineEnergy_eq m_in q v hq hv, hsplit,
    Real.sqrt_mul (sq_nonneg (lightconeSpeed q)), Real.sqrt_sq (le_of_lt hcq_pos)]
  have hrt1 : Real.sqrt (1 - v ^ 2 / lightconeSpeed q ^ 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr h1mv)
  field_simp [hcq_ne, hrt1]

/-- **Rest-Frame Mass–Energy Theorem (`v = 0`):**
At rest (`v = 0`), the Legendre energy equals `m_in * c_q² = m_in / (q - 1)²`. -/
theorem worldlineEnergy_rest (m_in q : ℝ) (hq : 1 < q) :
    worldlineEnergy m_in q 0 = m_in * lightconeSpeed q ^ 2 ∧
      worldlineEnergy m_in q 0 = m_in / (q - 1) ^ 2 := by
  have hcq_pos : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hv0 : |(0 : ℝ)| < lightconeSpeed q := by simpa only [abs_zero] using hcq_pos
  have hrest : worldlineEnergy m_in q 0 = m_in * lightconeSpeed q ^ 2 := by
    rw [worldlineEnergy_lorentz_gamma m_in q 0 hq hv0]
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_div, sub_zero,
      Real.sqrt_one, div_one]
  refine ⟨hrest, ?_⟩
  rw [hrest]
  unfold lightconeSpeed
  have hsub : q - 1 ≠ 0 := ne_of_gt (sub_pos.mpr hq)
  field_simp [hsub]

/-- **Exact Relativistic Mass-Shell Identity (`E² - p² c_q² = (m_in c_q²)²`):**
Holds identically for every sub-lightcone velocity `|v| < c_q` (`1 < q`). -/
theorem worldline_mass_shell_identity (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    (worldlineEnergy m_in q v) ^ 2 - (worldlineMomentum m_in q v) ^ 2 * lightconeSpeed q ^ 2 =
      (m_in * lightconeSpeed q ^ 2) ^ 2 := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hrt : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr hcone)
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.sq_sqrt (le_of_lt hcone)
  rw [worldlineEnergy_eq m_in q v hq hv]
  unfold worldlineMomentum
  have hfrac :
      (m_in * lightconeSpeed q ^ 3 / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) ^ 2 -
        (m_in * lightconeSpeed q * v / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) ^ 2 *
          lightconeSpeed q ^ 2 =
      m_in ^ 2 * lightconeSpeed q ^ 4 * (lightconeSpeed q ^ 2 - v ^ 2) /
        Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 := by
    field_simp [hrt]
  rw [hfrac, hsq]
  have hcone_ne : lightconeSpeed q ^ 2 - v ^ 2 ≠ 0 := ne_of_gt hcone
  field_simp [hcone_ne]

/-- Rest-frame worldline Legendre energy of a braid class `β` carrying kinematic inertia `inertialMass β`. -/
noncomputable def braidRestEnergy {BraidClass : Type*}
    (inertialMass : BraidClass → ℝ) (q : ℝ) (β : BraidClass) : ℝ :=
  worldlineEnergy (inertialMass β) q 0

/-- **Conditional Braid Rest-Energy Theorem (`prop:mass-energy`, `§3b-cond`):**
Combining the unconditional worldline Legendre rest theorem (`worldlineEnergy_rest`) with
`[BraidBoostInertialEquivalence]` yields `𝔈(β) = 𝔪(β) · c_q² = 𝔪(β) / (q - 1)²`. -/
theorem braidRestEnergy_eq_holonomyMass_div_sq_of_boost_equiv
    {BraidClass : Type*} {inertialMass holonomyMass : BraidClass → ℝ}
    [hBoost : BraidBoostInertialEquivalence BraidClass inertialMass holonomyMass]
    (q : ℝ) (hq : 1 < q) (β : BraidClass) :
    braidRestEnergy inertialMass q β = holonomyMass β * lightconeSpeed q ^ 2 ∧
      braidRestEnergy inertialMass q β = holonomyMass β / (q - 1) ^ 2 := by
  unfold braidRestEnergy
  rw [hBoost.inertial_eq_holonomy β]
  exact worldlineEnergy_rest (holonomyMass β) q hq

/-- **Conditional Braid Dispersion / Mass-Shell Relation (`§3b-cond`):**
Under `[BraidBoostInertialEquivalence]`, a braid class boosted to velocity `|v| < c_q` satisfies
`E(v)² - p(v)² c_q² = (𝔪(β) / (q - 1)²)²`. -/
theorem braidWorldline_mass_shell_of_boost_equiv
    {BraidClass : Type*} {inertialMass holonomyMass : BraidClass → ℝ}
    [hBoost : BraidBoostInertialEquivalence BraidClass inertialMass holonomyMass]
    (q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) (β : BraidClass) :
    (worldlineEnergy (inertialMass β) q v) ^ 2 -
        (worldlineMomentum (inertialMass β) q v) ^ 2 * lightconeSpeed q ^ 2 =
      (holonomyMass β / (q - 1) ^ 2) ^ 2 := by
  rw [hBoost.inertial_eq_holonomy β, worldline_mass_shell_identity (holonomyMass β) q v hq hv]
  unfold lightconeSpeed
  have hsub : q - 1 ≠ 0 := ne_of_gt (sub_pos.mpr hq)
  field_simp [hsub]

end QOU.Core.CategoricalHamiltonianLegendre
