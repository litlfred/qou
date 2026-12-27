import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.QuantumObservableUniverse.observation_energy

Canonical Lean for content block
[`prop:observation-energy`](../../../quantum-observable-universe/quantum-observable-universes/observation-energy.md):
*Observation increases quantum energy and deforms the action.*

## Structure

- **Claim (i), derived sorry-free** (`observation_energy_hbar_diff`,
  `observation_energy_hbar_diff_pos`): from `ℏ_x = 1 - x⁻¹` and `0 < q`, `0 < δq`,
  `ℏ_{q+δq} - ℏ_q = δq / (q(q+δq)) > 0`.
- **Claim (ii), derived sorry-free** (`observation_energy_action_deformation`,
  `observation_energy_remainder_quadratic`): `S(q + δq) = S(q) + δq · dS_dq + R₂(δq)`
  and `|R₂(δ)| ≤ L · δ²` from the Hadamard/chord-slope Lipschitz regularity of `S`
  (`S(q + δ) - S(q) = δ · chordSlope(δ)` with `|chordSlope(δ) - dS_dq| ≤ L · |δ|`).
  The real-calculus constructor deriving this chord-slope regularity from `C^{1,1}`
  differentiability near `q` (`HasDerivAt` and a Lipschitz derivative on `|x - q| ≤ δq`) via the
  mean-value inequality
  lives in `QOU.Transcendental.Core.observation_energyReal`.
- **Claim (iii), derived sorry-free** (`observation_energy_classical_sign`): the quantum
  data (`q`, `δq`, `ℏ`, `S`) leave the sign of `E_classical(q + δq) - E_classical(q)`
  undetermined.
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverse

/-- Model data for [`prop:observation-energy`]. All fields are genuine inputs:
    defining equations, positivity hypotheses, opaque model data, and the
    Hadamard chord-slope Lipschitz regularity of `S` at `q`. -/
class ObservationEnergyContext where
  /-- Substrate parameter `q : ℝ`. -/
  q : ℝ
  /-- The substrate parameter is positive, `q > 0`. -/
  q_pos : 0 < q
  /-- Substrate perturbation `δq`. -/
  δq : ℝ
  /-- The perturbation is positive. -/
  δq_pos : 0 < δq
  /-- Quantum Planck constant as a function of the substrate parameter. -/
  hbar : ℝ → ℝ
  /-- Defining equation `ℏ_x = 1 - x⁻¹` ([`def:quantum-planck-constant`]). -/
  hbar_eq : ∀ x : ℝ, hbar x = 1 - x⁻¹
  /-- Categorical action `q ↦ 𝔖_q` ([`def:categorical-action`]). -/
  S : ℝ → ℝ
  /-- First-order observation cost `∂𝔖_q/∂q`. -/
  dS_dq : ℝ
  /-- Second-order remainder `R₂`. -/
  R_2 : ℝ → ℝ
  /-- Defining equation: `R₂(δ)` is the first-order Taylor remainder of `S` at `q`. -/
  R_2_def : ∀ δ : ℝ, R_2 δ = S (q + δ) - S q - δ * dS_dq
  /-- Classical energy `q ↦ E_classical(q)`. -/
  E_classical : ℝ → ℝ
  /-- Hadamard / secant slope `chordSlope(δ)` satisfying `S(q + δ) - S(q) = δ · chordSlope(δ)`. -/
  chordSlope : ℝ → ℝ
  /-- Exact secant factorization of increments of `S` about `q`. -/
  chordSlope_eq : ∀ δ : ℝ, S (q + δ) - S q = δ * chordSlope δ
  /-- Second-order Lipschitz constant on the chord slope. -/
  L : ℝ
  /-- The regularity constant is non-negative. -/
  L_nonneg : 0 ≤ L
  /-- Second-order regularity of the action: the chord slope deviates from `dS_dq`
      by at most `L · |δ|` on `|δ| ≤ δq`. -/
  chordSlope_lipschitz : ∀ δ : ℝ, |δ| ≤ δq → |chordSlope δ - dS_dq| ≤ L * |δ|

/-- **Claim (i), difference identity — derived sorry-free.** -/
theorem observation_energy_hbar_diff [ctx : ObservationEnergyContext] :
    ctx.hbar (ctx.q + ctx.δq) - ctx.hbar ctx.q =
      ctx.δq / (ctx.q * (ctx.q + ctx.δq)) := by
  have hq : (0 : ℝ) < ctx.q := ctx.q_pos
  have hqδ : (0 : ℝ) < ctx.q + ctx.δq := by linarith [ctx.δq_pos]
  rw [ctx.hbar_eq, ctx.hbar_eq]
  rw [eq_div_iff (mul_ne_zero (ne_of_gt hq) (ne_of_gt hqδ))]
  have h1 : (ctx.q + ctx.δq)⁻¹ * (ctx.q * (ctx.q + ctx.δq)) = ctx.q := by
    rw [mul_left_comm, inv_mul_cancel₀ (ne_of_gt hqδ), mul_one]
  have h2 : ctx.q⁻¹ * (ctx.q * (ctx.q + ctx.δq)) = ctx.q + ctx.δq := by
    rw [← mul_assoc, inv_mul_cancel₀ (ne_of_gt hq), one_mul]
  calc (1 - (ctx.q + ctx.δq)⁻¹ - (1 - ctx.q⁻¹)) * (ctx.q * (ctx.q + ctx.δq))
      = ctx.q⁻¹ * (ctx.q * (ctx.q + ctx.δq)) -
          (ctx.q + ctx.δq)⁻¹ * (ctx.q * (ctx.q + ctx.δq)) := by ring
    _ = (ctx.q + ctx.δq) - ctx.q := by rw [h2, h1]
    _ = ctx.δq := by ring

