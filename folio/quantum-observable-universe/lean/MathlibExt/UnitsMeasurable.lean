import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# The Borel sets of the group of units of a complete normed ring

The units of a complete normed ring are an open subset, so the inclusion is a measurable embedding,
and the measurable structure that is induced from the ring is the Borel structure.
-/

namespace MathlibExt.UnitsMeasurable

variable {A : Type*} [NormedRing A] [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]

/-- The group of units has the Borel sets of its topology. -/
theorem borelSpace_units : BorelSpace Aˣ where
  measurable_eq := by
    rw [(Units.isOpenEmbedding_val (R := A)).isInducing.eq_induced, borel_comap,
      ← BorelSpace.measurable_eq (α := A)]
    rfl

theorem measurableEmbedding_val : MeasurableEmbedding ((↑) : Aˣ → A) := by
  have := borelSpace_units (A := A)
  exact (Units.isOpenEmbedding_val (R := A)).measurableEmbedding

end MathlibExt.UnitsMeasurable
