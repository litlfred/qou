import QOU.Transcendental.MathlibExt.HaarUnits.IsMulRightInvariantHaar
import Mathlib.Topology.Algebra.Group.Units

/-!
# Haar measure on the units of a finite-dimensional algebra

Let `A` be a real Banach algebra of finite dimension such that left and right multiplication by a
unit have the same determinant up to sign, for example because `A` has a nondegenerate trace.  Then
the measure `|det L_x|⁻¹ dx` on `Aˣ`, where `L_x` is left multiplication, is a Haar measure that is
invariant under left and right translations and under inversion.

* `HaarUnits.haar`: the measure.
* `HaarUnits.map_haar`: the invariance under a bijection that comes from a linear map of `A`.
* `HaarUnits.haar_inv`: the invariance under inversion.

Archimedean step: T3 `HaarUnits.haar_inv`
-/

namespace MathlibExt.HaarUnits

open MeasureTheory Measure SmoothVectors UnitModulus
open scoped ENNReal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A]

variable [FiniteDimensional ℝ A] [CompleteSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

/-- **The measure is invariant under inversion.** -/
theorem haar_inv (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
    |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|) : IsInvInvariant (haar μ) := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have : LocallyCompactSpace Aˣ := (Units.isOpenEmbedding_val (R := A)).locallyCompactSpace
  have : IsMulRightInvariant (haar μ) := isMulRightInvariant_haar hd
  have : IsFiniteMeasureOnCompacts (haar μ) := isFiniteMeasureOnCompacts_haar
  have : IsOpenPosMeasure (haar μ) := isOpenPosMeasure_haar
  have : IsHaarMeasure (haar μ) := {}
  have : MeasurableInv Aˣ := ⟨continuous_inv.measurable⟩
  have : IsFiniteMeasureOnCompacts (haar μ).inv := ⟨fun K hK => by
    rw [Measure.inv_apply]
    exact hK.inv.measure_lt_top⟩
  let c := haarScalarFactor (haar μ).inv (haar μ)
  have h : (haar μ).inv = c • haar μ := isMulLeftInvariant_eq_smul _ _
  obtain ⟨K, hK, hK₁⟩ := exists_compact_mem_nhds (1 : Aˣ)
  have h₀ : haar μ K ≠ 0 := (measure_pos_of_mem_nhds _ hK₁).ne'
  have h₁ : haar μ K = c * (c * haar μ K) := by
    conv_lhs => rw [← Measure.inv_inv (haar μ), Measure.inv_apply, h]
    change c * haar μ K⁻¹ = _
    rw [← Measure.inv_apply, h]
    rfl
  have h₂ : c * c = 1 := by
    rw [← mul_assoc] at h₁
    have h₃ := (ENNReal.mul_left_inj h₀ hK.measure_lt_top.ne).1 ((one_mul _).trans h₁)
    exact_mod_cast h₃.symm
  have h₃ : c = 1 := by
    rcases mul_self_eq_one_iff.1 (congrArg NNReal.toReal h₂) with h₄ | h₄
    · exact NNReal.coe_injective h₄
    · exact absurd h₄ (by linarith [c.coe_nonneg] : (c : ℝ) ≠ -1)
  exact ⟨by rw [h, h₃, one_smul]⟩

end MathlibExt.HaarUnits