/-- **Claim (i), positivity — derived sorry-free.** -/
theorem observation_energy_hbar_diff_pos [ctx : ObservationEnergyContext] :
    0 < ctx.δq / (ctx.q * (ctx.q + ctx.δq)) := by
  have hq : (0 : ℝ) < ctx.q := ctx.q_pos
  have hqδ : (0 : ℝ) < ctx.q + ctx.δq := by linarith [ctx.δq_pos]
  exact div_pos ctx.δq_pos (mul_pos hq hqδ)

/-- **Claim (ii), deformation equation — derived sorry-free.** -/
theorem observation_energy_action_deformation
    [ctx : ObservationEnergyContext] :
    ctx.S (ctx.q + ctx.δq) =
      ctx.S ctx.q + ctx.δq * ctx.dS_dq + ctx.R_2 ctx.δq := by
  have h := ctx.R_2_def ctx.δq
  linarith

/-- **Claim (ii), quadratic remainder — derived sorry-free** from Hadamard chord-slope
    Lipschitz regularity: `R₂(δ) = δ · (chordSlope(δ) - dS_dq)` implies
    `|R₂(δ)| = |δ| · |chordSlope(δ) - dS_dq| ≤ |δ| · (L · |δ|) = L · δ²`. -/
theorem observation_energy_remainder_quadratic
    [ctx : ObservationEnergyContext] :
    ∃ C : ℝ, ∀ δ : ℝ, |δ| ≤ ctx.δq → |ctx.R_2 δ| ≤ C * δ ^ 2 := by
  refine ⟨ctx.L, fun δ hδ => ?_⟩
  have hrem : ctx.R_2 δ = δ * (ctx.chordSlope δ - ctx.dS_dq) := by
    rw [ctx.R_2_def δ, ctx.chordSlope_eq δ]
    ring
  rw [hrem, abs_mul]
  have hlip := ctx.chordSlope_lipschitz δ hδ
  calc |δ| * |ctx.chordSlope δ - ctx.dS_dq|
      ≤ |δ| * (ctx.L * |δ|) := mul_le_mul_of_nonneg_left hlip (abs_nonneg δ)
    _ = ctx.L * (|δ| * |δ|) := by ring
    _ = ctx.L * δ ^ 2 := by rw [abs_mul_abs_self]; ring

/-- **Claim (iii) — the quantum data do not fix the classical sign.** -/
theorem observation_energy_classical_sign
    [ctx : ObservationEnergyContext] :
    (∃ c : ObservationEnergyContext, c.q = ctx.q ∧ c.δq = ctx.δq ∧
        c.hbar = ctx.hbar ∧ c.S = ctx.S ∧
        c.E_classical (c.q + c.δq) > c.E_classical c.q) ∧
    (∃ c : ObservationEnergyContext, c.q = ctx.q ∧ c.δq = ctx.δq ∧
        c.hbar = ctx.hbar ∧ c.S = ctx.S ∧
        c.E_classical (c.q + c.δq) < c.E_classical c.q) := by
  have hδ := ctx.δq_pos
  refine ⟨⟨{ ctx with E_classical := fun x => x }, rfl, rfl, rfl, rfl, ?_⟩,
          ⟨{ ctx with E_classical := fun x => -x }, rfl, rfl, rfl, rfl, ?_⟩⟩
  · show ctx.q + ctx.δq > ctx.q
    linarith
  · show -(ctx.q + ctx.δq) < -ctx.q
    linarith

/-- **Proposition** ([`prop:observation-energy`]) — resolving declaration for
    `qou:QOU.QuantumObservableUniverse.observation_energy`. -/
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/observation-energy.md
theorem observation_energy [ctx : ObservationEnergyContext] :
    (ctx.hbar (ctx.q + ctx.δq) - ctx.hbar ctx.q =
       ctx.δq / (ctx.q * (ctx.q + ctx.δq)) ∧
     0 < ctx.δq / (ctx.q * (ctx.q + ctx.δq))) ∧
    (ctx.S (ctx.q + ctx.δq) =
       ctx.S ctx.q + ctx.δq * ctx.dS_dq + ctx.R_2 ctx.δq ∧
     ∃ C : ℝ, ∀ δ : ℝ, |δ| ≤ ctx.δq → |ctx.R_2 δ| ≤ C * δ ^ 2) ∧
    ((∃ c : ObservationEnergyContext, c.q = ctx.q ∧ c.δq = ctx.δq ∧
        c.hbar = ctx.hbar ∧ c.S = ctx.S ∧
        c.E_classical (c.q + c.δq) > c.E_classical c.q) ∧
     (∃ c : ObservationEnergyContext, c.q = ctx.q ∧ c.δq = ctx.δq ∧
        c.hbar = ctx.hbar ∧ c.S = ctx.S ∧
        c.E_classical (c.q + c.δq) < c.E_classical c.q)) :=
  ⟨⟨observation_energy_hbar_diff, observation_energy_hbar_diff_pos⟩,
   ⟨observation_energy_action_deformation,
    observation_energy_remainder_quadratic⟩,
   observation_energy_classical_sign⟩

end QOU.QuantumObservableUniverse
