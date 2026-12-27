import QOU.Core.CategoricalHamiltonianLegendre
import QOU.Core.EnergyMomentumRelation
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Mass–Energy Equivalence via the Causal-Cone Legendre Transform

Derives `prop:mass-energy` (`E(0) = m c_q² = m / (q - 1)²`) from `def:categorical-hamiltonian`
(`QOU.Core.CategoricalHamiltonianLegendre`) over `ℝ` (`1 < q`, `|v| < c_q`):
1. The relativistic worldline Lagrangian
   `L(v) = -m_in c_q √(c_q² - v²)` on the `𝒟_∇` causal cone `c_q = 1 / (q - 1)` has calculus
   conjugate momentum `p(v) = ∂L/∂v` (`worldline_momentum_hasDerivAt`), Legendre energy
   `E(v) = m_in c_q² / √(1 - v² / c_q²)` (`worldline_legendre_energy`), rest value
   `E(0) = m_in c_q² = energy q m_in` (`worldline_rest_eq_energy`), and mass-shell relation
   `E(v)² - p(v)² c_q² = (energy q m_in)²` (`worldline_mass_shell`).
2. The Legendre energy and momentum are `γ m c_q²` and `γ m v` for the Lorentz factor
   `γ = c_q / √(c_q² - v²)`, which satisfies `γ² (c_q² - v²) = c_q²` (`lorentzFactor_cone`), so the
   mass shell is the ring-level identity `QOU.Core.EnergyMomentumRelation.energy_momentum_relation`
   (`prop:energy-momentum-relation`) at that `γ` (`worldline_mass_shell_of_ring`).
3. As `q → 1`, `speedOfLightSq q = 1 / (q - 1)² → ∞` (`massEnergy_classical_limit`).

LaTeX label: `prop:mass-energy`

**Ground ring**: `ℝ` (archimedean specialisation: `Real.sqrt`, sub-lightcone ordering `|v| < c_q`,
and the `ε`-`δ` limit as `q → 1`).

## References
- [leitner2026] `def:categorical-hamiltonian`, `prop:energy-momentum-relation`, `prop:mass-energy`
-/

set_option autoImplicit false

namespace QOU.Information

open QOU.Core.CategoricalHamiltonianLegendre

/-- Squared causal-cone speed `c_q² = 1 / (q - 1)²`. -/
-- Ref: [leitner2026] Ch. 20, prop:mass-energy
noncomputable def speedOfLightSq (q : ℝ) : ℝ :=
  1 / (q - 1) ^ 2

/-- Rest energy functional `𝔈(q, m) = m · c_q² = m / (q - 1)²`. -/
-- Ref: [leitner2026] Ch. 20, prop:mass-energy
noncomputable def energy (q m : ℝ) : ℝ :=
  m * speedOfLightSq q

