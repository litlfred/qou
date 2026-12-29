/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Eigenspace.Basic

/-!
# An imprimitive, irreducible, non-self-dual 3-dimensional braid representation

Monomial operators on `R³` over a commutative ring `R` with `1 + ζ + ⋯ + ζ⁶ = 0` and `7` a unit:
`σ₁ : (v₀, v₁, v₂) ↦ (ζ v₀, v₂, ζ⁶ v₁)`, `σ₂ : (v₀, v₁, v₂) ↦ (ζ⁶ v₂, ζ v₁, v₀)`. They satisfy the
braid relation, every commuting operator is scalar, and the writhe-zero word
`c = σ₁⁴σ₂⁻¹σ₁⁻²σ₂⁻¹` has eigenvalue `ζ⁶` while `c⁻¹` does not, so the representation is not
isomorphic to its dual twisted by a character of `B₃`. Over `ℂ` its image is `(ℤ/7)² ⋊ S₃`.
Used by `QOU.EightfoldWay.FlavourLevelSelection` to show that primitivity cannot be dropped
from the flavour level-selection theorem. No `QOU` imports.
-/

set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace MathlibExt.MonomialBraidWitness

variable {R : Type*} [CommRing R] (ζ : R)

/-- `σ₁ ↦ (v₀, v₁, v₂) ↦ (ζ v₀, v₂, ζ⁶ v₁)`. -/
def s1 : Module.End R (Fin 3 → R) where
  toFun v := ![ζ * v 0, v 2, ζ ^ 6 * v 1]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring

/-- `σ₂ ↦ (v₀, v₁, v₂) ↦ (ζ⁶ v₂, ζ v₁, v₀)`. -/
def s2 : Module.End R (Fin 3 → R) where
  toFun v := ![ζ ^ 6 * v 2, ζ * v 1, v 0]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring

/-- `σ₁⁻¹`. -/
def s1i : Module.End R (Fin 3 → R) where
  toFun v := ![ζ ^ 6 * v 0, ζ * v 2, v 1]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring

/-- `σ₂⁻¹`. -/
def s2i : Module.End R (Fin 3 → R) where
  toFun v := ![v 2, ζ ^ 6 * v 1, ζ * v 0]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring

/-- `c = σ₁⁴σ₂⁻¹σ₁⁻²σ₂⁻¹` (writhe 0) acts diagonally by `(ζ⁶, ζ⁴, ζ⁴)`. -/
def cw : Module.End R (Fin 3 → R) where
  toFun v := ![ζ ^ 6 * v 0, ζ ^ 4 * v 1, ζ ^ 4 * v 2]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring

/-- `c⁻¹` acts diagonally by `(ζ, ζ³, ζ³)`. -/
def cwi : Module.End R (Fin 3 → R) where
  toFun v := ![ζ * v 0, ζ ^ 3 * v 1, ζ ^ 3 * v 2]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring

/-- Braid relation (no hypothesis on `ζ`). -/
theorem braid : s1 ζ * s2 ζ * s1 ζ = s2 ζ * s1 ζ * s2 ζ := by
  refine LinearMap.ext fun v => funext fun i => ?_; fin_cases i <;> simp [s1, s2] <;> ring1

section
variable (h7 : ζ ^ 7 = 1)
include h7

theorem s1_mul_s1i : s1 ζ * s1i ζ = 1 := by
  refine LinearMap.ext fun v => funext fun i => ?_; fin_cases i <;> simp [s1, s1i] <;>
    first | ring1 | linear_combination (v 0) * h7 | linear_combination (v 1) * h7 |
      linear_combination (v 2) * h7 | linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 0 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 1 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 2 * h7

theorem s2_mul_s2i : s2 ζ * s2i ζ = 1 := by
  refine LinearMap.ext fun v => funext fun i => ?_; fin_cases i <;> simp [s2, s2i] <;>
    first | ring1 | linear_combination (v 0) * h7 | linear_combination (v 1) * h7 |
      linear_combination (v 2) * h7 | linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 0 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 1 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 2 * h7

