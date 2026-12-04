import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# Growth of the quantum-pressure radius with the number of sites: the archimedean step

The algebraic part of this module lives in `QOU.Core.PressureRadiusGrowth` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `energy_nonneg` (kept with it, because their statements or proofs are analytic or use it: `energy`, `rayleighSet`, `lam0`, `bddBelow_rayleighSet`, `rayleighSet_mono`, `energy_ind`, `mem_rayleighSet_ind`, `lam0_anti`, `lam0_le_boundary`, `card_div_boundary_le_inv_lam0`, `PressureCellRadius`, `radius_mono`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 energy_nonneg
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

/-- **Domain monotonicity.** Adding sites never raises the lowest grounded mode. -/
theorem lam0_anti (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) {S T : Finset V}
    (hS : S.Nonempty) (h : S ⊆ T) : lam0 w T ≤ lam0 w S :=
  csInf_le_csInf (bddBelow_rayleighSet w hw T) ⟨_, mem_rayleighSet_ind w hS⟩
    (rayleighSet_mono w h)

/-- **Test-vector bound.** `λ₀(S) ≤ ∂(S)/|S|`. -/
theorem lam0_le_boundary (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) {S : Finset V}
    (hS : S.Nonempty) : lam0 w S ≤ boundary w S / S.card :=
  csInf_le (bddBelow_rayleighSet w hw S) (mem_rayleighSet_ind w hS)

/-- **Surface-to-volume bound on the pressure radius.** `R_Q² = 1/λ₀ ≥ |S|/∂(S)`. -/
theorem card_div_boundary_le_inv_lam0 (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j)
    {S : Finset V} (hS : S.Nonempty) (hpos : 0 < lam0 w S) :
    (S.card : ℝ) / boundary w S ≤ 1 / lam0 w S := by
  have h := one_div_le_one_div_of_le hpos (lam0_le_boundary w hw hS)
  rwa [one_div_div] at h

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

/-- Conditional on `PressureCellRadius`: the Coulomb radius grows with the site set. -/
theorem radius_mono [h : PressureCellRadius V] {S T : Finset V} (hS : S.Nonempty) (hST : S ⊆ T)
    (hT : 0 < lam0 h.w T) : h.radius S ≤ h.radius T := by
  rw [h.radius_eq, h.radius_eq]
  have hle := lam0_anti h.w h.w_nonneg hS hST
  have hsT : 0 < Real.sqrt (lam0 h.w T) := Real.sqrt_pos.mpr hT
  have hsle : Real.sqrt (lam0 h.w T) ≤ Real.sqrt (lam0 h.w S) := Real.sqrt_le_sqrt hle
  have hc : 0 ≤ h.q ^ 2 * h.lpi := mul_nonneg (sq_nonneg _) h.lpi_pos.le
  exact div_le_div_of_nonneg_left hc hsT hsle

/-- Conditional on `PressureCellRadius`: a Coulomb energy `K/R` with `K ≥ 0` falls as sites are
added. -/
theorem coulomb_anti [h : PressureCellRadius V] {S T : Finset V} (hS : S.Nonempty) (hST : S ⊆ T)
    (hT : 0 < lam0 h.w T) (hq : h.q ≠ 0) (K : ℝ) (hK : 0 ≤ K) :
    K / h.radius T ≤ K / h.radius S := by
  have hRS : 0 < h.radius S := by
    rw [h.radius_eq]
    have hS0 : 0 < lam0 h.w S := lt_of_lt_of_le hT (lam0_anti h.w h.w_nonneg hS hST)
    have hq2 : 0 < h.q ^ 2 := by positivity
    exact div_pos (mul_pos hq2 h.lpi_pos) (Real.sqrt_pos.mpr hS0)
  exact div_le_div_of_nonneg_left hK hRS (radius_mono hS hST hT)

end QOU.Nuclear.PressureRadiusGrowth
