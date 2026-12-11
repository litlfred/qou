import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Core.UniformShuntPressure

/-!
# A uniform shunt to ground shifts the pressure by a constant and moves nothing else: the archimedean step

The algebraic part of this module lives in `QOU.Core.UniformShuntPressure` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `shunt_quotient` (kept with it, because their statements or proofs are analytic or use it: `shuntEnergy`, `shuntRayleighSet`, `shuntRayleighSet_eq`, `lam0_shunt`, `shunt_quotient_sub`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 shunt_quotient
-/

set_option linter.unusedSectionVars false

namespace QOU.Nuclear.UniformShuntPressure

open QOU.Nuclear.PressureRadiusGrowth

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Dirichlet energy plus a uniform shunt `c` to ground at every node. -/
def shuntEnergy (w : V → V → ℝ) (c : ℝ) (x : V → ℝ) : ℝ := energy w x + c * norm2 x

/-- Rayleigh quotients of the shunted network for amplitudes grounded off `S`. -/
def shuntRayleighSet (w : V → V → ℝ) (c : ℝ) (S : Finset V) : Set ℝ :=
  {r | ∃ x : V → ℝ, (∀ i, i ∉ S → x i = 0) ∧ x ≠ 0 ∧ r = shuntEnergy w c x / norm2 x}

theorem shunt_quotient (w : V → V → ℝ) (c : ℝ) {x : V → ℝ} (hx : x ≠ 0) :
    shuntEnergy w c x / norm2 x = energy w x / norm2 x + c := by
  have hN := (norm2_pos hx).ne'
  unfold shuntEnergy
  field_simp

theorem shuntRayleighSet_eq (w : V → V → ℝ) (c : ℝ) (S : Finset V) :
    shuntRayleighSet w c S = (fun r => r + c) '' rayleighSet w S := by
  ext r
  constructor
  · rintro ⟨x, hS, hx, rfl⟩
    exact ⟨energy w x / norm2 x, ⟨x, hS, hx, rfl⟩, (shunt_quotient w c hx).symm⟩
  · rintro ⟨s, ⟨x, hS, hx, rfl⟩, rfl⟩
    exact ⟨x, hS, hx, (shunt_quotient w c hx).symm⟩

/-- The lowest grounded mode of the shunted network is `λ₀ + c`. -/
theorem lam0_shunt (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) (c : ℝ) {S : Finset V}
    (hS : S.Nonempty) : sInf (shuntRayleighSet w c S) = lam0 w S + c := by
  rw [shuntRayleighSet_eq]
  have hne : (rayleighSet w S).Nonempty := ⟨_, mem_rayleighSet_ind w hS⟩
  have hbdd := bddBelow_rayleighSet w hw S
  unfold lam0
  exact ((OrderIso.addRight c).map_csInf' hne hbdd).symm

/-- Differences of Rayleigh quotients do not see the shunt. -/
theorem shunt_quotient_sub (w : V → V → ℝ) (c : ℝ) {x y : V → ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    shuntEnergy w c x / norm2 x - shuntEnergy w c y / norm2 y =
      energy w x / norm2 x - energy w y / norm2 y := by
  rw [shunt_quotient w c hx, shunt_quotient w c hy]
  ring

end QOU.Nuclear.UniformShuntPressure