/-- The word `c`. -/
theorem word_c : s1 ζ * s1 ζ * s1 ζ * s1 ζ * s2i ζ * s1i ζ * s1i ζ * s2i ζ = cw ζ := by
  refine LinearMap.ext fun v => funext fun i => ?_; fin_cases i <;> simp [s1, s1i, s2i, cw] <;>
    first | ring1 | linear_combination (v 0) * h7 | linear_combination (v 1) * h7 |
      linear_combination (v 2) * h7 | linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 0 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 1 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 2 * h7

theorem word_c_inv : cw ζ * cwi ζ = 1 := by
  refine LinearMap.ext fun v => funext fun i => ?_; fin_cases i <;> simp [cw, cwi] <;>
    first | ring1 | linear_combination (v 0) * h7 | linear_combination (v 1) * h7 |
      linear_combination (v 2) * h7 | linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 0 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 1 * h7 |
      linear_combination (ζ ^ 18 + ζ ^ 11 + ζ ^ 4) * v 2 * h7
end

section Units
variable (hΦ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 + ζ ^ 5 + ζ ^ 6 = 0) (h7 : IsUnit (7 : R))
include hΦ

theorem pow_seven : ζ ^ 7 = 1 := by linear_combination (ζ - 1) * hΦ

theorem isUnit_zeta : IsUnit ζ :=
  IsUnit.of_mul_eq_one (a := ζ) (ζ ^ 6) (by linear_combination (ζ - 1) * hΦ)

include h7

theorem isUnit_one_sub_pow_three : IsUnit (1 - ζ ^ 3) := by
  have : (1 - ζ ^ 3) * (-2*ζ^5 - 4*ζ^4 + ζ^3 - ζ^2 - 3*ζ + 2) = 7 := by
    linear_combination (2*ζ^2 + 2*ζ - 5) * hΦ
  exact isUnit_of_mul_isUnit_left (this ▸ h7)

theorem isUnit_one_sub_pow_four : IsUnit (1 - ζ ^ 4) := by
  have : (1 - ζ ^ 4) * (2*ζ^5 + 4*ζ^4 - ζ^3 + ζ^2 + 3*ζ + 5) = 7 := by
    linear_combination (-2*ζ^3 - 2*ζ^2 + 5*ζ - 2) * hΦ
  exact isUnit_of_mul_isUnit_left (this ▸ h7)

theorem isUnit_one_sub_pow_five : IsUnit (1 - ζ ^ 5) := by
  have : (1 - ζ ^ 5) * (3*ζ^5 - ζ^4 + 2*ζ^3 - 2*ζ^2 + ζ + 4) = 7 := by
    linear_combination (-3*ζ^4 + 4*ζ^3 - 3*ζ^2 + 4*ζ - 3) * hΦ
  exact isUnit_of_mul_isUnit_left (this ▸ h7)

/-- **Not projectively self-dual.** `c` has eigenvalue `ζ⁶` (on `e₀`) and `c⁻¹` does not. If
`W* ≅ W ⊗ λ` for a character `λ` of `B₃`, then `λ(c) = 1` (writhe 0) and `c` would be conjugate
to the transpose of `c⁻¹`, which has the eigenvalues of `c⁻¹`. -/
theorem imprimitive_not_self_dual [Nontrivial R] :
    Module.End.HasEigenvalue (cw ζ) (ζ ^ 6) ∧ ¬ Module.End.HasEigenvalue (cwi ζ) (ζ ^ 6) := by
  constructor
  · apply Module.End.hasEigenvalue_of_hasEigenvector (x := Pi.single 0 1)
    refine ⟨?_, ?_⟩
    · rw [Module.End.mem_genEigenspace_one]
      ext i; fin_cases i <;> simp [cw]
    · intro h; have := congrFun h 0; simp at this
  · intro h
    apply h
    rw [Submodule.eq_bot_iff]
    intro v hv
    rw [Module.End.mem_genEigenspace_one] at hv
    have h0 := congrFun hv 0
    have h1 := congrFun hv 1
    have h2 := congrFun hv 2
    simp [cwi] at h0 h1 h2
    have u5 := (isUnit_zeta ζ hΦ).mul (isUnit_one_sub_pow_five ζ hΦ h7)
    have u3 := ((isUnit_zeta ζ hΦ).pow 3).mul (isUnit_one_sub_pow_three ζ hΦ h7)
    have e0 : (ζ * (1 - ζ ^ 5)) * v 0 = 0 := by linear_combination h0
    have e1 : (ζ ^ 3 * (1 - ζ ^ 3)) * v 1 = 0 := by linear_combination h1
    have e2 : (ζ ^ 3 * (1 - ζ ^ 3)) * v 2 = 0 := by linear_combination h2
    ext i; fin_cases i
    · simpa using (u5.mul_right_eq_zero).mp e0
    · simpa using (u3.mul_right_eq_zero).mp e1
    · simpa using (u3.mul_right_eq_zero).mp e2