/-- Compatibility between `speedOfLightSq q` and `(lightconeSpeed q)²`. -/
theorem speedOfLightSq_eq_lightconeSpeed_sq (q : ℝ) :
    speedOfLightSq q = lightconeSpeed q ^ 2 := by
  unfold speedOfLightSq lightconeSpeed
  rw [Ring.inverse_eq_inv', one_div, inv_pow]

/-- **Exact Calculus Conjugate Momentum (`∂L/∂v = p`)** on the `c_q` causal cone. -/
theorem worldline_momentum_hasDerivAt (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    HasDerivAt (worldlineLagrangian m_in q) (worldlineMomentum m_in q v) v :=
  worldlineLagrangian_hasDerivAt_momentum m_in q v hq hv

/-- **Worldline Legendre Energy Formula (`E(v) = m_in c_q² / √(1 - v² / c_q²)`).** -/
theorem worldline_legendre_energy (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m_in q v =
      m_in * lightconeSpeed q ^ 2 / Real.sqrt (1 - v ^ 2 / lightconeSpeed q ^ 2) :=
  worldlineEnergy_lorentz_gamma m_in q v hq hv

/-- **Rest-Frame Legendre Derivation (`v = 0`):**
`worldlineEnergy m_in q 0 = energy q m_in = m_in / (q - 1)²`. -/
theorem worldline_rest_eq_energy (m_in q : ℝ) (hq : 1 < q) :
    worldlineEnergy m_in q 0 = energy q m_in ∧
      energy q m_in = m_in / (q - 1) ^ 2 := by
  obtain ⟨h1, h2⟩ := worldlineEnergy_rest m_in q hq
  have heq : energy q m_in = m_in * lightconeSpeed q ^ 2 := by
    unfold energy
    rw [speedOfLightSq_eq_lightconeSpeed_sq]
  exact ⟨h1.trans heq.symm, heq.trans (h1.symm.trans h2)⟩

/-- **Worldline Mass-Shell Identity:**
`E(v)² - p(v)² c_q² = (energy q m_in)²` for all `|v| < c_q` (`1 < q`). -/
theorem worldline_mass_shell (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    (worldlineEnergy m_in q v) ^ 2 - (worldlineMomentum m_in q v) ^ 2 * lightconeSpeed q ^ 2 =
      (energy q m_in) ^ 2 := by
  rw [worldline_mass_shell_identity m_in q v hq hv]
  unfold energy
  rw [speedOfLightSq_eq_lightconeSpeed_sq]

/-- Lorentz factor `γ(v) = c_q / √(c_q² - v²)` on the causal cone. -/
noncomputable def lorentzFactor (q v : ℝ) : ℝ :=
  lightconeSpeed q / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)

/-- The Lorentz factor satisfies the ring-level cone condition `γ² (c_q² - v²) = c_q²`. -/
theorem lorentzFactor_cone (q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    lorentzFactor q v ^ 2 * (lightconeSpeed q ^ 2 - v ^ 2) = lightconeSpeed q ^ 2 := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.sq_sqrt (le_of_lt hcone)
  unfold lorentzFactor
  rw [div_pow, hsq]
  field_simp [ne_of_gt hcone]

/-- The Legendre energy is the ring-level energy `γ m c_q²` at the Lorentz factor. -/
theorem worldlineEnergy_eq_ring (m_in q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m_in q v =
      QOU.Core.EnergyMomentumRelation.energy (lorentzFactor q v) m_in (lightconeSpeed q) := by
  rw [worldlineEnergy_eq m_in q v hq hv]
  unfold QOU.Core.EnergyMomentumRelation.energy lorentzFactor
  ring

/-- The conjugate momentum is the ring-level momentum `γ m v` at the Lorentz factor. -/
theorem worldlineMomentum_eq_ring (m_in q v : ℝ) :
    worldlineMomentum m_in q v =
      QOU.Core.EnergyMomentumRelation.momentum (lorentzFactor q v) m_in v := by
  unfold worldlineMomentum QOU.Core.EnergyMomentumRelation.momentum lorentzFactor
  ring

/-- **Mass shell as the realisation of `prop:energy-momentum-relation`:** the ring-level identity
`E² - p² c² = (m c²)²` at `γ = c_q / √(c_q² - v²)` gives the worldline mass shell. -/
theorem worldline_mass_shell_of_ring (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    (worldlineEnergy m_in q v) ^ 2 - (worldlineMomentum m_in q v) ^ 2 * lightconeSpeed q ^ 2 =
      (energy q m_in) ^ 2 := by
  rw [worldlineEnergy_eq_ring m_in q v hq hv, worldlineMomentum_eq_ring m_in q v,
    QOU.Core.EnergyMomentumRelation.energy_momentum_relation (lightconeSpeed q) v
      (lorentzFactor q v) m_in (lorentzFactor_cone q v hq hv)]
  unfold energy
  rw [speedOfLightSq_eq_lightconeSpeed_sq]

/-- At `q → 1`, `speedOfLightSq q = 1 / (q - 1)²` diverges to `+∞`, recovering the classical
Galilean limit `c_q → ∞`. -/
-- Ref: [leitner2026] Ch. 20, prop:mass-energy
theorem massEnergy_classical_limit :
    ∀ ε > 0, ∃ δ > 0, ∀ q : ℝ, 0 < |q - 1| → |q - 1| < δ →
    1 / ε < speedOfLightSq q := by
  intro ε hε
  refine ⟨Real.sqrt ε, Real.sqrt_pos.mpr hε, ?_⟩
  intro q hq_ne hq_lt
  unfold speedOfLightSq
  have h_sq_pos : (0 : ℝ) < (q - 1) ^ 2 := by
    rw [← sq_abs]
    exact pow_pos hq_ne 2
  have hlt : (q - 1) ^ 2 < ε :=
    calc (q - 1) ^ 2 = |q - 1| ^ 2 := by rw [sq_abs]
      _ < (Real.sqrt ε) ^ 2 := by
          apply sq_lt_sq'
          · linarith [abs_nonneg (q - 1)]
          · exact hq_lt
      _ = ε := Real.sq_sqrt (le_of_lt hε)
  exact one_div_lt_one_div_of_lt h_sq_pos hlt

/-- **Mass–energy equivalence** (`prop:mass-energy`).

For `1 < q` and `|v| < c_q`, the worldline Lagrangian has conjugate momentum `p = ∂L/∂v`, Legendre
energy `E(v) = m_in c_q²/√(1 − v²/c_q²)`, mass shell `E² − p² c_q² = (m_in c_q²)²` (the ring-level
`prop:energy-momentum-relation` at `γ = c_q/√(c_q² − v²)`), and rest energy
`E(0) = m_in c_q² = m_in/(q − 1)²`; and `c_q² → ∞` as `q → 1` (classical limit). -/
theorem mass_energy_equivalence (m_in q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    HasDerivAt (worldlineLagrangian m_in q) (worldlineMomentum m_in q v) v ∧
      worldlineEnergy m_in q v =
        m_in * lightconeSpeed q ^ 2 / Real.sqrt (1 - v ^ 2 / lightconeSpeed q ^ 2) ∧
      (worldlineEnergy m_in q v) ^ 2 - (worldlineMomentum m_in q v) ^ 2 * lightconeSpeed q ^ 2 =
        (energy q m_in) ^ 2 ∧
      worldlineEnergy m_in q 0 = energy q m_in ∧
      energy q m_in = m_in / (q - 1) ^ 2 ∧
      (∀ ε > 0, ∃ δ > 0, ∀ q' : ℝ, 0 < |q' - 1| → |q' - 1| < δ → 1 / ε < speedOfLightSq q') :=
  ⟨worldline_momentum_hasDerivAt m_in q v hq hv,
    worldline_legendre_energy m_in q v hq hv,
    worldline_mass_shell_of_ring m_in q v hq hv,
    (worldline_rest_eq_energy m_in q hq).1,
    (worldline_rest_eq_energy m_in q hq).2,
    massEnergy_classical_limit⟩

end QOU.Information
