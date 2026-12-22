import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# Growth of the quantum-pressure radius with the number of sites: the archimedean step

The algebraic part of this module lives in `QOU.Core.PressureRadiusGrowth` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `energy_nonneg` (kept with it, because their statements or proofs are analytic or use it: `energy`, `rayleighSet`, `lam0`, `bddBelow_rayleighSet`, `rayleighSet_mono`, `energy_ind`, `mem_rayleighSet_ind`, `lam0_anti`, `lam0_le_boundary`, `card_div_boundary_le_inv_lam0`, `PressureCellRadius`, `radius_mono`, …). Every declaration whose statement and proof are algebraic lives in Core.

This file is split into a chain under `PressureRadiusGrowth/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

set_option linter.unusedSectionVars false

namespace QOU.Nuclear.PressureRadiusGrowth

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Dirichlet energy over ordered pairs, `Σᵢ Σⱼ wᵢⱼ (xᵢ − xⱼ)²`. -/
def energy (w : V → V → ℝ) (x : V → ℝ) : ℝ := ∑ i, ∑ j, w i j * (x i - x j) ^ 2

/-- Rayleigh quotients of nonzero amplitudes grounded off `S`. -/
def rayleighSet (w : V → V → ℝ) (S : Finset V) : Set ℝ :=
  {r | ∃ x : V → ℝ, (∀ i, i ∉ S → x i = 0) ∧ x ≠ 0 ∧ r = energy w x / norm2 x}

/-- Lowest grounded mode `λ₀(S)` (the constant quantum pressure of the ground amplitude). -/
noncomputable def lam0 (w : V → V → ℝ) (S : Finset V) : ℝ := sInf (rayleighSet w S)

theorem energy_nonneg (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) (x : V → ℝ) :
    0 ≤ energy w x :=
  Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    mul_nonneg (hw i j) (sq_nonneg _)

theorem bddBelow_rayleighSet (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) (S : Finset V) :
    BddBelow (rayleighSet w S) := by
  refine ⟨0, ?_⟩
  rintro r ⟨x, -, -, rfl⟩
  exact div_nonneg (energy_nonneg w hw x) (norm2_nonneg x)

theorem rayleighSet_mono (w : V → V → ℝ) {S T : Finset V} (h : S ⊆ T) :
    rayleighSet w S ⊆ rayleighSet w T := by
  rintro r ⟨x, hx, hx0, rfl⟩
  exact ⟨x, fun i hi => hx i (fun hs => hi (h hs)), hx0, rfl⟩

theorem energy_ind (w : V → V → ℝ) (S : Finset V) : energy w (ind S) = boundary w S := by
  unfold energy boundary ind
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [hi, hj]

theorem mem_rayleighSet_ind (w : V → V → ℝ) {S : Finset V} (hS : S.Nonempty) :
    boundary w S / S.card ∈ rayleighSet w S :=
  ⟨ind S, fun i hi => by simp [ind, hi], ind_ne_zero hS, by rw [energy_ind, norm2_ind]⟩

/-- **Conjecture (no instance).** The absolute Coulomb radius of the site set is one bond length
times the pressure radius, and one bond is the cell of two divisor steps, `ℓ = q²·λ̄_π`. -/
class PressureCellRadius (V : Type*) [Fintype V] [DecidableEq V] where
  w : V → V → ℝ
  w_nonneg : ∀ i j, 0 ≤ w i j
  q : ℝ
  lpi : ℝ
  lpi_pos : 0 < lpi
  radius : Finset V → ℝ
  radius_eq : ∀ S, radius S = q ^ 2 * lpi / Real.sqrt (lam0 w S)
end QOU.Nuclear.PressureRadiusGrowth