/-- **Irreducible.** Every operator commuting with `σ₁` and `σ₂` is a scalar. -/
theorem imprimitive_commutant_scalar (m : Module.End R (Fin 3 → R))
    (h1 : m * s1 ζ = s1 ζ * m) (h2 : m * s2 ζ = s2 ζ * m) :
    ∃ a : R, m = a • (1 : Module.End R (Fin 3 → R)) := by
  let b : Fin 3 → Fin 3 → R := fun i j => if i = j then 1 else 0
  have hm : ∀ v : Fin 3 → R, ∀ k, m v k = v 0 * m (b 0) k + v 1 * m (b 1) k + v 2 * m (b 2) k := by
    intro v k
    have hv : v = v 0 • b 0 + v 1 • b 1 + v 2 • b 2 := by
      funext j; fin_cases j <;> simp [b]
    conv_lhs => rw [hv]
    simp [map_add, map_smul]
  have e := fun j k => congrArg (fun f : Module.End R (Fin 3 → R) => f (b j) k) h1
  have f := fun j k => congrArg (fun f : Module.End R (Fin 3 → R) => f (b j) k) h2
  have e01 := e 1 0; have e02 := e 2 0; have e10 := e 0 1; have e12 := e 2 1; have e11 := e 1 1
  have f10 := f 0 1; have f20 := f 0 2; have f12 := f 2 1
  simp only [Module.End.mul_apply] at e01 e02 e10 e12 e11 f10 f20 f12
  rw [hm] at e01 e02 e10 e12 e11 f10 f20 f12
  simp [s1, s2, b] at e01 e02 e10 e12 e11 f10 f20 f12
  set B0 := m (fun j => if (0 : Fin 3) = j then (1 : R) else 0) with hB0
  set B1 := m (fun j => if (1 : Fin 3) = j then (1 : R) else 0) with hB1
  set B2 := m (fun j => if (2 : Fin 3) = j then (1 : R) else 0) with hB2
  have hq : IsUnit (ζ ^ 2 * (1 - ζ ^ 4)) :=
    ((isUnit_zeta ζ hΦ).pow 2).mul (isUnit_one_sub_pow_four ζ hΦ h7)
  have m02 : B2 0 = 0 := by
    have : (ζ ^ 2 * (1 - ζ ^ 4)) * B2 0 = 0 := by linear_combination -(e01 + ζ * e02)
    exact hq.mul_right_eq_zero.mp this
  have m10 : B0 1 = 0 := by
    have : (ζ ^ 2 * (1 - ζ ^ 4)) * B0 1 = 0 := by linear_combination -(f12 + ζ * f10)
    exact hq.mul_right_eq_zero.mp this
  have m01 : B1 0 = 0 := by rw [e02, m02, mul_zero]
  have m12 : B2 1 = 0 := by rw [f10, m10, mul_zero]
  have m20 : B0 2 = 0 := by rw [← e10, m10, mul_zero]
  have m21 : B1 2 = 0 := by rw [← e11, m12, mul_zero]
  refine ⟨B0 0, LinearMap.ext fun v => funext fun k => ?_⟩
  rw [hm]
  fin_cases k <;> simp [b]
  · linear_combination v 1 * m01 + v 2 * m02
  · linear_combination v 0 * m10 + v 1 * (e12 + f20) + v 2 * m12
  · linear_combination v 0 * m20 + v 1 * m21 + v 2 * f20
end Units

end MathlibExt.MonomialBraidWitness
