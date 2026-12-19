import Mathlib.Algebra.DualNumber
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Stage `T2`: lifting a loop value `d` to a parameter `q` with `q² - d q + 1 = 0`

Convention: the loop value is `d = q + q⁻¹ = [2]_q` (owner ruling 2026-12-18), the same as the
Temperley–Lieb loop `δ` of `def:aether-parameter`. `loop_parameter_lift`: over any commutative
ring `S`, let `q` be a root of `t² - d t + 1`.

1. `q` is a unit, with `q⁻¹ = d - q`, so `d = q + q⁻¹`;
2. `(2q - d)² = d² - 4`: the derivative of `t² - d t + 1` at the root squares to the
   discriminant;
3. if `d² - 4` is a unit, every first-order variation `d + δ ε` of the loop value (in the dual
   numbers `S[ε]`) has exactly one first-order lift `q + η ε` that is still a root;
4. at a branch point, `2q - d = 0` (for example `q = 1, d = 2`), a first-order lift of
   `d + δ ε` exists only if `δ = 0`: a loop value that moves through the branch point cannot be
   followed by a differentiable root.

Ring-first: no fields, no fractions, no `classical`, no `sorry`, no axioms.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2LoopParameterLift

open DualNumber TrivSqZeroExt

variable {S : Type*} [CommRing S]

/-- `x` is a root of `t² - D t + 1` in the dual numbers. -/
def IsLoopRoot (D x : DualNumber S) : Prop := x * x - D * x + 1 = 0

/-- The first-order root condition, coordinate by coordinate. -/
theorem isLoopRoot_iff (d δ q η : S) :
    IsLoopRoot (inl d + inr δ) (inl q + inr η)
      ↔ q * q - d * q + 1 = 0 ∧ (2 * q - d) * η - q * δ = 0 := by
  unfold IsLoopRoot
  constructor
  · intro h
    have h1 := congrArg TrivSqZeroExt.fst h
    have h2 := congrArg TrivSqZeroExt.snd h
    simp at h1 h2
    refine ⟨by linear_combination h1, by linear_combination h2⟩
  · rintro ⟨h1, h2⟩
    ext
    · simp; linear_combination h1
    · simp; linear_combination h2

/-- **Lifting the loop value to the parameter.** -/
theorem loop_parameter_lift (d q : S) (hq : q * q - d * q + 1 = 0) :
    (q * (d - q) = 1) ∧
    ((2 * q - d) ^ 2 = d ^ 2 - 4) ∧
    (IsUnit (d ^ 2 - 4) → ∀ δ : S, ∃! η : S, IsLoopRoot (inl d + inr δ) (inl q + inr η)) ∧
    (2 * q - d = 0 → ∀ δ η : S, IsLoopRoot (inl d + inr δ) (inl q + inr η) → δ = 0) := by
  have hu : q * (d - q) = 1 := by linear_combination -hq
  have hsq : (2 * q - d) ^ 2 = d ^ 2 - 4 := by linear_combination 4 * hq
  refine ⟨hu, hsq, ?_, ?_⟩
  · intro hD δ
    rw [← hsq] at hD
    obtain ⟨w, hw⟩ := (isUnit_pow_iff (by norm_num : (2 : ℕ) ≠ 0)).mp hD |>.exists_right_inv
    refine ⟨q * δ * w,
      (isLoopRoot_iff d δ q _).mpr ⟨hq, by linear_combination (q * δ) * hw⟩, ?_⟩
    intro η hη
    rw [isLoopRoot_iff] at hη
    linear_combination w * hη.2 - η * hw
  · intro hb δ η hη
    rw [isLoopRoot_iff] at hη
    linear_combination (-(d - q)) * hη.2 + ((d - q) * η) * hb - δ * hu

end QOU.PreTranscription.T2LoopParameterLift
