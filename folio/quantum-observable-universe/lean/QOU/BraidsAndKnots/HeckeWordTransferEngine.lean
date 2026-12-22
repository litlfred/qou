import QOU.BraidsAndKnots.HeckeWordTransferBraid
import QOU.Confinement.HeckeEngine

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeWordTransferEngine`

On three strands the transfer step of `HeckeWordTransferAllLengths`, with the symmetric-group
descent weights of `HeckeWordTransferBraid`, **is** the right multiplication of the verified
`H₃(q)` engine `QOU.Confinement.HeckeEngine`, at `h = HA = q - q⁻¹`.

The engine's normal-form basis `{γ, σ₀, σ₁, L₊, L₋, e⁻}` is the basis `T_g` indexed by the six
permutations `1, s₀, s₁, s₀s₁, s₁s₀, s₀s₁s₀` (`engineIndex`), and

* `mul_right_s0_eq_step`: `mul_right_s0 a = step HA (descent 0 1) a`,
* `mul_right_s1_eq_step`: `mul_right_s1 a = step HA (descent 1 2) a`,
* `toCoeff_mul_right_s1_inv`: `σ₁⁻¹` is the step with weight `d - 1`,
* `toCoeff_unit`: the unit vector `γ` is `δ_1`,

after reindexing. So the word-length results of `HeckeWordTransferAllLengths` (filtration
degrees 0 and 1, all lengths) apply to the engine's words, and the engine's generators satisfy
the quadratic and braid relations by `perm_step_quadratic` and `perm_step_braid`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeWordTransferEngine

open QOU.BraidsAndKnots.HeckeWordTransferAllLengths QOU.BraidsAndKnots.HeckeWordTransferBraid
open QOU.Interactions QOU.Archimedean

/-- The permutation indexing each engine basis vector: `γ, σ₀, σ₁, L₊, L₋, e⁻` are
`1, s₀, s₁, s₀s₁, s₁s₀, s₀s₁s₀`, with `s₀ = (0 1)`, `s₁ = (1 2)`. -/
def engineIndex : Fin 6 → Equiv.Perm (Fin 3)
  | 0 => 1
  | 1 => Equiv.swap 0 1
  | 2 => Equiv.swap 1 2
  | 3 => Equiv.swap 0 1 * Equiv.swap 1 2
  | 4 => Equiv.swap 1 2 * Equiv.swap 0 1
  | 5 => Equiv.swap 0 1 * Equiv.swap 1 2 * Equiv.swap 0 1

/-- The inverse of `engineIndex`. -/
def engineSlot (g : Equiv.Perm (Fin 3)) : Fin 6 :=
  if g = engineIndex 1 then 1 else if g = engineIndex 2 then 2 else
  if g = engineIndex 3 then 3 else if g = engineIndex 4 then 4 else
  if g = engineIndex 5 then 5 else 0

/-- An engine vector as a coefficient function on `Perm (Fin 3)`. -/
def toCoeff (a : HeckeNF) : Equiv.Perm (Fin 3) → R_q := fun g => a (engineSlot g)

theorem engineSlot_engineIndex (i : Fin 6) : engineSlot (engineIndex i) = i := by
  fin_cases i <;> decide

/-- **`σ₀` in the engine is the transfer step for `(0 1)` at `h = HA`.** -/
theorem mul_right_s0_eq_step (a : HeckeNF) (i : Fin 6) :
    mul_right_s0 a i = step HA (descent 0 1) (toCoeff a) (engineIndex i) := by
  fin_cases i <;> simp +decide [mul_right_s0, step, descent, toCoeff, engineSlot, engineIndex]

/-- **`σ₁` in the engine is the transfer step for `(1 2)` at `h = HA`.** -/
theorem mul_right_s1_eq_step (a : HeckeNF) (i : Fin 6) :
    mul_right_s1 a i = step HA (descent 1 2) (toCoeff a) (engineIndex i) := by
  fin_cases i <;> simp +decide [mul_right_s1, step, descent, toCoeff, engineSlot, engineIndex]

theorem engineIndex_engineSlot (g : Equiv.Perm (Fin 3)) : engineIndex (engineSlot g) = g := by
  revert g; decide

theorem toCoeff_injective : Function.Injective toCoeff := by
  intro a b hab; funext i
  have := congrFun hab (engineIndex i)
  simpa [toCoeff, engineSlot_engineIndex] using this

theorem toCoeff_mul_right_s0 (a : HeckeNF) :
    toCoeff (mul_right_s0 a) = step HA (descent 0 1) (toCoeff a) := by
  funext g
  rw [← engineIndex_engineSlot g, ← mul_right_s0_eq_step]
  simp [toCoeff, engineSlot_engineIndex]

theorem toCoeff_mul_right_s1 (a : HeckeNF) :
    toCoeff (mul_right_s1 a) = step HA (descent 1 2) (toCoeff a) := by
  funext g
  rw [← engineIndex_engineSlot g, ← mul_right_s1_eq_step]
  simp [toCoeff, engineSlot_engineIndex]

/-- **The engine's generators satisfy the braid relation**, as a consequence of
`perm_step_braid`. -/
theorem engine_braid (a : HeckeNF) :
    mul_right_s0 (mul_right_s1 (mul_right_s0 a)) = mul_right_s1 (mul_right_s0 (mul_right_s1 a)) := by
  apply toCoeff_injective
  simp only [toCoeff_mul_right_s0, toCoeff_mul_right_s1]
  funext g
  exact perm_step_braid HA 0 1 2 (by decide) (by decide) (by decide) (toCoeff a) g

/-- **The engine's `σ₀` satisfies `σ₀² = 1 + HA σ₀`**, as a consequence of
`perm_step_quadratic`. -/
theorem engine_quadratic_s0 (a : HeckeNF) :
    mul_right_s0 (mul_right_s0 a) = fun i => a i + HA * mul_right_s0 a i := by
  apply toCoeff_injective
  funext g
  simp only [toCoeff_mul_right_s0]
  rw [perm_step_quadratic HA 0 1 (by decide) (toCoeff a) g, ← toCoeff_mul_right_s0]
  simp [toCoeff]

/-- **The engine's `σ₁` satisfies `σ₁² = 1 + HA σ₁`.** -/
theorem engine_quadratic_s1 (a : HeckeNF) :
    mul_right_s1 (mul_right_s1 a) = fun i => a i + HA * mul_right_s1 a i := by
  apply toCoeff_injective
  funext g
  simp only [toCoeff_mul_right_s1]
  rw [perm_step_quadratic HA 1 2 (by decide) (toCoeff a) g, ← toCoeff_mul_right_s1]
  simp [toCoeff]

/-- The engine's unit vector `γ` is the basis vector `δ_1`, the start of `eval`. -/
theorem toCoeff_unit : toCoeff (fun i => if i = 0 then 1 else 0) = basis 1 := by
  funext g
  rw [← engineIndex_engineSlot g]
  generalize engineSlot g = i
  simp only [toCoeff, engineSlot_engineIndex, basis]
  congr 1
  revert i; decide

/-- The engine's `σ₁⁻¹` is the transfer step for `(1 2)` with weight `d - 1`, the inverse
letter of `HeckeWordTransferAllLengths`. -/
theorem toCoeff_mul_right_s1_inv (a : HeckeNF) :
    toCoeff (mul_right_s1_inv a) =
      step HA ⟨Equiv.swap 1 2, fun g => (descent 1 2 : Letter _ R_q).d g - 1⟩ (toCoeff a) := by
  funext g
  have := congrFun (toCoeff_mul_right_s1 a) g
  simp only [toCoeff, step, descent, mul_right_s1_inv, hecke_add, hecke_smul] at this ⊢
  rw [this]; ring

end QOU.BraidsAndKnots.HeckeWordTransferEngine
