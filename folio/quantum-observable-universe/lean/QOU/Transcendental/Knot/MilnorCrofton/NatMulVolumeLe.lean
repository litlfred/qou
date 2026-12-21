import QOU.Transcendental.Knot.MilnorCrofton.LuneVolEq
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 28 of 30: `nat_mul_volume_le`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 nat_mul_volume_le
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Crofton
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
variable {n : ℕ}

/-- **Crofton's count.** If every generic height function of the closed polygon `p`
has at least `μ` local maxima, the ball volume times `μ` is at most the summed lune
volumes. -/
theorem nat_mul_volume_le (p : Fin n → V) (he : ∀ i, edge p i ≠ 0) (μ : ℕ)
    (hμ : ∀ u, Generic p u → μ ≤ maxCount p u) :
    (μ : ENNReal) * volume (ball1 : Set V) ≤
      ∑ i, volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i))) := by
  have hmeas : ∀ i, MeasurableSet (lune (edge p i) (edge p (finRotate n i))) :=
    fun i => (isOpen_lune _ _).measurableSet
  calc (μ : ENNReal) * volume (ball1 : Set V)
      = ∫⁻ _ in (ball1 : Set V), (μ : ENNReal) := (setLIntegral_const _ _).symm
    _ ≤ ∫⁻ u in (ball1 : Set V),
          ∑ i, (lune (edge p i) (edge p (finRotate n i))).indicator 1 u := by
        refine lintegral_mono_ae (ae_restrict_of_ae ((ae_generic p he).mono fun u hu => ?_))
        rw [sum_indicator_eq_maxCount]
        exact_mod_cast hμ u hu
    _ = ∑ i, ∫⁻ u in (ball1 : Set V),
          (lune (edge p i) (edge p (finRotate n i))).indicator 1 u :=
        lintegral_finset_sum _ fun i _ => measurable_one.indicator (hmeas i)
    _ = ∑ i, volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i))) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [lintegral_indicator_one (hmeas i), Measure.restrict_apply (hmeas i),
          Set.inter_comm]
end Crofton
end QOU.Transcendental.Knot.MilnorCrofton
