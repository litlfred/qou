import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.AeOfVolume

/-!
# Cones over spread points: `volume_homothety`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 volume_homothety
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- A homothety pulls back volumes by the third power of its ratio. -/
lemma volume_homothety {t : ℝ} (ht : 0 < 1 - t) (z₁ : R3) (T : Set R3) :
    volume ((fun z : R3 => z + t • (z₁ - z)) ⁻¹' T) = ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * volume
        T := by
  have h1 : (fun z : R3 => z + t • (z₁ - z)) = (fun z => z + t • z₁) ∘ fun z => (1 - t) • z := by
    funext z; ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Function.comp_apply]; ring
  rw [h1, preimage_comp, Measure.addHaar_preimage_smul _ ht.ne', measure_preimage_add_right]
  congr 2
  rw [Module.finrank_fin_fun, abs_of_pos (by positivity)]

end

end

end MathlibExt.KhesinClosed
