import Mathlib.Topology.Algebra.Star.Unitary
import QOU.Core.TripleLinking.CommutatorPairing
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The unit quaternions as a topological group. -/
abbrev UQ : Type := unitary ℍ[ℝ]

/-- A quaternion of norm 1 as an element of the group. -/
noncomputable def toUQ (q : ℍ[ℝ]) (h : ‖q‖ = 1) : UQ := ⟨q, unitary.mem_iff.2 ⟨star_mul_self_of_norm h, mul_star_self_of_norm h⟩⟩

/-- `G` is a unit imaginary quaternion. -/
structure IsUI (g : ℍ[ℝ]) : Prop where
  im : IsIm g
  unit : ‖g‖ = 1

/-- The paths of periodic maps into the unit quaternions whose ends commute with `f`. -/
noncomputable def pathGroup (f : E3 → ℍ[ℝ]) : Subgroup C(ℝ × E3, UQ) where
  carrier := {W | (∀ (t : ℝ) (x : E3) (i : Fin 3), W (t, x + Pi.single i 1) = W (t, x)) ∧
    (∀ x, (W (0, x) : ℍ[ℝ]) * f x = f x * W (0, x)) ∧ ∀ x, (W (1, x) : ℍ[ℝ]) * f x = f x * W (1, x)}
  one_mem' := ⟨fun _ _ _ => rfl, fun x => by simp, fun x => by simp⟩
  mul_mem' := fun {a b} ha hb => by
    have h : ∀ {p q g : ℍ[ℝ]}, p * g = g * p → q * g = g * q → p * q * g = g * (p * q) := fun hp hq => by rw [mul_assoc, hq, ← mul_assoc, hp, mul_assoc]
    exact ⟨fun t x i => by rw [ContinuousMap.mul_apply, ContinuousMap.mul_apply, ha.1, hb.1], fun x => h (ha.2.1 x) (hb.2.1 x),
      fun x => h (ha.2.2 x) (hb.2.2 x)⟩
  inv_mem' := fun {a} ha => by
    have h : ∀ {p : UQ} {g : ℍ[ℝ]}, (p : ℍ[ℝ]) * g = g * p → ((p⁻¹ : UQ) : ℍ[ℝ]) * g = g * (p⁻¹ : UQ) := fun {p g} hp => by
      have e1 : ((p⁻¹ : UQ) : ℍ[ℝ]) * p = 1 := unitary.coe_star_mul_self p
      have e2 : (p : ℍ[ℝ]) * (p⁻¹ : UQ) = 1 := unitary.coe_mul_star_self p
      calc _ = ((p⁻¹ : UQ) : ℍ[ℝ]) * (g * p) * (p⁻¹ : UQ) := by rw [mul_assoc, mul_assoc, e2, mul_one]
        _ = ((p⁻¹ : UQ) : ℍ[ℝ]) * p * g * (p⁻¹ : UQ) := by rw [← hp, mul_assoc _ (p : ℍ[ℝ])]
        _ = _ := by rw [e1, one_mul]
    exact ⟨fun t x i => by rw [ContinuousMap.inv_apply, ContinuousMap.inv_apply, ha.1], fun x => h (ha.2.1 x), fun x => h (ha.2.2 x)⟩

/-- The paths with both ends `1`. -/
noncomputable def loopGroup (f : E3 → ℍ[ℝ]) : Subgroup (pathGroup f) where
  carrier := {W | (∀ x, W.1 (0, x) = 1) ∧ ∀ x, W.1 (1, x) = 1}
  one_mem' := ⟨fun _ => rfl, fun _ => rfl⟩
  mul_mem' := fun {a b} ha hb => ⟨fun x => by show a.1 _ * b.1 _ = 1; rw [ha.1, hb.1, one_mul], fun x => by show a.1 _ * b.1 _ = 1; rw [ha.2, hb.2, one_mul]⟩
  inv_mem' := fun {a} ha => ⟨fun x => by show (a.1 _)⁻¹ = 1; rw [ha.1, inv_one], fun x => by show (a.1 _)⁻¹ = 1; rw [ha.2, inv_one]⟩

/-- The map of the 3-torus given by a path whose ends agree. -/
noncomputable def closeUp (W : ℝ × E3 → UQ) (x : E3) : ℍ[ℝ] := W (Int.fract (x 2), x)

end QOU.TripleLinking
